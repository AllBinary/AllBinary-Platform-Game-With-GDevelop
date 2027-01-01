/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_layout_GDNode;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_thread_NullRunnable;
static import org_allbinary_game_layout_GDNodeStatsFactory;
static import org_allbinary_game_layout_BaseGDNodeStats;
static import org_allbinary_game_layout_GDObject;

class GDNode : JObjectBase
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias NullRunnable = org_allbinary_thread_NullRunnable.NullRunnable;
    alias GDNodeStatsFactory = org_allbinary_game_layout_GDNodeStatsFactory.GDNodeStatsFactory;
    alias BaseGDNodeStats = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    CommonStrings commonStrings; alias commonStrings_jfield = commonStrings;
    private BaseGDNodeStats nodeStatsFactory; alias nodeStatsFactory_jfield = nodeStatsFactory;
    Runnable currentRunnable; alias currentRunnable_jfield = currentRunnable;
    bool matchedForElse; alias matchedForElse_jfield = matchedForElse;
    private int name; alias name_jfield = name;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNode()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.nodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.currentRunnable = NullRunnable.getInstance();
}
    

    this(int name)
    {
        this.jfields_GDNode();
        this.name = name;
        this.init_();
    }
    

    void init_()
    {
    }
    

    void reset()
    {
        this.currentRunnable = NullRunnable.getInstance();
    }
    

    bool process()
    {
        return true;
    }
    

    bool processExtensionParams(JObject[] objecArray, int[] intArray, long[] longArray, float[] floatArray)
    {
        return true;
    }
    

    void processStats()
    {
        this.nodeStatsFactory.push(2, this.name);
    }
    

    void processStatsE()
    {
        this.nodeStatsFactory.push(3, this.name);
    }
    

    bool processReleased()
    {
        this.processReleasedStats();
        return true;
    }
    

    void processReleasedStats()
    {
        this.nodeStatsFactory.push(4, this.name);
    }
    

    bool processGameKey(GameKeyEvent gameKeyEvent)
    {
        return false;
    }
    

    bool processReleased(GameKeyEvent gameKeyEvent)
    {
        return false;
    }
    

    bool processKeyAsInteger(Integer keyAsInteger)
    {
        return false;
    }
    

    bool processReleased(Integer keyAsInteger)
    {
        return false;
    }
    

    bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        return false;
    }
    

    bool processScrolling(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        return false;
    }
    

    void processMotionStats(MotionGestureEvent motionGestureEvent)
    {
        this.nodeStatsFactory.push(5, this.name);
    }
    

    bool processIndex(int index)
    {
        return false;
    }
    

    void processIndexStats(int index)
    {
        this.nodeStatsFactory.push(6, this.name);
    }
    

    void processEnd()
    {
    }
    

    void processIndexEnd(int index, int createIndex)
    {
    }
    

    void processEndStats()
    {
        this.nodeStatsFactory.push(7, this.name);
    }
    

    bool processCreate()
    {
        if (true) {
            throw jthrowable(new JRuntimeException());
        }
        return true;
    }
    

    bool processCreateWithGDObject(GDObject gdObject)
    {
        if (true) {
            throw jthrowable(new JRuntimeException());
        }
        return true;
    }
    

    bool processCreateByName(GDObject gdObject, string createString, int createIndex)
    {
        if (true) {
            throw jthrowable(new JRuntimeException());
        }
        return true;
    }
    

    bool processCreateGD(GDGameLayer[] gameLayerArray)
    {
        if (true) {
            throw jthrowable(new JRuntimeException());
        }
        return true;
    }
    

    void processCreateStats(GDObject gdObject)
    {
        this.nodeStatsFactory.push(10, this.name);
    }
    

    void processReleasedStats(GDObject gdObject)
    {
        this.nodeStatsFactory.push(11, this.name);
    }
    

    bool processGD(GDGameLayer[] gameLayerArray)
    {
        this.processGDStats(gameLayerArray);
        return false;
    }
    

    void processGDStats(GDGameLayer[] gameLayerArray)
    {
        this.nodeStatsFactory.push(14, this.name);
    }
    

    void processGDGameLayer(GDGameLayer gameLayer, int x, int y)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processGDObject(GDObject gdObject, int x, int y)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processSub()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processMotionSub(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void processArraySub(GDGameLayer[] gameLayerArray)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool processC()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    JObject getReturnValue()
    {
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    long getName()
    {
        return cast(long) (this.name);
    }
}

