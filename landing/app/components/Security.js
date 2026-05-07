'use client';

const securityFeatures = [
    { 
        title: 'End-to-End Encryption', 
        desc: 'All data encrypted in transit (TLS 1.3) and at rest. Zero plaintext storage of sensitive data.',
        color: '#3B82F6', // Blue
        rgb: '59, 130, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
    },
    { 
        title: 'RS256 JWT Auth', 
        desc: 'Asymmetric cryptography with refresh token rotation and automatic replay attack detection.',
        color: '#8B5CF6', // Violet
        rgb: '139, 92, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M21 2l-2 2m-7.61 7.61a5.5 5.5 0 1 1-7.778 7.778 5.5 5.5 0 0 1 7.777-7.777zm0 0L15.5 7.5m0 0l3 3L22 7l-3-3m-3.5 3.5L19 4"/></svg>
    },
    { 
        title: 'On-Device Inference', 
        desc: 'Messages analyzed completely locally — raw content never leaves your phone during scanning.',
        color: '#F97316', // Orange
        rgb: '249, 115, 22',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 2v4m0 12v4M4.93 4.93l2.83 2.83m8.48 8.48l2.83 2.83M2 12h4m12 0h4M4.93 19.07l2.83-2.83m8.48-8.48l2.83-2.83"/><circle cx="12" cy="12" r="4"/></svg>
    },
    { 
        title: 'Zero-Trust Architecture', 
        desc: 'No message logging, no content storage, no third-party data sharing. Your data stays yours.',
        color: '#10B981', // Emerald
        rgb: '16, 185, 129',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
    },
    { 
        title: 'Session Revocation', 
        desc: 'Multi-device session tracking with instant per-device revocation and suspicious activity detection.',
        color: '#06B6D4', // Cyan
        rgb: '6, 182, 212',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M2 12h4l2-9 5 18 3-10h6"/></svg>
    },
    { 
        title: 'Immutable Auditing', 
        desc: 'Deep structured audit trail for every single security-sensitive operation across the entire platform.',
        color: '#F43F5E', // Rose
        rgb: '244, 63, 94',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polyline points="9 11 12 14 22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
    }
];

export default function Security() {
    return (
        <section id="security" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Deep obsidian, continuous from layers above
            position: 'relative',
            paddingTop: '40px' 
        }}>
            
            <div className="container" style={{ position: 'relative', zIndex: 1 }}>
                
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 60, display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(255, 255, 255, 0.05)',
                        border: '1px solid rgba(255, 255, 255, 0.1)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        marginBottom: 32,
                        backdropFilter: 'blur(10px)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#3B82F6', boxShadow: '0 0 12px #3B82F6', animation: 'pulse-sec 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Security Architecture
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Security You Can <span className="gradient-text-sec">Trust.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        Enterprise-grade security architecture protecting every layer of the Quick+ ecosystem. No compromises.
                    </p>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 20,
                    position: 'relative',
                    maxWidth: 1100,
                    margin: '0 auto'
                }}>
                    {securityFeatures.map((f, i) => (
                        <div key={i} className="sec-card" style={{
                            padding: '24px',
                            background: `rgba(${f.rgb}, 0.03)`, 
                            border: `1px solid rgba(${f.rgb}, 0.1)`,
                            borderRadius: 16,
                            position: 'relative',
                            overflow: 'hidden',
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'flex-start',
                            transition: 'all 0.4s cubic-bezier(0.16, 1, 0.3, 1)',
                            zIndex: 2,
                            '--sec-color': f.color,
                            '--sec-rgb': f.rgb
                        }}>
                            <div className="hover-inject-sec" />

                            <div style={{ display: 'flex', alignItems: 'center', gap: 16, marginBottom: 16, width: '100%' }}>
                                <div style={{
                                    width: 48, height: 48, borderRadius: 12,
                                    background: `rgba(${f.rgb}, 0.1)`,
                                    border: `1px solid rgba(${f.rgb}, 0.2)`,
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    color: f.color, flexShrink: 0
                                }}>
                                    {f.icon}
                                </div>
                                <h3 style={{ color: 'var(--text-primary)', fontWeight: 700, fontSize: 16, letterSpacing: -0.2 }}>
                                    {f.title}
                                </h3>
                            </div>
                            
                            <p style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 14 }}>
                                {f.desc}
                            </p>
                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-sec {
                    0% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(59, 130, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0); }
                }

                .gradient-text-sec {
                    background: linear-gradient(135deg, #DBEAFE, #3B82F6, #1D4ED8);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .hover-inject-sec {
                    position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: radial-gradient(circle at top right, rgba(var(--sec-rgb), 0.12) 0%, transparent 60%);
                    opacity: 0; transition: opacity 0.4s ease;
                }

                .sec-card:hover {
                    transform: translateY(-6px);
                    border-color: rgba(var(--sec-rgb), 0.4) !important;
                    box-shadow: 0 15px 35px rgba(0,0,0,0.4), 0 0 0 1px rgba(var(--sec-rgb), 0.15);
                }

                .sec-card:hover .hover-inject-sec {
                    opacity: 1;
                }
            `}</style>
        </section>
    );
}
