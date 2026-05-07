'use client';

import Navbar from '../components/Navbar';
import Footer from '../components/Footer';
import FinalCTA from '../components/FinalCTA';

export default function CareersPage() {
    return (
        <main style={{ minHeight: '100vh' }}>
            <Navbar />
            
            {/* Hero Section */}
            <section style={{
                padding: '160px 0 80px 0',
                position: 'relative',
                overflow: 'hidden',
                background: `
                    radial-gradient(ellipse 80% 60% at 70% 30%, rgba(37, 99, 235, 0.12), transparent),
                    radial-gradient(ellipse 50% 80% at 20% 70%, rgba(30, 58, 138, 0.08), transparent),
                    linear-gradient(180deg, var(--bg-primary), var(--bg-secondary))
                `
            }}>
                {/* Grid overlay */}
                <div className="grid-bg" style={{
                    position: 'absolute', inset: 0, opacity: 0.5, pointerEvents: 'none',
                }} />
                
                <div className="container" style={{ textAlign: 'center', position: 'relative', zIndex: 1 }}>
                    <div className="pill-header" style={{
                        padding: '10px 24px', background: 'rgba(255, 255, 255, 0.05)',
                        border: '1px solid rgba(255, 255, 255, 0.1)', borderRadius: 100,
                        display: 'inline-flex', alignItems: 'center', gap: 12, backdropFilter: 'blur(10px)',
                        marginBottom: 32
                    }}>
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#8B5CF6', boxShadow: '0 0 12px #8B5CF6', animation: 'pulse-violet 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Join The Resistance
                        </span>
                    </div>
                    
                    <h1 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', letterSpacing: '-0.02em', lineHeight: 1.1 }}>
                        Build the Future of <br />
                        <span style={{ background: 'linear-gradient(135deg, #FFFFFF, #C4B5FD, #7C3AED)', WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent' }}>
                            Cybersecurity.
                        </span>
                    </h1>
                    <p className="body-lg" style={{
                        color: 'var(--text-secondary)', marginTop: 24, maxWidth: 640,
                        margin: '24px auto 0', lineHeight: 1.6
                    }}>
                        We are looking for world-class researchers, engineers, and designers who want to disrupt the $100B+ scam industry and protect what matters.
                    </p>
                </div>
            </section>

            {/* Open Roles */}
            <section style={{ padding: '80px 0', background: 'var(--bg-secondary)' }}>
                <div className="container" style={{ maxWidth: 800 }}>
                    <h2 style={{ fontSize: 24, fontWeight: 700, color: 'var(--text-primary)', marginBottom: 40, textAlign: 'center' }}>Open Positions (4)</h2>
                    
                    <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
                        {[
                            { role: 'Senior Machine Learning Researcher', dep: 'AI / Models', loc: 'Remote, India' },
                            { role: 'Rust Security Engineer', dep: 'Core Infrastructure', loc: 'Remote, Global' },
                            { role: 'Product Designer (MD3 / 2026)', dep: 'Design', loc: 'Remote, India' },
                            { role: 'Threat Intelligence Analyst', dep: 'Security Ops', loc: 'Bangalore, India' },
                        ].map((job, i) => (
                            <div key={i} className="job-card" style={{
                                background: 'rgba(255, 255, 255, 0.02)',
                                border: '1px solid rgba(255, 255, 255, 0.05)',
                                borderRadius: 16, padding: '24px 32px',
                                display: 'flex', justifyContent: 'space-between', alignItems: 'center',
                                transition: 'all 0.2s ease',
                                cursor: 'pointer'
                            }}>
                                <div>
                                    <h3 style={{ fontSize: 18, fontWeight: 600, color: 'var(--text-primary)', marginBottom: 8 }}>{job.role}</h3>
                                    <div style={{ display: 'flex', gap: 16, color: 'var(--text-muted)', fontSize: 13, fontWeight: 500 }}>
                                        <span style={{ display: 'flex', alignItems: 'center', gap: 4 }}><span className="material-symbols-outlined" style={{ fontSize: 16 }}>work</span> {job.dep}</span>
                                        <span style={{ display: 'flex', alignItems: 'center', gap: 4 }}><span className="material-symbols-outlined" style={{ fontSize: 16 }}>location_on</span> {job.loc}</span>
                                    </div>
                                </div>
                                <div style={{ color: '#8B5CF6', display: 'flex', alignItems: 'center', justifyContent: 'center', width: 40, height: 40, borderRadius: '50%', background: 'rgba(139, 92, 246, 0.1)', transition: 'background 0.2s ease' }} className="job-arrow">
                                    <span className="material-symbols-outlined" style={{ fontSize: 20 }}>arrow_forward</span>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            <FinalCTA />
            <Footer />

            <style jsx global>{`
                @keyframes pulse-violet {
                    0% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(139, 92, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(139, 92, 246, 0); }
                }
                .job-card:hover {
                    background: rgba(255, 255, 255, 0.05) !important;
                    border-color: rgba(139, 92, 246, 0.3) !important;
                    transform: translateX(4px);
                }
                .job-card:hover .job-arrow {
                    background: rgba(139, 92, 246, 0.2) !important;
                }
            `}</style>
        </main>
    );
}
