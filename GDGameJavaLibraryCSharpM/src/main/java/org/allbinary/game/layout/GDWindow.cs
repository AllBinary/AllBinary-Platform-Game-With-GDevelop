// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.layout;

// Host capability to ask before the window of the program closes. A host without it closes at once. 
public class GDWindow
{
    private static GDWindow instance = new GDWindow();
    public static GDWindow getInstance()
    {
        return GDWindow.instance;
    }

    public static void install(GDWindow window)
    {
        GDWindow.instance = window;
    }

    public virtual void watchClose()
    {
    }

    public virtual void close()
    {
    }

}

