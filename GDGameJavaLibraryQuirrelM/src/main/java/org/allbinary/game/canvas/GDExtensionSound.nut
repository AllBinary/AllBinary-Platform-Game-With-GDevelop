// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Literal audio referenced only by extension events has no scene-specific factory. 
::GDExtensionSound <- class(::CompositeSound) {
    static jclassname = "GDExtensionSound";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDExtensionSound() {
    }
    

    function jinit_GDExtensionSound_1(fileName) {
        ::CompositeSound.jinit_CompositeSound_1.call(this, ("resource:/wav/" + fileName));
        this.initFields_GDExtensionSound();
        return this;
    }
}


