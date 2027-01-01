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
// package org.allbinary.game.layout

class GDNode : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings;
    BaseGDNodeStats@ nodeStatsFactory_GDNode;
    Runnable@ currentRunnable;
    bool matchedForElse;
    int name_GDNode;

    // Java field initializers run after the super constructor
    void jfields_GDNode()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings = CommonStrings::getInstance();
    @this.nodeStatsFactory_GDNode = GDNodeStatsFactory::getInstance();
    @this.currentRunnable = NullRunnable::getInstance();
    
    
    }
    

    GDNode@ jinit_GDNode(int name)
    {
        this.jfields_GDNode();
        this.name_GDNode = name;
        this.init();
        return this;
    }
    

    void init()
    {
    }
    

    void reset()
    {
        @this.currentRunnable = NullRunnable::getInstance();
    }
    

    bool process()
    {
        return true;
    }
    

    bool processExtensionParams(JObject@[]@ objecArray, int[]@ intArray, int64[]@ longArray, float[]@ floatArray)
    {
        return true;
    }
    

    void processStats()
    {
        this.nodeStatsFactory_GDNode.push(2, this.name_GDNode);
    }
    

    void processStatsE()
    {
        this.nodeStatsFactory_GDNode.push(3, this.name_GDNode);
    }
    

    bool processReleased()
    {
        this.processReleasedStats();
        return true;
    }
    

    void processReleasedStats()
    {
        this.nodeStatsFactory_GDNode.push(4, this.name_GDNode);
    }
    

    bool processGameKey(GameKeyEvent@ gameKeyEvent)
    {
        return false;
    }
    

    bool processReleased(GameKeyEvent@ gameKeyEvent)
    {
        return false;
    }
    

    bool processKeyAsInteger(JInteger@ keyAsInteger)
    {
        return false;
    }
    

    bool processReleased(JInteger@ keyAsInteger)
    {
        return false;
    }
    

    bool processMotion(MotionGestureEvent@ motionGestureEvent, MotionGestureInput@ lastMotionGestureInput)
    {
        return false;
    }
    

    bool processScrolling(MotionGestureEvent@ motionGestureEvent, MotionGestureInput@ lastMotionGestureInput)
    {
        return false;
    }
    

    void processMotionStats(MotionGestureEvent@ motionGestureEvent)
    {
        this.nodeStatsFactory_GDNode.push(5, this.name_GDNode);
    }
    

    bool processIndex(int index)
    {
        return false;
    }
    

    void processIndexStats(int index)
    {
        this.nodeStatsFactory_GDNode.push(6, this.name_GDNode);
    }
    

    void processEnd()
    {
    }
    

    void processIndexEnd(int index, int createIndex)
    {
    }
    

    void processEndStats()
    {
        this.nodeStatsFactory_GDNode.push(7, this.name_GDNode);
    }
    

    bool processCreate()
    {
        if (true) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return true;
    }
    

    bool processCreateWithGDObject(GDObject@ gdObject)
    {
        if (true) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return true;
    }
    

    bool processCreateByName(GDObject@ gdObject, string createString, int createIndex)
    {
        if (true) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return true;
    }
    

    bool processCreateGD(GDGameLayer@[]@ gameLayerArray)
    {
        if (true) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        return true;
    }
    

    void processCreateStats(GDObject@ gdObject)
    {
        this.nodeStatsFactory_GDNode.push(10, this.name_GDNode);
    }
    

    void processReleasedStats(GDObject@ gdObject)
    {
        this.nodeStatsFactory_GDNode.push(11, this.name_GDNode);
    }
    

    bool processGD(GDGameLayer@[]@ gameLayerArray)
    {
        this.processGDStats(gameLayerArray);
        return false;
    }
    

    void processGDStats(GDGameLayer@[]@ gameLayerArray)
    {
        this.nodeStatsFactory_GDNode.push(14, this.name_GDNode);
    }
    

    void processGDGameLayer(GDGameLayer@ gameLayer, int x, int y)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void processGDObject(GDObject@ gdObject, int x, int y)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void processSub()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void processMotionSub(MotionGestureEvent@ motionGestureEvent, MotionGestureInput@ lastMotionGestureInput)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void processArraySub(GDGameLayer@[]@ gameLayerArray)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool processC()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    JObject@ getReturnValue()
    {
        return NullUtil::getInstance().NULL_OBJECT;
    }
    

    int64 getName()
    {
        return int64(this.name_GDNode);
    }
}

