// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.canvas;

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
public class GDPreview
{
    private static GDPreview service = new GDPreview();
    public static void install(GDPreview service)
    {
        GDPreview.service = service;
    }

    public static GDPreview getInstance()
    {
        return GDPreview.service;
    }

    public virtual void load(string path)
    {
    }

    public virtual void show()
    {
    }

    public virtual void show(string path, string text)
    {
    }

}

