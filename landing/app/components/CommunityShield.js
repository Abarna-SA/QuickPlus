'use client';

export default function CommunityShield() {
    const radarItems = [
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="12 2 2 7 22 7 12 2"/><polyline points="2 17 22 17"/><polyline points="2 22 22 22"/><line x1="6" y1="17" x2="6" y2="7"/><line x1="10" y1="17" x2="10" y2="7"/><line x1="14" y1="17" x2="14" y2="7"/><line x1="18" y1="17" x2="18" y2="7"/></svg>,
            title: 'KYC Bank Fraud',
            desc: '"Received an SMS claiming my SBI account is blocked and linking to sbi-secure-update.in. It’s a phishing site."',
            tag: 'Active Threat',
            color: '#EF4444',
            rgb: '239, 68, 68'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><rect x="7" y="7" width="3" height="3"/><rect x="14" y="7" width="3" height="3"/><rect x="7" y="14" width="3" height="3"/><rect x="14" y="14" width="3" height="3"/></svg>,
            title: 'QR Code Traps',
            desc: '"Buyer sent a QR code on WhatsApp asking me to scan to receive payment for my OLX furniture listing."',
            tag: 'UPI Fraud',
            color: '#F97316',
            rgb: '249, 115, 22'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"/><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"/></svg>,
            title: 'Telegram Job Scams',
            desc: '"Added to a random group offering ₹50/like on YouTube. Asked for an initial investment to unlock higher tiers."',
            tag: 'Job Scam',
            color: '#3B82F6',
            rgb: '59, 130, 246'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>,
            title: 'Fake Deliveries',
            desc: '"Automated call saying my India Post package is stuck, requiring a ₹10 clearance fee at a fake gateway."',
            tag: 'Courier Scam',
            color: '#EC4899',
            rgb: '236, 72, 153'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="12 2 22 8.5 22 15.5 12 22 2 15.5 2 8.5 12 2"/><line x1="12" y1="22" x2="12" y2="15.5"/><polyline points="22 8.5 12 15.5 2 8.5"/><polyline points="2 15.5 12 8.5 22 15.5"/><line x1="12" y1="2" x2="12" y2="8.5"/></svg>,
            title: 'Decentralized Intelligence',
            desc: 'Thousands of new localized signature patterns are reported daily by the hive-mind and algorithmically scored for accuracy.',
            tag: 'System Stat',
            color: '#F0ABFC',
            rgb: '240, 171, 252'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>,
            title: 'Sub-5-Min Verification',
            desc: 'Once reported by a user, the pattern is cross-verified and pushed to the global defensive grid in record time.',
            tag: 'Global Network',
            color: '#6EE7B7',
            rgb: '110, 231, 183'
        }
    ];

    return (
        <section id="community" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Exact continuous background from Features
            position: 'relative',
            paddingTop: '40px' // Connects tightly with previous section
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#FCD34D', boxShadow: '0 0 12px #FCD34D', animation: 'pulse-radar 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Community Radar
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Powered by <span className="gradient-text-radar">Global Threat Intel.</span>
                    </h2>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 32,
                    position: 'relative'
                }}>
                    <div className="architecture-lines-radar" />

                    {radarItems.map((f, i) => (
                        <div key={i} className="radar-card" style={{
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
                            '--cr-color': f.color,
                            '--cr-rgb': f.rgb
                        }}>
                            <div className="hover-inject-radar" />

                            <div style={{ display: 'flex', justifyContent: 'space-between', width: '100%', alignItems: 'center', marginBottom: 24 }}>
                                <div className="radar-icon-wrap" style={{
                                    width: 48, height: 48, borderRadius: 12,
                                    background: `rgba(${f.rgb}, 0.1)`,
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    color: f.color,
                                    fontSize: 20,
                                    border: `1px solid rgba(${f.rgb}, 0.2)`
                                }}>
                                    {f.icon}
                                </div>
                                <span style={{
                                    fontSize: 11, fontWeight: 700, letterSpacing: 0.5, textTransform: 'uppercase',
                                    background: 'var(--card-glass-strong)', padding: '6px 12px', borderRadius: 100,
                                    color: 'var(--text-muted)'
                                }}>
                                    {f.tag}
                                </span>
                            </div>

                            <h3 className="radar-title" style={{ color: 'var(--text-primary)', marginBottom: 12, fontWeight: 700, fontSize: 18 }}>
                                {f.title}
                            </h3>
                            <p className="radar-desc" style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 15, fontStyle: i < 4 ? 'italic' : 'normal' }}>
                                {f.desc}
                            </p>
                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-radar {
                    0% { box-shadow: 0 0 0 0 rgba(252, 211, 77, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(252, 211, 77, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(252, 211, 77, 0); }
                }

                .gradient-text-radar {
                    background: linear-gradient(135deg, #F9FAFB, #D1D5DB, #6B7280);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .hover-inject-radar {
                    position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: radial-gradient(circle at top right, rgba(var(--cr-rgb), 0.1) 0%, transparent 60%);
                    opacity: 0; transition: opacity 0.4s ease;
                }

                .radar-card:hover {
                    transform: translateY(-8px);
                    border-color: rgba(var(--cr-rgb), 0.3) !important;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(var(--cr-rgb), 0.1);
                }

                .radar-card:hover .hover-inject-radar {
                    opacity: 1;
                }

                .architecture-lines-radar {
                    position: absolute;
                    top: 50%; left: 0; right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--card-glass-strong) 20%, var(--card-glass-strong) 80%, transparent);
                    z-index: 1;
                    pointer-events: none;
                }

                @media (max-width: 1024px) {
                    .architecture-lines-radar {
                        display: none;
                    }
                }

                @media (max-width: 768px) {
                    .radar-card {
                        padding: 20px !important;
                        border-radius: 12px !important;
                    }
                    .radar-icon-wrap {
                        width: 44px !important;
                        height: 44px !important;
                        font-size: 18px !important;
                        margin-bottom: 20px !important;
                    }
                    .radar-title {
                        font-size: 16px !important;
                        margin-bottom: 8px !important;
                    }
                    .radar-desc {
                        font-size: 14px !important;
                    }
                }
            `}</style>
        </section>
    );
}
