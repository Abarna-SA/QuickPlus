import './globals.css';

export const metadata = {
    title: 'Quick+ PhishGuard — AI-Powered Phishing Detection',
    description: 'Stop phishing before it reaches you. AI-powered protection for SMS, WhatsApp, Email, and messaging scams. Built for India.',
    keywords: 'phishing detection, ai security, scam protection, india, whatsapp scam, upi fraud, kyc scam',
    openGraph: {
        title: 'Quick+ PhishGuard — AI-Powered Phishing Detection',
        description: 'Stop phishing before it reaches you. AI-powered real-time notification scanning.',
        type: 'website',
    },
};

export default function RootLayout({ children }) {
    return (
        <html lang="en" data-theme="dark" suppressHydrationWarning>
            <head>
                <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
            </head>
            <body>{children}</body>
        </html>
    );
}
