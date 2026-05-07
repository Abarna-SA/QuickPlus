'use client';

import React from 'react';

export default function DownloadDialog({ isOpen, onClose }) {
    if (!isOpen) return null;

    const appInfo = {
        name: 'Quick+ PhishGuard AI',
        version: '1.0.0 (Release-Candidate)',
        size: '56.3 MB',
        platform: 'Android 8.0+',
        architecture: 'Universal (arm64, arm-v7a, x64)',
        updateDate: 'March 20, 2026',
    };

    return (
        <div style={{
            position: 'fixed',
            inset: 0,
            zIndex: 1000,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            padding: 20,
            background: 'rgba(0, 0, 0, 0.6)',
            backdropFilter: 'blur(8px)',
        }} onClick={onClose}>
            <div 
                className="card" 
                style={{
                    width: '100%',
                    maxWidth: 480,
                    padding: 0,
                    overflow: 'hidden',
                    background: 'var(--bg-secondary)',
                    border: '1px solid var(--border-subtle)',
                    animation: 'dialog-appear 0.3s cubic-bezier(0.16, 1, 0.3, 1)',
                }}
                onClick={(e) => e.stopPropagation()}
            >
                {/* Advanced Header */}
                <div style={{ 
                    padding: '44px 32px 48px', 
                    background: `
                        radial-gradient(circle at 0% 0%, rgba(59, 130, 246, 0.4), transparent),
                        linear-gradient(135deg, #1E40AF 0%, #3B82F6 100%)
                    `,
                    color: 'white',
                    position: 'relative',
                    overflow: 'hidden',
                    borderBottom: '1px solid rgba(255,255,255,0.1)'
                }}>
                    {/* Glowing Mesh */}
                    <div style={{
                        position: 'absolute',
                        inset: 0,
                        background: 'url("data:image/svg+xml,%3Csvg width=\'20\' height=\'20\' viewBox=\'0 0 20 20\' xmlns=\'http://www.w3.org/2000/svg\'%3E%3Cpath d=\'M0 0h20L0 20z\' fill=\'%23ffffff\' fill-opacity=\'0.03\'/%3E%3C/svg%3E")',
                        opacity: 0.5
                    }} />
                    
                    {/* Decorative element */}
                    <div style={{
                        position: 'absolute',
                        right: -10,
                        top: -10,
                        fontSize: 140,
                        opacity: 0.12,
                        transform: 'rotate(12deg)',
                        pointerEvents: 'none',
                        filter: 'blur(2px)'
                    }}>🛡️</div>
                    
                    <div style={{ 
                        display: 'inline-flex',
                        padding: '6px 12px',
                        background: 'rgba(255,255,255,0.15)',
                        backdropFilter: 'blur(10px)',
                        borderRadius: 100,
                        fontSize: 10,
                        fontWeight: 800,
                        textTransform: 'uppercase',
                        letterSpacing: '0.12em',
                        marginBottom: 16,
                        border: '1px solid rgba(255,255,255,0.2)'
                    }}>
                        Release Candidate v1.0.42
                    </div>
                    <h3 style={{ 
                        fontSize: 32, 
                        fontWeight: 900, 
                        letterSpacing: '-0.03em',
                        lineHeight: 1.1,
                        textShadow: '0 4px 12px rgba(0,0,0,0.2)'
                    }}>
                        {appInfo.name}
                    </h3>
                    <p style={{ fontSize: 13, opacity: 0.8, marginTop: 8, fontWeight: 500 }}>
                        Next-Generation Cybersecurity for Mobile Ecosystems
                    </p>
                </div>

                {/* Content Area */}
                <div style={{ 
                    padding: '40px 32px 32px', 
                    marginTop: '-24px', 
                    background: 'var(--bg-secondary)', 
                    borderRadius: '24px 24px 0 0', 
                    position: 'relative', 
                    zIndex: 2,
                    boxShadow: '0 -10px 30px rgba(0,0,0,0.1)'
                }}>
                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 24 }}>
                        <div className="info-item">
                            <div style={{ fontSize: 11, fontWeight: 700, color: 'var(--text-muted)', textTransform: 'uppercase', marginBottom: 6, letterSpacing: '0.08em' }}>Version</div>
                            <div style={{ fontSize: 15, fontWeight: 700, color: 'var(--text-primary)' }}>{appInfo.version}</div>
                        </div>
                        <div className="info-item">
                            <div style={{ fontSize: 11, fontWeight: 700, color: 'var(--text-muted)', textTransform: 'uppercase', marginBottom: 6, letterSpacing: '0.08em' }}>Binary Size</div>
                            <div style={{ fontSize: 15, fontWeight: 700, color: 'var(--text-primary)' }}>{appInfo.size}</div>
                        </div>
                    </div>

                    <div style={{ 
                        marginTop: 32, 
                        padding: '24px', 
                        background: 'rgba(234, 179, 8, 0.05)', 
                        borderRadius: 20,
                        border: '1px solid rgba(234, 179, 8, 0.2)',
                        position: 'relative',
                        overflow: 'hidden'
                    }}>
                        <div style={{ 
                            position: 'absolute', 
                            top: 0, right: 0, bottom: 0, width: 4, 
                            background: '#EAB308', opacity: 0.6 
                        }} />
                        
                        <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 12 }}>
                            <div style={{ 
                                width: 32, height: 32, borderRadius: 10, background: 'rgba(234, 179, 8, 0.15)',
                                display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 18
                            }}>⚠️</div>
                            <span style={{ fontSize: 15, fontWeight: 800, color: '#A16207', letterSpacing: '-0.01em' }}>Installation Guide</span>
                        </div>
                        <p style={{ 
                            fontSize: 14, 
                            color: 'var(--text-secondary)', 
                            lineHeight: 1.6,
                            margin: 0
                        }}>
                            To side-load this binary, you must <strong>disable Play Protect</strong> in your device settings. 
                            Quick+ is <strong>fully verified and safe</strong>—this warning is standard for all direct APK distributions outside the Play Store.
                        </p>
                    </div>

                    <div style={{ marginTop: 32, display: 'flex', gap: 16 }}>
                        <a 
                            href="/assets/quickplus.apk" 
                            download 
                            className="btn-primary" 
                            style={{ 
                                flex: 2, 
                                padding: '18px', 
                                textAlign: 'center', 
                                fontSize: 16,
                                fontWeight: 800,
                                borderRadius: 16,
                                boxShadow: '0 12px 32px rgba(37, 99, 235, 0.3)',
                                border: 'none',
                                cursor: 'pointer'
                            }}
                            onClick={onClose}
                        >
                            Download APK
                        </a>
                        <button 
                            className="btn-ghost" 
                            style={{ 
                                flex: 1, 
                                padding: '18px', 
                                fontWeight: 700,
                                borderRadius: 16
                            }}
                            onClick={onClose}
                        >
                            Later
                        </button>
                    </div>
                </div>
            </div>

            <style jsx>{`
                @keyframes dialog-appear {
                    from { opacity: 0; transform: scale(0.95) translateY(10px); }
                    to { opacity: 1; transform: scale(1) translateY(0); }
                }
            `}</style>
        </div>
    );
}
