// Generated Code Do Not Modify
// package org.allbinary.game.init

::GDSwtPointer <- class(::GDPointer) {
    static jclassname = "GDSwtPointer";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    tracking = false;

    function initFields_GDSwtPointer() {
        ;
    }

    function jinit_GDSwtPointer_0() {
        ::GDPointer.jinit_GDPointer_0.call(this);
        this.initFields_GDSwtPointer();
        return this;
    }
    

    function watchButtons_0() {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::GDSwtPointer_GDSwtPointer_Anon_watchButtons_1().jinit_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1_2(display, this));
    }
    

    function track_1(display) {
        if ((this.tracking || display.isDisposed_0())) {
            return;
        }
        this.tracking = true;
        display.addFilter_2(::SWT.staticGet_MouseDown(), ::GDSwtPointer_GDSwtPointer_Anon_track_1().jinit_GDSwtPointer_GDSwtPointer_Anon_track_1_1(this));
    }
    

    function updateCursor_1(show) {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::GDSwtPointer_GDSwtPointer_Anon_updateCursor_1().jinit_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1_3(display, show, this));
    }
    

    function updateShells_2(display, show) {
        local key = ::jcall("org.allbinary.game.init.GDSwtPointer", "getName_0");
        foreach (shell in ::jforeach(display.getShells_0())) {
            if ((shell.isDisposed_0() || (shell.getParent_0() != null))) {
                continue;
            }
            if (show) {
                if (::jinstanceof(shell.getData_1(key), "Cursor")) {
                    shell.setCursor_1(shell.getData_1((key + ".original")));
                }
            } else {
                if (!(::jinstanceof(shell.getData_1(key), "Cursor"))) {
                    shell.setData_2(key, this.hiddenCursor_2(display, shell));
                }
                if ((shell.getCursor_0() != shell.getData_1(key))) {
                    shell.setData_2((key + ".original"), shell.getCursor_0());
                    shell.setCursor_1(shell.getData_1(key));
                }
            }
        }
    }
    

    function hiddenCursor_2(display, shell) {
        local image = ::ImageData().jinit_ImageData_4(16, 16, 24, ::PaletteData().jinit_PaletteData_3(0xff0000, 0xff00, 0xff));
        image.alphaData = ::jnewarray(256, 0);
        local hidden = ::Cursor().jinit_Cursor_4(display, image, 0, 0);
        shell.addListener_2(::SWT.staticGet_Dispose(), ::GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1().jinit_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1_1(hidden));
        return hidden;
    }
}

::GDSwtPointer_GDSwtPointer_Anon_watchButtons_1 <- class(::JObject) {
    static jclassname = "GDSwtPointer_GDSwtPointer_Anon_watchButtons_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    display = null;
    jouter = null;

    function initFields_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1() {
            ;
            ;
    }
        

        function jinit_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1_2(display, jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtPointer_GDSwtPointer_Anon_watchButtons_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            this.jouter.track_1(this.display);
        }
}

::GDSwtPointer_GDSwtPointer_Anon_track_1 <- class(::Listener) {
    static jclassname = "GDSwtPointer_GDSwtPointer_Anon_track_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GDSwtPointer_GDSwtPointer_Anon_track_1() {
            ;
    }
        

        function jinit_GDSwtPointer_GDSwtPointer_Anon_track_1_1(jouter) {
            ::Listener.jinit_Listener_0.call(this);
            this.initFields_GDSwtPointer_GDSwtPointer_Anon_track_1();
            this.jouter = jouter;
            return this;
        }
        

        function handleEvent_1(event) {
            this.jouter.recordButton_1(event.button);
        }
}

::GDSwtPointer_GDSwtPointer_Anon_updateCursor_1 <- class(::JObject) {
    static jclassname = "GDSwtPointer_GDSwtPointer_Anon_updateCursor_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    display = null;
    show = false;
    jouter = null;

    function initFields_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1() {
            ;
            ;
            ;
    }
        

        function jinit_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1_3(display, show, jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtPointer_GDSwtPointer_Anon_updateCursor_1();
            this.display = display;
            this.show = show;
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            this.jouter.updateShells_2(this.display, this.show);
        }
}

::GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1 <- class(::Listener) {
    static jclassname = "GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    hidden = null;

    function initFields_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1() {
            ;
    }
        

        function jinit_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1_1(hidden) {
            ::Listener.jinit_Listener_0.call(this);
            this.initFields_GDSwtPointer_GDSwtPointer_Anon_hiddenCursor_1();
            this.hidden = hidden;
            return this;
        }
        

        function handleEvent_1(event) {
            this.hidden.dispose_0();
        }
}


