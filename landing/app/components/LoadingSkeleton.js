'use client';

export default function LoadingSkeleton() {
    return (
        <div style={{ 
            backgroundColor: '#000000', 
            minHeight: '100vh', 
            padding: '16px 24px',
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            overflow: 'hidden',
            position: 'fixed',
            inset: 0,
            zIndex: 9999
        }}>
            {/* Navbar Skeleton (Floating Pill) */}
            <div className="skeleton-box" style={{ 
                height: 72, 
                width: '100%', 
                maxWidth: 1200, 
                borderRadius: 36,
                border: '1px solid rgba(255,255,255,0.05)',
                marginBottom: 120
            }} />

            {/* Hero Heading Skeleton */}
            <div className="skeleton-box" style={{ 
                width: 'min(800px, 92%)', 
                height: 80, 
                borderRadius: 24,
                marginBottom: 24
            }} />

            {/* Hero Subheading Skeleton */}
            <div className="skeleton-box" style={{ 
                width: 'min(500px, 70%)', 
                height: 24, 
                borderRadius: 8,
                marginBottom: 48
            }} />

            {/* Hero Buttons Skeleton */}
            <div style={{ display: 'flex', gap: 16, marginBottom: 160 }}>
                <div className="skeleton-box" style={{ width: 190, height: 56, borderRadius: 28 }} />
                <div className="skeleton-box" style={{ width: 160, height: 56, borderRadius: 28 }} />
            </div>

            {/* Feature Grid Skeleton */}
            <div style={{ 
                display: 'grid', 
                gridTemplateColumns: 'repeat(auto-fit, minmax(320px, 1fr))', 
                gap: 24, 
                width: '100%', 
                maxWidth: 1200 
            }}>
                {[1, 2, 3].map((i) => (
                    <div key={i} className="skeleton-box" style={{ 
                        height: 320, 
                        borderRadius: 32,
                        opacity: 1 - (i * 0.15) 
                    }} />
                ))}
            </div>

            {/* Inline Shimmer Styles for 100% Reliability */}
            <style dangerouslySetInnerHTML={{ __html: `
                .skeleton-box {
                    background: linear-gradient(90deg, 
                        #0A0A0F 25%, 
                        rgba(255, 255, 255, 0.035) 50%, 
                        #0A0A0F 75%
                    ) !important;
                    background-size: 1200px 100% !important;
                    position: relative;
                    overflow: hidden;
                }
            ` }} />
        </div>
    );
}
