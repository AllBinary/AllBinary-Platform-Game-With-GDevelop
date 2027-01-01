// Generated Code Do Not Modify
// package org.allbinary.game.init

class GDSwtPointer : GDPointer
{
    bool tracking_GDSwtPointer;

    GDSwtPointer@ jinit_GDSwtPointer()
    {
        this.jinit_GDPointer();
        return this;
    }
    

    void watchButtons()
    {
        SwtDisplay@ display = SwtDisplay::getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(GDSwtPointer_j1().jinit_GDSwtPointer_j1(this, display));
    }
    

    void track(SwtDisplay@ display)
    {
        if (this.tracking_GDSwtPointer || display.isDisposed()) {
            return;
        }
        this.tracking_GDSwtPointer = true;
        display.addFilter(SwtSWT::MouseDown, GDSwtPointer_j2().jinit_GDSwtPointer_j2(this));
    }
    

    void updateCursor(bool show)
    {
        SwtDisplay@ display = SwtDisplay::getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(GDSwtPointer_j3().jinit_GDSwtPointer_j3(this, display, show));
    }
    

    void updateShells(SwtDisplay@ display, bool show)
    {
        string key = "org.allbinary.game.init.GDSwtPointer";
        { auto@ jeach0 = display.getShells(); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            SwtShell@ shell = jeach0[jindex0];
            if (shell.isDisposed() || shell.getParent() !is null) {
                continue;
            }
            if (show) {
                if ((cast<SwtCursor>(shell.getData(key)) !is null)) {
                    shell.setCursor(cast<SwtCursor>(shell.getData(key + ".original")));
                }
            } else {
                if (!((cast<SwtCursor>(shell.getData(key)) !is null))) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (shell.getCursor() !is shell.getData(key)) {
                    shell.setData(key + ".original", shell.getCursor());
                    shell.setCursor(cast<SwtCursor>(shell.getData(key)));
                }
            }
        } }
    }
    

    SwtCursor@ hiddenCursor(SwtDisplay@ display, SwtShell@ shell)
    {
        SwtImageData@ image = SwtImageData().jinit_SwtImageData(16, 16, 24, SwtPaletteData().jinit_SwtPaletteData(int(0xff0000), int(0xff00), int(0xff)));
        @image.alphaData = array<int8>(256);
        SwtCursor@ hidden = SwtCursor().jinit_SwtCursor(display, image, 0, 0);
        shell.addListener(SwtSWT::Dispose, GDSwtPointer_j4().jinit_GDSwtPointer_j4(this, hidden));
        return hidden;
    }
}

class GDSwtPointer_j1 : JObjectBase, Runnable
{
    GDSwtPointer@ jouter;
    SwtDisplay@ display;

    GDSwtPointer_j1@ jinit_GDSwtPointer_j1(GDSwtPointer@ jouter, SwtDisplay@ display)
    {
        @this.jouter = jouter;
        @this.display = display;
        return this;
    }


            void run()
            {
                this.jouter.track(this.display);
            }
}

class GDSwtPointer_j2 : JObjectBase, SwtListener
{
    GDSwtPointer@ jouter;

    GDSwtPointer_j2@ jinit_GDSwtPointer_j2(GDSwtPointer@ jouter)
    {
        @this.jouter = jouter;
        return this;
    }


            void handleEvent(SwtEvent@ event)
            {
                this.jouter.recordButton(event.button);
            }
}

class GDSwtPointer_j3 : JObjectBase, Runnable
{
    GDSwtPointer@ jouter;
    SwtDisplay@ display;
    bool show;

    GDSwtPointer_j3@ jinit_GDSwtPointer_j3(GDSwtPointer@ jouter, SwtDisplay@ display, bool show)
    {
        @this.jouter = jouter;
        @this.display = display;
        this.show = show;
        return this;
    }


            void run()
            {
                this.jouter.updateShells(this.display, this.show);
            }
}

class GDSwtPointer_j4 : JObjectBase, SwtListener
{
    GDSwtPointer@ jouter;
    SwtCursor@ hidden;

    GDSwtPointer_j4@ jinit_GDSwtPointer_j4(GDSwtPointer@ jouter, SwtCursor@ hidden)
    {
        @this.jouter = jouter;
        @this.hidden = hidden;
        return this;
    }


            void handleEvent(SwtEvent@ event)
            {
                this.hidden.dispose();
            }
}

