// Generated Code Do Not Modify
module org_allbinary_game_layout_GDWindow;

import jall;

//Host capability to ask before the window of the program closes. A host without it closes at once.
class GDWindow : JObjectBase
{
    private static __gshared GDWindow jcell_instance;
    private static ref GDWindow instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDWindow();
}
    

    static GDWindow getInstance()
    {
        return GDWindow.instance;
    }
    

    static void install(GDWindow window)
    {
        GDWindow.instance = window;
    }
    

    void watchClose()
    {
    }
    

    void close()
    {
    }
}

