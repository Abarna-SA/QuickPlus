'use client';

const academicFeatures = [
    {
        title: 'Academic Project',
        desc: 'Final Year B.Tech / MCA Project — AI & Cybersecurity specialization. Built using Clean Architecture + DDD principles with production-grade engineering practices.',
        color: '#8B5CF6', // Violet
        rgb: '139, 92, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M4 19.5v-15A2.5 2.5 0 0 1 6.5 2H20v20H6.5a2.5 2.5 0 0 1 0-5H20"/></svg>
    },
    {
        title: 'Real-World Purpose',
        desc: 'Designed to protect Indian smartphone users from the rising epidemic of phishing, UPI fraud, and social engineering attacks targeting vulnerable populations.',
        color: '#F97316', // Orange
        rgb: '249, 115, 22',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="6"/><circle cx="12" cy="12" r="2"/></svg>
    },
    {
        title: 'Research-Driven',
        desc: 'Combines NLP-based text analysis, URL reputation scoring, and crowdsourced threat intelligence for a multi-layered detection approach.',
        color: '#10B981', // Emerald
        rgb: '16, 185, 129',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><path d="M9 3H5a2 2 0 0 0-2 2v4m6-6h10a2 2 0 0 1 2 2v4M9 3v18m0 0h10a2 2 0 0 0 2-2V9M9 21H5a2 2 0 0 1-2-2V9m0 0h18"/></svg>
    },
    {
        title: 'Built for Scale',
        desc: 'Architected so every new user makes the network smarter and safer through Community Shield\'s crowdsourced intelligence model.',
        color: '#3B82F6', // Blue
        rgb: '59, 130, 246',
        icon: <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"><circle cx="12" cy="12" r="10"/><path d="M2 12h20"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
    },
];

export default function Academic() {
    return (
        <section id="about" className="section" style={{ 
            background: 'var(--bg-obsidian)', 
            position: 'relative',
            paddingTop: '40px',
            paddingBottom: '20px'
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#8B5CF6', boxShadow: '0 0 12px #8B5CF6', animation: 'pulse-aca 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            About This Project
                        </span>
                    </div>

                    <h2 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', lineHeight: 1.1 }}>
                        A Final Year <span className="gradient-text-aca">AI Cybersecurity</span> Project.
                    </h2>
                    
                    <p className="body-lg" style={{ color: 'var(--text-secondary)', maxWidth: 640, margin: '24px auto 0', lineHeight: 1.6 }}>
                        Built using Clean Architecture + DDD principles to solve a real problem affecting millions of Indians.
                    </p>
                </div>

                <div className="reveal" style={{
                    display: 'grid',
                    gridTemplateColumns: 'repeat(auto-fit, minmax(min(300px, 100%), 1fr))',
                    gap: 20,
                    position: 'relative',
                    maxWidth: 1100,
                    margin: '0 auto 48px auto'
                }}>
                    {academicFeatures.map((f, i) => (
                        <div key={i} className="aca-card" style={{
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
                            '--aca-color': f.color,
                            '--aca-rgb': f.rgb
                        }}>
                            <div className="hover-inject-aca" />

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

                {/* Links */}
                <div className="reveal" style={{
                    display: 'flex', gap: 16, justifyContent: 'center', flexWrap: 'wrap',
                }}>
                    <a href="#" className="btn-ghost-aca" style={{ padding: '12px 28px', fontSize: 14, fontWeight: 600, borderRadius: 100, border: '1px solid rgba(255,255,255,0.1)', color: 'var(--text-primary)', transition: 'all 0.3s ease', display: 'flex', alignItems: 'center', gap: 8 }}>
                        📄 View Documentation
                    </a>
                    <a href="#" className="btn-ghost-aca" style={{ padding: '12px 28px', fontSize: 14, fontWeight: 600, borderRadius: 100, border: '1px solid rgba(255,255,255,0.1)', color: 'var(--text-primary)', transition: 'all 0.3s ease', display: 'flex', alignItems: 'center', gap: 8 }}>
                        💻 GitHub Repository
                    </a>
                    <a href="#" className="btn-ghost-aca" style={{ padding: '12px 28px', fontSize: 14, fontWeight: 600, borderRadius: 100, border: '1px solid rgba(255,255,255,0.1)', color: 'var(--text-primary)', transition: 'all 0.3s ease', display: 'flex', alignItems: 'center', gap: 8 }}>
                        🎬 Watch Demo
                    </a>
                </div>
            </div>

            <style jsx global>{`
                @keyframes pulse-aca {
                    0% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(139, 92, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0); }
                }

                .gradient-text-aca {
                    background: linear-gradient(135deg, #E9D5FF, #8B5CF6, #6D28D9);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .hover-inject-aca {
                    position: absolute; top: 0; left: 0; width: 100%; height: 100%;
                    background: radial-gradient(circle at top right, rgba(var(--aca-rgb), 0.12) 0%, transparent 60%);
                    opacity: 0; transition: opacity 0.4s ease;
                }

                .aca-card:hover {
                    transform: translateY(-6px);
                    border-color: rgba(var(--aca-rgb), 0.4) !important;
                    box-shadow: 0 15px 35px rgba(0,0,0,0.4), 0 0 0 1px rgba(var(--aca-rgb), 0.15);
                }

                .aca-card:hover .hover-inject-aca {
                    opacity: 1;
                }

                .btn-ghost-aca:hover {
                    background: rgba(255, 255, 255, 0.05);
                    transform: translateY(-2px);
                    border-color: rgba(255, 255, 255, 0.2);
                }
            `}</style>
        </section>
    );
}
