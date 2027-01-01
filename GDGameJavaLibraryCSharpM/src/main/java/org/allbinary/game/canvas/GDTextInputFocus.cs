// Generated Code Do Not Modify

using System;
using System.Linq;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
public class GDTextInputFocus
{
    public const int KEY_NONE = 0;
    public const int KEY_BACKSPACE = 1;
    public const int KEY_DELETE = 2;
    public const int KEY_LEFT = 3;
    public const int KEY_RIGHT = 4;
    public const int KEY_HOME = 5;
    public const int KEY_END = 6;
    public const int KEY_ENTER = 7;
    public const int KEY_ESCAPE = 8;
    private static GDTextInputFocus service = new GDTextInputFocus();
    public static void install(GDTextInputFocus service)
    {
        GDTextInputFocus.service = service;
    }

    public static GDTextInputFocus getInstance()
    {
        return GDTextInputFocus.service;
    }

    public virtual void focus(GDGameLayer layer)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }

    public virtual void click(GDGameLayer layer, bool inside)
    {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }

    public virtual int submissions(GDGameLayer layer)
    {
        return 0;
    }

    public virtual void press(GDGameLayer layer, int x)
    {
    }

    public virtual bool key(int key, char character, bool isShift, bool isControl)
    {
        return false;
    }

    public virtual string copy(bool isCut)
    {
        return "";
    }

    public virtual bool paste(string text)
    {
        return false;
    }

}

