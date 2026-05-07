'use client';
import { useEffect, useRef, useState } from 'react';

function AnimatedCounter({ end, suffix = '', prefix = '' }) {
    const [count, setCount] = useState(0);
    const ref = useRef(null);
    const started = useRef(false);

    useEffect(() => {
        const el = ref.current;
        if (!el) return;
        const observer = new IntersectionObserver(([entry]) => {
            if (entry.isIntersecting && !started.current) {
                started.current = true;
                const duration = 2500;
                const start = performance.now();
                const step = (now) => {
                    const elapsed = now - start;
                    const progress = Math.min(elapsed / duration, 1);
                    const eased = 1 - Math.pow(1 - progress, 4); // Quartic ease out
                    setCount(Math.floor(eased * end));
                    if (progress < 1) requestAnimationFrame(step);
                    else setCount(end);
                };
                requestAnimationFrame(step);
            }
        }, { threshold: 0.2 });
        observer.observe(el);
        return () => observer.disconnect();
    }, [end]);

    return <span ref={ref}>{prefix}{count.toLocaleString()}{suffix}</span>;
}

export default function Problem() {
    const stats = [
        { number: 500, suffix: 'k+', label: 'Phishing attacks detected monthly', color: '#EF4444' },
        { number: 10000, prefix: '₹', suffix: ' Cr', label: 'Stolen via UPI & banking fraud', color: '#F59E0B' },
        { number: 33, suffix: '%', label: 'Indian smartphone users targeted', color: '#3B82F6' },
        { number: 200, suffix: '%', label: 'Surge in OTP theft since 2023', color: '#8B5CF6' },
    ];

    const scamMessages = [
        { app: 'WhatsApp', msg: '⚠️ Dear customer, your KYC has expired. Update immediately: bit.ly/kyc-update', time: '10:23 AM', type: 'KYC Fraud' },
        { app: 'SMS', msg: 'URGENT: Your SBI account will be blocked in 24 hrs. Verify now: sbi-secure.xyz', time: '11:05 AM', type: 'Bank Impersonation' },
        { app: 'Email', msg: 'Congratulations! You won ₹50,00,000 in the Jio Lucky Draw. Claim: jio-winner.tk', time: '2:47 PM', type: 'Lottery Scam' },
    ];

    return (
        <section id="problem" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Obsidian core 
            position: 'relative',
            overflow: 'hidden'
        }}>
            {/* Dark grid background */}
            <div style={{
                position: 'absolute', inset: 0, opacity: 0.15, pointerEvents: 'none',
                backgroundSize: '40px 40px',
                backgroundImage: 'linear-gradient(to right, var(--border-glass) 1px, transparent 1px), linear-gradient(to bottom, var(--border-glass) 1px, transparent 1px)'
            }} />

            {/* Glowing threat ambient light */}
            <div style={{
                position: 'absolute', top: '20%', left: '50%', transform: 'translate(-50%, -50%)', 
                width: 800, height: 400, background: 'rgba(239, 68, 68, 0.05)', 
                filter: 'blur(200px)', borderRadius: '50%', zIndex: 0, pointerEvents: 'none'
            }} />

            <div className="container" style={{ position: 'relative', zIndex: 1 }}>
                
                {/* Advanced Pill Header */}
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 80, display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(239, 68, 68, 0.08)',
                        border: '1px solid rgba(239, 68, 68, 0.2)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        marginBottom: 32,
                        boxShadow: '0 8px 32px rgba(239, 68, 68, 0.1)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#EF4444', boxShadow: '0 0 12px #EF4444', animation: 'pulse-danger 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#FCA5A5', textTransform: 'uppercase' }}>
                            Threat Intelligence Report
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        India Is Facing an <span className="gradient-text-danger">Unprecedented Digital Crisis.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        Every day, millions of Indians are targeted by sophisticated phishing campaigns pretending to be banks, couriers, and government agencies.
                    </p>
                </div>

                {/* Glassmorphic Stats Grid */}
                <div className="reveal stats-grid" style={{
                    marginBottom: 100,
                }}>
                    {stats.map((stat, i) => (
                        <div key={i} className="stat-card" style={{
                            padding: '28px 20px',
                            background: 'var(--card-glass)',
                            border: '1px solid var(--border-card)',
                            borderRadius: 24,
                            backdropFilter: 'blur(12px)',
                            WebkitBackdropFilter: 'blur(12px)',
                            position: 'relative',
                            overflow: 'hidden',
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'center',
                            textAlign: 'center',
                            transition: 'transform 0.3s ease, background 0.3s ease, border-color 0.3s ease'
                        }}>
                            {/* Hover Gradient Injection */}
                            <div className="stat-glow" style={{ position: 'absolute', top: 0, left: 0, right: 0, height: 2, background: `linear-gradient(90deg, transparent, ${stat.color}, transparent)` }} />
                            
                            <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', width: 56, height: 56, borderRadius: 16, background: `${stat.color}15`, marginBottom: 20 }}>
                                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke={stat.color} strokeWidth="2.5">
                                    <path d="M22 12h-4l-3 9L9 3l-3 9H2"></path>
                                </svg>
                            </div>
                            
                            <div className="display-lg" style={{ color: 'var(--text-primary)', fontWeight: 800, marginBottom: 8, fontSize: 'clamp(1.75rem, 3.5vw, 2.75rem)', letterSpacing: '-0.03em', whiteSpace: 'nowrap' }}>
                                <AnimatedCounter end={stat.number} suffix={stat.suffix} prefix={stat.prefix || ''} />
                            </div>
                            <p className="body-sm" style={{ color: 'var(--text-muted)', fontWeight: 500, lineHeight: 1.4 }}>
                                {stat.label}
                            </p>
                        </div>
                    ))}
                </div>

                {/* Intercepted Threats Feed */}
                <div className="reveal" style={{ maxWidth: 1000, margin: '0 auto' }}>
                    <h3 style={{ fontSize: 24, fontWeight: 700, color: 'var(--text-primary)', marginBottom: 32, textAlign: 'center' }}>
                        Live Intercepted Threat Signatures
                    </h3>
                    
                    <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
                        {scamMessages.map((msg, i) => (
                            <div key={i} className="threat-feed-item" style={{
                                background: 'rgba(239, 68, 68, 0.04)',
                                border: '1px solid rgba(239, 68, 68, 0.1)',
                                borderRadius: 16,
                                padding: '24px',
                                display: 'flex',
                                alignItems: 'flex-start',
                                gap: 24,
                                position: 'relative',
                                transition: 'all 0.3s ease'
                            }}>
                                <div className="threat-feed-icon" style={{ 
                                    minWidth: 48, minHeight: 48, borderRadius: 12, 
                                    background: 'rgba(239, 68, 68, 0.1)', color: '#EF4444', 
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                }}>
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z"/><path d="M12 9v4"/><path d="M12 17h.01"/></svg>
                                </div>
                                <div style={{ flex: 1 }}>
                                    <div className="threat-feed-meta" style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 12, flexWrap: 'wrap', gap: 8 }}>
                                        <div className="threat-feed-badges" style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                                            <span className="threat-feed-type" style={{ fontSize: 13, fontWeight: 700, color: '#FCA5A5', background: 'rgba(239, 68, 68, 0.15)', padding: '4px 10px', borderRadius: 6 }}>
                                                {msg.type}
                                            </span>
                                            <span className="threat-feed-via" style={{ fontSize: 13, color: 'var(--text-muted)', fontWeight: 600 }}>Via {msg.app}</span>
                                        </div>
                                        <span className="threat-feed-logged" style={{ fontSize: 12, color: 'var(--text-muted)', }}>Logged: {msg.time}</span>
                                    </div>
                                    <p className="threat-feed-text" style={{ color: 'var(--text-primary)', fontSize: 15, lineHeight: 1.6, }}>
                                        {msg.msg}
                                    </p>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>

            </div>

            <style jsx global>{`
                @keyframes pulse-danger {
                    0% { box-shadow: 0 0 0 0 rgba(239, 68, 68, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(239, 68, 68, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(239, 68, 68, 0); }
                }

                .gradient-text-danger {
                    background: linear-gradient(135deg, #F87171, #EF4444, #B91C1C);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .stat-card:hover {
                    transform: translateY(-8px);
                    background: var(--card-glass-strong) !important;
                    border-color: var(--border-subtle) !important;
                    box-shadow: var(--shadow-md);
                }

                .threat-feed-item:hover {
                    transform: translateX(10px);
                    background: rgba(239, 68, 68, 0.08) !important;
                    border-color: rgba(239, 68, 68, 0.2) !important;
                }

                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(4, 1fr);
                    gap: 20px;
                }

                @media (max-width: 1024px) {
                    .stats-grid {
                        grid-template-columns: repeat(2, 1fr);
                        gap: 16px;
                    }
                }

                @media (max-width: 768px) {
                    .threat-feed-item {
                        padding: 16px !important;
                        gap: 12px !important;
                        border-radius: 12px !important;
                    }
                    .threat-feed-icon {
                        min-width: 36px !important;
                        min-height: 36px !important;
                        font-size: 16px !important;
                    }
                    .threat-feed-meta {
                        margin-bottom: 8px !important;
                    }
                    .threat-feed-badges {
                        gap: 8px !important;
                    }
                    .threat-feed-type {
                        font-size: 11px !important;
                        padding: 2px 6px !important;
                    }
                    .threat-feed-via, .threat-feed-logged {
                        font-size: 11px !important;
                    }
                    .threat-feed-text {
                        font-size: 13px !important;
                        line-height: 1.4 !important;
                    }
                }
            `}</style>
        </section>
    );
}
