// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
class GDTextInputFocus : JObjectBase
{

    GDTextInputFocus@ jinit_GDTextInputFocus()
    {
        return this;
    }
    

    void focus(GDGameLayer@ layer)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }
    

    void click(GDGameLayer@ layer, bool inside)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }
    

    int submissions(GDGameLayer@ layer)
    {
        return 0;
    }
    

    void press(GDGameLayer@ layer, int x)
    {
    }
    

    bool key(int key, uint16 character, bool isShift, bool isControl)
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

namespace GDTextInputFocus
{
    const int KEY_NONE = 0;
    const int KEY_BACKSPACE = 1;
    const int KEY_DELETE = 2;
    const int KEY_LEFT = 3;
    const int KEY_RIGHT = 4;
    const int KEY_HOME = 5;
    const int KEY_END = 6;
    const int KEY_ENTER = 7;
    const int KEY_ESCAPE = 8;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        
        
        
        
        
        
        
        
        @jcell_service = GDTextInputFocus().jinit_GDTextInputFocus();
    }

    GDTextInputFocus@ jcell_service;
    GDTextInputFocus@ get_service() property { jclinit(); return jcell_service; }
    void set_service(GDTextInputFocus@ value) property { jclinit(); @jcell_service = value; }
    

    void install(GDTextInputFocus@ service)
    {
        @GDTextInputFocus::service = service;
    }
    

    GDTextInputFocus@ getInstance()
    {
        return GDTextInputFocus::service;
    }
}

