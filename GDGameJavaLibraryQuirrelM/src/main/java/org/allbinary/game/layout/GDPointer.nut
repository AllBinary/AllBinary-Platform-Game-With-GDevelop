// Generated Code Do Not Modify
// package org.allbinary.game.layout

::GDPointer <- class(::JObject) {
    static jclassname = "GDPointer";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDPointer"];
    visible = false;
    latestButton = 0;
    rightPresses = 0;

    function initFields_GDPointer() {
        this.visible = true;
        this.latestButton = 1;
        ;
    }

    function jinit_GDPointer_0() {
        if (::GDPointer.jclinitstate[0] != 3) ::jclinit(::GDPointer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPointer();
        return this;
    }
    function staticGet_instance() {
        if (::GDPointer.jclinitstate[0] != 3) {
            ::jclinit(::GDPointer);
            if (!("GDPointer.instance" in ::jstatic)) {
                ::jstatic["GDPointer.instance"] <- null;
                ::jstatic["GDPointer.instance"] <- ::GDPointer().jinit_GDPointer_0();
            }
        }
        return ::jstatic["GDPointer.instance"];
    }
    function staticSet_instance(value) {
        if (::GDPointer.jclinitstate[0] != 3) ::jclinit(::GDPointer);
        ::jstatic["GDPointer.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDPointer, ["instance"]);
    }
    

    function watchButtons_0() {
    }
    

    function recordButton_1(button) {
        if ((button == 3)) {
            this.rightPresses = ::jint(this.rightPresses + 1);
        }
        this.latestButton = button;
    }
    

    function rightPresses_0() {
        return this.rightPresses;
    }
    

    function latestButton_0() {
        return this.latestButton;
    }
    

    function getInstance_0() {
        return ::GDPointer.staticGet_instance();
    }
    

    function install_1(pointer) {
        if (::GDPointer.jclinitstate[0] != 3) ::jclinit(::GDPointer);
        ::GDPointer.staticSet_instance(pointer);
    }
    

    function setVisible_1(show) {
        if ((this.visible != show)) {
            this.visible = show;
            this.updateCursor_1(show);
        }
    }
    

    function updateCursor_1(show) {
    }
}


