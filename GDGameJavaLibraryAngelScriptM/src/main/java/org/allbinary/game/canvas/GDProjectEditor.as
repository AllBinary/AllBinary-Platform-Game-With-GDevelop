// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
class GDProjectEditor : JObjectBase
{

    GDProjectEditor@ jinit_GDProjectEditor()
    {
        return this;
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
    

    void paintPart(Graphics@ graphics, string part, int x, int y, int width, int height)
    {
    }
}

namespace GDProjectEditor
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_service = GDProjectEditor().jinit_GDProjectEditor();
    }

    GDProjectEditor@ jcell_service;
    GDProjectEditor@ get_service() property { jclinit(); return jcell_service; }
    void set_service(GDProjectEditor@ value) property { jclinit(); @jcell_service = value; }
    

    void install(GDProjectEditor@ service)
    {
        @GDProjectEditor::service = service;
    }
    

    GDProjectEditor@ getInstance()
    {
        return GDProjectEditor::service;
    }
}

