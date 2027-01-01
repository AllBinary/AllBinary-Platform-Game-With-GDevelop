// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories : GDDirectories
{
    File@ desktop_GDNativeDirectories;
    File@ documents_GDNativeDirectories;
    

    GDNativeDirectories@ jinit_GDNativeDirectories(File@ root)
    {
        this.jinit_GDDirectories();
        File@ approved = GDNativeDirectories::existing(root);
        @this.desktop_GDNativeDirectories = GDNativeDirectories::existing(File().jinit_File(approved, "Desktop"));
        @this.documents_GDNativeDirectories = GDNativeDirectories::existing(File().jinit_File(approved, "Documents"));
        return this;
    }
    

    string desktopPath()
    {
        return this.desktop_GDNativeDirectories.getPath();
    }
    

    string documentsPath()
    {
        return this.documents_GDNativeDirectories.getPath();
    }
    

    bool makeDirectory(string path)
    {
        try {
            File@ parent;
            if (String::startsWith(path, this.desktopPath() + jcharToString(FileSystem::PathDelimiter()))) {
                @parent = this.desktop_GDNativeDirectories;
            } else if (String::startsWith(path, this.documentsPath() + jcharToString(FileSystem::PathDelimiter()))) {
                @parent = this.documents_GDNativeDirectories;
            } else {
                return false;
            }
            string leaf = String::substring(path, int(parent.getPath().length()) + 1);
            if (!GDNativeDirectories::validLeaf(leaf)) {
                return false;
            }
            File@ child = File().jinit_File(GDNativeDirectories::existing(parent), leaf);
            if (!child.equals(child.getCanonicalFile()) || AbFileSystem::getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<IOException>(jex1) !is null || cast<SecurityException>(jex1) !is null) {
                Throwable@ invalidDirectory = cast<Throwable>(jex1);
            return false;
            }
            else { jthrow(jex1); }
        }
        return false;
    }
}

namespace GDNativeDirectories
{
    

    void installConfigured()
    {
        string root = System::getProperty("allbinary.gd.directoryRoot", "");
        if (root.isEmpty()) {
            return;
        }
        try {
            GDDirectories::install(GDNativeDirectories().jinit_GDNativeDirectories(File().jinit_File(root)));
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<IOException>(jex0) !is null || cast<SecurityException>(jex0) !is null) {
                Throwable@ invalidRoot = cast<Throwable>(jex0);
            GDDirectories::install(GDDirectories().jinit_GDDirectories());
            }
            else { jthrow(jex0); }
        }
    }
    

    File@ existing(File@ directory)
    {
        if (!directory.isAbsolute() || directory.getParentFile() is null || !AbFileSystem::getInstance().isDirectory(directory.getPath()) || !directory.equals(directory.getCanonicalFile())) {
            jthrow(IOException().jinit_IOException("Expected an existing, canonical directory"));
        }
        return directory;
    }
    

    bool validLeaf(string name)
    {
        if (name.isEmpty() || int(name.length()) > 255 || !(name == String::trim(name)) || String::endsWith(name, ".")) {
            return false;
        }
        for (int index = 0; index < int(name.length()); index++) {
            uint16 c = String::charAt(name, index);
            if (!Character::isLetterOrDigit(c) && c != uint16(' ') && c != uint16('_') && c != uint16('-') && c != uint16('.')) {
                return false;
            }
        }
        int dot = String::indexOf(name, uint16('.'));
        string base = String::trim(((dot < 0 ? name : String::substring(name, 0, dot))));
        if (base.isEmpty() || String::equalsIgnoreCase(base, "con") || String::equalsIgnoreCase(base, "prn") || String::equalsIgnoreCase(base, "aux") || String::equalsIgnoreCase(base, "nul")) {
            return false;
        }
        return int(base.length()) != 4 || !Character::isDigit(String::charAt(base, 3)) || (!String::regionMatches(base, true, 0, "com", 0, 3) && !String::regionMatches(base, true, 0, "lpt", 0, 3));
    }
}

