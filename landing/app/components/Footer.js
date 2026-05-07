import Link from 'next/link';

export default function Footer() {
    const columns = [
        {
            title: 'Product',
            links: [
                { label: 'Features', href: '#' },
                { label: 'Security', href: '#' },
                { label: 'Community Shield', href: '#' },
                { label: 'Pricing', href: '#' },
                { label: 'Download', href: '#' }
            ],
        },
        {
            title: 'Resources',
            links: [
                { label: 'Documentation', href: '#' },
                { label: 'API Reference', href: '#' },
                { label: 'Blog', href: '#' },
                { label: 'GitHub', href: '#' }
            ],
        },
        {
            title: 'Company',
            links: [
                { label: 'About', href: '/about' },
                { label: 'Careers', href: '/careers' },
                { label: 'Contact', href: '/contact' }
            ],
        },
        {
            title: 'Legal',
            links: [
                { label: 'Privacy Policy', href: '#' },
                { label: 'Terms of Service', href: '#' }
            ],
        },
    ];

    return (
        <footer style={{
            background: 'var(--bg-obsidian)',
            padding: '40px clamp(20px, 4vw, 40px)',
            paddingBottom: 'calc(40px + env(safe-area-inset-bottom))',
            position: 'relative',
        }}>
            <div className="container" style={{ maxWidth: 1200, padding: 0 }}>
                <div className="footer-inner-card" style={{
                    background: 'rgba(255, 255, 255, 0.02)',
                    border: '1px solid rgba(255, 255, 255, 0.05)',
                    backdropFilter: 'blur(10px)',
                    borderRadius: 24,
                    padding: '48px 40px',
                    boxShadow: '0 20px 40px rgba(0,0,0,0.2)',
                    position: 'relative',
                    overflow: 'hidden',
                }}>
                    
                    <div className="footer-grid">
                        
                        {/* Left Branding Column */}
                        <div className="footer-brand" style={{ display: 'flex', flexDirection: 'column', paddingRight: 20 }}>
                            <div>
                                <Link href="/" style={{ textDecoration: 'none' }}>
                                    <span style={{ fontSize: 24, fontWeight: 800, color: 'var(--text-primary)', letterSpacing: '-0.02em' }}>
                                        Quick<span style={{ color: 'var(--accent-secondary)' }}>+</span>
                                    </span>
                                </Link>
                                <div style={{
                                    fontSize: 10, fontWeight: 600, letterSpacing: '0.08em',
                                    textTransform: 'uppercase', color: 'var(--text-muted)', marginTop: 2,
                                    opacity: 0.8
                                }}>PhishGuard AI</div>
                                
                                <p style={{ color: 'var(--text-secondary)', fontSize: 13, marginTop: 20, maxWidth: 220, lineHeight: 1.5 }}>
                                    AI-powered cybersecurity built for India. Protecting millions from scams.
                                </p>
                            </div>
                            
                            {/* Globe / EN selector at bottom left */}
                            <div style={{ display: 'flex', alignItems: 'center', gap: 8, color: 'var(--text-muted)', fontSize: 13, marginTop: 'auto', paddingTop: 60, cursor: 'pointer', transition: 'color 0.2s' }} className="lang-selector">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><path d="M2 12h20"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
                                <span style={{ fontWeight: 500 }}>EN</span>
                            </div>
                        </div>

                        {/* Link Columns */}
                        {columns.map((col) => (
                            <div key={col.title} style={{ display: 'flex', flexDirection: 'column' }}>
                                <h4 style={{
                                    color: 'var(--text-primary)',
                                    fontSize: 13,
                                    fontWeight: 600,
                                    marginBottom: 24,
                                    letterSpacing: '0.01em'
                                }}>
                                    {col.title}
                                </h4>
                                <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
                                    {col.links.map((link) => (
                                        <Link key={link.label} href={link.href} className="footer-link-modern" style={{
                                            color: 'var(--text-secondary)',
                                            fontSize: 14,
                                            fontWeight: 400,
                                            textDecoration: 'none',
                                            transition: 'color 0.2s ease, transform 0.2s ease'
                                        }}>
                                            {link.label}
                                        </Link>
                                    ))}
                                </div>
                            </div>
                        ))}
                    </div>

                    {/* Bottom bar inside card */}
                    <div style={{
                        marginTop: 48,
                        paddingTop: 24,
                        borderTop: '1px solid rgba(255, 255, 255, 0.05)',
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        flexWrap: 'wrap',
                        gap: 16,
                        color: 'var(--text-muted)',
                        fontSize: 13
                    }}>
                        <p>© 2026 Quick+ PhishGuard AI. All rights reserved.</p>
                        <div style={{ display: 'flex', gap: 24 }}>
                            {['𝕏', 'GitHub', 'LinkedIn'].map((social) => (
                                <a key={social} href="#" className="footer-link-modern" style={{ color: 'var(--text-muted)', textDecoration: 'none' }}>
                                    {social}
                                </a>
                            ))}
                        </div>
                    </div>
                </div>
            </div>

            <style jsx global>{`
                .footer-grid {
                    display: grid;
                    grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
                    gap: 32px;
                }
                .footer-link-modern:hover {
                    color: var(--text-primary) !important;
                }
                .lang-selector:hover {
                    color: var(--text-primary) !important;
                }
                @media (max-width: 1024px) {
                    .footer-grid {
                        grid-template-columns: 1.5fr 1fr 1fr !important;
                        gap: 40px 32px !important;
                    }
                    .footer-brand {
                        grid-column: 1 / -1;
                        flex-direction: row !important;
                        align-items: flex-end;
                        justify-content: space-between;
                        margin-bottom: 24px;
                        padding-right: 0 !important;
                    }
                    .footer-brand > div {
                        max-width: none;
                    }
                    .lang-selector {
                        padding-top: 0 !important;
                    }
                }
                @media (max-width: 768px) {
                    .footer-grid {
                        grid-template-columns: 1fr 1fr !important;
                    }
                    .footer-brand {
                        flex-direction: column !important;
                        align-items: flex-start !important;
                        gap: 24px;
                    }
                }
                @media (max-width: 480px) {
                    .footer-inner-card {
                        padding: 32px 24px !important;
                        border-radius: 20px !important;
                    }
                    .footer-grid {
                        grid-template-columns: 1fr !important;
                        gap: 32px !important;
                    }
                }
            `}</style>
        </footer>
    );
}
