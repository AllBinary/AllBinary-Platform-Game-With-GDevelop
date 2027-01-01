// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
@global export class GDPreview extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPreview";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDPreview.jclinitDone) return;
        const jsaved = JThrowable.take(); GDPreview.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDPreview.jclinitDone = true;
        GDPreview.jclinit_service(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_service: GDPreview | null = null;
    static get service(): GDPreview | null {
        GDPreview.jclinit();
        return GDPreview.jv_service;
    }
    static set service(value: GDPreview | null) {
        GDPreview.jclinit();
        GDPreview.jv_service = value;
    }
    static jclinit_service(): void {
        GDPreview.jv_service = new GDPreview().jinit_GDPreview_0();
    }

    jinit_GDPreview_0(): GDPreview {
        super.jinit_JObject_0();
        return this;
    }
    

    static install(service: GDPreview | null): void {
        if (JThrowable.pending !== null) return;
        GDPreview.service = service;
    }
    

    static getInstance(): GDPreview | null {
        return GDPreview.service;
    }
    

    load(path: string | null): void {
    }
    

    show_0(): void {
    }
    

    show_2(path: string | null, text: string | null): void {
    }
}

