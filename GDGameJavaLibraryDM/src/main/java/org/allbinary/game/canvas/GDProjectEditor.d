// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDProjectEditor;

import jall;
static import javax_microedition_lcdui_Graphics;

//Host capability to edit the JSON of GDevelop projects. A host without it does nothing.
class GDProjectEditor : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private static __gshared GDProjectEditor jcell_service;
    private static ref GDProjectEditor service() { jclinit(); return jcell_service; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_service = new GDProjectEditor();
}
    

    static void install(GDProjectEditor service)
    {
        GDProjectEditor.service = service;
    }
    

    static GDProjectEditor getInstance()
    {
        return GDProjectEditor.service;
    }
    

    string run(string command, string argument)
    {
        return "";
    }
    

    string text(string part, int row, string key)
    {
        return "";
    }
    

    int number(string part, int row, string key)
    {
        return 0;
    }
    

    bool mayClose()
    {
        return true;
    }
    

    void paintPart(Graphics graphics, string part, int x, int y, int width, int height)
    {
    }
}

