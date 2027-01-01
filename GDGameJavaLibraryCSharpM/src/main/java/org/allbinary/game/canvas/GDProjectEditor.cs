// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.canvas;

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
public class GDProjectEditor
{
    private static GDProjectEditor service = new GDProjectEditor();
    public static void install(GDProjectEditor service)
    {
        GDProjectEditor.service = service;
    }

    public static GDProjectEditor getInstance()
    {
        return GDProjectEditor.service;
    }

    public virtual string run(string command, string argument)
    {
        return "";
    }

    public virtual string text(string part, int row, string key)
    {
        return "";
    }

    public virtual int number(string part, int row, string key)
    {
        return 0;
    }

    public virtual bool mayClose()
    {
        return true;
    }

    public virtual void paintPart(Graphics graphics, string part, int x, int y, int width, int height)
    {
    }

}

