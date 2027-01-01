// Generated Code Do Not Modify
module org_allbinary_game_layout_GDClipboard;

import jall;

//Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing.
class GDClipboard : JObjectBase
{
    private static __gshared GDClipboard jcell_instance;
    private static ref GDClipboard instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDClipboard();
}
    

    static GDClipboard getInstance()
    {
        return GDClipboard.instance;
    }
    

    static void install(GDClipboard clipboard)
    {
        GDClipboard.instance = clipboard;
    }
    

    void watchPaste()
    {
    }
}

