// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/io/File.dart';
import 'package:allbinary/org/allbinary/logic/io/file/AbFileSystem.dart';
import 'package:allbinary/org/allbinary/logic/io/file/FileSystem.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDirectories.dart';

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories extends GDDirectories {
    late File desktop;
    dynamic documents;

    // Java field initializers run after the base constructor
    void initFieldsGDNativeDirectories() {
    
    
    }
    

    static void installConfigured() {
        final String root = JSystem.getProperty("allbinary.gd.directoryRoot", "");
        if (root.isEmpty) {
            return;
        }
        try {
            GDDirectories.install(GDNativeDirectories(File(root)));
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'IOException') || jIsException(jcaught, 'SecurityException')) {
                final dynamic invalidRoot = jcaught;
            GDDirectories.install(GDDirectories());
            } else {
                rethrow;
            }
        }
    }
    

    GDNativeDirectories(File root) {
        this.initFieldsGDNativeDirectories();
        final File approved = GDNativeDirectories.existing(root);
        this.desktop = GDNativeDirectories.existing(File(approved, "Desktop"));
        this.documents = GDNativeDirectories.existing(File(approved, "Documents"));
    }
    

    static File existing(File directory) {
        if (!directory.isAbsolute() || directory.getParentFile() == null || !AbFileSystem.getInstance().isDirectory(directory.getPath()) || !jObjectEquals(directory, directory.getCanonicalFile())) {
            throw JException('IOException', "Expected an existing, canonical directory");
        }
        return directory;
    }
    

    @override
    String desktopPath() {
        return this.desktop.getPath();
    }
    

    @override
    String documentsPath() {
        return this.documents.getPath();
    }
    

    static bool validLeaf(String name) {
        if (name.isEmpty || name.length > 255 || !(name == name.trim()) || name.endsWith(".")) {
            return false;
        }
        for (int index = 0; index < name.length; index++) {
            final int c = name.codeUnitAt(index);
            if (!Character.isLetterOrDigit(c) && c != 32 && c != 95 && c != 45 && c != 46) {
                return false;
            }
        }
        final int dot = JString.indexOf(name, 46);
        final String base = ((dot < 0 ? name : name.substring(0, dot))).trim();
        if (base.isEmpty || (base.toLowerCase() == "con".toLowerCase()) || (base.toLowerCase() == "prn".toLowerCase()) || (base.toLowerCase() == "aux".toLowerCase()) || (base.toLowerCase() == "nul".toLowerCase())) {
            return false;
        }
        return base.length != 4 || !Character.isDigit(base.codeUnitAt(3)) || (!JString.regionMatches(base, true, 0, "com", 0, 3) && !JString.regionMatches(base, true, 0, "lpt", 0, 3));
    }
    

    @override
    bool makeDirectory(dynamic path) {
        try {
            late File parent;
            if (path.startsWith(jstr(this.desktopPath()) + jchar(FileSystem.PathDelimiter()))) {
                parent = this.desktop;
            } else if (path.startsWith(jstr(this.documentsPath()) + jchar(FileSystem.PathDelimiter()))) {
                parent = this.documents;
            } else {
                return false;
            }
            final String leaf = path.substring(jint(parent.getPath().length + 1));
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false;
            }
            final File child = File(GDNativeDirectories.existing(parent), leaf);
            if (!jObjectEquals(child, child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'IOException') || jIsException(jcaught, 'SecurityException')) {
                final dynamic invalidDirectory = jcaught;
            return false;
            } else {
                rethrow;
            }
        }
    }
}

