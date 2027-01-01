// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories : JObjectBase
{

    GDDirectories@ jinit_GDDirectories()
    {
        return this;
    }
    

    string desktopPath()
    {
        return FileSystem::DesktopPath();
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

namespace GDDirectories
{
    const string OK = "ok";
    const string ERROR = "error";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        
        @jcell_service = GDDirectories().jinit_GDDirectories();
    }

    GDDirectories@ jcell_service;
    GDDirectories@ get_service() property { jclinit(); return jcell_service; }
    void set_service(GDDirectories@ value) property { jclinit(); @jcell_service = value; }
    

    void install(GDDirectories@ service)
    {
        @GDDirectories::service = service;
    }
    

    GDDirectories@ getInstance()
    {
        return GDDirectories::service;
    }
}

