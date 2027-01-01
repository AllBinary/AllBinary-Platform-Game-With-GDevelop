/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.io.File
import _root_.java.io.IOException
import _root_.org.allbinary.logic.io.file.AbFileSystem
import _root_.org.allbinary.logic.io.file.FileSystem

/** Native host opt-in. Only single folder names under existing, trusted roots are writable. */
final class GDNativeDirectories(param_root : File) extends GDDirectories {
    import _root_.org.allbinary.game.canvas.GDNativeDirectories.{*}

    private var desktop : File = scala.compiletime.uninitialized

    private var documents : File = scala.compiletime.uninitialized

    //Constructor
    {
        val root : File = param_root
        val approved : File = GDNativeDirectories.existing(root)
        this.desktop = GDNativeDirectories.existing(new File(approved, "Desktop"))
        this.documents = GDNativeDirectories.existing(new File(approved, "Documents"))
    }

    override def desktopPath() : String = {
        return this.desktop.getPath()
    }

    override def documentsPath() : String = {
        return this.documents.getPath()
    }

    override def makeDirectory(path : String) : Boolean = {
        try {
            var parent : File = null
            if (path.startsWith(this.desktopPath() + FileSystem.PathDelimiter())) {
                parent = this.desktop
            } else if (path.startsWith(this.documentsPath() + FileSystem.PathDelimiter())) {
                parent = this.documents
            } else {
                return false
            }
            val leaf : String = path.substring(parent.getPath().length() + 1)
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false
            }
            val child : File = new File(GDNativeDirectories.existing(parent), leaf)
            if (!child.equals(child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false
            }
            return child.mkdir()
        } catch {
            case invalidDirectory : (IOException | SecurityException) => {
                return false
            }
        }
        throw new IllegalStateException()
    }

}

object GDNativeDirectories {
    export GDDirectories.{*}
    def installConfigured() : Unit = {
        val root : String = System.getProperty("allbinary.gd.directoryRoot", "")
        if (root.isEmpty()) {
            return
        }
        try {
            GDDirectories.install(new GDNativeDirectories(new File(root)))
        } catch {
            case invalidRoot : (IOException | SecurityException) => {
                GDDirectories.install(new GDDirectories())
            }
        }
    }

    private def existing(directory : File) : File = {
        if (((!directory.isAbsolute() || (directory.getParentFile() == null)) || !AbFileSystem.getInstance().isDirectory(directory.getPath())) || !directory.equals(directory.getCanonicalFile())) {
            throw new IOException("Expected an existing, canonical directory")
        }
        return directory
    }

    private def validLeaf(name : String) : Boolean = {
        if (((name.isEmpty() || (name.length() > 255)) || !name.equals(name.trim())) || name.endsWith(".")) {
            return false
        }

        {
            var index : Int = 0
            while (index < name.length()) {
                val c : Char = name.charAt(index)
                if ((((!Character.isLetterOrDigit(c) && (c != ' ')) && (c != '_')) && (c != '-')) && (c != '.')) {
                    return false
                }
                index += 1
            }
        }
        val dot : Int = name.indexOf('.')
        val base : String = ((if (dot < 0) name else name.substring(0, dot))).trim()
        if ((((base.isEmpty() || base.equalsIgnoreCase("con")) || base.equalsIgnoreCase("prn")) || base.equalsIgnoreCase("aux")) || base.equalsIgnoreCase("nul")) {
            return false
        }
        return ((base.length() != 4) || !Character.isDigit(base.charAt(3))) || (!base.regionMatches(true, 0, "com", 0, 3) && !base.regionMatches(true, 0, "lpt", 0, 3))
    }

}


