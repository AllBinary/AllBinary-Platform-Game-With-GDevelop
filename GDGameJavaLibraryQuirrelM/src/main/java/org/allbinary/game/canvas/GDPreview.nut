// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
::GDPreview <- class(::JObject) {
    static jclassname = "GDPreview";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDPreview"];

    function initFields_GDPreview() {
    }

    function jinit_GDPreview_0() {
        if (::GDPreview.jclinitstate[0] != 3) ::jclinit(::GDPreview);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPreview();
        return this;
    }
    function staticGet_service() {
        if (::GDPreview.jclinitstate[0] != 3) {
            ::jclinit(::GDPreview);
            if (!("GDPreview.service" in ::jstatic)) {
                ::jstatic["GDPreview.service"] <- null;
                ::jstatic["GDPreview.service"] <- ::GDPreview().jinit_GDPreview_0();
            }
        }
        return ::jstatic["GDPreview.service"];
    }
    function staticSet_service(value) {
        if (::GDPreview.jclinitstate[0] != 3) ::jclinit(::GDPreview);
        ::jstatic["GDPreview.service"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDPreview, ["service"]);
    }
    

    function install_1(service) {
        if (::GDPreview.jclinitstate[0] != 3) ::jclinit(::GDPreview);
        ::GDPreview.staticSet_service(service);
    }
    

    function getInstance_0() {
        return ::GDPreview.staticGet_service();
    }
    

    function load_1(path) {
    }
    

    function show_0() {
    }
    

    function show_2(path, text) {
    }
}


