// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtWindow;

import jall;
static import org_allbinary_game_canvas_GDProjectEditor;
static import org_allbinary_game_layout_GDWindow;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_widgets_Display;
static import org_eclipse_swt_widgets_Event;
static import org_eclipse_swt_widgets_Listener;
static import org_eclipse_swt_widgets_Shell;

final class GDSwtWindow : org_allbinary_game_layout_GDWindow.GDWindow
{
    alias GDProjectEditor = org_allbinary_game_canvas_GDProjectEditor.GDProjectEditor;
    alias GDWindow = org_allbinary_game_layout_GDWindow.GDWindow;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias Event = org_eclipse_swt_widgets_Event.Event;
    alias Listener = org_eclipse_swt_widgets_Listener.Listener;
    alias Shell = org_eclipse_swt_widgets_Shell.Shell;
    private bool isWatching; alias isWatching_jfield = isWatching;
    static if (__traits(hasMember, org_allbinary_game_layout_GDWindow.GDWindow, "watchClose") && __traits(getOverloads, org_allbinary_game_layout_GDWindow.GDWindow, "watchClose").length > 0) alias watchClose = org_allbinary_game_layout_GDWindow.GDWindow.watchClose;
    static if (__traits(hasMember, org_allbinary_game_layout_GDWindow.GDWindow, "close") && __traits(getOverloads, org_allbinary_game_layout_GDWindow.GDWindow, "close").length > 0) alias close = org_allbinary_game_layout_GDWindow.GDWindow.close;
    

    override void watchClose()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                this.outer.watch(display);
            }
        });
    }
    

    private void watch(Display display)
    {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.Close, new class JObjectBase, Listener
        {

            override void handleEvent(Event event)
            {
                if (!((jcast!(Shell)(event.widget) !is null))) {
                    return;
                }
                Shell shell = jcast!(Shell)(event.widget);
                if (shell.getParent() !is null || GDProjectEditor.getInstance().mayClose()) {
                    return;
                }
                event.doit = false;
                event.type = SWT.None;
                if (shell.getMinimized()) {
                    shell.setMinimized(false);
                }
                shell.setActive();
            }
        });
    }
    

    override void close()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                GDSwtWindow.closeShells(display);
            }
        });
    }
    

    static void closeShells(Display display)
    {
        if (display.isDisposed()) {
            return;
        }
        Shell[] shells = display.getShells();
        for (int index = 0; index < cast(int) shells.length; index++) {
            if (!shells[index].isDisposed() && shells[index].getParent() is null) {
                shells[index].dispose();
            }
        }
    }
}

