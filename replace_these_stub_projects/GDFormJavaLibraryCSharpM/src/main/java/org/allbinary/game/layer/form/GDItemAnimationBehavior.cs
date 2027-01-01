// Generated Code Do Not Modify

using System;
using System.Linq;
using GameKey = org.allbinary.game.input.GameKey;
using GameKeyFactory = org.allbinary.game.input.GameKeyFactory;
using GDAnimationBehaviorBase = org.allbinary.game.layer.GDAnimationBehaviorBase;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;

namespace org.allbinary.game.layer.form;

public class GDItemAnimationBehavior : GDAnimationBehaviorBase
{
    public readonly GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
    public bool hasFocusField = false;
    public virtual int select(GameKey gameKey, int keyCode)
    {
        return 0;
    }

    public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

    public virtual void keyPressed(int keyCode)
    {
    }

    public virtual bool isFocusable()
    {
        return true;
    }

    public override void setFocus(bool hasFocus)
    {
        this.hasFocusField = hasFocus;
    }

    public override bool hasFocus()
    {
        return this.hasFocusField;
    }

    public virtual int traverse(int gameKeyCode, int top, int bottom, bool action)
    {
        return 0;
    }

}

