// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Capture the game's published frame through the current rendering backend. 
class GDScreenshot : JObjectBase
{

    GDScreenshot@ jinit_GDScreenshot()
    {
        return this;
    }
    

    string desktopPath()
    {
        return File().jinit_File(System::getProperty("user.home"), "Desktop").getPath();
    }
    

    void save(string filename)
    {
        jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException("No screenshot backend installed"));
    }
}

namespace GDScreenshot
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_backend = GDScreenshot().jinit_GDScreenshot();
    }

    GDScreenshot@ jcell_backend;
    GDScreenshot@ get_backend() property { jclinit(); return jcell_backend; }
    void set_backend(GDScreenshot@ value) property { jclinit(); @jcell_backend = value; }
    

    void install(GDScreenshot@ service)
    {
        @GDScreenshot::backend = service;
    }
    

    GDScreenshot@ getInstance()
    {
        return GDScreenshot::backend;
    }
}

