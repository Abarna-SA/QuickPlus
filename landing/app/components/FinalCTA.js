'use client';

export default function FinalCTA({ onDownloadClick }) {
    return (
        <section style={{
            padding: '40px 0 80px 0',
            position: 'relative',
            overflow: 'hidden',
            background: 'var(--bg-obsidian)',
            backgroundSize: '100%, 60px 60px, 60px 60px',
        }}>
            {/* Grid overlay */}
            <div style={{
                position: 'absolute',
                top: 0, left: 0, right: 0, bottom: 0,
                backgroundImage: 'linear-gradient(rgba(255,255,255,0.03) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,0.03) 1px, transparent 1px)',
                backgroundSize: '40px 40px',
                opacity: 0.5,
                pointerEvents: 'none',
                maskImage: 'radial-gradient(ellipse at center, black, transparent 80%)',
                WebkitMaskImage: 'radial-gradient(ellipse at center, black, transparent 80%)',
            }} />

            {/* Glowing Orbs */}
            <div style={{
                position: 'absolute',
                top: '20%',
                left: '20%',
                width: 300,
                height: 300,
                background: 'rgba(59, 130, 246, 0.15)',
                filter: 'blur(100px)',
                borderRadius: '50%',
                pointerEvents: 'none',
            }} />
            <div style={{
                position: 'absolute',
                bottom: '20%',
                right: '20%',
                width: 250,
                height: 250,
                background: 'rgba(139, 92, 246, 0.15)',
                filter: 'blur(100px)',
                borderRadius: '50%',
                pointerEvents: 'none',
            }} />

            {/* Particles */}
            {[...Array(12)].map((_, i) => (
                <div key={i} className="particle-advanced" style={{
                    left: `${5 + Math.random() * 90}%`,
                    top: `${5 + Math.random() * 90}%`,
                    width: 2 + Math.random() * 4,
                    height: 2 + Math.random() * 4,
                    animationDelay: `${Math.random() * 5}s`,
                    animationDuration: `${7 + Math.random() * 5}s`,
                    background: i % 2 === 0 ? '#3B82F6' : '#8B5CF6',
                    boxShadow: `0 0 10px ${i % 2 === 0 ? '#3B82F6' : '#8B5CF6'}`
                }} />
            ))}

            <div className="container" style={{ textAlign: 'center', position: 'relative', zIndex: 1 }}>
                
                <div className="reveal" style={{ display: 'flex', justifyContent: 'center', marginBottom: 32 }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(255, 255, 255, 0.05)',
                        border: '1px solid rgba(255, 255, 255, 0.1)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        backdropFilter: 'blur(10px)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#F43F5E', boxShadow: '0 0 12px #F43F5E', animation: 'pulse-cta 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Ready to Upgrade?
                        </span>
                    </div>
                </div>

                <h2 className="display-lg reveal" style={{
                    maxWidth: 800,
                    margin: '0 auto',
                    lineHeight: 1.1,
                    letterSpacing: '-0.02em',
                }}>
                    Protect Yourself from Scams. <br />
                    <span className="gradient-text-cta">Right Now.</span>
                </h2>
                
                <p className="body-lg reveal" style={{
                    color: 'var(--text-secondary)',
                    marginTop: 24,
                    maxWidth: 540,
                    marginLeft: 'auto',
                    marginRight: 'auto',
                    lineHeight: 1.6,
                }}>
                    Join the next generation of AI-powered cybersecurity. Experience true zero-trust architecture right on your device.
                </p>
                
                <div className="reveal" style={{
                    marginTop: 48,
                    display: 'flex',
                    gap: 20,
                    justifyContent: 'center',
                    flexWrap: 'wrap',
                }}>
                    <button 
                        onClick={onDownloadClick}
                        className="btn-premium" 
                    >
                        <span className="btn-content">
                            Get Protected Now
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" style={{ marginLeft: 8 }}><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg>
                        </span>
                    </button>
                    <a href="#" className="btn-ghost-cta">
                        View Documentation
                    </a>
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-cta {
                    0% { box-shadow: 0 0 0 0 rgba(244, 63, 94, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(244, 63, 94, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(244, 63, 94, 0); }
                }

                @keyframes float-particle {
                    0% { transform: translateY(0) scale(1); opacity: 0; }
                    20% { opacity: 0.8; }
                    80% { opacity: 0.8; }
                    100% { transform: translateY(-100px) scale(0); opacity: 0; }
                }

                .particle-advanced {
                    position: absolute;
                    border-radius: 50%;
                    opacity: 0;
                    animation-name: float-particle;
                    animation-timing-function: linear;
                    animation-iteration-count: infinite;
                    pointer-events: none;
                }

                .gradient-text-cta {
                    background: linear-gradient(135deg, #FFFFFF, #93C5FD, #2563EB);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .btn-premium {
                    position: relative;
                    padding: 0;
                    background: linear-gradient(90deg, #2563EB, #7C3AED);
                    border: none;
                    border-radius: 100px;
                    cursor: pointer;
                    color: white;
                    font-weight: 600;
                    font-size: 16px;
                    overflow: hidden;
                    transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.3s ease;
                    box-shadow: 0 10px 20px -5px rgba(37, 99, 235, 0.4);
                }

                .btn-premium::before {
                    content: '';
                    position: absolute;
                    top: -2px; left: -2px; right: -2px; bottom: -2px;
                    background: linear-gradient(90deg, #3B82F6, #8B5CF6, #F43F5E, #3B82F6);
                    background-size: 300% 100%;
                    z-index: -1;
                    animation: gradient-shift 4s ease infinite;
                    border-radius: 100px;
                    opacity: 0;
                    transition: opacity 0.3s ease;
                }

                .btn-premium:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 15px 30px -5px rgba(37, 99, 235, 0.6);
                }

                .btn-premium:hover::before {
                    opacity: 1;
                }

                .btn-content {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    background: linear-gradient(135deg, rgba(255,255,255,0.1), rgba(0,0,0,0.2));
                    padding: 16px 40px;
                    border-radius: 100px;
                    backdrop-filter: blur(4px);
                    color: white;
                }

                @keyframes gradient-shift {
                    0% { background-position: 0% 50%; }
                    50% { background-position: 100% 50%; }
                    100% { background-position: 0% 50%; }
                }

                .btn-ghost-cta {
                    padding: 16px 40px;
                    font-size: 16px;
                    font-weight: 600;
                    border-radius: 100px;
                    border: 1px solid rgba(255,255,255,0.15);
                    color: var(--text-primary);
                    background: rgba(255,255,255,0.02);
                    transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                }

                .btn-ghost-cta:hover {
                    background: rgba(255,255,255,0.08);
                    border-color: rgba(255, 255, 255, 0.3);
                    transform: translateY(-2px);
                }
            `}</style>
        </section>
    );
}
