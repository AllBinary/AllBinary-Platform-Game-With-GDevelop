// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDDirectories;

import jall;
static import org_allbinary_logic_io_file_FileSystem;

//Host capability for the synchronous, single-directory GDevelop action.
class GDDirectories : JObjectBase
{
    alias FileSystem = org_allbinary_logic_io_file_FileSystem.FileSystem;
    enum string OK = "ok";
    enum string ERROR = "error";
    private static __gshared GDDirectories jcell_service;
    private static ref GDDirectories service() { jclinit(); return jcell_service; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_service = new GDDirectories();
}
    

    static void install(GDDirectories service)
    {
        GDDirectories.service = service;
    }
    

    static GDDirectories getInstance()
    {
        return GDDirectories.service;
    }
    

    string desktopPath()
    {
        return FileSystem.DesktopPath();
    }
    

    string documentsPath()
    {
        return "";
    }
    

    bool makeDirectory(string path)
    {
        return false;
    }
}

