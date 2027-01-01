// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtPointer;

import jall;
static import org_allbinary_game_layout_GDPointer;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_graphics_Cursor;
static import org_eclipse_swt_graphics_ImageData;
static import org_eclipse_swt_graphics_PaletteData;
static import org_eclipse_swt_widgets_Display;
static import org_eclipse_swt_widgets_Event;
static import org_eclipse_swt_widgets_Listener;
static import org_eclipse_swt_widgets_Shell;

final class GDSwtPointer : org_allbinary_game_layout_GDPointer.GDPointer
{
    alias GDPointer = org_allbinary_game_layout_GDPointer.GDPointer;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias Cursor = org_eclipse_swt_graphics_Cursor.Cursor;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias PaletteData = org_eclipse_swt_graphics_PaletteData.PaletteData;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias Event = org_eclipse_swt_widgets_Event.Event;
    alias Listener = org_eclipse_swt_widgets_Listener.Listener;
    alias Shell = org_eclipse_swt_widgets_Shell.Shell;
    private bool tracking; alias tracking_jfield = tracking;
    static if (__traits(hasMember, org_allbinary_game_layout_GDPointer.GDPointer, "watchButtons") && __traits(getOverloads, org_allbinary_game_layout_GDPointer.GDPointer, "watchButtons").length > 0) alias watchButtons = org_allbinary_game_layout_GDPointer.GDPointer.watchButtons;
    static if (__traits(hasMember, org_allbinary_game_layout_GDPointer.GDPointer, "updateCursor") && __traits(getOverloads, org_allbinary_game_layout_GDPointer.GDPointer, "updateCursor").length > 0) alias updateCursor = org_allbinary_game_layout_GDPointer.GDPointer.updateCursor;
    

    override void watchButtons()
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                this.outer.track(display);
            }
        });
    }
    

    private void track(Display display)
    {
        if (this.tracking || display.isDisposed()) {
            return;
        }
        this.tracking = true;
        display.addFilter(SWT.MouseDown, new class JObjectBase, Listener
        {

            override void handleEvent(Event event)
            {
                this.outer.recordButton(event.button);
            }
        });
    }
    

    override void updateCursor(bool show)
    {
        Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                this.outer.updateShells(display, show);
            }
        });
    }
    

    private void updateShells(Display display, bool show)
    {
        string key = "org.allbinary.game.init.GDSwtPointer";
        foreach (Shell shell; jiterableOf!(Shell)(display.getShells())) {
            if (shell.isDisposed() || shell.getParent() !is null) {
                continue;
            }
            if (show) {
                if ((jcast!(Cursor)(shell.getData(key)) !is null)) {
                    shell.setCursor(jcast!(Cursor)(shell.getData(jstr(key) ~ ".original")));
                }
            } else {
                if (!((jcast!(Cursor)(shell.getData(key)) !is null))) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (shell.getCursor() !is shell.getData(key)) {
                    shell.setData(jstr(key) ~ ".original", shell.getCursor());
                    shell.setCursor(jcast!(Cursor)(shell.getData(key)));
                }
            }
        }
    }
    

    private Cursor hiddenCursor(Display display, Shell shell)
    {
        ImageData image = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff));
        image.alphaData = new byte[](256);
        Cursor hidden = new Cursor(display, image, 0, 0);
        shell.addListener(SWT.Dispose, new class JObjectBase, Listener
        {

            override void handleEvent(Event event)
            {
                hidden.dispose();
            }
        });
        return hidden;
    }
}

