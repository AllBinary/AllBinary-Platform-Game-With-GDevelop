// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
::GDProjectEditor <- class(::JObject) {
    static jclassname = "GDProjectEditor";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDProjectEditor"];

    function initFields_GDProjectEditor() {
    }

    function jinit_GDProjectEditor_0() {
        if (::GDProjectEditor.jclinitstate[0] != 3) ::jclinit(::GDProjectEditor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDProjectEditor();
        return this;
    }
    function staticGet_service() {
        if (::GDProjectEditor.jclinitstate[0] != 3) {
            ::jclinit(::GDProjectEditor);
            if (!("GDProjectEditor.service" in ::jstatic)) {
                ::jstatic["GDProjectEditor.service"] <- null;
                ::jstatic["GDProjectEditor.service"] <- ::GDProjectEditor().jinit_GDProjectEditor_0();
            }
        }
        return ::jstatic["GDProjectEditor.service"];
    }
    function staticSet_service(value) {
        if (::GDProjectEditor.jclinitstate[0] != 3) ::jclinit(::GDProjectEditor);
        ::jstatic["GDProjectEditor.service"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDProjectEditor, ["service"]);
    }
    

    function install_1(service) {
        if (::GDProjectEditor.jclinitstate[0] != 3) ::jclinit(::GDProjectEditor);
        ::GDProjectEditor.staticSet_service(service);
    }
    

    function getInstance_0() {
        return ::GDProjectEditor.staticGet_service();
    }
    

    function run_2(command, argument) {
        return "";
    }
    

    function text_3(part, row, key) {
        return "";
    }
    

    function number_3(part, row, key) {
        return 0;
    }
    

    function mayClose_0() {
        return true;
    }
    

    function paintPart_6(graphics, part, x, y, width, height) {
    }
}


