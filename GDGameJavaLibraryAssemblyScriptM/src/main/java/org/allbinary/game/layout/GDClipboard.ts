// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
@global export class GDClipboard extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDClipboard";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDClipboard.jclinitDone) return;
        const jsaved = JThrowable.take(); GDClipboard.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDClipboard.jclinitDone = true;
        GDClipboard.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDClipboard | null = null;
    static get instance(): GDClipboard | null {
        GDClipboard.jclinit();
        return GDClipboard.jv_instance;
    }
    static set instance(value: GDClipboard | null) {
        GDClipboard.jclinit();
        GDClipboard.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDClipboard.jv_instance = new GDClipboard().jinit_GDClipboard_0();
    }

    jinit_GDClipboard_0(): GDClipboard {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDClipboard | null {
        return GDClipboard.instance;
    }
    

    static install(clipboard: GDClipboard | null): void {
        if (JThrowable.pending !== null) return;
        GDClipboard.instance = clipboard;
    }
    

    watchPaste(): void {
    }
}

