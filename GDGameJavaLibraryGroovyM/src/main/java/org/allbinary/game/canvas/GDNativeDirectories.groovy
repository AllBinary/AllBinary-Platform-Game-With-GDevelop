/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.io.File;
import java.io.IOException;
import org.allbinary.logic.io.file.AbFileSystem;
import org.allbinary.logic.io.file.FileSystem;

/** Native host opt-in. Only single folder names under existing, trusted roots are writable. */
@groovy.transform.CompileStatic
public final class GDNativeDirectories extends GDDirectories {
    private final File desktop;

    private final File documents;

    public static void installConfigured() {
        final String root = System.getProperty('allbinary.gd.directoryRoot', '');
        if (root.isEmpty()) {
            return;
        }
        try {
            GDDirectories.install(new GDNativeDirectories(new File(root)));
        } catch (final IOException | SecurityException invalidRoot) {
            GDDirectories.install(new GDDirectories());
        }
    }

    public GDNativeDirectories(final File root) throws IOException {
        final File approved = GDNativeDirectories.existing(root);
        this.@desktop = GDNativeDirectories.existing(new File(approved, 'Desktop'));
        this.@documents = GDNativeDirectories.existing(new File(approved, 'Documents'));
    }

    private static File existing(final File directory) throws IOException {
        if (!directory.isAbsolute() || directory.getParentFile() == null || !AbFileSystem.getInstance().isDirectory(directory.getPath()) || !directory.equals(directory.getCanonicalFile())) {
            throw new IOException('Expected an existing, canonical directory');
        }
        return directory;
    }

    @Override
    public String desktopPath() {
        return this.desktop.getPath();
    }

    @Override
    public String documentsPath() {
        return this.documents.getPath();
    }

    private static boolean validLeaf(final String name) {
        if (name.isEmpty() || name.length() > 255 || !name.equals(name.trim()) || name.endsWith('.')) {
            return false;
        }
        for (int index = 0; index < name.length(); index++) {
            final char c = name.charAt(index);
            if (!Character.isLetterOrDigit(c) && c != (' ' as char) && c != ('_' as char) && c != ('-' as char) && c != ('.' as char)) {
                return false;
            }
        }
        final int dot = name.indexOf(((int) ('.' as char)));
        final String base = (dot < 0 ? name : name.substring(0, dot)).trim();
        if (base.isEmpty() || base.equalsIgnoreCase('con') || base.equalsIgnoreCase('prn') || base.equalsIgnoreCase('aux') || base.equalsIgnoreCase('nul')) {
            return false;
        }
        return base.length() != 4 || !Character.isDigit(base.charAt(3)) || (!base.regionMatches(true, 0, 'com', 0, 3) && !base.regionMatches(true, 0, 'lpt', 0, 3));
    }

    @Override
    public boolean makeDirectory(final String path) {
        try {
            final File parent;
            if (path.startsWith(this.desktopPath() + FileSystem.PathDelimiter())) {
                parent = this.desktop;
            } else if (path.startsWith(this.documentsPath() + FileSystem.PathDelimiter())) {
                parent = this.documents;
            } else {
                return false;
            }
            final String leaf = path.substring(parent.getPath().length() + 1);
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false;
            }
            final File child = new File(GDNativeDirectories.existing(parent), leaf);
            if (!child.equals(child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch (final IOException | SecurityException invalidDirectory) {
            return false;
        }
    }

}


