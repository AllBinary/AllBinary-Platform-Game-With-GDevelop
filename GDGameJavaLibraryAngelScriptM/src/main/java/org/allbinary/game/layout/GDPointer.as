// Generated Code Do Not Modify
// package org.allbinary.game.layout

class GDPointer : JObjectBase
{
    bool visible_GDPointer;
    int latestButton_GDPointer;
    int rightPresses_GDPointer;

    // Java field initializers run after the super constructor
    void jfields_GDPointer()
    {
    this.visible_GDPointer = true;
    this.latestButton_GDPointer = 1;
    
    }

    GDPointer@ jinit_GDPointer()
    {
        this.jfields_GDPointer();
        return this;
    }
    

    void watchButtons()
    {
    }
    

    void recordButton(int button)
    {
        if (button == 3) {
            this.rightPresses_GDPointer = this.rightPresses_GDPointer + 1;
        }
        this.latestButton_GDPointer = button;
    }
    

    int rightPresses()
    {
        return this.rightPresses_GDPointer;
    }
    

    int latestButton()
    {
        return this.latestButton_GDPointer;
    }
    

    void setVisible(bool show)
    {
        if (this.visible_GDPointer != show) {
            this.visible_GDPointer = show;
            this.updateCursor(show);
        }
    }
    

    void updateCursor(bool show)
    {
    }
}

namespace GDPointer
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDPointer().jinit_GDPointer();
    }

    GDPointer@ jcell_instance;
    GDPointer@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDPointer@ value) property { jclinit(); @jcell_instance = value; }
    

    GDPointer@ getInstance()
    {
        return GDPointer::instance;
    }
    

    void install(GDPointer@ pointer)
    {
        @GDPointer::instance = pointer;
    }
}

