// Generated Code Do Not Modify
// package org.allbinary.game.init

::GDSwtClipboard <- class(::GDClipboard) {
    static jclassname = "GDSwtClipboard";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    isWatching = false;

    function initFields_GDSwtClipboard() {
        ;
    }

    function jinit_GDSwtClipboard_0() {
        ::GDClipboard.jinit_GDClipboard_0.call(this);
        this.initFields_GDSwtClipboard();
        return this;
    }
    

    function watchPaste_0() {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1().jinit_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1_2(display, this));
    }
    

    function watch_1(display) {
        if ((this.isWatching || display.isDisposed_0())) {
            return;
        }
        this.isWatching = true;
        display.addFilter_2(::SWT.staticGet_KeyDown(), ::GDSwtClipboard_GDSwtClipboard_Anon_watch_1().jinit_GDSwtClipboard_GDSwtClipboard_Anon_watch_1_1(display));
    }
    

    function isTaken_2(display, event) {
        local keys = (event.stateMask & ::SWT.staticGet_MODIFIER_MASK());
        local isControl = ((keys == ::SWT.staticGet_MOD1()) || (keys == ((::SWT.staticGet_MOD1() | ::SWT.staticGet_SHIFT()))));
        if ((((keys == ::SWT.staticGet_MOD1()) && (event.keyCode == 'v')) || ((keys == ::SWT.staticGet_SHIFT()) && (event.keyCode == ::SWT.staticGet_INSERT())))) {
            return ::GDSwtClipboard.paste_1(display);
        }
        if (((keys == ::SWT.staticGet_MOD1()) && (((event.keyCode == 'c') || (event.keyCode == 'x'))))) {
            local text = ::GDTextInputFocus.getInstance_0().copy_1((event.keyCode == 'x'));
            if ((::jcall(text, "length_0") > 0)) {
                ::GDSwtClipboard.copy_2(display, text);
                return true;
            }
        }
        local typed = (((isControl && (event.keyCode > 31)) && (event.keyCode < 127)) ? ::jchar(event.keyCode) : event.character);
        return ::GDTextInputFocus.getInstance_0().key_4(::GDSwtClipboard.key_1(event.keyCode), (((typed < 32) || (typed == 127)) ? ::jchar(0) : typed), (((keys & ::SWT.staticGet_SHIFT())) != 0), isControl);
    }
    

    function key_1(code) {
        if ((code == ::SWT.staticGet_BS())) {
            return ::GDTextInputFocus.staticGet_KEY_BACKSPACE();
        }
        if ((code == ::SWT.staticGet_DEL())) {
            return ::GDTextInputFocus.staticGet_KEY_DELETE();
        }
        if ((code == ::SWT.staticGet_ARROW_LEFT())) {
            return ::GDTextInputFocus.staticGet_KEY_LEFT();
        }
        if ((code == ::SWT.staticGet_ARROW_RIGHT())) {
            return ::GDTextInputFocus.staticGet_KEY_RIGHT();
        }
        if ((code == ::SWT.staticGet_HOME())) {
            return ::GDTextInputFocus.staticGet_KEY_HOME();
        }
        if ((code == ::SWT.staticGet_END())) {
            return ::GDTextInputFocus.staticGet_KEY_END();
        }
        if (((code == ::SWT.staticGet_CR()) || (code == ::SWT.staticGet_KEYPAD_CR()))) {
            return ::GDTextInputFocus.staticGet_KEY_ENTER();
        }
        return ((code == ::SWT.staticGet_ESC()) ? ::GDTextInputFocus.staticGet_KEY_ESCAPE() : ::GDTextInputFocus.staticGet_KEY_NONE());
    }
    

    function copy_2(display, text) {
        local clipboard = ::Clipboard().jinit_Clipboard_1(display);
        local jthrown0 = null;
        try {
            try {
            clipboard.setContents_2([text], [::TextTransfer.getInstance_0()]);
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            clipboard.dispose_0();
        if (jthrown0 != null) throw jthrown0;
    }
    

    function paste_1(display) {
        local clipboard = ::Clipboard().jinit_Clipboard_1(display);
        local jthrown1 = null; local jfin1 = null; local jret1 = null;
        try {
            try {
            local text = clipboard.getContents_1(::TextTransfer.getInstance_0());
            { jret1 = ::GDTextInputFocus.getInstance_0().paste_1(((text == null) ? "" : ::jcall(text, "toString_0"))); jfin1 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            if (jfinally1 != ::jfinallyjump) jthrown1 = jfinally1;
        }
            clipboard.dispose_0();
        if (jthrown1 != null) throw jthrown1;
        if (jfin1 != null) {
            if (jfin1 == "r:") return jret1;
        }
    }
}

::GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1 <- class(::JObject) {
    static jclassname = "GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    display = null;
    jouter = null;

    function initFields_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1() {
            ;
            ;
    }
        

        function jinit_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1_2(display, jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtClipboard_GDSwtClipboard_Anon_watchPaste_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            this.jouter.watch_1(this.display);
        }
}

::GDSwtClipboard_GDSwtClipboard_Anon_watch_1 <- class(::Listener) {
    static jclassname = "GDSwtClipboard_GDSwtClipboard_Anon_watch_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    display = null;

    function initFields_GDSwtClipboard_GDSwtClipboard_Anon_watch_1() {
            ;
    }
        

        function jinit_GDSwtClipboard_GDSwtClipboard_Anon_watch_1_1(display) {
            ::Listener.jinit_Listener_0.call(this);
            this.initFields_GDSwtClipboard_GDSwtClipboard_Anon_watch_1();
            this.display = display;
            return this;
        }
        

        function handleEvent_1(event) {
            if (::GDSwtClipboard.isTaken_2(this.display, event)) {
                event.type_ = ::SWT.staticGet_None();
                event.doit = false;
            }
        }
}


