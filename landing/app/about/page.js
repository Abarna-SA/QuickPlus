'use client';

import Navbar from '../components/Navbar';
import Footer from '../components/Footer';
import FinalCTA from '../components/FinalCTA';

export default function AboutPage() {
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#3B82F6', boxShadow: '0 0 12px #3B82F6', animation: 'pulse 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            Our Mission
                        </span>
                    </div>
                    
                    <h1 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', letterSpacing: '-0.02em', lineHeight: 1.1 }}>
                        Defending the Digital <br />
                        <span className="gradient-text-cta" style={{ background: 'linear-gradient(135deg, #FFFFFF, #93C5FD, #2563EB)', WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent' }}>
                            Frontier.
                        </span>
                    </h1>
                    <p className="body-lg" style={{
                        color: 'var(--text-secondary)', marginTop: 24, maxWidth: 640,
                        margin: '24px auto 0', lineHeight: 1.6
                    }}>
                        Quick+ PhishGuard AI was born out of a critical need: defending millions of daily users from increasingly sophisticated, AI-generated phishing attacks and social engineering scams built for India.
                    </p>
                </div>
            </section>

            {/* Core Values Section */}
            <section style={{ padding: '80px 0', background: 'var(--bg-secondary)' }}>
                <div className="container">
                    <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(320px, 1fr))', gap: 32 }}>
                        {[
                            { title: 'Zero-Trust Security', desc: 'We verify everything. Our advanced AI operates locally and securely to ensure your messages and links are analyzed before you even open them.', icon: 'shield' },
                            { title: 'Localized Intelligence', desc: 'Built uniquely for the Indian cyber landscape, capable of understanding regional languages, local UPI scams, and localized contextual threats.', icon: 'public' },
                            { title: 'Absolute Privacy', desc: 'Your data never leaves your device unencrypted. We use federated learning to improve our machine learning models without ever seeing your personal content.', icon: 'lock' },
                        ].map((item, i) => (
                            <div key={i} className="about-card" style={{
                                background: 'rgba(255, 255, 255, 0.02)',
                                border: '1px solid rgba(255, 255, 255, 0.05)',
                                borderRadius: 24, padding: 40,
                                transition: 'all 0.3s ease',
                                cursor: 'default',
                                position: 'relative',
                                overflow: 'hidden'
                            }}>
                                <div style={{ width: 48, height: 48, borderRadius: 12, background: 'rgba(59, 130, 246, 0.1)', color: '#3B82F6', display: 'flex', alignItems: 'center', justifyContent: 'center', marginBottom: 24 }}>
                                    <span className="material-symbols-outlined">{item.icon}</span>
                                </div>
                                <h3 style={{ fontSize: 20, fontWeight: 700, color: 'var(--text-primary)', marginBottom: 12 }}>{item.title}</h3>
                                <p style={{ color: 'var(--text-secondary)', lineHeight: 1.6, fontSize: 15 }}>{item.desc}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            <FinalCTA />
            <Footer />

            <style jsx global>{`
                @keyframes pulse {
                    0% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(59, 130, 246, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(59, 130, 246, 0); }
                }
                .about-card:hover {
                    transform: translateY(-8px);
                    background: rgba(255, 255, 255, 0.03) !important;
                    border-color: rgba(255, 255, 255, 0.1) !important;
                }
            `}</style>
        </main>
    );
}
