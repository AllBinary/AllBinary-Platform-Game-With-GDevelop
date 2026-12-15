// Generated Code Do Not Modify

using System;
using System.Linq;
using DownKeyEventListenerInterface = org.allbinary.game.input.@event.DownKeyEventListenerInterface;
using GameKeyEvent = org.allbinary.game.input.@event.GameKeyEvent;
using RawKeyEventListener = org.allbinary.game.input.@event.RawKeyEventListener;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
using AllBinaryEventObject = org.allbinary.logic.util.@event.AllBinaryEventObject;

namespace org.allbinary.game.layer.form;

public class GDForm : RawKeyEventListener, DownKeyEventListenerInterface
{
    public GDForm()
    {
    }

    public virtual void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
    }

    public virtual void submit()
    {
    }

    public virtual void open()
    {
    }

    // throws Exception
    public virtual void close()
    {
    }

    public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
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

    public virtual void onEvent(AllBinaryEventObject eventObject)
    {
    }

    public virtual int append(GDGameLayer gameLayerAsItem)
    {
        return -1;
    }

    public virtual void delete(int itemNum)
    {
    }

    public virtual void deleteAll()
    {
    }

    public virtual GDGameLayer get(int itemNum)
    {
        throw new SystemException();
    }

    public virtual int getHeight()
    {
        return -1;
    }

    public virtual int getWidth()
    {
        return -1;
    }

    public virtual void insert(int itemNum, GDGameLayer gameLayerAsItem)
    {
    }

    public virtual void set(int itemNum, GDGameLayer gameLayerAsItem)
    {
    }

    public virtual void setItemStateListener(GDGameLayerItemStateListener iListener)
    {
    }

    public virtual int size()
    {
        return 0;
    }

    public virtual void fireItemStateListener(GDGameLayer gameLayerAsItem)
    {
    }

    public virtual void fireItemStateListener()
    {
    }

    public virtual void hideNotify()
    {
    }

    public virtual void keyPressed(int keyCode)
    {
    }

    public virtual void keyReleased(int keyCode)
    {
    }

    public virtual void keyRepeated(int keyCode)
    {
    }

    public virtual void keyPressedByDevice(int keyCode, int deviceId)
    {
    }

    public virtual void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }

    public virtual void showNotify()
    {
    }

    public virtual int traverse(int keyCode, int top, int bottom)
    {
        return -1;
    }

    private int getTopVisibleIndex(int top)
    {
        return -1;
    }

    private int getBottomVisibleIndex(int bottom)
    {
        return -1;
    }

    private int getHeightToItem(int itemIndex)
    {
        return -1;
    }

    public virtual void reset()
    {
    }

}

