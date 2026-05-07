'use client';

export default function HowItWorks() {
    const steps = [
        { 
            id: '01',
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M4 11a9 9 0 0 1 9 9"/><path d="M4 4a16 16 0 0 1 16 16"/><circle cx="5" cy="19" r="1"/></svg>, 
            name: 'Intercept & Tokenize', 
            title: 'Native Notification Hook', 
            desc: 'The background isolate intercepts raw incoming payloads from WhatsApp and SMS, instantly parsing features like semantic urgency and brand masquerading.',
            code: 'final tokens = tokenizer.process(payload);'
        },
        { 
            id: '02',
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>, 
            name: 'Inference Engine', 
            title: 'TFLite Heuristic Scoring', 
            desc: 'The optimized edge-ML model evaluates the extracted features, calculating a holistic threat probability score in under 15 milliseconds locally.',
            code: 'double score = await tflite.run(tokens);'
        },
        { 
            id: '03',
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>, 
            name: 'Consensus Check', 
            title: 'Zero-Trust Global Sync', 
            desc: 'If the threat score is elevated, an anonymized cryptographic hash is instantly verified against the FastAPI global community defense network.',
            code: 'bool isMalicious = await API.verifyHash(hash);'
        },
        { 
            id: '04',
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>, 
            name: 'Intervention', 
            title: 'System-Level Blockade', 
            desc: 'Upon confirmation, Quick+ triggers an inescapable system-wide overlay, physically preventing you from interacting with the malicious payload.',
            code: 'OverlayController.showBlockade();'
        },
    ];

    return (
        <section id="how-it-works" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Deep obsidian
            position: 'relative',
            overflow: 'hidden'
        }}>
            
            {/* Background Data Stream Effect */}
            <div style={{
                position: 'absolute', inset: 0, opacity: 0.1, pointerEvents: 'none',
                background: 'linear-gradient(to bottom, rgba(37,99,235,0.1) 1px, transparent 1px)',
                backgroundSize: '100% 4px'
            }} />

            {/* Glowing purple ambient light */}
            <div style={{
                position: 'absolute', top: '20%', left: '50%', transform: 'translate(-50%, -50%)', 
                width: 800, height: 400, background: 'rgba(139, 92, 246, 0.05)', 
                filter: 'blur(200px)', borderRadius: '50%', zIndex: 0, pointerEvents: 'none'
            }} />

            <div className="container" style={{ position: 'relative', zIndex: 1 }}>
                
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 80, display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(139, 92, 246, 0.1)',
                        border: '1px solid rgba(139, 92, 246, 0.3)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        marginBottom: 32,
                        boxShadow: '0 8px 32px rgba(139, 92, 246, 0.15)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#A78BFA', boxShadow: '0 0 12px #A78BFA', animation: 'pulse-purple 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#C4B5FD', textTransform: 'uppercase' }}>
                            Processing Architecture
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        The Life Cycle of a <span className="gradient-text-purple">Blocked Threat.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        Watch exactly how the Quick+ edge-computing pipeline dismantles and neutralizes a phishing payload in less than 50 milliseconds.
                    </p>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 32,
                    position: 'relative'
                }}>
                    {/* Grid Connection Lines (Desktop only via CSS) */}
                    <div className="architecture-lines-purple" />

                    {steps.map((step, i) => (
                        <div key={i} className="pipeline-card" style={{
                            padding: '24px',
                            background: 'rgba(139, 92, 246, 0.04)', 
                            border: '1px solid rgba(139, 92, 246, 0.1)',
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
                                background: 'radial-gradient(circle at top right, rgba(139, 92, 246, 0.1) 0%, transparent 60%)',
                                opacity: 0, transition: 'opacity 0.4s ease'
                            }} />

                            <div style={{ display: 'flex', justifyContent: 'space-between', width: '100%', alignItems: 'center', marginBottom: 24 }}>
                                <div className="pipeline-icon-wrap" style={{
                                    width: 48, height: 48, borderRadius: 12,
                                    background: 'rgba(139, 92, 246, 0.1)',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    color: '#A78BFA',
                                    fontSize: 20,
                                    border: '1px solid rgba(139, 92, 246, 0.2)'
                                }}>
                                    {step.icon}
                                </div>
                                <span style={{
                                    fontSize: 11, fontWeight: 700, letterSpacing: 0.5, textTransform: 'uppercase',
                                    background: 'var(--card-glass-strong)', padding: '6px 12px', borderRadius: 100,
                                    color: 'var(--text-muted)'
                                }}>
                                    PHASE {step.id}
                                </span>
                            </div>

                            <span style={{ display: 'block', fontSize: 11, textTransform: 'uppercase', letterSpacing: 1.5, color: '#C4B5FD', fontWeight: 600, marginBottom: 8 }}>
                                {step.name}
                            </span>

                            <h3 className="pipeline-title" style={{ color: 'var(--text-primary)', marginBottom: 12, fontWeight: 700, fontSize: 18 }}>
                                {step.title}
                            </h3>
                            
                            <p className="pipeline-desc" style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 15, flex: 1 }}>
                                {step.desc}
                            </p>

                            {/* Dart Code Snippet Replica */}
                            <div style={{
                                marginTop: 24,
                                width: '100%',
                                padding: '12px 16px',
                                background: 'var(--bg-obsidian)',
                                borderRadius: 8,
                                border: '1px solid rgba(139, 92, 246, 0.2)',
                                transition: 'all 0.3s ease'
                            }}>
                                <code style={{ fontSize: 12, color: '#C4B5FD', whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis', display: 'block' }}>
                                    {step.code}
                                </code>
                            </div>

                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-purple {
                    0% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(139, 92, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0); }
                }

                .gradient-text-purple {
                    background: linear-gradient(135deg, #C4B5FD, #8B5CF6, #6D28D9);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .pipeline-card:hover {
                    transform: translateY(-8px);
                    border-color: rgba(139, 92, 246, 0.3) !important;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(139, 92, 246, 0.1);
                }

                .pipeline-card:hover .hover-inject {
                    opacity: 1 !important;
                }

                .architecture-lines-purple {
                    position: absolute;
                    top: 50%; left: 0; right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--card-glass-strong) 20%, var(--card-glass-strong) 80%, transparent);
                    z-index: 1;
                    pointer-events: none;
                }

                @media (max-width: 1024px) {
                    .architecture-lines-purple {
                        display: none;
                    }
                }

                @media (max-width: 768px) {
                    .pipeline-card {
                        padding: 20px !important;
                        border-radius: 12px !important;
                    }
                    .pipeline-icon-wrap {
                        width: 44px !important;
                        height: 44px !important;
                        font-size: 18px !important;
                        margin-bottom: 20px !important;
                    }
                    .pipeline-title {
                        font-size: 16px !important;
                        margin-bottom: 8px !important;
                    }
                    .pipeline-desc {
                        font-size: 14px !important;
                    }
                }
            `}</style>
        </section>
    );
}
