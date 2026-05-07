'use client';

import { useState, useEffect } from 'react';
import LoadingSkeleton from './components/LoadingSkeleton';
import Navbar from './components/Navbar';
import Hero from './components/Hero';
import Problem from './components/Problem';
import Solution from './components/Solution';
import HowItWorks from './components/HowItWorks';
import Features from './components/Features';
import CommunityShield from './components/CommunityShield';
import TechStack from './components/TechStack';
import ApiDocs from './components/ApiDocs';
import Security from './components/Security';
import Academic from './components/Academic';
import FinalCTA from './components/FinalCTA';
import Footer from './components/Footer';
import ScrollReveal from './components/ScrollReveal';
import DownloadDialog from './components/DownloadDialog';

export default function Home() {
    const [isLoading, setIsLoading] = useState(true);
    const [isDownloadOpen, setIsDownloadOpen] = useState(false);

    useEffect(() => {
        // Force a high-fidelity shimmer reveal for 800ms
        const timer = setTimeout(() => setIsLoading(false), 800);
        return () => clearTimeout(timer);
    }, []);

    const openDownload = () => setIsDownloadOpen(true);
    const closeDownload = () => setIsDownloadOpen(false);

    if (isLoading) return <LoadingSkeleton />;

    return (
        <>
            <Navbar onDownloadClick={openDownload} />
            <main>
                <Hero onDownloadClick={openDownload} />
                <ScrollReveal><Problem /></ScrollReveal>
                <ScrollReveal><Solution /></ScrollReveal>
                <ScrollReveal><HowItWorks /></ScrollReveal>
                <ScrollReveal><Features /></ScrollReveal>
                <ScrollReveal><CommunityShield /></ScrollReveal>
                <ScrollReveal>< TechStack /></ScrollReveal>
                <ScrollReveal><ApiDocs /></ScrollReveal>
                <ScrollReveal><Security /></ScrollReveal>
                <ScrollReveal><Academic /></ScrollReveal>
                <ScrollReveal><FinalCTA onDownloadClick={openDownload} /></ScrollReveal>
            </main>
            <Footer />
            
            <DownloadDialog isOpen={isDownloadOpen} onClose={closeDownload} />
        </>
    );
}
