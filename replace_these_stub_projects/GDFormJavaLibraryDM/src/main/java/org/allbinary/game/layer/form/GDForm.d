// Generated Code Do Not Modify
module org_allbinary_game_layer_form_GDForm;

import jall;
static import org_allbinary_game_input_event_DownKeyEventListenerInterface;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_RawKeyEventListener;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_game_layer_form_GDGameLayerItemStateListener;

class GDForm : JObjectBase, org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener, org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface
{
    alias DownKeyEventListenerInterface = org_allbinary_game_input_event_DownKeyEventListenerInterface.DownKeyEventListenerInterface;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias RawKeyEventListener = org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias GDGameLayerItemStateListener = org_allbinary_game_layer_form_GDGameLayerItemStateListener.GDGameLayerItemStateListener;
    

    this()
    {
    }
    

    void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
    }
    

    void submit()
    {
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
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
    

    void onEvent(AllBinaryEventObject eventObject)
    {
    }
    

    int append(GDGameLayer gameLayerAsItem)
    {
        return -1;
    }
    

    void delete_(int itemNum)
    {
    }
    

    void deleteAll()
    {
    }
    

    GDGameLayer get(int itemNum)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getHeight()
    {
        return -1;
    }
    

    int getWidth()
    {
        return -1;
    }
    

    void insert(int itemNum, GDGameLayer gameLayerAsItem)
    {
    }
    

    void set(int itemNum, GDGameLayer gameLayerAsItem)
    {
    }
    

    void setItemStateListener(GDGameLayerItemStateListener iListener)
    {
    }
    

    int size()
    {
        return 0;
    }
    

    void fireItemStateListener(GDGameLayer gameLayerAsItem)
    {
    }
    

    void fireItemStateListener()
    {
    }
    

    void hideNotify()
    {
    }
    

    void keyPressed(int keyCode)
    {
    }
    

    void keyReleased(int keyCode)
    {
    }
    

    void keyRepeated(int keyCode)
    {
    }
    

    void keyPressedByDevice(int keyCode, int deviceId)
    {
    }
    

    void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }
    

    void showNotify()
    {
    }
    

    int traverse(int keyCode, int top, int bottom)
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
    

    void reset()
    {
    }
}

