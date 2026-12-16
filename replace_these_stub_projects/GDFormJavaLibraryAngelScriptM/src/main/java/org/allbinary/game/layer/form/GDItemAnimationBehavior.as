// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

class GDItemAnimationBehavior : GDAnimationBehaviorBase
{
    GameKeyFactory@ gameKeyFactory;
    bool hasFocus;

    // Java field initializers run after the super constructor
    void jfields_GDItemAnimationBehavior()
    {
    @this.gameKeyFactory = GameKeyFactory::getInstance();
    
    }

    GDItemAnimationBehavior@ jinit_GDItemAnimationBehavior()
    {
        this.jinit_GDAnimationBehaviorBase();
        this.jfields_GDItemAnimationBehavior();
        return this;
    }
    

    int select(GameKey@ gameKey, int keyCode)
    {
        return 0;
    }
    

    void onMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
    }
    

    void keyPressed(int keyCode)
    {
    }
    

    bool isFocusable()
    {
        return true;
    }
    

    void setFocus(bool hasFocus)
    {
        this.hasFocus = hasFocus;
    }
    

    bool hasFocus()
    {
        return this.hasFocus;
    }
    

    int traverse(int gameKeyCode, int top, int bottom, bool action)
    {
        return 0;
    }
}

