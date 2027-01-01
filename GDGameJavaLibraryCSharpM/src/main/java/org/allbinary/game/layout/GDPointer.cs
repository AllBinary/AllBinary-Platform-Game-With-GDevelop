// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.layout;

public class GDPointer
{
    private static GDPointer instance = new GDPointer();
    private bool visible = true;
    private int latestButtonField = 1;
    private int rightPressesField = 0;
    public virtual void watchButtons()
    {
    }

    public void recordButton(int button)
    {
        if (button == 3) {
            this.rightPressesField = this.rightPressesField + 1;
        }
        this.latestButtonField = button;
    }

    public int rightPresses()
    {
        return this.rightPressesField;
    }

    public int latestButton()
    {
        return this.latestButtonField;
    }

    public static GDPointer getInstance()
    {
        return GDPointer.instance;
    }

    public static void install(GDPointer pointer)
    {
        GDPointer.instance = pointer;
    }

    public void setVisible(bool show)
    {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }

    public virtual void updateCursor(bool show)
    {
    }

}

