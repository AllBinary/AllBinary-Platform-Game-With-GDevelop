/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.logic.io.file.FileSystem;

/** Host capability for the synchronous, single-directory GDevelop action. */
@groovy.transform.CompileStatic
public class GDDirectories {
    public static final String OK = 'ok';

    public static final String ERROR = 'error';

    private static GDDirectories service = new GDDirectories();

    public static void install(final GDDirectories service) {
        GDDirectories.service = service;
    }

    public static GDDirectories getInstance() {
        return GDDirectories.service;
    }

    public String desktopPath() {
        return FileSystem.DesktopPath();
    }

    public String documentsPath() {
        return '';
    }

    /** Unconfigured hosts cannot create directories. */
    public boolean makeDirectory(final String path) {
        return false;
    }

}


