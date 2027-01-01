// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to ask before the window of the program closes. A host without it closes at once. 
::GDWindow <- class(::JObject) {
    static jclassname = "GDWindow";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDWindow"];

    function initFields_GDWindow() {
    }

    function jinit_GDWindow_0() {
        if (::GDWindow.jclinitstate[0] != 3) ::jclinit(::GDWindow);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWindow();
        return this;
    }
    function staticGet_instance() {
        if (::GDWindow.jclinitstate[0] != 3) {
            ::jclinit(::GDWindow);
            if (!("GDWindow.instance" in ::jstatic)) {
                ::jstatic["GDWindow.instance"] <- null;
                ::jstatic["GDWindow.instance"] <- ::GDWindow().jinit_GDWindow_0();
            }
        }
        return ::jstatic["GDWindow.instance"];
    }
    function staticSet_instance(value) {
        if (::GDWindow.jclinitstate[0] != 3) ::jclinit(::GDWindow);
        ::jstatic["GDWindow.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDWindow, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDWindow.staticGet_instance();
    }
    

    function install_1(window) {
        if (::GDWindow.jclinitstate[0] != 3) ::jclinit(::GDWindow);
        ::GDWindow.staticSet_instance(window);
    }
    

    function watchClose_0() {
    }
    

    function close_0() {
    }
}


