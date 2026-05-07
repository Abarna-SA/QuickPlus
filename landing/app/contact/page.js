'use client';

import Navbar from '../components/Navbar';
import Footer from '../components/Footer';

export default function ContactPage() {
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
                        <div style={{ width: 8, height: 8, borderRadius: '50%', background: '#10B981', boxShadow: '0 0 12px #10B981', animation: 'pulse-emerald 2s infinite' }} />
                        <span style={{ fontSize: 13, fontWeight: 700, letterSpacing: 1.2, color: '#F8FAF8', textTransform: 'uppercase' }}>
                            24/7 Support
                        </span>
                    </div>
                    
                    <h1 className="display-lg" style={{ maxWidth: 800, margin: '0 auto', letterSpacing: '-0.02em', lineHeight: 1.1 }}>
                        Get in <br />
                        <span style={{ background: 'linear-gradient(135deg, #FFFFFF, #6EE7B7, #059669)', WebkitBackgroundClip: 'text', WebkitTextFillColor: 'transparent' }}>
                            Touch.
                        </span>
                    </h1>
                    <p className="body-lg" style={{
                        color: 'var(--text-secondary)', marginTop: 24, maxWidth: 640,
                        margin: '24px auto 0', lineHeight: 1.6
                    }}>
                        Whether you are an enterprise looking for bespoke protection, mapping out an integration, or a researcher reporting a vulnerability, we are here.
                    </p>
                </div>
            </section>

            {/* Contact Form & Info */}
            <section style={{ padding: '80px 0', background: 'var(--bg-secondary)' }}>
                <div className="container">
                    <div className="contact-grid">
                        
                        {/* Form */}
                        <div style={{
                            background: 'rgba(255, 255, 255, 0.02)',
                            border: '1px solid rgba(255, 255, 255, 0.05)',
                            borderRadius: 24, padding: '48px clamp(24px, 5vw, 48px)',
                            backdropFilter: 'blur(10px)'
                        }}>
                            <h3 style={{ fontSize: 24, fontWeight: 700, color: 'var(--text-primary)', marginBottom: 32 }}>Send a Message</h3>
                            
                            <form style={{ display: 'flex', flexDirection: 'column', gap: 24 }}>
                                <div className="mobile-col">
                                    <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                                        <label style={{ fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>First Name</label>
                                        <input type="text" className="form-input" placeholder="Elon" />
                                    </div>
                                    <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                                        <label style={{ fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Last Name</label>
                                        <input type="text" className="form-input" placeholder="Musk" />
                                    </div>
                                </div>
                                
                                <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                                    <label style={{ fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Work Email</label>
                                    <input type="email" className="form-input" placeholder="elon@tesla.com" />
                                </div>

                                <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                                    <label style={{ fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Message</label>
                                    <textarea rows={5} className="form-input" placeholder="How can we help you?" style={{ resize: 'vertical' }} />
                                </div>

                                <button type="button" className="btn-emerald" style={{
                                    marginTop: 16,
                                    padding: '16px 32px',
                                    background: 'linear-gradient(90deg, #10B981, #059669)',
                                    color: 'white', border: 'none', borderRadius: 12,
                                    fontSize: 16, fontWeight: 600, cursor: 'pointer',
                                    transition: 'transform 0.2s, box-shadow 0.2s',
                                }}>
                                    Send Message
                                </button>
                            </form>
                        </div>

                        {/* Info Cards */}
                        <div style={{ display: 'flex', flexDirection: 'column', gap: 24 }}>
                            {[
                                { title: 'General Inquiries', email: 'hello@phishguard.ai', icon: 'mail' },
                                { title: 'Enterprise Sales', email: 'enterprise@phishguard.ai', icon: 'business_center' },
                                { title: 'Security Operations', email: 'security@phishguard.ai', icon: 'shield_lock' },
                            ].map((info, i) => (
                                <div key={i} className="contact-info-card" style={{
                                    background: 'var(--bg-obsidian)',
                                    border: '1px solid rgba(255, 255, 255, 0.05)',
                                    borderRadius: 20, padding: 32,
                                    display: 'flex', gap: 20, alignItems: 'center',
                                    transition: 'border-color 0.2s ease'
                                }}>
                                    <div style={{ width: 56, height: 56, borderRadius: 16, background: 'rgba(16, 185, 129, 0.1)', color: '#10B981', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                                        <span className="material-symbols-outlined" style={{ fontSize: 24 }}>{info.icon}</span>
                                    </div>
                                    <div>
                                        <h4 style={{ fontSize: 16, fontWeight: 600, color: 'var(--text-primary)', marginBottom: 4 }}>{info.title}</h4>
                                        <p style={{ fontSize: 15, color: 'var(--text-secondary)' }}>{info.email}</p>
                                    </div>
                                </div>
                            ))}

                            <div style={{ marginTop: 24, padding: 32, background: 'linear-gradient(135deg, rgba(16, 185, 129, 0.05), rgba(5, 150, 105, 0.1))', borderRadius: 20, border: '1px solid rgba(16, 185, 129, 0.1)' }}>
                                <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 16 }}>
                                    <span className="material-symbols-outlined" style={{ color: '#10B981' }}>location_on</span>
                                    <h4 style={{ fontSize: 18, fontWeight: 700, color: 'var(--text-primary)' }}>Visit our HQ</h4>
                                </div>
                                <p style={{ fontSize: 15, color: 'var(--text-secondary)', lineHeight: 1.8 }}>
                                    <strong>Quick+ PhishGuard AI</strong><br />
                                    Hub 1, RMZ Ecoworld<br />
                                    Outer Ring Rd, Bellandur<br />
                                    Bengaluru, Karnataka 560103
                                </p>
                            </div>
                        </div>

                    </div>
                </div>
            </section>

            <Footer />

            <style jsx>{`
                @keyframes pulse-emerald {
                    0% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.4); }
                    70% { box-shadow: 0 0 0 10px rgba(16, 185, 129, 0); }
                    100% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
                }

                .contact-grid {
                    display: grid;
                    grid-template-columns: minmax(0, 1fr) minmax(0, 500px);
                    gap: 64px;
                    align-items: start;
                }

                .form-input {
                    background: rgba(0,0,0,0.2) !important;
                    border: 1px solid rgba(255,255,255,0.1) !important;
                    padding: 16px !important;
                    border-radius: 12px !important;
                    color: white !important;
                    outline: none !important;
                    font-size: 15px !important;
                    width: 100% !important;
                    transition: all 0.2s ease !important;
                    font-family: inherit;
                }

                .form-input:focus {
                    border-color: #10B981 !important;
                    background: rgba(16,185,129,0.05) !important;
                    box-shadow: 0 0 0 2px rgba(16,185,129,0.2) !important;
                }

                .mobile-col {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 24px;
                }

                .btn-emerald:hover {
                    box-shadow: 0 15px 30px -5px rgba(16, 185, 129, 0.5) !important;
                    transform: translateY(-2px) !important;
                }

                .contact-info-card:hover {
                    border-color: rgba(16, 185, 129, 0.3) !important;
                    background: rgba(255, 255, 255, 0.03) !important;
                }

                @media (max-width: 1024px) {
                    .contact-grid {
                        grid-template-columns: 1fr;
                        gap: 48px;
                    }
                }

                @media (max-width: 640px) {
                    .mobile-col {
                        grid-template-columns: 1fr;
                    }
                }
            `}</style>
        </main>
    );
}
