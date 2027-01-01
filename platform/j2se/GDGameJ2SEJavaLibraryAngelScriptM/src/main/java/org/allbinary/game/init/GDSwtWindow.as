// Generated Code Do Not Modify
// package org.allbinary.game.init

class GDSwtWindow : GDWindow
{
    bool isWatching_GDSwtWindow;

    GDSwtWindow@ jinit_GDSwtWindow()
    {
        this.jinit_GDWindow();
        return this;
    }
    

    void watchClose()
    {
        SwtDisplay@ display = SwtDisplay::getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(GDSwtWindow_j1().jinit_GDSwtWindow_j1(this, display));
    }
    

    void watch(SwtDisplay@ display)
    {
        if (this.isWatching_GDSwtWindow || display.isDisposed()) {
            return;
        }
        this.isWatching_GDSwtWindow = true;
        display.addFilter(SwtSWT::Close, GDSwtWindow_j2().jinit_GDSwtWindow_j2(this));
    }
    

    void close()
    {
        SwtDisplay@ display = SwtDisplay::getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(GDSwtWindow_j3().jinit_GDSwtWindow_j3(this, display));
    }
}

namespace GDSwtWindow
{
    

    void closeShells(SwtDisplay@ display)
    {
        if (display.isDisposed()) {
            return;
        }
        SwtShell@[]@ shells = display.getShells();
        for (int index = 0; index < int(shells.length()); index++) {
            if (!shells[index].isDisposed() && shells[index].getParent() is null) {
                shells[index].dispose();
            }
        }
    }
}

class GDSwtWindow_j1 : JObjectBase, Runnable
{
    GDSwtWindow@ jouter;
    SwtDisplay@ display;

    GDSwtWindow_j1@ jinit_GDSwtWindow_j1(GDSwtWindow@ jouter, SwtDisplay@ display)
    {
        @this.jouter = jouter;
        @this.display = display;
        return this;
    }


            void run()
            {
                this.jouter.watch(this.display);
            }
}

class GDSwtWindow_j2 : JObjectBase, SwtListener
{
    GDSwtWindow@ jouter;

    GDSwtWindow_j2@ jinit_GDSwtWindow_j2(GDSwtWindow@ jouter)
    {
        @this.jouter = jouter;
        return this;
    }


            void handleEvent(SwtEvent@ event)
            {
                if (!((cast<SwtShell>(event.widget) !is null))) {
                    return;
                }
                SwtShell@ shell = cast<SwtShell>(event.widget);
                if (shell.getParent() !is null || GDProjectEditor::getInstance().mayClose()) {
                    return;
                }
                event.doit = false;
                event.type = SwtSWT::None;
                if (shell.getMinimized()) {
                    shell.setMinimized(false);
                }
                shell.setActive();
            }
}

class GDSwtWindow_j3 : JObjectBase, Runnable
{
    GDSwtWindow@ jouter;
    SwtDisplay@ display;

    GDSwtWindow_j3@ jinit_GDSwtWindow_j3(GDSwtWindow@ jouter, SwtDisplay@ display)
    {
        @this.jouter = jouter;
        @this.display = display;
        return this;
    }


            void run()
            {
                GDSwtWindow::closeShells(this.display);
            }
}

