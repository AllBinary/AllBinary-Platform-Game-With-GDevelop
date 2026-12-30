// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Capture the game's published frame through the current rendering backend. 
::GDScreenshot <- class(::JObject) {
    static jclassname = "GDScreenshot";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDScreenshot"];

    function initFields_GDScreenshot() {
    }

    function jinit_GDScreenshot_0() {
        if (::GDScreenshot.jclinitstate[0] != 3) ::jclinit(::GDScreenshot);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDScreenshot();
        return this;
    }
    function staticGet_backend() {
        if (::GDScreenshot.jclinitstate[0] != 3) {
            ::jclinit(::GDScreenshot);
            if (!("GDScreenshot.backend" in ::jstatic)) {
                ::jstatic["GDScreenshot.backend"] <- null;
                ::jstatic["GDScreenshot.backend"] <- ::GDScreenshot().jinit_GDScreenshot_0();
            }
        }
        return ::jstatic["GDScreenshot.backend"];
    }
    function staticSet_backend(value) {
        if (::GDScreenshot.jclinitstate[0] != 3) ::jclinit(::GDScreenshot);
        ::jstatic["GDScreenshot.backend"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDScreenshot, ["backend"]);
    }
    

    function install_1(service) {
        if (::GDScreenshot.jclinitstate[0] != 3) ::jclinit(::GDScreenshot);
        ::GDScreenshot.staticSet_backend(service);
    }
    

    function getInstance_0() {
        return ::GDScreenshot.staticGet_backend();
    }
    

    function desktopPath_0() {
        return ::File().jinit_File_2(::System.getProperty_1("user.home"), "Desktop").getPath_0();
    }
    

    function save_1(filename) {
        throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1("No screenshot backend installed");
    }
}


