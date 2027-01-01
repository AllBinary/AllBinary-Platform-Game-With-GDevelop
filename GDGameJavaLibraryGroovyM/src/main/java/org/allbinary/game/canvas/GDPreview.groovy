/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;


/** Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. */
@groovy.transform.CompileStatic
public class GDPreview {
    private static GDPreview service = new GDPreview();

    public static void install(final GDPreview service) {
        GDPreview.service = service;
    }

    public static GDPreview getInstance() {
        return GDPreview.service;
    }

    /** Makes the preview of the project with this JSON file, and again after each change of it. Returns at once. */
    public void load(final String path) {
    }

    /** Shows the preview of the last project. Returns at once. */
    public void show() {
    }

    /** Shows the preview of the project with this JSON file. The text is what is not saved yet, or null when the file has everything. Returns at once. */
    public void show(final String path, final String text) {
    }

}


