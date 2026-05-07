'use client';

export default function Features() {
    const features = [
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M4 11a9 9 0 0 1 9 9"/><path d="M4 4a16 16 0 0 1 16 16"/><circle cx="5" cy="19" r="1"/></svg>,
            title: 'Zero-Latency Interception',
            desc: 'Hooks directly into the OS NotificationListenerService. Intercepts payloads from WhatsApp, SMS, and Gmail in under 15ms.',
            tag: 'Android Native'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>,
            title: 'On-Device ML Engine',
            desc: 'Executes complex heuristic ML models locally on the edge. Absolute privacy with zero cloud dependencies required for inference.',
            tag: 'TFLite Engine'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>,
            title: 'Global Threat Sync',
            desc: 'P2P network hitting a custom FastAPI backend. Scams reported by one user instantly upgrade the signatures for the entire network.',
            tag: 'FastAPI'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>,
            title: 'NLP Sequence Triage',
            desc: 'Blazing fast RegEx parsing blocks obvious known threats instantly without waking up the ML engine, saving massive battery power.',
            tag: 'RegEx'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="4"/><line x1="21.17" y1="8" x2="12" y2="8"/><line x1="3.95" y1="6.06" x2="8.54" y2="14"/><line x1="10.88" y1="21.94" x2="15.46" y2="14"/></svg>,
            title: 'Glassmorphic HUD',
            desc: 'An elite, Material Design 3 interface utilizing dark mode natively, giving users profound clarity over active security operations.',
            tag: 'Flutter MD3'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>,
            title: 'Zero-Knowledge DB',
            desc: 'Built on Supabase. User activities are heavily masked using truncated UUID signatures and Argon2 hashing for absolute anonymity.',
            tag: 'Encrypted DB'
        }
    ];

    return (
        <section id="features" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Deep obsidian
            position: 'relative',
            overflow: 'hidden'
        }}>
            
            {/* Glowing green ambient light */}
            <div style={{
                position: 'absolute', top: '20%', left: '50%', transform: 'translate(-50%, -50%)', 
                width: 800, height: 400, background: 'rgba(16, 185, 129, 0.05)', 
                filter: 'blur(200px)', borderRadius: '50%', zIndex: 0, pointerEvents: 'none'
            }} />

            <div className="container" style={{ position: 'relative', zIndex: 1 }}>
                
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 80, display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(16, 185, 129, 0.1)',
                        border: '1px solid rgba(16, 185, 129, 0.3)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        marginBottom: 32,
                        boxShadow: '0 8px 32px rgba(16, 185, 129, 0.15)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#10B981', boxShadow: '0 0 12px #10B981', animation: 'pulse-green 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#34D399', textTransform: 'uppercase' }}>
                            Advanced Intelligence
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Built to Systematically Dismantle <span className="gradient-text-green">Modern Scams.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        A comprehensive suite of forensic-level diagnostic tools running completely invisibly inside the Quick+ Flutter daemon.
                    </p>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 32,
                    position: 'relative'
                }}>
                    {/* Grid Connection Lines (Desktop only via CSS) */}
                    <div className="architecture-lines-green" />

                    {features.map((f, i) => (
                        <div key={i} className="feature-card" style={{
                            padding: '24px',
                            background: 'rgba(16, 185, 129, 0.04)', 
                            border: '1px solid rgba(16, 185, 129, 0.1)',
                            borderRadius: 16,
                            position: 'relative',
                            overflow: 'hidden',
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'flex-start',
                            transition: 'all 0.4s cubic-bezier(0.16, 1, 0.3, 1)',
                            zIndex: 2
                        }}>
                            {/* Hover Ambient Injection */}
                            <div className="hover-inject" style={{
                                position: 'absolute', top: 0, left: 0, width: '100%', height: '100%',
                                background: 'radial-gradient(circle at top right, rgba(16, 185, 129, 0.1) 0%, transparent 60%)',
                                opacity: 0, transition: 'opacity 0.4s ease'
                            }} />

                            <div style={{ display: 'flex', justifyContent: 'space-between', width: '100%', alignItems: 'center', marginBottom: 24 }}>
                                <div className="feature-icon-wrap" style={{
                                    width: 48, height: 48, borderRadius: 12,
                                    background: 'rgba(16, 185, 129, 0.1)',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    color: '#10B981',
                                    fontSize: 20,
                                    border: '1px solid rgba(16, 185, 129, 0.2)'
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

                            <h3 className="feature-title" style={{ color: 'var(--text-primary)', marginBottom: 12, fontWeight: 700, fontSize: 18 }}>
                                {f.title}
                            </h3>
                            <p className="feature-desc" style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 15 }}>
                                {f.desc}
                            </p>
                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-green {
                    0% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(16, 185, 129, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
                }

                .gradient-text-green {
                    background: linear-gradient(135deg, #6EE7B7, #10B981, #047857);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .feature-card:hover {
                    transform: translateY(-8px);
                    border-color: rgba(16, 185, 129, 0.3) !important;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(16, 185, 129, 0.1);
                }

                .feature-card:hover .hover-inject {
                    opacity: 1 !important;
                }

                .architecture-lines-green {
                    position: absolute;
                    top: 50%; left: 0; right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--card-glass-strong) 20%, var(--card-glass-strong) 80%, transparent);
                    z-index: 1;
                    pointer-events: none;
                }

                @media (max-width: 1024px) {
                    .architecture-lines-green {
                        display: none;
                    }
                }

                @media (max-width: 768px) {
                    .feature-card {
                        padding: 20px !important;
                        border-radius: 12px !important;
                    }
                    .feature-icon-wrap {
                        width: 44px !important;
                        height: 44px !important;
                        font-size: 18px !important;
                        margin-bottom: 20px !important;
                    }
                    .feature-title {
                        font-size: 16px !important;
                        margin-bottom: 8px !important;
                    }
                    .feature-desc {
                        font-size: 14px !important;
                    }
                }
            `}</style>
        </section>
    );
}
