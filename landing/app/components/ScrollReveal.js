'use client';
import { useEffect, useRef } from 'react';

export default function ScrollReveal({ children, className = '' }) {
    const ref = useRef(null);

    useEffect(() => {
        const el = ref.current;
        if (!el) return;

        const observer = new IntersectionObserver(
            (entries) => {
                entries.forEach((entry) => {
                    if (entry.isIntersecting) {
                        const reveals = el.querySelectorAll('.reveal');
                        reveals.forEach((r, i) => {
                            setTimeout(() => r.classList.add('visible'), i * 80);
                        });
                        observer.unobserve(el);
                    }
                });
            },
            { threshold: 0.1 }
        );

        observer.observe(el);
        return () => observer.disconnect();
    }, []);

    return <div ref={ref} className={className}>{children}</div>;
}
