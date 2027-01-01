// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
::GDTextInputFocus <- class(::JObject) {
    static jclassname = "GDTextInputFocus";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDTextInputFocus"];

    function initFields_GDTextInputFocus() {
    }

    function jinit_GDTextInputFocus_0() {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTextInputFocus();
        return this;
    }
    function staticGet_KEY_NONE() {
        if (!("GDTextInputFocus.KEY_NONE" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_NONE"] <- 0;
        return ::jstatic["GDTextInputFocus.KEY_NONE"];
    }
    function staticSet_KEY_NONE(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_NONE"] <- value;
        return value;
    };
    function staticGet_KEY_BACKSPACE() {
        if (!("GDTextInputFocus.KEY_BACKSPACE" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_BACKSPACE"] <- 1;
        return ::jstatic["GDTextInputFocus.KEY_BACKSPACE"];
    }
    function staticSet_KEY_BACKSPACE(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_BACKSPACE"] <- value;
        return value;
    };
    function staticGet_KEY_DELETE() {
        if (!("GDTextInputFocus.KEY_DELETE" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_DELETE"] <- 2;
        return ::jstatic["GDTextInputFocus.KEY_DELETE"];
    }
    function staticSet_KEY_DELETE(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_DELETE"] <- value;
        return value;
    };
    function staticGet_KEY_LEFT() {
        if (!("GDTextInputFocus.KEY_LEFT" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_LEFT"] <- 3;
        return ::jstatic["GDTextInputFocus.KEY_LEFT"];
    }
    function staticSet_KEY_LEFT(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_LEFT"] <- value;
        return value;
    };
    function staticGet_KEY_RIGHT() {
        if (!("GDTextInputFocus.KEY_RIGHT" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_RIGHT"] <- 4;
        return ::jstatic["GDTextInputFocus.KEY_RIGHT"];
    }
    function staticSet_KEY_RIGHT(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_RIGHT"] <- value;
        return value;
    };
    function staticGet_KEY_HOME() {
        if (!("GDTextInputFocus.KEY_HOME" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_HOME"] <- 5;
        return ::jstatic["GDTextInputFocus.KEY_HOME"];
    }
    function staticSet_KEY_HOME(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_HOME"] <- value;
        return value;
    };
    function staticGet_KEY_END() {
        if (!("GDTextInputFocus.KEY_END" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_END"] <- 6;
        return ::jstatic["GDTextInputFocus.KEY_END"];
    }
    function staticSet_KEY_END(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_END"] <- value;
        return value;
    };
    function staticGet_KEY_ENTER() {
        if (!("GDTextInputFocus.KEY_ENTER" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_ENTER"] <- 7;
        return ::jstatic["GDTextInputFocus.KEY_ENTER"];
    }
    function staticSet_KEY_ENTER(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_ENTER"] <- value;
        return value;
    };
    function staticGet_KEY_ESCAPE() {
        if (!("GDTextInputFocus.KEY_ESCAPE" in ::jstatic)) ::jstatic["GDTextInputFocus.KEY_ESCAPE"] <- 8;
        return ::jstatic["GDTextInputFocus.KEY_ESCAPE"];
    }
    function staticSet_KEY_ESCAPE(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.KEY_ESCAPE"] <- value;
        return value;
    };
    function staticGet_service() {
        if (::GDTextInputFocus.jclinitstate[0] != 3) {
            ::jclinit(::GDTextInputFocus);
            if (!("GDTextInputFocus.service" in ::jstatic)) {
                ::jstatic["GDTextInputFocus.service"] <- null;
                ::jstatic["GDTextInputFocus.service"] <- ::GDTextInputFocus().jinit_GDTextInputFocus_0();
            }
        }
        return ::jstatic["GDTextInputFocus.service"];
    }
    function staticSet_service(value) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::jstatic["GDTextInputFocus.service"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDTextInputFocus, ["KEY_NONE", "KEY_BACKSPACE", "KEY_DELETE", "KEY_LEFT", "KEY_RIGHT", "KEY_HOME", "KEY_END", "KEY_ENTER", "KEY_ESCAPE", "service"]);
    }
    

    function install_1(service) {
        if (::GDTextInputFocus.jclinitstate[0] != 3) ::jclinit(::GDTextInputFocus);
        ::GDTextInputFocus.staticSet_service(service);
    }
    

    function getInstance_0() {
        return ::GDTextInputFocus.staticGet_service();
    }
    

    function focus_1(layer) {
        layer.getDimensionalBehavior_0().getAnimationBehavior_0().setFocus_1(true);
    }
    

    function click_2(layer, inside) {
        layer.getDimensionalBehavior_0().getAnimationBehavior_0().setFocus_1(inside);
    }
    

    function submissions_1(layer) {
        return 0;
    }
    

    function press_2(layer, x) {
    }
    

    function key_4(key, character, isShift, isControl) {
        return false;
    }
    

    function copy_1(isCut) {
        return "";
    }
    

    function paste_1(text) {
        return false;
    }
}


