// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability for the synchronous, single-directory GDevelop action. 
::GDDirectories <- class(::JObject) {
    static jclassname = "GDDirectories";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDDirectories"];

    function initFields_GDDirectories() {
    }

    function jinit_GDDirectories_0() {
        if (::GDDirectories.jclinitstate[0] != 3) ::jclinit(::GDDirectories);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDirectories();
        return this;
    }
    function staticGet_OK() {
        if (!("GDDirectories.OK" in ::jstatic)) ::jstatic["GDDirectories.OK"] <- "ok";
        return ::jstatic["GDDirectories.OK"];
    }
    function staticSet_OK(value) {
        if (::GDDirectories.jclinitstate[0] != 3) ::jclinit(::GDDirectories);
        ::jstatic["GDDirectories.OK"] <- value;
        return value;
    };
    function staticGet_ERROR() {
        if (!("GDDirectories.ERROR" in ::jstatic)) ::jstatic["GDDirectories.ERROR"] <- "error";
        return ::jstatic["GDDirectories.ERROR"];
    }
    function staticSet_ERROR(value) {
        if (::GDDirectories.jclinitstate[0] != 3) ::jclinit(::GDDirectories);
        ::jstatic["GDDirectories.ERROR"] <- value;
        return value;
    };
    function staticGet_service() {
        if (::GDDirectories.jclinitstate[0] != 3) {
            ::jclinit(::GDDirectories);
            if (!("GDDirectories.service" in ::jstatic)) {
                ::jstatic["GDDirectories.service"] <- null;
                ::jstatic["GDDirectories.service"] <- ::GDDirectories().jinit_GDDirectories_0();
            }
        }
        return ::jstatic["GDDirectories.service"];
    }
    function staticSet_service(value) {
        if (::GDDirectories.jclinitstate[0] != 3) ::jclinit(::GDDirectories);
        ::jstatic["GDDirectories.service"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDDirectories, ["OK", "ERROR", "service"]);
    }
    

    function install_1(service) {
        if (::GDDirectories.jclinitstate[0] != 3) ::jclinit(::GDDirectories);
        ::GDDirectories.staticSet_service(service);
    }
    

    function getInstance_0() {
        return ::GDDirectories.staticGet_service();
    }
    

    function desktopPath_0() {
        return ::FileSystem.DesktopPath_0();
    }
    

    function documentsPath_0() {
        return "";
    }
    

    function makeDirectory_1(path) {
        return false;
    }
}


