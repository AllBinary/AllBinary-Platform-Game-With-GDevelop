// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
@global export class GDProjectEditor extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDProjectEditor";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDProjectEditor.jclinitDone) return;
        const jsaved = JThrowable.take(); GDProjectEditor.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDProjectEditor.jclinitDone = true;
        GDProjectEditor.jclinit_service(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_service: GDProjectEditor | null = null;
    static get service(): GDProjectEditor | null {
        GDProjectEditor.jclinit();
        return GDProjectEditor.jv_service;
    }
    static set service(value: GDProjectEditor | null) {
        GDProjectEditor.jclinit();
        GDProjectEditor.jv_service = value;
    }
    static jclinit_service(): void {
        GDProjectEditor.jv_service = new GDProjectEditor().jinit_GDProjectEditor_0();
    }

    jinit_GDProjectEditor_0(): GDProjectEditor {
        super.jinit_JObject_0();
        return this;
    }
    

    static install(service: GDProjectEditor | null): void {
        if (JThrowable.pending !== null) return;
        GDProjectEditor.service = service;
    }
    

    static getInstance(): GDProjectEditor | null {
        return GDProjectEditor.service;
    }
    

    run(command: string | null, argument: string | null): string | null {
        return "";
    }
    

    text(part: string | null, row: i32, key: string | null): string | null {
        return "";
    }
    

    number(part: string | null, row: i32, key: string | null): i32 {
        return 0;
    }
    

    mayClose(): bool {
        return true;
    }
    

    paintPart(graphics: Graphics | null, part: string | null, x: i32, y: i32, width: i32, height: i32): void {
    }
}

