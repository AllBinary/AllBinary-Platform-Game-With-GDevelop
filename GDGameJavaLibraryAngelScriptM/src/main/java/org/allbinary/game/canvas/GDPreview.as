// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
class GDPreview : JObjectBase
{

    GDPreview@ jinit_GDPreview()
    {
        return this;
    }
    

    void load(string path)
    {
    }
    

    void show()
    {
    }
    

    void show(string path, string text)
    {
    }
}

namespace GDPreview
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_service = GDPreview().jinit_GDPreview();
    }

    GDPreview@ jcell_service;
    GDPreview@ get_service() property { jclinit(); return jcell_service; }
    void set_service(GDPreview@ value) property { jclinit(); @jcell_service = value; }
    

    void install(GDPreview@ service)
    {
        @GDPreview::service = service;
    }
    

    GDPreview@ getInstance()
    {
        return GDPreview::service;
    }
}

