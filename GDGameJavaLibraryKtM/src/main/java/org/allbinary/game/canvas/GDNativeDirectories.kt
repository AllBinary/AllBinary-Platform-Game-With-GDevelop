
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.io.file.AbFileSystem
import java.io.File
import org.allbinary.logic.io.file.FileSystem
import java.io.IOException

open class GDNativeDirectories : GDDirectories {
    companion object {
        fun installConfigured() {
            val root: String? = System.getProperty("allbinary.gd.directoryRoot", "")
            if (root!!.isEmpty()) {
                return
            }
            try {
                GDDirectories.install(GDNativeDirectories(File(root)))
            } catch (invalidRoot: IOException) {
                GDDirectories.install(GDDirectories())
            } catch (invalidRoot_1: SecurityException) {
                GDDirectories.install(GDDirectories())
            }
        }

        private fun existing(directory: File?): File? {
            if (!directory!!.isAbsolute() || directory!!.getParentFile() == null || !AbFileSystem.getInstance().isDirectory(directory!!.getPath()!!) || !directory!!.equals(directory!!.getCanonicalFile())) {
                throw IOException("Expected an existing, canonical directory")
            }
            return directory
        }

        private fun validLeaf(name: String?): Boolean {
            if (name!!.isEmpty() || name!!.length > 255 || !name!!.equals((name!! as java.lang.String).trim()) || name!!.endsWith(".")) {
                return false
            }
            var index: Int = 0
            while (index < name!!.length) {
                val c: Char = name!![index]
                if (!java.lang.Character.isLetterOrDigit(c) && c.code != 32 && c.code != 95 && c.code != 45 && c.code != 46) {
                    return false
                }
                index++
            }
            val dot: Int = (name!! as java.lang.String).indexOf(46)
            val base: String = ((if (dot < 0) name else name!!.substring(0, dot))!! as java.lang.String).trim()
            if (base.isEmpty() || base.equals("con", ignoreCase = true) || base.equals("prn", ignoreCase = true) || base.equals("aux", ignoreCase = true) || base.equals("nul", ignoreCase = true)) {
                return false
            }
            return base.length != 4 || !java.lang.Character.isDigit(base[3]) || !(base as java.lang.String).regionMatches(true, 0, "com", 0, 3) && !(base as java.lang.String).regionMatches(true, 0, "lpt", 0, 3)
        }

    }

    private var desktop: File? = null

    private var documents: File? = null

    constructor(root: File?) : super() {
        val approved: File? = GDNativeDirectories.existing(root)
        this.desktop = GDNativeDirectories.existing(File(approved, "Desktop"))
        this.documents = GDNativeDirectories.existing(File(approved, "Documents"))
    }

    public override fun desktopPath(): String? {
        return this.desktop!!.getPath()
    }

    public override fun documentsPath(): String? {
        return this.documents!!.getPath()
    }

    public override fun makeDirectory(path: String?): Boolean {
        try {
            var parent: File? = null
            if (path!!.startsWith(this.desktopPath() + FileSystem.PathDelimiter())) {
                parent = this.desktop
            } else if (path!!.startsWith(this.documentsPath() + FileSystem.PathDelimiter())) {
                parent = this.documents
            } else {
                return false
            }
            val leaf: String = path!!.substring(parent!!.getPath()!!.length + 1)
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false
            }
            val child: File = File(GDNativeDirectories.existing(parent), leaf)
            if (!child.equals(child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath()!!)) {
                return false
            }
            return child.mkdir()
        } catch (invalidDirectory: IOException) {
            return false
        } catch (invalidDirectory_1: SecurityException) {
            return false
        }
        throw IllegalStateException()
    }

}


