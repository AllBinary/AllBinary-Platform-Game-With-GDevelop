// Generated Code Do Not Modify
module org_allbinary_game_layout_GDPointer;

import jall;

class GDPointer : JObjectBase
{
    private bool visible = true; alias visible_jfield = visible;
    private int latestButton_jfield = 1;
    private int rightPresses_jfield;
    private static __gshared GDPointer jcell_instance;
    private static ref GDPointer instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDPointer();
}
    

    void watchButtons()
    {
    }
    

    final void recordButton(int button)
    {
        if (button == 3) {
            this.rightPresses_jfield = this.rightPresses_jfield + 1;
        }
        this.latestButton_jfield = button;
    }
    

    int rightPresses()
    {
        return this.rightPresses_jfield;
    }
    

    int latestButton()
    {
        return this.latestButton_jfield;
    }
    

    static GDPointer getInstance()
    {
        return GDPointer.instance;
    }
    

    static void install(GDPointer pointer)
    {
        GDPointer.instance = pointer;
    }
    

    void setVisible(bool show)
    {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }
    

    void updateCursor(bool show)
    {
    }
}

