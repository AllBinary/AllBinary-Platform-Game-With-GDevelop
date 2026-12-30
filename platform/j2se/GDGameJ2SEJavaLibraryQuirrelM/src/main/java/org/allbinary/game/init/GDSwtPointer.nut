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
        display.asyncExec_1(::jlambda(this, function() {
            if ((this.tracking || display.isDisposed_0())) {
                return;
            }
            this.tracking = true;
            display.addFilter_2(::SWT.staticGet_MouseDown(), ::jlambda(this, function(event) { return this.recordButton_1(event.button); }));
        }));
    }
    

    function updateCursor_1(show) {
        local display = ::EclipseDisplay.getDefault_0();
        if (display.isDisposed_0()) {
            return;
        }
        display.asyncExec_1(::jlambda(this, function() {
            foreach (shell in ::jforeach(display.getShells_0())) {
                if ((shell.isDisposed_0() || (shell.getParent_0() != null))) {
                    continue;
                }
                local key = ::jcall("org.allbinary.game.init.GDSwtPointer", "getName_0");
                if (show) {
                    if (::jinstanceof(shell.getData_1(key), "Cursor")) {
                        shell.setCursor_1(shell.getData_1((key + ".original")));
                    }
                } else {
                    if (!(::jinstanceof(shell.getData_1(key), "Cursor"))) {
                        local image = ::ImageData().jinit_ImageData_4(16, 16, 24, ::PaletteData().jinit_PaletteData_3(0xff0000, 0xff00, 0xff));
                        image.alphaData = ::jnewarray(256, 0);
                        local hidden = ::Cursor().jinit_Cursor_4(display, image, 0, 0);
                        shell.setData_2(key, hidden);
                        shell.addListener_2(::SWT.staticGet_Dispose(), ::jlambda(this, function(event) { return hidden.dispose_0(); }));
                    }
                    if ((shell.getCursor_0() != shell.getData_1(key))) {
                        shell.setData_2((key + ".original"), shell.getCursor_0());
                        shell.setCursor_1(shell.getData_1(key));
                    }
                }
            }
        }));
    }
}


