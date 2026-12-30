// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.File;
import jre.io.IOException;
import org.allbinary.logic.io.file.AbFileSystem;
import org.allbinary.logic.io.file.FileSystem;
using StringTools;
using jre.lang.JavaStringMethods;

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories extends GDDirectories {
    private final desktop : File;
    private final documents : File;
    public static function installConfigured() : Void {
        final root : String = System.getProperty("allbinary.gd.directoryRoot", "");
        if ((root.length == 0)) {
            return;
        }
        try {
            GDDirectories.install(new GDNativeDirectories(new File(root)));
        } catch (invalidRoot : /* Otherwise - type - UnionType */) {
            GDDirectories.install(new GDDirectories());
        }
    }

    public function new(root : File) {
        super();
        final approved : File = GDNativeDirectories.existing(root);
        this.desktop = GDNativeDirectories.existing(new File(approved, "Desktop"));
        this.documents = GDNativeDirectories.existing(new File(approved, "Documents"));
    }

    // throws IOException
    private static function existing(directory : File) : File {
        if (!directory.isAbsolute() || directory.getParentFile() == null || !AbFileSystem.getInstance().isDirectory(directory.getPath()) || !jre.lang.JavaObject.equals(directory, directory.getCanonicalFile())) {
            throw new IOException("Expected an existing, canonical directory");
        }
        return directory;
    }

    public override function desktopPath() : String {
        return this.desktop.getPath();
    }

    public override function documentsPath() : String {
        return this.documents.getPath();
    }

    private static function validLeaf(name : String) : Bool {
        if ((name.length == 0) || name.length > 255 || !(name == StringTools.trim(name)) || StringTools.endsWith(name, ".")) {
            return false;
        }
        for (index in 0...name.length) {
            final c : Int = name.charCodeAt(index);
            if (!Character.isLetterOrDigit(c) && c != " ".code && c != "_".code && c != "-".code && c != ".".code) {
                return false;
            }
        }
        final dot : Int = name.indexOf(String.fromCharCode(".".code));
        final base : String = StringTools.trim(((dot < 0 ? name : name.substring(0, dot))));
        if ((base.length == 0) || (base.toLowerCase() == "con".toLowerCase()) || (base.toLowerCase() == "prn".toLowerCase()) || (base.toLowerCase() == "aux".toLowerCase()) || (base.toLowerCase() == "nul".toLowerCase())) {
            return false;
        }
        return base.length != 4 || !(base.charCodeAt(3) >= "0".code && base.charCodeAt(3) <= "9".code) || (!base.regionMatches(true, 0, "com", 0, 3) && !base.regionMatches(true, 0, "lpt", 0, 3));
    }

    public override function makeDirectory(path : String) : Bool {
        try {
            var parent : File = null;
            if (StringTools.startsWith(path, this.desktopPath() + FileSystem.PathDelimiter())) {
                parent = this.desktop;
            } else if (StringTools.startsWith(path, this.documentsPath() + FileSystem.PathDelimiter())) {
                parent = this.documents;
            } else {
                return false;
            }
            final leaf : String = path.substring(jre.lang.JavaString.length(parent.getPath()) + 1);
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false;
            }
            final child : File = new File(GDNativeDirectories.existing(parent), leaf);
            if (!jre.lang.JavaObject.equals(child, child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch (invalidDirectory : /* Otherwise - type - UnionType */) {
            return false;
        }
    }

}

