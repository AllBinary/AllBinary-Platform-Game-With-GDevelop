// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDTextInputFocus;

import jall;
static import org_allbinary_game_layer_GDGameLayer;

//Host capability to choose the text input that gets the keys. A host without it only marks the input as focused.
class GDTextInputFocus : JObjectBase
{
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    enum int KEY_NONE = 0;
    enum int KEY_BACKSPACE = 1;
    enum int KEY_DELETE = 2;
    enum int KEY_LEFT = 3;
    enum int KEY_RIGHT = 4;
    enum int KEY_HOME = 5;
    enum int KEY_END = 6;
    enum int KEY_ENTER = 7;
    enum int KEY_ESCAPE = 8;
    private static __gshared GDTextInputFocus jcell_service;
    private static ref GDTextInputFocus service() { jclinit(); return jcell_service; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_service = new GDTextInputFocus();
}
    

    static void install(GDTextInputFocus service)
    {
        GDTextInputFocus.service = service;
    }
    

    static GDTextInputFocus getInstance()
    {
        return GDTextInputFocus.service;
    }
    

    void focus(GDGameLayer layer)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }
    

    void click(GDGameLayer layer, bool inside)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }
    

    int submissions(GDGameLayer layer)
    {
        return 0;
    }
    

    void press(GDGameLayer layer, int x)
    {
    }
    

    bool key(int key, wchar character, bool isShift, bool isControl)
    {
        return false;
    }
    

    string copy(bool isCut)
    {
        return "";
    }
    

    bool paste(string text)
    {
        return false;
    }
}

