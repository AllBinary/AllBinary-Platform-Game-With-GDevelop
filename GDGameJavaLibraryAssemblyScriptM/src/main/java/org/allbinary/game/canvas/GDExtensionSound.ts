// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.media.audio.CompositeSound

// Literal audio referenced only by extension events has no scene-specific factory. 
@global export class GDExtensionSound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDExtensionSound";
    }
    

    jinit_GDExtensionSound_1(fileName: string | null): GDExtensionSound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1(jstr("resource:/wav/") + jstr(fileName));
        return this;
    }
}

