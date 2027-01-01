// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Host capability to ask before the window of the program closes. A host without it closes at once. 
class GDWindow : JObjectBase
{

    GDWindow@ jinit_GDWindow()
    {
        return this;
    }
    

    void watchClose()
    {
    }
    

    void close()
    {
    }
}

namespace GDWindow
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDWindow().jinit_GDWindow();
    }

    GDWindow@ jcell_instance;
    GDWindow@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDWindow@ value) property { jclinit(); @jcell_instance = value; }
    

    GDWindow@ getInstance()
    {
        return GDWindow::instance;
    }
    

    void install(GDWindow@ window)
    {
        @GDWindow::instance = window;
    }
}

