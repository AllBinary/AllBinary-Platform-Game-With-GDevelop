// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.logic.io.file.FileSystem

// Host capability for the synchronous, single-directory GDevelop action. 
@global export class GDDirectories extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDDirectories";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDDirectories.jclinitDone) return;
        const jsaved = JThrowable.take(); GDDirectories.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDDirectories.jclinitDone = true;
        GDDirectories.jclinit_service(); if (JThrowable.pending !== null) return;
    }
    @lazy static readonly OK: string | null = "ok";
    @lazy static readonly ERROR: string | null = "error";
    @lazy static jv_service: GDDirectories | null = null;
    static get service(): GDDirectories | null {
        GDDirectories.jclinit();
        return GDDirectories.jv_service;
    }
    static set service(value: GDDirectories | null) {
        GDDirectories.jclinit();
        GDDirectories.jv_service = value;
    }
    static jclinit_service(): void {
        GDDirectories.jv_service = new GDDirectories().jinit_GDDirectories_0();
    }

    jinit_GDDirectories_0(): GDDirectories {
        super.jinit_JObject_0();
        return this;
    }
    

    static install(service: GDDirectories | null): void {
        if (JThrowable.pending !== null) return;
        GDDirectories.service = service;
    }
    

    static getInstance(): GDDirectories | null {
        return GDDirectories.service;
    }
    

    desktopPath(): string | null {
        if (JThrowable.pending !== null) return null;
        return FileSystem.DesktopPath();
    }
    

    documentsPath(): string | null {
        return "";
    }
    

    makeDirectory(path: string | null): bool {
        return false;
    }
}

