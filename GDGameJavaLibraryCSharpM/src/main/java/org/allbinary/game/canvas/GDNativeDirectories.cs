// Generated Code Do Not Modify

using System;
using System.Linq;
using File = java.io.File;
//using IOException = java.io.IOException;
using AbFileSystem = org.allbinary.logic.io.file.AbFileSystem;
using FileSystem = org.allbinary.logic.io.file.FileSystem;

namespace org.allbinary.game.canvas;

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
public class GDNativeDirectories : GDDirectories
{
    private readonly File desktop;
    private readonly File documents;
    public static void installConfigured()
    {
        string root = global::java.lang.JavaSystem.getProperty("allbinary.gd.directoryRoot", "");
        if ((root.Length == 0)) {
            return;
        }
        try {
            GDDirectories.install(new GDNativeDirectories(new File(root)));
        } catch (Exception invalidRoot) when (invalidRoot is System.IO.IOException || invalidRoot is global::System.Security.SecurityException) {
            GDDirectories.install(new GDDirectories());
        }
    }

    public GDNativeDirectories(File root)
    {
        File approved = GDNativeDirectories.existing(root);
        this.desktop = GDNativeDirectories.existing(new File(approved, "Desktop"));
        this.documents = GDNativeDirectories.existing(new File(approved, "Documents"));
    }

    // throws IOException
    private static File existing(File directory)
    {
        if (!directory.isAbsolute() || directory.getParentFile() == null || !AbFileSystem.getInstance().isDirectory(directory.getPath()) || !directory.Equals(directory.getCanonicalFile())) {
            throw new System.IO.IOException("Expected an existing, canonical directory");
        }
        return directory;
    }

    public override string desktopPath()
    {
        return this.desktop.getPath();
    }

    public override string documentsPath()
    {
        return this.documents.getPath();
    }

    private static bool validLeaf(string name)
    {
        if ((name.Length == 0) || name.Length > 255 || !name.Equals(name.trim()) || name.endsWith(".")) {
            return false;
        }
        for (int index = 0; index < name.Length; index++) {
            char c = name[index];
            if (!global::java.lang.JavaCharacter.isLetterOrDigit(c) && c != ' ' && c != '_' && c != '-' && c != '.') {
                return false;
            }
        }
        int dot = name.indexOf('.');
        string @base = ((dot < 0 ? name : name.Substring(0, (dot) - (0)))).trim();
        if ((@base.Length == 0) || string.Equals(@base, "con", StringComparison.OrdinalIgnoreCase) || string.Equals(@base, "prn", StringComparison.OrdinalIgnoreCase) || string.Equals(@base, "aux", StringComparison.OrdinalIgnoreCase) || string.Equals(@base, "nul", StringComparison.OrdinalIgnoreCase)) {
            return false;
        }
        return @base.Length != 4 || !global::java.lang.JavaCharacter.isDigit(@base[3]) || (!@base.regionMatches(true, 0, "com", 0, 3) && !@base.regionMatches(true, 0, "lpt", 0, 3));
    }

    public override bool makeDirectory(string path)
    {
        try {
            File parent = null;
            if (path.startsWith(this.desktopPath() + JavaText.of(FileSystem.PathDelimiter()))) {
                parent = this.desktop;
            } else if (path.startsWith(this.documentsPath() + JavaText.of(FileSystem.PathDelimiter()))) {
                parent = this.documents;
            } else {
                return false;
            }
            string leaf = path.Substring(parent.getPath().length() + 1);
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false;
            }
            File child = new File(GDNativeDirectories.existing(parent), leaf);
            if (!child.Equals(child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch (Exception invalidDirectory) when (invalidDirectory is System.IO.IOException || invalidDirectory is global::System.Security.SecurityException) {
            return false;
        }
    }

}

