// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.layout;

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
public class GDClipboard
{
    private static GDClipboard instance = new GDClipboard();
    public static GDClipboard getInstance()
    {
        return GDClipboard.instance;
    }

    public static void install(GDClipboard clipboard)
    {
        GDClipboard.instance = clipboard;
    }

    public virtual void watchPaste()
    {
    }

}

