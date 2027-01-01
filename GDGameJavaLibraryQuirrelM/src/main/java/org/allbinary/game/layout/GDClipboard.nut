// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
::GDClipboard <- class(::JObject) {
    static jclassname = "GDClipboard";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDClipboard"];

    function initFields_GDClipboard() {
    }

    function jinit_GDClipboard_0() {
        if (::GDClipboard.jclinitstate[0] != 3) ::jclinit(::GDClipboard);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDClipboard();
        return this;
    }
    function staticGet_instance() {
        if (::GDClipboard.jclinitstate[0] != 3) {
            ::jclinit(::GDClipboard);
            if (!("GDClipboard.instance" in ::jstatic)) {
                ::jstatic["GDClipboard.instance"] <- null;
                ::jstatic["GDClipboard.instance"] <- ::GDClipboard().jinit_GDClipboard_0();
            }
        }
        return ::jstatic["GDClipboard.instance"];
    }
    function staticSet_instance(value) {
        if (::GDClipboard.jclinitstate[0] != 3) ::jclinit(::GDClipboard);
        ::jstatic["GDClipboard.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDClipboard, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDClipboard.staticGet_instance();
    }
    

    function install_1(clipboard) {
        if (::GDClipboard.jclinitstate[0] != 3) ::jclinit(::GDClipboard);
        ::GDClipboard.staticSet_instance(clipboard);
    }
    

    function watchPaste_0() {
    }
}


