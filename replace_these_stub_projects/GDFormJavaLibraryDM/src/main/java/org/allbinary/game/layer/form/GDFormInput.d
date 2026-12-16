/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_form_GDFormInput;

import jall;
static import org_allbinary_game_input_KeyInterface;
static import org_allbinary_game_input_event_DownGameKeyEventListenerInterface;
static import org_allbinary_game_input_event_DownKeyEventListenerInterface;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_RawKeyEventListener;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_logic_util_event_AllBinaryEventObject;

class GDFormInput : JObjectBase, org_allbinary_game_input_KeyInterface.KeyInterface, org_allbinary_game_input_event_DownGameKeyEventListenerInterface.DownGameKeyEventListenerInterface, org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener, org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener, org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface
{
    alias KeyInterface = org_allbinary_game_input_KeyInterface.KeyInterface;
    alias DownGameKeyEventListenerInterface = org_allbinary_game_input_event_DownGameKeyEventListenerInterface.DownGameKeyEventListenerInterface;
    alias DownKeyEventListenerInterface = org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias RawKeyEventListener = org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener;
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    

    void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
    

    void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    void onDownKeyEvent(GameKeyEvent keyInteger)
    {
    }
    

    void onDownKey(Integer keyInteger)
    {
    }
    

    void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    void keyPressed(int keyCode)
    {
    }
    

    void keyReleased(int keyCode)
    {
    }
    

    void keyPressedByDevice(int keyCode, int deviceId)
    {
    }
    

    void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }
    

    void reset()
    {
    }
}

