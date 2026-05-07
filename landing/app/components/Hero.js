'use client';
import { useEffect, useState } from 'react';

export default function Hero({ onDownloadClick }) {
    const [loaded, setLoaded] = useState(false);
    const [typedText, setTypedText] = useState('');
    const fullText = "Stop Phishing Before It Reaches You.";
    const [showCursor, setShowCursor] = useState(true);

    useEffect(() => { 
        setLoaded(true); 
        
        let i = 0;
        const typingInterval = setInterval(() => {
            if (i < fullText.length) {
                setTypedText(fullText.slice(0, i + 1));
                i++;
            } else {
                clearInterval(typingInterval);
            }
        }, 80);

        const cursorInterval = setInterval(() => {
            setShowCursor(prev => !prev);
        }, 500);

        return () => {
            clearInterval(typingInterval);
            clearInterval(cursorInterval);
        };
    }, []);

    const delay = (ms) => ({
        opacity: loaded ? 1 : 0,
        transform: loaded ? 'translateY(0)' : 'translateY(30px)',
        transition: `opacity 0.8s cubic-bezier(0.16, 1, 0.3, 1) ${ms}ms, transform 0.8s cubic-bezier(0.16, 1, 0.3, 1) ${ms}ms`,
    });

    return (
        <section className="hero-section" style={{
            minHeight: '100vh',
            minHeight: '100dvh',
            position: 'relative',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            paddingTop: 120, // To clear the fixed 72px navbar
            paddingBottom: 0,
            overflow: 'hidden',
            background: `
        radial-gradient(ellipse 80% 60% at 70% 30%, rgba(37, 99, 235, 0.12), transparent),
        radial-gradient(ellipse 50% 80% at 20% 70%, rgba(30, 58, 138, 0.08), transparent),
        linear-gradient(180deg, var(--bg-primary), var(--bg-secondary))
      `,
        }}>
            {/* Grid overlay */}
            <div className="grid-bg" style={{
                position: 'absolute', inset: 0, opacity: 0.5, pointerEvents: 'none',
            }} />

            {/* Immersive Glowing Orbs */}
            <div style={{
                position: 'absolute', top: '10%', right: '15%', width: 400, height: 400,
                background: 'rgba(37, 99, 235, 0.06)', filter: 'blur(120px)', borderRadius: '50%', zIndex: 0
            }} />
            <div style={{
                position: 'absolute', bottom: '10%', left: '10%', width: 500, height: 500,
                background: 'rgba(56, 189, 248, 0.04)', filter: 'blur(150px)', borderRadius: '50%', zIndex: 0
            }} />

            {/* Particles */}
            {[...Array(15)].map((_, i) => (
                <div key={i} className="particle" style={{
                    left: `${5 + Math.random() * 90}%`,
                    top: `${5 + Math.random() * 90}%`,
                    width: 3 + Math.random() * 4,
                    height: 3 + Math.random() * 4,
                    animationDelay: `${Math.random() * 5}s`,
                    animationDuration: `${6 + Math.random() * 6}s`,
                    zIndex: 0
                }} />
            ))}

            <div className="container hero-content-grid" style={{ position: 'relative', zIndex: 1, width: '100%' }}>
                
                {/* Left Column: Text & CTAs */}
                <div className="hero-text-col" style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', textAlign: 'center' }}>
                    
                    <div style={delay(0)}>
                        <span className="eyebrow-badge" style={{ display: 'inline-flex', alignItems: 'center', padding: '8px 16px', fontSize: 13, background: 'rgba(37, 99, 235, 0.1)', border: '1px solid rgba(37, 99, 235, 0.3)' }}>
                            <span style={{ marginRight: 8, display: 'flex' }}><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg></span> ADVANCED AI-POWERED PROTECTION
                        </span>
                    </div>

                    {/* Headline */}
                    <h1 className="display-xl" style={{
                        ...delay(100),
                        marginTop: 24,
                        maxWidth: 750,
                        wordBreak: 'break-word',
                        lineHeight: 1.1,
                        minHeight: '2.2em'
                    }}>
                        <div style={{ color: '#10B981', marginBottom: 8, fontSize: 'max(16px, 0.7em)', opacity: 0.9 }}>root@quickplus:~$</div>
                        <div>
                            {/* We color the word 'Phishing' if it has been typed so far */}
                            {typedText.split('Phishing').map((part, index, array) => (
                                <span key={index}>
                                    {part}
                                    {index < array.length - 1 && <span className="gradient-text">Phishing</span>}
                                </span>
                            ))}
                            <span style={{ opacity: showCursor ? 1 : 0, color: '#10B981', marginLeft: 4 }}>█</span>
                        </div>
                    </h1>

                    {/* Subheadline */}
                    <p className="body-lg" style={{
                        ...delay(200),
                        color: 'var(--text-secondary)',
                        maxWidth: 580,
                        marginTop: 24,
                        lineHeight: 1.6,
                    }}>
                        AI-powered protection for SMS, WhatsApp, Email, and messaging scams.
                        Built specifically to combat India's evolving digital landscape.
                    </p>

                    {/* Support text */}
                    <p className="body-md" style={{
                        ...delay(300),
                        color: 'var(--text-muted)',
                        maxWidth: 580,
                        marginTop: 16,
                        lineHeight: 1.5,
                    }}>
                        Quick+ scans incoming notifications in real time and neutralizes phishing attempts
                        before you even tap them. Powered by on-device Heuristics and TFLite models.
                    </p>

                    {/* CTAs */}
                    <div className="hero-cta-row" style={{ ...delay(400), marginTop: 40, alignSelf: 'stretch' }}>
                        <button 
                            onClick={onDownloadClick}
                            className="btn-primary" 
                            style={{ 
                                padding: '18px 48px', 
                                fontSize: '1.125rem', 
                                boxShadow: '0 0 40px var(--accent-glow-strong)',
                                display: 'flex',
                                alignItems: 'center',
                                justifyContent: 'center',
                                border: 'none',
                                cursor: 'pointer',
                                borderRadius: 16,
                                flex: 1,
                                maxWidth: '100%'
                            }}
                        >
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" style={{ marginRight: 10 }}>
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            Download Quick+
                        </button>
                        <a href="#features" className="btn-ghost hide-on-mobile" style={{ padding: '18px 48px', fontSize: '1.125rem', borderRadius: 16, display: 'flex', justifyContent: 'center', alignItems: 'center', flex: 1 }}>
                            Explore Ecosystem
                        </a>
                    </div>

                    {/* Trust bar */}
                    {/* Trust bar */}
                    <div className="hero-trust-bar" style={{ ...delay(500) }}>
                        {/* First Row */}
                        <div className="hero-trust-row-1">
                            <div className="hero-trust-item">
                                <div style={{ color: 'var(--text-muted)', display: 'flex' }}>
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                                </div>
                                <span style={{ color: 'var(--text-secondary)', fontWeight: 600 }}>5,000+ scams blocked</span>
                            </div>
                            <div className="hero-trust-item">
                                <div style={{ color: 'var(--text-muted)', display: 'flex' }}>
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"/><line x1="12" y1="18" x2="12.01" y2="18"/></svg>
                                </div>
                                <span style={{ color: 'var(--text-secondary)', fontWeight: 600 }}>15+ apps protected</span>
                            </div>
                        </div>
                        {/* Second Row - Centered */}
                        <div className="hero-trust-item">
                            <div style={{ color: 'var(--text-muted)', display: 'flex' }}>
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z"></path><line x1="4" x2="4" y1="22" y2="15"></line></svg>
                            </div>
                            <span style={{ color: 'var(--text-secondary)', fontWeight: 600 }}>Made for India</span>
                        </div>
                    </div>
                </div>

                {/* Right Column: Massive 3D Phone Mockup */}
                <div className="hero-visual-col" style={{
                    ...delay(500),
                    display: 'flex',
                    justifyContent: 'center',
                    alignItems: 'center',
                    position: 'relative',
                    perspective: 1200
                }}>
                    
                    {/* The Phone Container */}
                    <div className="phone-mockup-3d" style={{
                        width: '100%',
                        maxWidth: 380,
                        aspectRatio: '9/19',
                        borderRadius: 44,
                        border: '8px solid var(--border-card)',
                        background: 'var(--bg-obsidian)', // Deep Obsidian matching AppTheme
                        boxShadow: '0 25px 80px -20px var(--accent-glow-strong), inset 0 0 0 2px var(--card-glass-strong)',
                        position: 'relative',
                        overflow: 'hidden',
                        display: 'flex',
                        flexDirection: 'column',
                        transform: 'rotateY(-10deg) rotateX(10deg) translateZ(50px)',
                        transformStyle: 'preserve-3d',
                        transition: 'transform 0.5s ease-out'
                    }}>
                        
                        {/* Dynamic Island / Notch */}
                        <div style={{
                            position: 'absolute',
                            top: 12,
                            left: '50%',
                            transform: 'translateX(-50%)',
                            width: 120,
                            height: 32,
                            background: '#000',
                            borderRadius: 16,
                            zIndex: 20
                        }}>
                             <div style={{ position: 'absolute', top: 8, right: 12, width: 8, height: 8, borderRadius: '50%', background: '#10B981', boxShadow: '0 0 10px #10B981' }} />
                        </div>

                        {/* Screen Content explicitly mirroring mobile AppTheme.dart */}
                        <div style={{ padding: '52px 20px 24px', flex: 1, display: 'flex', flexDirection: 'column', }}>
                            
                            {/* App Header */}
                            <div style={{
                                width: '100%',
                                background: 'var(--card-glass-strong)',
                                borderRadius: 16, // Matching AppTheme card borderRadius
                                padding: '16px 16px',
                                display: 'flex',
                                alignItems: 'center',
                                gap: 12,
                                border: '1px solid var(--border-card)',
                                marginTop: 8
                            }}>
                                <div style={{
                                    width: 40, height: 40, borderRadius: '50%',
                                    background: '#128C7E', display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    fontSize: 18,
                                }}>📱</div>
                                <div style={{ flex: 1 }}>
                                    <div style={{ fontSize: 16, fontWeight: 700, color: 'var(--text-primary)', letterSpacing: '-0.02em', marginBottom: 2 }}>Unknown Source</div>
                                    <div style={{ fontSize: 13, color: '#10B981', fontWeight: 600 }}>SMS Notification</div>
                                </div>
                            </div>

                            {/* Scam Message Payload */}
                            <div style={{
                                marginTop: 16,
                                background: 'rgba(37, 99, 235, 0.04)',
                                borderRadius: '8px 20px 20px 20px',
                                padding: '16px 16px',
                                border: '1px solid rgba(37, 99, 235, 0.15)',
                                color: 'var(--text-primary)',
                                fontSize: 14,
                                lineHeight: 1.6,
                                position: 'relative'
                            }}>
                                "URGENT: Your SBI Bank account #XXXX9821 has been flagged for immediate KYC restriction. Validate within 2 hrs to avoid suspension."
                                {/* Analysis Breakdown */}
                                <div style={{ marginTop: 12, padding: '8px', background: 'var(--bg-glass)', borderRadius: 8, fontSize: 12, color: 'var(--accent)', border: '1px solid var(--border-glass)' }}>
                                    <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 4 }}>
                                        <span>[Heuristic Engine]</span>
                                        <span style={{ color: '#EF4444' }}>MATCH</span>
                                    </div>
                                    <div style={{ opacity: 0.8, }}>
                                        ↳ Contains malicious URL
                                    </div>
                                    <div style={{ opacity: 0.8, }}>
                                        ↳ 98.4% pattern similarity
                                    </div>
                                </div>
                                <div style={{ marginTop: 12, padding: '8px', background: 'var(--bg-glass)', borderRadius: 8, fontSize: 12, color: 'var(--accent)', border: '1px solid var(--border-glass)' }}>
                                    https://sbi-secure-update-kyc.in/auth
                                </div>
                            </div>

                            {/* Dynamic Scanning Interface */}
                            <div style={{
                                marginTop: 24,
                                background: 'rgba(37, 99, 235, 0.15)',
                                border: '1px solid rgba(37, 99, 235, 0.4)',
                                borderRadius: 16,
                                padding: '20px',
                                position: 'relative',
                                overflow: 'hidden',
                                boxShadow: '0 10px 40px rgba(37, 99, 235, 0.2)'
                            }}>
                                <div className="scan-line-advanced" />
                                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', width: '100%', marginBottom: 16 }}>
                                    <span style={{ fontSize: 14, fontWeight: 700, color: '#60A5FA', display: 'flex', alignItems: 'center', gap: 8 }}>
                                        <svg className="spin-slow" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3"><circle cx="12" cy="12" r="10"></circle><path d="M12 2v4"></path><path d="M12 18v4"></path><path d="M4.93 4.93l2.83 2.83"></path><path d="M16.24 16.24l2.83 2.83"></path><path d="M2 12h4"></path><path d="M18 12h4"></path><path d="M4.93 19.07l2.83-2.83"></path><path d="M16.24 7.76l2.83-2.83"></path></svg>
                                        Analyzing Payload...
                                    </span>
                                    <span style={{ fontSize: 13, color: '#3B82F6', fontWeight: 600 }}>TFLite Env</span>
                                </div>

                                {/* Progress Bar */}
                                <div style={{ height: 6, background: 'rgba(255,255,255,0.05)', borderRadius: 4, overflow: 'hidden', position: 'relative' }}>
                                    <div className="progress-fill-anim" style={{ height: '100%', background: '#3B82F6', borderRadius: 4, width: '0%' }} />
                                </div>
                            </div>

                            {/* Threat Resolution Alert */}
                            <div style={{
                                marginTop: 24,
                                background: 'rgba(239, 68, 68, 0.1)',
                                border: '1px solid rgba(239, 68, 68, 0.3)',
                                borderRadius: 16,
                                padding: '20px',
                                flex: 1,
                                display: 'flex',
                                flexDirection: 'column'
                            }}>
                                <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', marginBottom: 12 }}>
                                    <div style={{ fontSize: 15, fontWeight: 800, color: '#EF4444', display: 'flex', alignItems: 'center', gap: 8 }}>
                                        <span style={{ background: '#EF4444', padding: '2px 6px', borderRadius: 4, color: '#000', fontSize: 12, fontWeight: 900 }}>CRITICAL</span>
                                        PHISHING ATTEMPT
                                    </div>
                                    <div style={{ fontSize: 14, fontWeight: 800, color: '#EF4444' }}>
                                        99.8% Conf.
                                    </div>
                                </div>
                                <div style={{ display: 'flex', flexDirection: 'column', gap: 8, fontSize: 12, color: 'rgba(255,255,255,0.6)' }}>
                                    <div style={{ display: 'flex', gap: 8 }}><span style={{ color: '#EF4444' }}>⛔</span> Discovered 'Urgency' heuristic.</div>
                                    <div style={{ display: 'flex', gap: 8 }}><span style={{ color: '#EF4444' }}>⛔</span> Known malicious domain masking.</div>
                                    <div style={{ display: 'flex', gap: 8 }}><span style={{ color: '#EF4444' }}>⛔</span> Keyword 'KYC restriction' matched.</div>
                                </div>

                                <button style={{
                            fontWeight: 700,
                                    padding: '16px 0',
                                    borderRadius: 12,
                                    border: 'none',
                                    boxShadow: '0 8px 24px rgba(239, 68, 68, 0.3)',
                                    cursor: 'pointer'
                                }}>
                                    Block & Report Number
                                </button>
                            </div>

                        </div>
                        
                        {/* Elegant Phone Reflection */}
                        <div style={{ position: 'absolute', top: 0, left: '-50%', width: '200%', height: '100%', background: 'linear-gradient(135deg, var(--card-glass-strong) 0%, transparent 40%, transparent 100%)', pointerEvents: 'none', zIndex: 30 }} />
                    </div>
                    {/* Floating Ecosystem Badges */}
                    <div className="floating-badge fb-1" style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                        AES-256 On-Device
                    </div>
                    <div className="floating-badge fb-3 delay-1" style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"/><line x1="12" y1="18" x2="12.01" y2="18"/></svg>
                        Rootkit Prevention
                    </div>
                </div>
            </div>

            <style jsx global>{`
                .hero-content-grid {
                    display: grid;
                    grid-template-columns: 1.1fr 0.9fr;
                    gap: 60px;
                    align-items: center;
                    max-width: 1280px;
                    margin: 0 auto;
                    padding: 0 40px;
                }

                .hero-cta-row {
                    display: flex;
                    gap: 16px;
                }

                .hero-trust-bar {
                    display: flex;
                    gap: 32px;
                }

                .phone-mockup-3d:hover {
                    transform: rotateY(0deg) rotateX(0deg) translateZ(80px) scale(1.02) !important;
                    box-shadow: 0 40px 100px -20px var(--accent-glow-strong), inset 0 0 0 2px var(--card-glass-strong) !important;
                }

                .scan-line-advanced {
                    position: absolute;
                    top: -100px; left: 0; right: 0; height: 120px;
                    background: linear-gradient(to bottom, transparent, rgba(59, 130, 246, 0.05), rgba(59, 130, 246, 0.4), rgba(59, 130, 246, 0.8));
                    border-bottom: 2px solid #60A5FA;
                    box-shadow: 0 4px 20px rgba(59, 130, 246, 0.5);
                    animation: scanning-adv 3s infinite cubic-bezier(0.4, 0, 0.2, 1);
                    opacity: 0.8;
                }

                @keyframes scanning-adv {
                    0% { transform: translateY(0px); opacity: 0; }
                    10% { opacity: 1; }
                    90% { opacity: 1; }
                    100% { transform: translateY(300px); opacity: 0; }
                }

                .progress-fill-anim {
                    animation: fillProgress 3s infinite ease-in-out;
                }
                
                @keyframes fillProgress {
                    0% { width: 0%; opacity: 1; }
                    50% { width: 100%; opacity: 1; }
                    80% { width: 100%; opacity: 0; }
                    100% { width: 0%; opacity: 0; }
                }

                .spin-slow {
                    animation: spinAxis 4s linear infinite;
                }

                @keyframes spinAxis {
                    100% { transform: rotate(360deg); }
                }

                .floating-badge {
                    position: absolute;
                    background: var(--bg-glass);
                    backdrop-filter: blur(12px);
                    -webkit-backdrop-filter: blur(12px);
                    border: 1px solid var(--border-card);
                    padding: 12px 20px;
                    border-radius: 100px;
                    font-size: 13px;
                    font-weight: 700;
                    color: var(--text-primary);
                    box-shadow: 0 20px 40px var(--accent-glow);
                    z-index: 40;
                }

                .fb-1 {
                    top: 20%;
                    left: -40px;
                    animation: floatVertical 6s ease-in-out infinite;
                }

                .fb-2 {
                    bottom: 25%;
                    right: -30px;
                    animation: floatVertical 7s ease-in-out infinite alternate-reverse;
                }

                @keyframes floatVertical {
                    0% { transform: translateY(0px) translateZ(60px); }
                    50% { transform: translateY(-20px) translateZ(60px); }
                    100% { transform: translateY(0px) translateZ(60px); }
                }

                .hero-trust-bar {
                    margin-top: 60px;
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    gap: 20px;
                    align-self: flex-start;
                    width: auto;
                }
                .hero-trust-row-1 {
                    display: flex;
                    gap: 36px;
                    align-items: center;
                    justify-content: center;
                    flex-wrap: nowrap;
                    white-space: nowrap;
                }
                .hero-trust-item {
                    display: flex;
                    align-items: center;
                    gap: 12px;
                }
                .hero-trust-item span {
                    font-size: 15px;
                }

                @media (max-width: 1024px) {
                    .hero-content-grid {
                        grid-template-columns: 1fr;
                        text-align: center;
                        gap: 0px;
                        padding-top: 40px;
                    }
                    .hero-text-col {
                        align-items: center !important;
                        text-align: center !important;
                    }
                    .hero-trust-bar {
                        align-self: center !important;
                        align-items: center !important;
                    }
                    .hero-visual-col {
                        display: none !important;
                    }
                    .fb-1, .fb-2 { display: none; }
                }

                @media (max-width: 640px) {
                    .hide-on-mobile {
                        display: none !important;
                    }
                    .hero-cta-row {
                        flex-direction: column;
                        align-items: stretch;
                        width: 100%;
                    }
                    .hero-cta-row .btn-primary,
                    .hero-cta-row .btn-ghost {
                        width: 100%;
                        max-width: 100%;
                    }
                    .hero-trust-bar {
                        margin-top: 40px !important;
                        gap: 16px !important;
                        width: 100% !important;
                    }
                    .hero-trust-row-1 {
                        gap: 16px !important;
                        flex-wrap: nowrap !important;
                        width: 100% !important;
                        justify-content: center !important;
                    }
                    .hero-trust-item {
                        gap: 8px !important;
                    }
                    .hero-trust-item span {
                        font-size: 13px !important;
                        white-space: nowrap;
                    }
                    .hero-trust-item svg {
                        width: 16px !important;
                        height: 16px !important;
                    }
                    .phone-mockup-3d {
                        transform: rotateY(0deg) rotateX(0deg) translateZ(0);
                    }
                    .display-xl {
                        font-size: 2rem !important;
                        min-height: 4.5em !important;
                    }
                }
            `}</style>
        </section>
    );
}
