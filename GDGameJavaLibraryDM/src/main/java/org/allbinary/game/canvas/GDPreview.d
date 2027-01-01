// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPreview;

import jall;

//Host capability to preview the game of a GDevelop JSON file. A host without it does nothing.
class GDPreview : JObjectBase
{
    private static __gshared GDPreview jcell_service;
    private static ref GDPreview service() { jclinit(); return jcell_service; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_service = new GDPreview();
}
    

    static void install(GDPreview service)
    {
        GDPreview.service = service;
    }
    

    static GDPreview getInstance()
    {
        return GDPreview.service;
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

