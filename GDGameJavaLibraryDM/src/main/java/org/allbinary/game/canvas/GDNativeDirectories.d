// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDNativeDirectories;

import jall;
static import java_io_File;
static import java_io_IOException;
static import org_allbinary_logic_io_file_AbFileSystem;
static import org_allbinary_logic_io_file_FileSystem;
static import org_allbinary_game_canvas_GDDirectories;

//Native host opt-in. Only single folder names under existing, trusted roots are writable.
final class GDNativeDirectories : org_allbinary_game_canvas_GDDirectories.GDDirectories
{
    alias File = java_io_File.File;
    alias JIOException = java_io_IOException.JIOException;
    alias AbFileSystem = org_allbinary_logic_io_file_AbFileSystem.AbFileSystem;
    alias FileSystem = org_allbinary_logic_io_file_FileSystem.FileSystem;
    alias GDDirectories = org_allbinary_game_canvas_GDDirectories.GDDirectories;
    private File desktop; alias desktop_jfield = desktop;
    private File documents; alias documents_jfield = documents;
    static if (__traits(hasMember, org_allbinary_game_canvas_GDDirectories.GDDirectories, "desktopPath") && __traits(getOverloads, org_allbinary_game_canvas_GDDirectories.GDDirectories, "desktopPath").length > 0) alias desktopPath = org_allbinary_game_canvas_GDDirectories.GDDirectories.desktopPath;
    static if (__traits(hasMember, org_allbinary_game_canvas_GDDirectories.GDDirectories, "documentsPath") && __traits(getOverloads, org_allbinary_game_canvas_GDDirectories.GDDirectories, "documentsPath").length > 0) alias documentsPath = org_allbinary_game_canvas_GDDirectories.GDDirectories.documentsPath;
    static if (__traits(hasMember, org_allbinary_game_canvas_GDDirectories.GDDirectories, "makeDirectory") && __traits(getOverloads, org_allbinary_game_canvas_GDDirectories.GDDirectories, "makeDirectory").length > 0) alias makeDirectory = org_allbinary_game_canvas_GDDirectories.GDDirectories.makeDirectory;
    

    static void installConfigured()
    {
        string root = System.getProperty("allbinary.gd.directoryRoot", "");
        if (jstring_isEmpty(root)) {
            return;
        }
        try {
            GDDirectories.install(new GDNativeDirectories(new File(root)));
        } catch (JIOException invalidRoot) {
            GDDirectories.install(new GDDirectories());
        } catch (JSecurityException invalidRoot) {
            GDDirectories.install(new GDDirectories());
        }
    }
    

    this(File root)
    {
        File approved = GDNativeDirectories.existing(root);
        this.desktop = GDNativeDirectories.existing(new File(approved, "Desktop"));
        this.documents = GDNativeDirectories.existing(new File(approved, "Documents"));
    }
    

    static File existing(File directory)
    {
        if (!directory.isAbsolute() || directory.getParentFile() is null || !AbFileSystem.getInstance().isDirectory(directory.getPath()) || !directory.equals(directory.getCanonicalFile())) {
            throw jthrowable(new JIOException("Expected an existing, canonical directory"));
        }
        return directory;
    }
    

    override string desktopPath()
    {
        return this.desktop.getPath();
    }
    

    override string documentsPath()
    {
        return this.documents.getPath();
    }
    

    static bool validLeaf(string name)
    {
        if (jstring_isEmpty(name) || jlength(name) > 255 || !jstring_equals(name, jstring_trim(name)) || jstring_endsWith(name, ".")) {
            return false;
        }
        for (int index = 0; index < jlength(name); index++) {
            wchar c = jstring_charAt(name, index);
            if (!Character.isLetterOrDigit(c) && c != cast(wchar) ' ' && c != cast(wchar) '_' && c != cast(wchar) '-' && c != cast(wchar) '.') {
                return false;
            }
        }
        int dot = jstring_indexOf(name, cast(wchar) '.');
        string base = jstring_trim(((dot < 0 ? name : jstring_substring(name, 0, dot))));
        if (jstring_isEmpty(base) || jstring_equalsIgnoreCase(base, "con") || jstring_equalsIgnoreCase(base, "prn") || jstring_equalsIgnoreCase(base, "aux") || jstring_equalsIgnoreCase(base, "nul")) {
            return false;
        }
        return jlength(base) != 4 || !Character.isDigit(jstring_charAt(base, 3)) || (!jstring_regionMatches(base, true, 0, "com", 0, 3) && !jstring_regionMatches(base, true, 0, "lpt", 0, 3));
    }
    

    override bool makeDirectory(string path)
    {
        try {
            File parent;
            if (jstring_startsWith(path, jstr(this.desktopPath()) ~ jstr(FileSystem.PathDelimiter()))) {
                parent = this.desktop;
            } else if (jstring_startsWith(path, jstr(this.documentsPath()) ~ jstr(FileSystem.PathDelimiter()))) {
                parent = this.documents;
            } else {
                return false;
            }
            string leaf = jstring_substring(path, parent.getPath().length() + 1);
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return false;
            }
            File child = new File(GDNativeDirectories.existing(parent), leaf);
            if (!child.equals(child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath())) {
                return false;
            }
            return child.mkdir();
        } catch (JIOException invalidDirectory) {
            return false;
        } catch (JSecurityException invalidDirectory) {
            return false;
        }
        return false;
    }
}

