'use client';
import { useEffect, useRef, useState } from 'react';

export default function LiveDemo() {
    const [stage, setStage] = useState(0);
    const ref = useRef(null);
    const started = useRef(false);

    useEffect(() => {
        const el = ref.current;
        if (!el) return;
        const observer = new IntersectionObserver(([entry]) => {
            if (entry.isIntersecting && !started.current) {
                started.current = true;
                // Complex timed animation stages mimicking the mobile app
                const timings = [
                    0,      // 0: Standby 
                    800,    // 1: Intercept Payload 
                    2000,   // 2: Scan Analysis 1 (Progress)
                    3500,   // 3: Verdict Generated
                    4500,   // 4: Indicators Revealed
                    5500    // 5: Call to action buttons
                ];
                timings.forEach((t, i) => setTimeout(() => setStage(i), t));
            }
        }, { threshold: 0.3 });
        observer.observe(el);
        return () => observer.disconnect();
    }, []);

    const indicators = [
        {
            type: "ALGORITHMIC PATTERN MATCH (SYSTEM)",
            badge: "92%",
            risk: "CRITICAL",
            color: "#EF4444", // red
            desc: "Payload structure closely matches historic data signatures of known phishing infrastructure endpoints."
        },
        {
            type: "OBFUSCATED SERVER ROUTING",
            badge: "78%",
            risk: "HIGH",
            color: "#F59E0B", // amber
            desc: "URL uses an untrusted raw IP address instead of a verified top-level domain to evade blocklists."
        }
    ];

    return (
        <section id="demo" className="section" style={{ background: 'var(--bg-primary)' }}>
            <div className="container">
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 64 }}>
                    <span className="eyebrow-badge" style={{ display: 'inline-flex' }}>⚡👁️ See It In Action</span>
                    <h2 className="display-lg" style={{ marginTop: 20 }}>
                        Terminal-Grade <span className="gradient-text">Threat Diagnostics.</span>
                    </h2>
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '16px auto 0' }}>
                        Experience an exact replica of the Quick+ native mobile analysis engine.
                        Intercepting, dissecting, and neutralizing payloads in under 15 milliseconds.
                    </p>
                </div>

                <div className="reveal demo-layout" ref={ref}>
                    
                    {/* Left: Phone Mockup Replicating ScanResultScreen.dart */}
                    <div style={{ display: 'flex', justifyContent: 'center' }}>
                        <div className="demo-phone" style={{
                            boxShadow: stage >= 3
                                ? '0 0 80px rgba(239, 68, 68, 0.15), var(--shadow-lg)'
                                : '0 0 60px var(--accent-glow), var(--shadow-lg)',
                            transition: 'box-shadow 0.8s ease',
                        }}>
                            {/* StatusBar */}
                            <div style={{
                                fontSize: 10, fontWeight: 600, color: 'var(--text-muted)',
                                display: 'flex', justifyContent: 'space-between', padding: '6px 12px',
                                letterSpacing: 1, }}>
                                <span>11:42</span>
                                <div><span style={{marginRight: 4}}>📶</span><span>🔋</span></div>
                            </div>

                            {/* AppBar: THREAT INTELLIGENCE */}
                            <div style={{ padding: '12px 16px', borderBottom: '1px solid var(--border-glass)' }}>
                                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                                    <span style={{ color: 'var(--text-primary)' }}>{'<'}</span>
                                    <span style={{
                                        fontSize: 12, fontWeight: 900, 
                                        letterSpacing: 2, color: 'var(--text-primary)'
                                    }}>
                                        THREAT INTELLIGENCE
                                    </span>
                                    <span style={{ color: 'var(--text-primary)' }}>⎘</span>
                                </div>
                            </div>

                            <div className="phone-scroll">
                                {/* SECURITY ALERT HEADER */}
                                <div style={{ 
                                    display: 'flex', alignItems: 'center', gap: 8, 
                                    opacity: stage >= 1 ? 1 : 0.3, transition: 'all 0.5s',
                                    padding: '0 4px'
                                }}>
                                    <div style={{ width: 14, height: 14, borderRadius: '50%', background: stage >= 3 ? '#EF4444' : 'var(--border-subtle)' }} />
                                    <span style={{ 
                                        fontSize: 10, fontWeight: 900, letterSpacing: 2,
                                        color: stage >= 3 ? '#EF4444' : 'var(--text-muted)'
                                    }}>
                                        {stage >= 3 ? 'SECURITY ALERT' : 'AWAITING PAYLOAD'}
                                    </span>
                                </div>

                                {/* Hero Verdict Panel */}
                                <div style={{
                                    marginTop: 12, padding: '24px 20px', borderRadius: 16,
                                    border: `2px solid ${stage >= 3 ? 'rgba(239, 68, 68, 0.4)' : 'var(--border-glass)'}`,
                                    background: 'var(--bg-glass)',
                                    boxShadow: stage >= 3 ? '0 8px 20px rgba(239, 68, 68, 0.1)' : 'none',
                                    transition: 'all 0.8s cubic-bezier(0.16, 1, 0.3, 1)',
                                    textAlign: 'center'
                                }}>
                                    <div style={{ fontSize: 40, marginBottom: 12, filter: stage >= 3 ? 'drop-shadow(0 0 10px rgba(239, 68, 68, 0.5))' : 'none' }}>
                                        {stage >= 3 ? '🚨' : '🛡️'}
                                    </div>
                                    <div style={{ 
                                        fontSize: 14, fontWeight: 900, letterSpacing: 1.5, color: stage >= 3 ? '#EF4444' : 'var(--text-primary)',
                                        }}>
                                        {stage < 1 ? 'STANDBY MODE' : stage < 3 ? 'ANALYZING THREAT' : 'MALICIOUS DETECTED'}
                                    </div>
                                    <div style={{ fontSize: 11, fontWeight: 700, color: 'var(--text-secondary)', marginTop: 6 }}>
                                        {stage >= 3 ? '92% Critical Confidence Score' : '0% Confidence Score'}
                                    </div>

                                    {/* Progress Bar */}
                                    <div style={{ marginTop: 20, height: 8, background: stage >= 3 ? 'rgba(239,68,68,0.1)' : 'var(--border-subtle)', borderRadius: 4, overflow: 'hidden' }}>
                                        <div style={{
                                            height: '100%', 
                                            width: stage >= 3 ? '92%' : (stage == 2 ? '60%' : (stage == 1 ? '5%' : '0%')),
                                            background: stage >= 3 ? '#EF4444' : 'var(--accent-secondary)',
                                            transition: stage == 2 ? 'width 1.5s ease' : 'width 0.5s ease'
                                        }} />
                                    </div>

                                    <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 16, fontSize: 9, color: 'var(--text-muted)', fontWeight: 700 }}>
                                        <span>Tier: {stage >= 1 ? 'Deep' : 'Standby'}</span>
                                        <span>UUID: {stage >= 1 ? 'c28a491b' : '--------'}</span>
                                    </div>
                                </div>

                                {/* Examined Payload */}
                                <div style={{ marginTop: 24, opacity: stage >= 1 ? 1 : 0, transform: stage >= 1 ? 'translateY(0)' : 'translateY(10px)', transition: 'all 0.6s' }}>
                                    <div style={{ 
                                        fontSize: 10, fontWeight: 900, color: 'var(--text-secondary)', letterSpacing: 1, 
                                        marginBottom: 8, display: 'flex', justifyContent: 'space-between'
                                    }}>
                                        <span>EXAMINED PAYLOAD</span>
                                        <span>⎘</span>
                                    </div>
                                    <div style={{ 
                                        padding: 12, borderRadius: 10, background: 'var(--bg-elevated)', border: '1px solid var(--border-glass)',
                                        fontSize: 10, color: 'var(--text-primary)',
                                        position: 'relative', overflow: 'hidden'
                                    }}>
                                        {stage == 1 && <div className="scan-sweep" />}
                                        "URGENT: Your SBI Bank account #XXXX9821 has been flagged for immediate KYC restriction. Validate within 2 hrs to avoid suspension: https://sbi-secure-update-kyc.in/auth"
                                    </div>
                                    
                                    {/* Warning Box */}
                                    <div style={{
                                        marginTop: 12, padding: 10, borderRadius: 8,
                                        background: 'rgba(239, 68, 68, 0.1)', border: '1px solid rgba(239, 68, 68, 0.3)',
                                        display: 'flex', gap: 10, alignItems: 'flex-start',
                                        opacity: stage >= 3 ? 1 : 0, transition: 'all 0.5s',
                                        height: stage >= 3 ? 'auto' : 0, overflow: 'hidden', padding: stage >= 3 ? 10 : 0, border: stage >= 3 ? '1px solid rgba(239, 68, 68, 0.3)' : 'none'
                                    }}>
                                        <span style={{ fontSize: 14 }}>⚠️</span>
                                        <span style={{ fontSize: 9, fontWeight: 700, color: '#EF4444', lineHeight: 1.4 }}>
                                            Warning: Interacting with this payload may severely compromise your device and personal data.
                                        </span>
                                    </div>
                                </div>

                                {/* Indicators */}
                                <div style={{ 
                                    marginTop: 24,
                                    opacity: stage >= 4 ? 1 : 0, transition: 'all 0.6s' 
                                }}>
                                    <div style={{ fontSize: 10, fontWeight: 900, color: 'var(--text-secondary)', letterSpacing: 1, marginBottom: 12 }}>
                                        VULNERABILITY INDICATORS (2 DETECTED)
                                    </div>

                                    {indicators.map((ind, idx) => (
                                        <div key={idx} style={{
                                            marginBottom: 12, borderRadius: 12, background: 'var(--bg-elevated)', border: `1px solid ${ind.color}40`,
                                            opacity: stage >= 4 ? 1 : 0, transform: stage >= 4 ? 'translateY(0)' : 'translateY(20px)',
                                            transition: `all 0.5s ease ${idx * 200}ms`
                                        }}>
                                            {/* Header */}
                                            <div style={{ 
                                                padding: '10px 12px', background: `${ind.color}15`, 
                                                borderBottom: `1px solid ${ind.color}30`, display: 'flex', alignItems: 'center', gap: 8,
                                                borderTopLeftRadius: 12, borderTopRightRadius: 12
                                            }}>
                                                <div style={{ width: 12, height: 12, background: ind.color, borderRadius: '50%' }} />
                                                <div style={{ flex: 1, fontSize: 9, fontWeight: 800, color: ind.color, letterSpacing: 0.5 }}>
                                                    {ind.type}
                                                </div>
                                                <div style={{ fontSize: 9, fontWeight: 900, color: ind.color, background: 'var(--bg-primary)', padding: '2px 6px', borderRadius: 4 }}>
                                                    {ind.badge}
                                                </div>
                                            </div>
                                            {/* Body */}
                                            <div style={{ padding: 12 }}>
                                                <div style={{ fontSize: 9, fontWeight: 700, color: ind.color, marginBottom: 6 }}>
                                                    Risk Level: {ind.risk}
                                                </div>
                                                <div style={{ fontSize: 9, color: 'var(--text-secondary)', lineHeight: 1.4, fontWeight: 500 }}>
                                                    Awareness: {ind.desc}
                                                </div>
                                            </div>
                                        </div>
                                    ))}
                                </div>

                                {/* Actions */}
                                <div style={{ 
                                    marginTop: 32, display: 'flex', flexDirection: 'column', gap: 12,
                                    opacity: stage >= 5 ? 1 : 0, transform: stage >= 5 ? 'translateY(0)' : 'translateY(10px)', transition: 'all 0.5s ease 200ms'
                                }}>
                                    <button style={{
                                        width: '100%', padding: '16px', borderRadius: 12,
                                        background: 'var(--bg-elevated)', border: '1px solid var(--border-glass)',
                                        color: 'var(--text-primary)', fontWeight: 700, fontSize: 11,
                                        display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 8
                                    }}>
                                        <span style={{ fontSize: 16 }}>📡</span> Report To Community Radar
                                    </button>
                                    <button style={{
                                        width: '100%', padding: '16px', borderRadius: 12,
                                        background: 'transparent', border: '1px solid var(--border-card)',
                                        color: 'var(--text-secondary)', fontWeight: 700, fontSize: 11,
                                        display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 8
                                    }}>
                                        <span style={{ fontSize: 16 }}>🎯</span> Return To Scan Engine
                                    </button>
                                </div>
                                <div style={{ height: 40 }} />
                            </div>
                        </div>
                    </div>

                    {/* Right: Technical Explanation syncing with the animation */}
                    <div className="demo-explanation" style={{ display: 'flex', flexDirection: 'column', justifyContent: 'center' }}>
                        
                        <div className={`demo-expl-block ${stage === 0 ? 'active' : ''}`}>
                            <div className="expl-icon">🛡️</div>
                            <div>
                                <h4 className="heading-md">Background Vigilance</h4>
                                <p className="body-md text-muted">Quick+ runs a zero-impact background node listening for incoming vectors across WhatsApp, SMS, and Email.</p>
                            </div>
                        </div>

                        <div className={`demo-expl-block ${stage >= 1 && stage < 3 ? 'active' : ''}`}>
                            <div className="expl-icon">⚡</div>
                            <div>
                                <h4 className="heading-md">15ms Hardware Intercept</h4>
                                <p className="body-md text-muted">A payload arrives. The customized TFLite engine triggers immediately, mapping token semantics entirely on-device without network latency.</p>
                            </div>
                        </div>

                        <div className={`demo-expl-block ${stage >= 3 ? 'active' : (stage >= 1 ? 'upcoming' : 'hidden')}`}>
                            <div className="expl-icon" style={{ borderColor: 'rgba(239, 68, 68, 0.3)', background: 'rgba(239, 68, 68, 0.1)', color: '#EF4444' }}>🚨</div>
                            <div>
                                <h4 className="heading-md" style={{ color: stage >= 3 ? '#EF4444' : 'inherit' }}>Threat Neutralized</h4>
                                <p className="body-md text-muted">The app universally flags the UI with a comprehensive cryptographic diagnostic report locking out accidental clicks.</p>
                            </div>
                        </div>

                        <div style={{ 
                            marginTop: 40, padding: 24, borderRadius: 16, border: '1px solid var(--border-card)', background: 'var(--bg-obsidian-card)',
                            opacity: stage >= 5 ? 1 : 0, transform: stage >= 5 ? 'translateY(0)' : 'translateY(20px)', transition: 'all 0.6s ease'
                        }}>
                            <div style={{ fontSize: 12, color: 'var(--text-muted)', marginBottom: 12 }}>{'>'} UI_REPLICA_VERIFIED</div>
                            <p className="body-sm" style={{ color: 'var(--text-secondary)', marginBottom: 20 }}>
                                The interface above is a pixel-perfect React replica of the native Flutter application's <code style={{ color: 'var(--accent-secondary)' }}>ScanResultScreen.dart</code>, explicitly showcasing the real production UX.
                            </p>
                            <button className="button button-outline" style={{ padding: '8px 16px', fontSize: 12, width: '100%' }} onClick={() => setStage(0)}>
                                🔄 Replay Sequence
                            </button>
                        </div>
                    </div>

                </div>
            </div>

            <style jsx global>{`
        .demo-layout {
          display: grid;
          grid-template-columns: 1fr 1fr;
          gap: 64px;
          max-width: 1080px;
          margin: 0 auto;
        }

        .demo-phone {
          width: 300px;
          height: 600px;
          border-radius: 40px;
          border: 8px solid #1A1A1C;
          background: var(--bg-primary);
          overflow: hidden;
          position: relative;
          display: flex;
          flex-direction: column;
        }

        .phone-scroll {
          flex: 1;
          padding: 16px;
          overflow-y: auto;
          scrollbar-width: none;
        }
        .phone-scroll::-webkit-scrollbar {
          display: none;
        }

        .scan-sweep {
          position: absolute;
          top: 0; left: 0; width: 100%; height: 2px;
          background: var(--accent-secondary);
          box-shadow: 0 0 10px var(--accent-secondary), 0 0 20px var(--accent-secondary);
          animation: sweep 1.2s infinite ease-in-out alternate;
        }
        @keyframes sweep {
          0% { top: 0; opacity: 0; }
          10% { opacity: 1; }
          90% { opacity: 1; }
          100% { top: 100%; opacity: 0; }
        }

        .demo-expl-block {
          display: flex;
          gap: 20px;
          padding: 24px;
          border-left: 2px solid var(--border-glass);
          opacity: 0.3;
          transition: all 0.5s ease;
          position: relative;
        }
        .demo-expl-block.active {
          opacity: 1;
          border-left-color: var(--accent-secondary);
          background: linear-gradient(90deg, var(--card-glass-strong), transparent);
        }
        .demo-expl-block.active .expl-icon {
          background: var(--accent-secondary);
          border-color: var(--accent-tertiary);
          color: #fff;
          transform: scale(1.1);
        }
        
        .demo-expl-block.upcoming {
          opacity: 0.6;
        }
        .demo-expl-block.hidden {
          opacity: 0.2;
        }

        .expl-icon {
          width: 48px;
          height: 48px;
          flex-shrink: 0;
          border-radius: 12px;
          background: var(--bg-elevated);
          border: 1px solid var(--border-card);
          display: flex;
          align-items: center;
          justify-content: center;
          font-size: 20px;
          transition: all 0.4s ease;
        }

        @media (max-width: 900px) {
          .demo-layout {
            grid-template-columns: 1fr !important;
            gap: 48px !important;
          }
          .demo-layout > div:first-child {
            order: 2;
          }
          .demo-layout > div:last-child {
            order: 1;
          }
        }
      `}</style>
        </section>
    );
}
