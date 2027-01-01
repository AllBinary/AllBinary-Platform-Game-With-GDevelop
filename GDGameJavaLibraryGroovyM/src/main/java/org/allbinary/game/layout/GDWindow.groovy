/* Generated Code Do Not Modify */
package org.allbinary.game.layout;


/** Host capability to ask before the window of the program closes. A host without it closes at once. */
@groovy.transform.CompileStatic
public class GDWindow {
    private static GDWindow instance = new GDWindow();

    public static GDWindow getInstance() {
        return GDWindow.instance;
    }

    public static void install(final GDWindow window) {
        GDWindow.instance = window;
    }

    /** From now on the window only closes when GDProjectEditor.mayClose tells so. */
    public void watchClose() {
    }

    /** Closes the window without asking and ends the program. */
    public void close() {
    }

}


