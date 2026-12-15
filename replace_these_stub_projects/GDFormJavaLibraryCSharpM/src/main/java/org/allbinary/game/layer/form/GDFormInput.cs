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

using System;
using System.Linq;
using KeyInterface = org.allbinary.game.input.KeyInterface;
using DownGameKeyEventListenerInterface = org.allbinary.game.input.@event.DownGameKeyEventListenerInterface;
using DownKeyEventListenerInterface = org.allbinary.game.input.@event.DownKeyEventListenerInterface;
using GameKeyEvent = org.allbinary.game.input.@event.GameKeyEvent;
//using GameKeyEventListenerInterface = org.allbinary.game.input.@event.GameKeyEventListenerInterface;
using RawKeyEventListener = org.allbinary.game.input.@event.RawKeyEventListener;
//using UpGameKeyEventListenerInterface = org.allbinary.game.input.@event.UpGameKeyEventListenerInterface;
using BaseMotionGestureEventListener = org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
using AllBinaryEventObject = org.allbinary.logic.util.@event.AllBinaryEventObject;

namespace org.allbinary.game.layer.form;

public class GDFormInput : KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface
{
    public virtual void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
    }

    public virtual void onEvent(AllBinaryEventObject eventObject)
    {
    }

    public virtual void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }

    public virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }

    // throws Exception
    public virtual void onDownKeyEvent(GameKeyEvent keyInteger)
    {
    }

    // throws Exception
    public virtual void onDownKey(int? keyInteger)
    {
    }

    public virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }

    public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

    public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

    public virtual void keyPressed(int keyCode)
    {
    }

    public virtual void keyReleased(int keyCode)
    {
    }

    public virtual void keyPressedByDevice(int keyCode, int deviceId)
    {
    }

    public virtual void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }

    public virtual void reset()
    {
    }

}

