// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to ask before the window of the program closes. A host without it closes at once. 
@global export class GDWindow extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDWindow";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDWindow.jclinitDone) return;
        const jsaved = JThrowable.take(); GDWindow.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDWindow.jclinitDone = true;
        GDWindow.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDWindow | null = null;
    static get instance(): GDWindow | null {
        GDWindow.jclinit();
        return GDWindow.jv_instance;
    }
    static set instance(value: GDWindow | null) {
        GDWindow.jclinit();
        GDWindow.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDWindow.jv_instance = new GDWindow().jinit_GDWindow_0();
    }

    jinit_GDWindow_0(): GDWindow {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDWindow | null {
        return GDWindow.instance;
    }
    

    static install(window: GDWindow | null): void {
        if (JThrowable.pending !== null) return;
        GDWindow.instance = window;
    }
    

    watchClose(): void {
    }
    

    close(): void {
    }
}

