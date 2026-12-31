package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;

/** Host capability to edit the JSON of GDevelop projects. A host without it does nothing. */
public class GDProjectEditor {
    private static GDProjectEditor service = new GDProjectEditor();

    public static void install(final GDProjectEditor service) {
        GDProjectEditor.service = service;
    }

    public static GDProjectEditor getInstance() {
        return GDProjectEditor.service;
    }

    /** Does a command and gives what the editor shows then as JSON. */
    public String run(final String command, final String argument) { return ""; }

    /** A text of what the editor shows after the last command. Empty when there is none. */
    public String text(final String part, final int row, final String key) { return ""; }

    /** A number of what the editor shows after the last command, 0 when there is none. */
    public int number(final String part, final int row, final String key) { return 0; }

    /** Paints the shown scene with its default instances. */
    public void paint(final Graphics graphics, final int x, final int y, final int width, final int height) { }
}
