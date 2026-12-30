// Generated Code Do Not Modify
// package org.allbinary.game.layout
// import java.io.File

// Capture the game's published frame through the current rendering backend. 
@global export class GDScreenshot extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDScreenshot";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDScreenshot.jclinitDone) return;
        const jsaved = JThrowable.take(); GDScreenshot.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDScreenshot.jclinitDone = true;
        GDScreenshot.jclinit_backend(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_backend: GDScreenshot | null = null;
    static get backend(): GDScreenshot | null {
        GDScreenshot.jclinit();
        return GDScreenshot.jv_backend;
    }
    static set backend(value: GDScreenshot | null) {
        GDScreenshot.jclinit();
        GDScreenshot.jv_backend = value;
    }
    static jclinit_backend(): void {
        GDScreenshot.jv_backend = new GDScreenshot().jinit_GDScreenshot_0();
    }

    jinit_GDScreenshot_0(): GDScreenshot {
        super.jinit_JObject_0();
        return this;
    }
    

    static install(service: GDScreenshot | null): void {
        if (JThrowable.pending !== null) return;
        GDScreenshot.backend = service;
    }
    

    static getInstance(): GDScreenshot | null {
        return GDScreenshot.backend;
    }
    

    desktopPath(): string | null {
        if (JThrowable.pending !== null) return null;
        return new JFile().jinit_JFile_2(JSystem.getProperty("user.home"), "Desktop")!.getPath();
    }
    

    save(filename: string | null): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1("No screenshot backend installed")); return; }
    }
}

