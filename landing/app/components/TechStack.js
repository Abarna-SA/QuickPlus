'use client';

const architecture = [
    {
        id: "L1",
        name: "EDGE NODE (CLIENT)",
        desc: "Zero-latency on-device processing and OS-level integrations capturing streams in real-time.",
        nodes: [
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"/><line x1="12" y1="18" x2="12.01" y2="18"/></svg>, 
                title: "App Engine", tech: "Flutter 3.x / Riverpod", color: "#06B6D4", rgb: "6, 182, 212", status: "ACTIVE" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 2v4m0 12v4M4.93 4.93l2.83 2.83m8.48 8.48l2.83 2.83M2 12h4m12 0h4M4.93 19.07l2.83-2.83m8.48-8.48l2.83-2.83"/><circle cx="12" cy="12" r="4"/></svg>, 
                title: "Neural Core", tech: "TensorFlow Lite", color: "#F97316", rgb: "249, 115, 22", status: "< 15ms" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 20a8 8 0 1 0 0-16 8 8 0 0 0 0 16Z"/><path d="M12 14a2 2 0 1 0 0-4 2 2 0 0 0 0 4Z"/><path d="M12 2v2"/><path d="M12 20v2"/><path d="m4.93 4.93 1.41 1.41"/><path d="m17.66 17.66 1.41 1.41"/><path d="M2 12h2"/><path d="M20 12h2"/><path d="m6.34 17.66-1.41 1.41"/><path d="m19.07 4.93-1.41 1.41"/></svg>, 
                title: "System Hooks", tech: "Kotlin OS Intercept", color: "#A855F7", rgb: "168, 85, 247", status: "BACKGROUND" 
            }
        ]
    },
    {
        id: "L2",
        name: "GATEWAY (API ROUTING)",
        desc: "High-throughput asynchronous request handling and cryptographic payload validation.",
        nodes: [
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polyline points="16 18 22 12 16 6"/><polyline points="8 6 2 12 8 18"/></svg>, 
                title: "API Gateway", tech: "FastAPI / Python 3.11", color: "#10B981", rgb: "16, 185, 129", status: "SYNCED" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>, 
                title: "Auth Service", tech: "Argon2 / JWT RS256", color: "#EF4444", rgb: "239, 68, 68", status: "LOCKED" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><line x1="9" y1="3" x2="9" y2="21"/><line x1="15" y1="3" x2="15" y2="21"/><line x1="3" y1="9" x2="21" y2="9"/><line x1="3" y1="15" x2="21" y2="15"/></svg>, 
                title: "Task Broker", tech: "Celery Workers", color: "#3B82F6", rgb: "59, 130, 246", status: "POLLING" 
            }
        ]
    },
    {
        id: "L3",
        name: "PERSISTENCE (DATA & CLOUD)",
        desc: "Immutable relationship storage, extreme-speed caching, and heavy cloud inference.",
        nodes: [
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><ellipse cx="12" cy="5" rx="9" ry="3"/><path d="M21 12c0 1.66-4 3-9 3s-9-1.34-9-3"/><path d="M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5"/></svg>, 
                title: "Relational DB", tech: "PostgreSQL / Prisma", color: "#6366F1", rgb: "99, 102, 241", status: "ACID" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>, 
                title: "Cache Node", tech: "Redis Server", color: "#F43F5E", rgb: "244, 63, 94", status: "0.2ms" 
            },
            { 
                icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M17.5 19H9a7 7 0 1 1 6.71-9h1.79a4.5 4.5 0 1 1 0 9Z"/></svg>, 
                title: "Cloud Intel", tech: "HuggingFace ML", color: "#F59E0B", rgb: "245, 158, 11", status: "STANDBY" 
            }
        ]
    }
];

export default function TechStack() {
    return (
        <section id="tech" className="section" style={{ 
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#38BDF8', boxShadow: '0 0 12px #38BDF8', animation: 'pulse-tech 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Technical Core
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        Engineered for <span className="gradient-text-tech">Absolute Scale.</span>
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        A modern, decoupled three-tier architecture engineered precisely for zero-latency inference and cryptographic security.
                    </p>
                </div>

                <div className="reveal architecture-container" style={{ maxWidth: 1000, margin: '0 auto', position: 'relative' }}>
                    
                    {/* Visual Spine line connecting all layers */}
                    <div className="arch-spine" />

                    {architecture.map((layer, idx) => (
                        <div key={layer.id} className="arch-layer" style={{ position: 'relative', marginBottom: idx !== architecture.length - 1 ? 48 : 0 }}>
                            
                            {/* Connector Node on the Spine */}
                            <div className="spine-node">
                                <div style={{ width: 6, height: 6, borderRadius: '50%', background: '#38BDF8', boxShadow: '0 0 8px #38BDF8' }} />
                            </div>

                            {/* Layer Header */}
                            <div className="layer-header" style={{ marginBottom: 20, paddingLeft: 40 }}>
                                <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 8 }}>
                                    <div style={{ padding: '2px 8px', background: 'rgba(56, 189, 248, 0.1)', border: '1px solid rgba(56, 189, 248, 0.3)', borderRadius: 6, fontSize: 11, fontWeight: 900, color: '#38BDF8', letterSpacing: 1 }}>
                                        {layer.id}
                                    </div>
                                    <h3 style={{ fontSize: 16, fontWeight: 800, color: 'var(--text-primary)', letterSpacing: 1 }}>{layer.name}</h3>
                                </div>
                                <p style={{ fontSize: 14, color: 'var(--text-secondary)', fontWeight: 500, maxWidth: 500 }}>
                                    {layer.desc}
                                </p>
                            </div>

                            {/* Nodes Grid - Compact Style */}
                            <div className="arch-nodes-grid" style={{ paddingLeft: 40 }}>
                                {layer.nodes.map((node, i) => (
                                    <div key={i} className="arch-node-card" style={{
                                        position: 'relative',
                                        background: `rgba(${node.rgb}, 0.03)`,
                                        border: `1px solid rgba(${node.rgb}, 0.1)`,
                                        borderRadius: 14,
                                        padding: '16px',
                                        display: 'flex',
                                        flexDirection: 'column',
                                        gap: 12,
                                        transition: 'all 0.4s cubic-bezier(0.16, 1, 0.3, 1)',
                                        overflow: 'hidden',
                                        '--tch-color': node.color,
                                        '--tch-rgb': node.rgb
                                    }}>
                                        {/* Hover Ambient Injection */}
                                        <div className="hover-inject-tech" />

                                        {/* Status Tag */}
                                        <div style={{ 
                                            position: 'absolute', top: 12, right: 12, 
                                            background: 'var(--bg-obsidian)', border: `1px solid rgba(var(--tch-rgb), 0.2)`, 
                                            padding: '2px 8px', borderRadius: 12, fontSize: 9, fontWeight: 800, 
                                            color: node.color, display: 'flex', alignItems: 'center', gap: 4, zIndex: 2 
                                        }}>
                                            <div style={{ width: 4, height: 4, borderRadius: '50%', background: node.color, boxShadow: `0 0 6px ${node.color}` }} />
                                            {node.status}
                                        </div>

                                        <div style={{ display: 'flex', alignItems: 'center', gap: 14, zIndex: 2 }}>
                                            <div style={{ 
                                                width: 38, height: 38, borderRadius: 10, 
                                                background: `rgba(var(--tch-rgb), 0.1)`, 
                                                border: `1px solid rgba(var(--tch-rgb), 0.2)`,
                                                display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0,
                                                color: node.color
                                            }}>
                                                {node.icon}
                                            </div>
                                            <div>
                                                <div style={{ fontSize: 14, fontWeight: 800, color: 'var(--text-primary)', marginBottom: 2 }}>
                                                    {node.title}
                                                </div>
                                                <div style={{ fontSize: 11, fontWeight: 600, color: 'var(--text-muted)' }}>
                                                    {node.tech}
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                ))}
                            </div>
                        </div>
                    ))}
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-tech {
                    0% { box-shadow: 0 0 0 0 rgba(56, 189, 248, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(56, 189, 248, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(56, 189, 248, 0); }
                }

                .gradient-text-tech {
                    background: linear-gradient(135deg, #E0F2FE, #38BDF8, #0284C7);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .hover-inject-tech {
                    position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: radial-gradient(circle at top right, rgba(var(--tch-rgb), 0.12) 0%, transparent 60%);
                    opacity: 0; transition: opacity 0.4s ease;
                }

                .arch-node-card:hover {
                    transform: translateY(-6px);
                    border-color: rgba(var(--tch-rgb), 0.3) !important;
                    box-shadow: 0 15px 30px rgba(0,0,0,0.4), 0 0 0 1px rgba(var(--tch-rgb), 0.1);
                }

                .arch-node-card:hover .hover-inject-tech {
                    opacity: 1;
                }

                .architecture-container {
                    padding: 0 0 40px 0;
                }

                .arch-spine {
                    position: absolute;
                    top: 10px;
                    bottom: 10px;
                    left: 11px;
                    width: 1px;
                    background: linear-gradient(to bottom, transparent 0%, var(--card-glass-strong) 10%, var(--card-glass-strong) 90%, transparent 100%);
                    z-index: 1;
                }

                .spine-node {
                    position: absolute;
                    left: 0;
                    top: 0;
                    width: 24px;
                    height: 24px;
                    background: var(--bg-obsidian);
                    border: 1px solid var(--border-glass);
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 2;
                }

                .arch-nodes-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(min(220px, 100%), 1fr));
                    gap: 16px;
                }

                @media (max-width: 600px) {
                    .arch-spine {
                        display: none;
                    }
                    .spine-node {
                        display: none;
                    }
                    .layer-header, .arch-nodes-grid {
                        padding-left: 0 !important;
                    }
                    .arch-nodes-grid {
                        grid-template-columns: 1fr;
                    }
                }
            `}</style>
        </section>
    );
}
