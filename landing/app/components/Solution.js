'use client';

export default function Solution() {
    const features = [
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M9.5 2A2.5 2.5 0 0 1 12 4.5v15a2.5 2.5 0 0 1-4.96.44 2.5 2.5 0 0 1-2.96-3.08 3 3 0 0 1-.34-5.58 2.5 2.5 0 0 1 1.32-4.24 2.5 2.5 0 0 1 1.98-3A2.5 2.5 0 0 1 9.5 2Z"/><path d="M14.5 2A2.5 2.5 0 0 0 12 4.5v15a2.5 2.5 0 0 0 4.96.44 2.5 2.5 0 0 0 2.96-3.08 3 3 0 0 0 .34-5.58 2.5 2.5 0 0 0-1.32-4.24 2.5 2.5 0 0 0-1.98-3A2.5 2.5 0 0 0 14.5 2Z"/></svg>,
            title: 'On-Device TFLite Engine',
            desc: 'Powerful Machine Learning Models execute 100% locally on your device. Zero cloud processing ensures absolute privacy for your personal messages.',
            tag: 'Zero-Knowledge Privacy'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>,
            title: 'Native Notification Hook',
            desc: 'Interacts directly with the Android OS NotificationListenerService to scan incoming WhatsApp, SMS, and Email payloads in under 15ms.',
            tag: 'Hardware Accelerated'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="16" y="16" width="6" height="6" rx="1"/><rect x="2" y="16" width="6" height="6" rx="1"/><rect x="9" y="2" width="6" height="6" rx="1"/><path d="M5 16v-3a1 1 0 0 1 1-1h12a1 1 0 0 1 1 1v3"/><path d="M12 12V8"/></svg>,
            title: 'Advanced NLP Heuristics',
            desc: 'Analyzes semantic context to detect implicit urgency, brand masquerading (like SBI or FedEx), and obfuscated zero-day URLs.',
            tag: 'Contextual AI'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/><path d="M2 12h20"/></svg>,
            title: 'Global Threat Sync',
            desc: 'Powered by a high-performance FastAPI backend. A scam reported by one user instantly updates the heuristic signatures for the entire network.',
            tag: 'Community Shield'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"/><path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"/></svg>,
            title: 'Deep Link Resolution',
            desc: 'Safely unfurls shortened URLs (like bit.ly or bit.do) in an isolated sandbox to evaluate the final destination payload before you click.',
            tag: 'Safe Sandbox'
        },
        {
            icon: <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="2" y="7" width="16" height="10" rx="2" ry="2"/><line x1="22" y1="11" x2="22" y2="13"/></svg>,
            title: 'Background Sentinel Isolate',
            desc: 'Engineered as an ultra-efficient Flutter Isolate. Monitors device notification channels continuously with virtually zero battery consumption.',
            tag: 'Low Power Footprint'
        },
    ];

    return (
        <section id="solution" className="section" style={{ 
            background: 'var(--bg-obsidian)', // Obsidian core to match Threat Report
            position: 'relative',
            overflow: 'hidden'
        }}>
            {/* Dark grid background */}
            <div style={{
                position: 'absolute', inset: 0, opacity: 0.15, pointerEvents: 'none',
                backgroundSize: '40px 40px',
                backgroundImage: 'linear-gradient(to right, var(--border-glass) 1px, transparent 1px), linear-gradient(to bottom, var(--border-glass) 1px, transparent 1px)'
            }} />

            {/* Glowing solution ambient light */}
            <div style={{
                position: 'absolute', top: '20%', left: '50%', transform: 'translate(-50%, -50%)', 
                width: 800, height: 400, background: 'rgba(59, 130, 246, 0.05)', 
                filter: 'blur(200px)', borderRadius: '50%', zIndex: 0, pointerEvents: 'none'
            }} />

            <div className="container" style={{ position: 'relative', zIndex: 1 }}>
                
                {/* Advanced Pill Header */}
                <div className="reveal" style={{ textAlign: 'center', marginBottom: 80, display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px',
                        background: 'rgba(37, 99, 235, 0.1)',
                        border: '1px solid rgba(37, 99, 235, 0.3)',
                        borderRadius: 100,
                        display: 'inline-flex',
                        alignItems: 'center',
                        gap: 12,
                        marginBottom: 32,
                        boxShadow: '0 8px 32px rgba(37, 99, 235, 0.15)'
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#3B82F6', boxShadow: '0 0 12px #3B82F6', animation: 'pulse-primary 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#60A5FA', textTransform: 'uppercase' }}>
                            Enterprise Grade Defense
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Meet <span className="gradient-text-primary">Quick+ PhishGuard.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        A fundamentally new approach to anti-phishing. Engineered natively for Android iOS architecture to silently intercept threats before they reach your consciousness.
                    </p>
                </div>

                {/* Architecture Features Grid */}
                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 32,
                    position: 'relative'
                }}>
                    {/* Grid Connection Lines (Desktop only via CSS) */}
                    <div className="architecture-lines" />

                    {features.map((f, i) => (
                        <div key={i} className="solution-card" style={{
                            padding: '24px',
                            background: 'rgba(59, 130, 246, 0.04)', 
                            border: '1px solid rgba(59, 130, 246, 0.1)',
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
                                background: 'radial-gradient(circle at top right, rgba(37, 99, 235, 0.1) 0%, transparent 60%)',
                                opacity: 0, transition: 'opacity 0.4s ease'
                            }} />

                            <div style={{ display: 'flex', justifyContent: 'space-between', width: '100%', alignItems: 'center', marginBottom: 24 }}>
                                <div className="solution-icon-wrap" style={{
                                    width: 48, height: 48, borderRadius: 12,
                                    background: 'rgba(37, 99, 235, 0.1)',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    fontSize: 20,
                                    border: '1px solid rgba(37, 99, 235, 0.2)'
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

                            <h3 className="solution-title" style={{ color: 'var(--text-primary)', marginBottom: 12, fontWeight: 700, fontSize: 18 }}>
                                {f.title}
                            </h3>
                            <p className="solution-desc" style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 15 }}>
                                {f.desc}
                            </p>
                        </div>
                    ))}
                </div>

                {/* API / Engine Demonstration Banner */}
                <div className="reveal" style={{
                    marginTop: 64,
                    background: 'var(--bg-obsidian-card)', /* Used to be linear gradient, simplify to theme background */
                    border: '1px solid rgba(59, 130, 246, 0.2)',
                    borderRadius: 24,
                    padding: '40px 48px',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'space-between',
                    flexWrap: 'wrap',
                    gap: 32,
                    boxShadow: '0 20px 40px rgba(0,0,0,0.4)'
                }}>
                    <div style={{ flex: '1 1 400px' }}>
                        <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 16 }}>
                            <div style={{ display: 'flex', gap: 4 }}>
                                <div style={{ width: 12, height: 12, borderRadius: '50%', background: '#EF4444' }} />
                                <div style={{ width: 12, height: 12, borderRadius: '50%', background: '#F59E0B' }} />
                                <div style={{ width: 12, height: 12, borderRadius: '50%', background: '#10B981' }} />
                            </div>
                            <span style={{ fontSize: 13, color: 'var(--text-muted)' }}>analyzer_engine.dart</span>
                        </div>
                        <h4 className="heading-md" style={{ color: 'var(--text-primary)', marginBottom: 12 }}>Transparent Architecture</h4>
                        <p className="body-md" style={{ color: 'var(--text-secondary)' }}>
                            Quick+ is built completely open. Audit our payload parsers, URL extraction pipelines, and security heuristics directly on GitHub.
                        </p>
                    </div>
                    
                    <div style={{ display: 'flex', gap: 16, alignItems: 'center' }}>
                        <a href="https://github.com/QuickPlus26/QuickPlus" target="_blank" rel="noopener noreferrer" className="btn-ghost" style={{ padding: '16px 32px', borderRadius: 16, display: 'flex', alignItems: 'center', gap: 12, fontSize: 15 }}>
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="currentColor">
                                <path d="M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.285 0 .315.225.69.825.57A12.02 12.02 0 0024 12c0-6.63-5.37-12-12-12z" />
                            </svg>
                            View Source Code
                        </a>
                    </div>
                </div>
            </div>

            <style jsx global>{`
                .gradient-text-primary {
                    background: linear-gradient(135deg, #60A5FA, #3B82F6, #1E3A8A);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                @keyframes pulse-primary {
                    0% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(59, 130, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0); }
                }

                .solution-card:hover {
                    transform: translateY(-8px);
                    border-color: rgba(59, 130, 246, 0.3) !important;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(59, 130, 246, 0.1);
                }

                .solution-card:hover .hover-inject {
                    opacity: 1 !important;
                }

                .architecture-lines {
                    position: absolute;
                    top: 50%; left: 0; right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--card-glass-strong) 20%, var(--card-glass-strong) 80%, transparent);
                    z-index: 1;
                    pointer-events: none;
                }

                @media (max-width: 1024px) {
                    .architecture-lines {
                        display: none;
                    }
                }

                @media (max-width: 768px) {
                    .solution-card {
                        padding: 20px !important;
                        border-radius: 12px !important;
                    }
                    .solution-icon-wrap {
                        width: 44px !important;
                        height: 44px !important;
                        font-size: 18px !important;
                        margin-bottom: 20px !important;
                    }
                    .solution-title {
                        font-size: 16px !important;
                        margin-bottom: 8px !important;
                    }
                    .solution-desc {
                        font-size: 14px !important;
                    }
                }
            `}</style>
        </section>
    );
}
