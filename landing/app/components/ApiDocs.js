'use client';

const apiEndpoints = [
    {
        method: 'GET',
        route: '/v1/analyze/uri',
        desc: 'Real-time heuristic evaluation of URLs via zero-latency regex triage and global threat signature matching.',
        latency: '12ms',
        auth: 'Bearer',
        color: '#10B981', // Emerald
        rgb: '16, 185, 129',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/><line x1="11" y1="8" x2="11" y2="14"/><line x1="8" y1="11" x2="14" y2="11"/></svg>
    },
    {
        method: 'POST',
        route: '/v1/radar/sync',
        desc: 'Broadcasts confirmed malicious signals to the active P2P radar network for immediate global blacklisting.',
        latency: '45ms',
        auth: 'RS256',
        color: '#F43F5E', // Rose
        rgb: '244, 63, 94',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><line x1="9" y1="3" x2="9" y2="21"/><line x1="15" y1="3" x2="15" y2="21"/><line x1="3" y1="9" x2="21" y2="9"/><line x1="3" y1="15" x2="21" y2="15"/></svg>
    },
    {
        method: 'WSS',
        route: '/stream/firehose',
        desc: 'Persistent WebSockets stream providing live geospatial telemetry of global scam attempts and blocklines.',
        latency: 'TCP',
        auth: 'TLS 1.3',
        color: '#8B5CF6', // Violet
        rgb: '139, 92, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
    },
    {
        method: 'GET',
        route: '/v1/models/weights',
        desc: 'Distributes optimized, heavily quantized differential ML model weights securely to Edge devices.',
        latency: 'CDN',
        auth: 'Argon2',
        color: '#F59E0B', // Amber
        rgb: '245, 158, 11',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="12 2 2 7 22 7 12 2"/><polyline points="2 17 22 17"/><polyline points="2 22 22 22"/><line x1="6" y1="17" x2="6" y2="7"/><line x1="10" y1="17" x2="10" y2="7"/><line x1="14" y1="17" x2="14" y2="7"/><line x1="18" y1="17" x2="18" y2="7"/></svg>
    },
    {
        method: 'POST',
        route: '/v1/auth/exchange',
        desc: 'Zero-knowledge token exchange pipeline. Hands off anonymous session keys without compromising identity.',
        latency: '30ms',
        auth: 'None',
        color: '#06B6D4', // Cyan
        rgb: '6, 182, 212',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
    },
    {
        method: 'PUT',
        route: '/v1/telemetry/edge',
        desc: 'Ingests heavily batched and encrypted system diagnostics, memory usage, and background hook metrics.',
        latency: '80ms',
        auth: 'Bearer',
        color: '#3B82F6', // Blue
        rgb: '59, 130, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 20a8 8 0 1 0 0-16 8 8 0 0 0 0 16Z"/><path d="M12 14a2 2 0 1 0 0-4 2 2 0 0 0 0 4Z"/><path d="M12 2v2"/><path d="M12 20v2"/><path d="m4.93 4.93 1.41 1.41"/><path d="m17.66 17.66 1.41 1.41"/><path d="M2 12h2"/><path d="M20 12h2"/><path d="m6.34 17.66-1.41 1.41"/><path d="m19.07 4.93-1.41 1.41"/></svg>
    }
];

export default function ApiDocs() {
    return (
        <section id="api" className="section" style={{ 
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#A855F7', boxShadow: '0 0 12px #A855F7', animation: 'pulse-api 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Developer Access
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Powerful <span className="gradient-text-api">REST & WSS APIs.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        Direct edge-network access to our distributed FastAPI threat engine. Seamless cryptographic payload validation in milliseconds.
                    </p>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 24,
                    position: 'relative',
                    maxWidth: 1100,
                    margin: '0 auto'
                }}>
                    <div className="architecture-lines-api" />

                    {apiEndpoints.map((ep, i) => (
                        <div key={i} className="api-card" style={{
                            padding: '24px',
                            background: `rgba(${ep.rgb}, 0.03)`, 
                            border: `1px solid rgba(${ep.rgb}, 0.1)`,
                            borderRadius: 16,
                            position: 'relative',
                            overflow: 'hidden',
                            display: 'flex',
                            flexDirection: 'column',
                            alignItems: 'flex-start',
                            transition: 'all 0.4s cubic-bezier(0.16, 1, 0.3, 1)',
                            zIndex: 2,
                            '--api-color': ep.color,
                            '--api-rgb': ep.rgb
                        }}>
                            <div className="hover-inject-api" />

                            {/* Top Tier: Icon & Method Tag */}
                            <div style={{ display: 'flex', justifyContent: 'space-between', width: '100%', alignItems: 'center', marginBottom: 20 }}>
                                <div style={{
                                    width: 44, height: 44, borderRadius: 10,
                                    background: `rgba(${ep.rgb}, 0.1)`,
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    color: ep.color,
                                    border: `1px solid rgba(${ep.rgb}, 0.2)`
                                }}>
                                    {ep.icon}
                                </div>
                                <span style={{
                                    fontSize: 11, fontWeight: 800, letterSpacing: 1, textTransform: 'uppercase',
                                    background: `rgba(${ep.rgb}, 0.15)`, padding: '6px 14px', borderRadius: 100,
                                    color: ep.color, border: `1px solid rgba(${ep.rgb}, 0.3)`,
                                    fontFamily: '"JetBrains Mono", monospace'
                                }}>
                                    {ep.method}
                                </span>
                            </div>

                            {/* Route Name */}
                            <h3 className="mono" style={{ color: 'var(--text-primary)', marginBottom: 12, fontWeight: 700, fontSize: 16, letterSpacing: -0.5 }}>
                                {ep.route}
                            </h3>
                            
                            {/* Description */}
                            <p style={{ color: 'var(--text-secondary)', lineHeight: 1.5, fontSize: 14, marginBottom: 24, flex: 1 }}>
                                {ep.desc}
                            </p>

                            {/* Footer: Tech Specs */}
                            <div style={{ 
                                display: 'flex', gap: 12, width: '100%', 
                                borderTop: `1px solid rgba(${ep.rgb}, 0.15)`, 
                                paddingTop: 16, marginTop: 'auto' 
                            }}>
                                <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
                                    <span style={{ fontSize: 10, textTransform: 'uppercase', color: 'var(--text-muted)', fontWeight: 700 }}>Latency</span>
                                    <span className="mono" style={{ fontSize: 12, color: ep.color, fontWeight: 600 }}>{ep.latency}</span>
                                </div>
                                <div style={{ width: 1, background: `rgba(${ep.rgb}, 0.15)` }} />
                                <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
                                    <span style={{ fontSize: 10, textTransform: 'uppercase', color: 'var(--text-muted)', fontWeight: 700 }}>Auth</span>
                                    <span className="mono" style={{ fontSize: 12, color: 'var(--text-primary)', fontWeight: 600 }}>{ep.auth}</span>
                                </div>
                            </div>
                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-api {
                    0% { box-shadow: 0 0 0 0 rgba(168, 85, 247, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(168, 85, 247, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(168, 85, 247, 0); }
                }

                .gradient-text-api {
                    background: linear-gradient(135deg, #E9D5FF, #A855F7, #6B21A8);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .hover-inject-api {
                    position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: radial-gradient(circle at top right, rgba(var(--api-rgb), 0.12) 0%, transparent 60%);
                    opacity: 0; transition: opacity 0.4s ease;
                }

                .api-card:hover {
                    transform: translateY(-8px);
                    border-color: rgba(var(--api-rgb), 0.4) !important;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.4), 0 0 0 1px rgba(var(--api-rgb), 0.15);
                }

                .api-card:hover .hover-inject-api {
                    opacity: 1;
                }

                .architecture-lines-api {
                    position: absolute;
                    top: 50%; left: 0; right: 0;
                    height: 1px;
                    background: linear-gradient(90deg, transparent, var(--card-glass-strong) 20%, var(--card-glass-strong) 80%, transparent);
                    z-index: 1;
                    pointer-events: none;
                }

                @media (max-width: 1024px) {
                    .architecture-lines-api {
                        display: none;
                    }
                }
            `}</style>
        </section>
    );
}
