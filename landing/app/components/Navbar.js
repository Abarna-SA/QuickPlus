'use client';
import { useState, useEffect } from 'react';

export default function Navbar({ onDownloadClick }) {
    const [scrolled, setScrolled] = useState(false);
    const [mobileOpen, setMobileOpen] = useState(false);
    const [theme, setTheme] = useState('dark');

    useEffect(() => {
        const onScroll = () => setScrolled(window.scrollY > 20);
        window.addEventListener('scroll', onScroll);
        return () => window.removeEventListener('scroll', onScroll);
    }, []);

    // Prevent body scroll when mobile menu is open
    useEffect(() => {
        if (mobileOpen) {
            document.body.style.overflow = 'hidden';
        } else {
            document.body.style.overflow = '';
        }
        return () => { document.body.style.overflow = ''; };
    }, [mobileOpen]);

    const toggleTheme = () => {
        const next = theme === 'dark' ? 'light' : 'dark';
        setTheme(next);
        document.documentElement.setAttribute('data-theme', next);
    };

    const navLinks = [
        { label: 'Features', href: '#features', icon: <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path></svg> },
        { label: 'How It Works', href: '#how-it-works', icon: <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline></svg> },
        { label: 'Community', href: '#community', icon: <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg> },
        { label: 'Technology', href: '#tech', icon: <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><rect x="2" y="2" width="20" height="8" rx="2" ry="2"></rect><rect x="2" y="14" width="20" height="8" rx="2" ry="2"></rect><line x1="6" y1="6" x2="6.01" y2="6"></line><line x1="6" y1="18" x2="6.01" y2="18"></line></svg> },
        { label: 'Security', href: '#security', icon: <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg> },
    ];

    return (
        <>
            <nav
                className="glass-nav-container"
                style={{
                    position: 'fixed',
                    top: 0, left: 0, right: 0,
                    zIndex: 1000,
                    height: mobileOpen ? '100vh' : (scrolled ? 88 : 72),
                    display: 'flex',
                    flexDirection: 'column',
                    alignItems: 'center',
                    justifyContent: 'flex-start',
                    paddingTop: (scrolled || mobileOpen) ? 16 : 0,
                    pointerEvents: 'none',
                    background: mobileOpen ? 'rgba(0, 0, 0, 0.45)' : 'rgba(0, 0, 0, 0)',
                    transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                }}
            >
                {/* ISOLATED 'OBSIDIAN' SOLID SHIELD */}
                <div 
                    style={{
                        position: 'absolute',
                        top: 0, left: 0, right: 0,
                        height: 96, 
                        background: (scrolled || mobileOpen) 
                            ? (theme === 'dark' ? 'rgb(6, 10, 24)' : 'rgb(255, 255, 255)') 
                            : (theme === 'dark' ? 'rgba(6, 10, 24, 0)' : 'rgba(255, 255, 255, 0)'),
                        maskImage: 'linear-gradient(to bottom, black 32px, transparent 100%)',
                        WebkitMaskImage: 'linear-gradient(to bottom, black 32px, transparent 100%)',
                        zIndex: -1,
                        transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                    }}
                />

                {/* 2026 Solid-Core Floating Island */}
                <div 
                    className="nav-floating-pill"
                    style={{
                        width: (scrolled || mobileOpen) ? 'min(1200px, 92%)' : '100%',
                        height: mobileOpen ? 'min(520px, 92vh)' : 72, // Slight height boost to accommodate footer
                        background: (scrolled || mobileOpen) 
                            ? (theme === 'dark' ? 'rgb(12, 18, 36)' : 'rgb(255, 255, 255)') 
                            : (theme === 'dark' ? 'rgba(12, 18, 36, 0)' : 'rgba(255, 255, 255, 0)'),
                        
                        border: '1px solid var(--border-glass)',
                        borderTop: (scrolled || mobileOpen) ? (theme === 'dark' ? '1px solid rgba(255,255,255,0.1)' : '1px solid rgba(0,0,0,0.05)') : 'none',
                        borderRadius: 36,
                        borderTopLeftRadius: (scrolled || mobileOpen) ? 36 : 0,
                        borderTopRightRadius: (scrolled || mobileOpen) ? 36 : 0,
                        
                        boxShadow: (scrolled || mobileOpen) ? '0 50px 150px -40px rgba(0, 0, 0, 1)' : 'none',
                        
                        transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                        transform: 'translateY(0)', 
                        pointerEvents: 'auto',
                        overflow: 'hidden',
                        display: 'flex',
                        flexDirection: 'column',

                        userSelect: 'none',
                        WebkitUserSelect: 'none',
                        WebkitTapHighlightColor: 'transparent',
                    }}
                >
                    {/* Header Row */}
                    <div className="container" style={{
                        display: 'flex',
                        alignItems: 'center',
                        justifyContent: 'space-between',
                        height: 72, flexShrink: 0, padding: '0 24px',
                    }}>
                        <a href="#" style={{ display: 'flex', flexDirection: 'column', gap: 0 }} onClick={() => setMobileOpen(false)}>
                            <span style={{ fontSize: 24, fontWeight: 900, color: 'var(--text-primary)', letterSpacing: '-0.04em' }}>
                                Quick<span style={{ color: 'var(--accent-secondary)' }}>+</span>
                            </span>
                            <span style={{ fontSize: 9, fontWeight: 700, letterSpacing: '0.12em', textTransform: 'uppercase', color: 'var(--text-muted)', marginTop: -2 }}>
                                PHISHGUARD AI
                            </span>
                        </a>

                        <div className="nav-desktop-links" style={{ display: 'flex', gap: 32 }}>
                            {navLinks.map((link) => (
                                <a key={link.href} href={link.href} className="nav-link-item-desktop" style={{ fontSize: 13, fontWeight: 700, color: 'var(--text-secondary)', transition: 'all 0.3s ease', letterSpacing: '-0.01em' }}>
                                    {link.label}
                                </a>
                            ))}
                        </div>

                        <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
                            <button onClick={toggleTheme} style={{ width: 40, height: 40, borderRadius: '50%', display: 'flex', alignItems: 'center', justifyContent: 'center', color: 'var(--text-primary)', background: 'rgba(255,255,255,0.08)', border: '1px solid var(--border-glass)', cursor: 'pointer' }}>
                                {theme === 'dark' ? '☀️' : '🌙'}
                            </button>
                            <button onClick={onDownloadClick} className="btn-primary nav-desktop-action" style={{ padding: '8px 24px', fontSize: 13, fontWeight: 900, border: 'none', borderRadius: 14 }}>
                                Get Started
                            </button>
                            <button className="nav-mobile-toggle" onClick={() => setMobileOpen(!mobileOpen)} style={{ width: 44, height: 44, borderRadius: 14, border: '1px solid var(--border-glass)', background: mobileOpen ? 'var(--accent-primary)' : 'rgba(255,255,255,0.05)', display: 'flex', alignItems: 'center', justifyContent: 'center', cursor: 'pointer', transition: '0.4s ease' }}>
                                {mobileOpen ? (
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3.5"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                                ) : (
                                    <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
                                        <span className="hamburger-line" style={{ width: 22 }} />
                                        <span className="hamburger-line" style={{ width: 14, marginLeft: 'auto' }} />
                                        <span className="hamburger-line" style={{ width: 22 }} />
                                    </div>
                                )}
                            </button>
                        </div>
                    </div>

                    {/* Symmetric Animation Menu Content */}
                    <div style={{ 
                        padding: '0px 24px 0px', // Zeroed bottom padding (we use footer padding)
                        opacity: mobileOpen ? 1 : 0,
                        transform: mobileOpen ? 'translateY(0)' : 'translateY(-20px)',
                        transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                        visibility: mobileOpen ? 'visible' : 'hidden',
                        display: 'flex', flexDirection: 'column', gap: 16,
                        flex: 1
                    }}>
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 2 }}>
                            {navLinks.map((link, idx) => (
                                <a 
                                    key={link.href} 
                                    href={link.href} 
                                    onClick={() => setMobileOpen(false)} 
                                    style={{ 
                                        display: 'flex', alignItems: 'center', gap: 20, padding: '14px 12px', 
                                        color: 'var(--text-primary)', fontSize: 21, fontWeight: 900, letterSpacing: '-0.02em',
                                        background: 'transparent',
                                        backdropFilter: 'none',
                                        WebkitBackdropFilter: 'none',
                                        textDecoration: 'none',
                                        
                                        transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                                        transitionDelay: mobileOpen 
                                            ? `${idx * 0.05}s` 
                                            : `${(navLinks.length - 1 - idx) * 0.05}s`,
                                        
                                        opacity: mobileOpen ? 1 : 0,
                                        transform: mobileOpen ? 'translateX(0)' : 'translateX(-16px)',
                                    }} 
                                    onMouseOver={(e) => { e.currentTarget.style.color = 'var(--accent-secondary)'; e.currentTarget.style.transform = 'translateX(10px)'; }} 
                                    onMouseOut={(e) => { e.currentTarget.style.color = 'var(--text-primary)'; e.currentTarget.style.transform = 'translateX(0)'; }}
                                >
                                    <span style={{ color: 'var(--accent-secondary)', display: 'flex' }}>{link.icon}</span>
                                    {link.label}
                                </a>
                            ))}
                        </div>

                        <div style={{ 
                            display: 'flex', flexDirection: 'column', gap: 16,
                            transition: 'all 0.6s cubic-bezier(0.16, 1, 0.3, 1)',
                            transitionDelay: mobileOpen ? '0.3s' : '0s',
                            opacity: mobileOpen ? 1 : 0,
                            flex: 1
                        }}>
                            <button onClick={() => { setMobileOpen(false); onDownloadClick(); }} className="btn-primary" style={{ width: '100%', padding: '20px', fontSize: 17, borderRadius: 24, justifyContent: 'center', fontWeight: 900 }}>
                                Protect Account Now
                            </button>
                            
                            {/* LEGAL LINKS: EXPANSIVE 48px padding to perfectly clear the 36px corner radius */}
                            <div style={{ 
                                display: 'flex', justifyContent: 'center', gap: 36, 
                                opacity: 0.8, marginTop: 'auto', paddingBottom: 48 
                            }}>
                                <a href="#" style={{ fontSize: 11, fontWeight: 900, color: 'var(--text-muted)', background: 'transparent', textDecoration: 'none' }}>Privacy</a>
                                <a href="#" style={{ fontSize: 11, fontWeight: 900, color: 'var(--text-muted)', background: 'transparent', textDecoration: 'none' }}>Security</a>
                                <a href="#" style={{ fontSize: 11, fontWeight: 900, color: 'var(--text-muted)', background: 'transparent', textDecoration: 'none' }}>SLA</a>
                            </div>
                        </div>
                    </div>
                </div>
            </nav>

            <style jsx global>{`
                .hamburger-line { display: block; background: var(--text-primary); height: 2px; border-radius: 4px; transition: 0.3s ease; }
                .nav-mobile-toggle { display: none !important; }
                @media (max-width: 768px) {
                    .nav-desktop-links, .nav-desktop-action { display: none !important; }
                    .nav-mobile-toggle { display: flex !important; }
                }
                .nav-link-item-desktop:hover { color: var(--text-primary) !important; }
            `}</style>
        </>
    );
}
