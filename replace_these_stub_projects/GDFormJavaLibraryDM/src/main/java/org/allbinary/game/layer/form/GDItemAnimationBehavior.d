// Generated Code Do Not Modify
module org_allbinary_game_layer_form_GDItemAnimationBehavior;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;

class GDItemAnimationBehavior : org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    GameKeyFactory gameKeyFactory;
    bool hasFocus_jfield;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDItemAnimationBehavior()
{
    this.gameKeyFactory = GameKeyFactory.getInstance();
}

this()
{
    this.jfields_GDItemAnimationBehavior();
}
    

    int select(GameKey gameKey, int keyCode)
    {
        return 0;
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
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
        this.hasFocus_jfield = hasFocus;
    }
    

    bool hasFocus()
    {
        return this.hasFocus_jfield;
    }
    

    int traverse(int gameKeyCode, int top, int bottom, bool action)
    {
        return 0;
    }
}

