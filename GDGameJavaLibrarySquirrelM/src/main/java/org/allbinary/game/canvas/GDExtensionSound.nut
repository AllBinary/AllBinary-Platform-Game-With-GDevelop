// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Literal audio referenced only by extension events has no scene-specific factory. 
class GDExtensionSound extends ::CompositeSound {
    static jclassname = "GDExtensionSound";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDExtensionSound() {
    }
    

    function jinit_GDExtensionSound_1(fileName) {
        base.jinit_CompositeSound_1(("resource:/wav/" + fileName));
        this.initFields_GDExtensionSound();
        return this;
    }
}


