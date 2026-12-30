// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories extends ::GDDirectories {
    static jclassname = "GDNativeDirectories";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    desktop = null;
    documents = null;

    function initFields_GDNativeDirectories() {
        ;
        ;
    }
    

    function installConfigured_0() {
        local root = ::System.getProperty_2("allbinary.gd.directoryRoot", "");
        if (root.isEmpty_0()) {
            return;
        }
        try {
            ::GDDirectories.install_1(::GDNativeDirectories().jinit_GDNativeDirectories_1(::File().jinit_File_1(root)));
        } catch (jcaught0) {
            jcaught0 = jcatch(jcaught0);
            if (jinstanceof(jcaught0, "IOException") || jinstanceof(jcaught0, "SecurityException")) {
                local invalidRoot = jcaught0;
            ::GDDirectories.install_1(::GDDirectories().jinit_GDDirectories_0());
            } else {
                throw jcaught0;
            }
        }
    }
    

    function jinit_GDNativeDirectories_1(root) {
        base.jinit_GDDirectories_0();
        this.initFields_GDNativeDirectories();
        local approved = ::GDNativeDirectories.existing_1(root);
        this.desktop = ::GDNativeDirectories.existing_1(::File().jinit_File_2(approved, "Desktop"));
        this.documents = ::GDNativeDirectories.existing_1(::File().jinit_File_2(approved, "Documents"));
        return this;
    }
    

    function existing_1(directory) {
        if ((((!directory.isAbsolute_0() || (directory.getParentFile_0() == null)) || !::AbFileSystem.getInstance_0().isDirectory_1(directory.getPath_0())) || !directory.equals_1(directory.getCanonicalFile_0()))) {
            throw ::IOException().jinit_IOException_1("Expected an existing, canonical directory");
        }
        return directory;
    }
    

    function desktopPath_0() {
        return this.desktop.getPath_0();
    }
    

    function documentsPath_0() {
        return this.documents.getPath_0();
    }
    

    function validLeaf_1(name) {
        if ((((name.isEmpty_0() || (name.length_0() > 255)) || !name.equals_1(name.trim_0())) || name.endsWith_1("."))) {
            return false;
        }
        for (local index = 0; (index < name.length_0()); index++) {
            local c = name.charAt_1(index);
            if (((((!::Character.isLetterOrDigit_1(c) && (c != ' ')) && (c != '_')) && (c != '-')) && (c != '.'))) {
                return false;
            }
        }
        local dot = name.indexOf_1('.');
        local base_ = (((dot < 0) ? name : name.substring_2(0, dot))).trim_0();
        if (((((base_.isEmpty_0() || base_.equalsIgnoreCase_1("con")) || base_.equalsIgnoreCase_1("prn")) || base_.equalsIgnoreCase_1("aux")) || base_.equalsIgnoreCase_1("nul"))) {
            return false;
        }
        return (((base_.length_0() != 4) || !::Character.isDigit_1(base_.charAt_1(3))) || ((!base_.regionMatches_5(true, 0, "com", 0, 3) && !base_.regionMatches_5(true, 0, "lpt", 0, 3))));
    }
    

    function makeDirectory_1(path) {
        try {
            local parent = null;
            if (path.startsWith_1((this.desktopPath_0() + ::FileSystem.PathDelimiter_0()))) {
                parent = this.desktop;
            } else if (path.startsWith_1((this.documentsPath_0() + ::FileSystem.PathDelimiter_0()))) {
                parent = this.documents;
            } else {
                return false;
            }
            local leaf = path.substring_1(jint(parent.getPath_0().length_0() + 1));
            if (!::GDNativeDirectories.validLeaf_1(leaf)) {
                return false;
            }
            local child = ::File().jinit_File_2(::GDNativeDirectories.existing_1(parent), leaf);
            if ((!child.equals_1(child.getCanonicalFile_0()) || ::AbFileSystem.getInstance_0().isDirectoryOrFile_1(child.getPath_0()))) {
                return false;
            }
            return child.mkdir_0();
        } catch (jcaught1) {
            jcaught1 = jcatch(jcaught1);
            if (jinstanceof(jcaught1, "IOException") || jinstanceof(jcaught1, "SecurityException")) {
                local invalidDirectory = jcaught1;
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
}


