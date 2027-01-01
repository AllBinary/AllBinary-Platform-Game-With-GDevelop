// Generated Code Do Not Modify
module org_allbinary_game_layout_GDScreenshot;

import jall;
static import java_io_File;

//Capture the game's published frame through the current rendering backend.
class GDScreenshot : JObjectBase
{
    alias File = java_io_File.File;
    private static __gshared GDScreenshot jcell_backend;
    private static ref GDScreenshot backend() { jclinit(); return jcell_backend; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_backend = new GDScreenshot();
}
    

    static void install(GDScreenshot service)
    {
        GDScreenshot.backend = service;
    }
    

    static GDScreenshot getInstance()
    {
        return GDScreenshot.backend;
    }
    

    string desktopPath()
    {
        return new File(System.getProperty("user.home"), "Desktop").getPath();
    }
    

    void save(string filename)
    {
        throw jthrowable(new JUnsupportedOperationException("No screenshot backend installed"));
    }
}

