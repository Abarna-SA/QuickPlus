'use client';

export default function StickyHeader({ title, eyebrow }) {
    return (
        <div 
            className="sticky-header-container"
            style={{ 
                position: 'sticky', 
                top: 92, 
                zIndex: 50, 
                display: 'flex',
                justifyContent: 'center',
                width: '100%',
                pointerEvents: 'none',
                marginBottom: 64,
                backdropFilter: 'blur(8px)',
                WebkitBackdropFilter: 'blur(8px)',
                maskImage: 'linear-gradient(to bottom, black 80%, transparent 100%)',
                WebkitMaskImage: 'linear-gradient(to bottom, black 80%, transparent 100%)',
            }}
        >
            <div 
                style={{ 
                    background: 'var(--nav-pill-bg)', 
                    backdropFilter: 'blur(40px)',
                    WebkitBackdropFilter: 'blur(40px)',
                    border: '1px solid var(--border-glass)',
                    borderTop: 'none',
                    borderBottomLeftRadius: '24px',
                    borderBottomRightRadius: '24px',
                    padding: '12px 48px',
                    display: 'flex',
                    flexDirection: 'column',
                    alignItems: 'center',
                    boxShadow: '0 25px 45px rgba(0,0,0,0.1), 0 0 25px rgba(37, 99, 235, 0.08)',
                    pointerEvents: 'auto',
                    transition: 'all 0.5s cubic-bezier(0.16, 1, 0.3, 1)',
                    transformOrigin: 'top center'
                }}
            >
                {eyebrow && (
                    <span style={{ 
                        fontSize: 9, 
                        fontWeight: 900, 
                        textTransform: 'uppercase', 
                        letterSpacing: '0.25em', 
                        color: 'var(--accent-secondary)',
                        marginBottom: 4,
                        opacity: 0.9
                    }}>
                        {eyebrow}
                    </span>
                )}
                <h2 style={{ 
                    fontSize: 15, 
                    fontWeight: 900, 
                    color: 'var(--text-primary)', 
                    letterSpacing: '-0.01em',
                    margin: 0,
                }}>
                    {title}
                </h2>
            </div>
        </div>
    );
}
