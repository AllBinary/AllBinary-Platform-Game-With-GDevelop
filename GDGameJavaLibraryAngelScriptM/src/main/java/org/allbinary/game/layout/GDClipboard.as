// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
class GDClipboard : JObjectBase
{

    GDClipboard@ jinit_GDClipboard()
    {
        return this;
    }
    

    void watchPaste()
    {
    }
}

namespace GDClipboard
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDClipboard().jinit_GDClipboard();
    }

    GDClipboard@ jcell_instance;
    GDClipboard@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDClipboard@ value) property { jclinit(); @jcell_instance = value; }
    

    GDClipboard@ getInstance()
    {
        return GDClipboard::instance;
    }
    

    void install(GDClipboard@ clipboard)
    {
        @GDClipboard::instance = clipboard;
    }
}

