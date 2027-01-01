// Generated Code Do Not Modify
// package org.allbinary.game.init

::GDSwtWindow <- class(::GDWindow) {
    static jclassname = "GDSwtWindow";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    isWatching = false;

    function initFields_GDSwtWindow() {
        ;
    }

    function jinit_GDSwtWindow_0() {
        ::GDWindow.jinit_GDWindow_0.call(this);
        this.initFields_GDSwtWindow();
        return this;
    }
    

    function watchClose_0() {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::GDSwtWindow_GDSwtWindow_Anon_watchClose_1().jinit_GDSwtWindow_GDSwtWindow_Anon_watchClose_1_2(display, this));
    }
    

    function watch_1(display) {
        if ((this.isWatching || display.isDisposed_0())) {
            return;
        }
        this.isWatching = true;
        display.addFilter_2(::SWT.staticGet_Close(), ::GDSwtWindow_GDSwtWindow_Anon_watch_1().jinit_GDSwtWindow_GDSwtWindow_Anon_watch_1_0());
    }
    

    function close_0() {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::GDSwtWindow_GDSwtWindow_Anon_close_1().jinit_GDSwtWindow_GDSwtWindow_Anon_close_1_1(display));
    }
    

    function closeShells_1(display) {
        if (display.isDisposed_0()) {
            return;
        }
        local shells = display.getShells_0();
        for (local index = 0; (index < shells.len()); index++) {
            if ((!shells[index].isDisposed_0() && (shells[index].getParent_0() == null))) {
                shells[index].dispose_0();
            }
        }
    }
}

::GDSwtWindow_GDSwtWindow_Anon_watchClose_1 <- class(::JObject) {
    static jclassname = "GDSwtWindow_GDSwtWindow_Anon_watchClose_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    display = null;
    jouter = null;

    function initFields_GDSwtWindow_GDSwtWindow_Anon_watchClose_1() {
            ;
            ;
    }
        

        function jinit_GDSwtWindow_GDSwtWindow_Anon_watchClose_1_2(display, jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtWindow_GDSwtWindow_Anon_watchClose_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            this.jouter.watch_1(this.display);
        }
}

::GDSwtWindow_GDSwtWindow_Anon_watch_1 <- class(::Listener) {
    static jclassname = "GDSwtWindow_GDSwtWindow_Anon_watch_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_GDSwtWindow_GDSwtWindow_Anon_watch_1() {
    }
        

        function jinit_GDSwtWindow_GDSwtWindow_Anon_watch_1_0() {
            ::Listener.jinit_Listener_0.call(this);
            this.initFields_GDSwtWindow_GDSwtWindow_Anon_watch_1();
            return this;
        }
        

        function handleEvent_1(event) {
            if (!(::jinstanceof(event.widget, "Shell"))) {
                return;
            }
            local shell = event.widget;
            if (((shell.getParent_0() != null) || ::GDProjectEditor.getInstance_0().mayClose_0())) {
                return;
            }
            event.doit = false;
            event.type_ = ::SWT.staticGet_None();
            if (shell.getMinimized_0()) {
                shell.setMinimized_1(false);
            }
            shell.setActive_0();
        }
}

::GDSwtWindow_GDSwtWindow_Anon_close_1 <- class(::JObject) {
    static jclassname = "GDSwtWindow_GDSwtWindow_Anon_close_1";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " Runnable ";
    display = null;

    function initFields_GDSwtWindow_GDSwtWindow_Anon_close_1() {
            ;
    }
        

        function jinit_GDSwtWindow_GDSwtWindow_Anon_close_1_1(display) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtWindow_GDSwtWindow_Anon_close_1();
            this.display = display;
            return this;
        }
        

        function run_0() {
            ::GDSwtWindow.closeShells_1(this.display);
        }
}


