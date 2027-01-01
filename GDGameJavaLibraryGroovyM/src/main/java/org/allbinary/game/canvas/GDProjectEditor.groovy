/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;

/** Host capability to edit the JSON of GDevelop projects. A host without it does nothing. */
@groovy.transform.CompileStatic
public class GDProjectEditor {
    private static GDProjectEditor service = new GDProjectEditor();

    public static void install(final GDProjectEditor service) {
        GDProjectEditor.service = service;
    }

    public static GDProjectEditor getInstance() {
        return GDProjectEditor.service;
    }

    /** Does a command and gives what the editor shows then as JSON. */
    public String run(final String command, final String argument) {
        return '';
    }

    /** A text of what the editor shows after the last command. Empty when there is none. */
    public String text(final String part, final int row, final String key) {
        return '';
    }

    /** A number of what the editor shows after the last command, 0 when there is none. */
    public int number(final String part, final int row, final String key) {
        return 0;
    }

    /**      * Whether the window can close now. When there are changes that are not saved the editor asks the user, and closes the window itself. The      * thread of the window calls it, so it does not wait.      */
    public boolean mayClose() {
        return true;
    }

    /** Paints a part of the editor: the window or what is in front of it. */
    public void paintPart(final Graphics graphics, final String part, final int x, final int y, final int width, final int height) {
    }

}


