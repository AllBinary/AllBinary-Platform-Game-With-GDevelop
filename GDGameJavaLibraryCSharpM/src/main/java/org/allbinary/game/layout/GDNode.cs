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

using System;
using System.Linq;
using GameKeyEvent = org.allbinary.game.input.@event.GameKeyEvent;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using MotionGestureInput = org.allbinary.input.motion.gesture.MotionGestureInput;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
using NullUtil = org.allbinary.logic.NullUtil;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using CommonStrings = org.allbinary.@string.CommonStrings;
using NullRunnable = org.allbinary.thread.NullRunnable;

namespace org.allbinary.game.layout;

public class GDNode
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly CommonStrings commonStrings = CommonStrings.getInstance();
    private readonly BaseGDNodeStats nodeStatsFactory = GDNodeStatsFactory.getInstance();
    public global::java.lang.Runnable currentRunnable = NullRunnable.getInstance();
    public bool matchedForElse = false;
    private readonly int name;
    public GDNode(int name)
    {
        this.name = name;
        this.init();
    }

    public virtual void init()
    {
    }

    public virtual void reset()
    {
        this.currentRunnable = NullRunnable.getInstance();
    }

    // throws Exception
    public virtual bool process()
    {
        return true;
    }

    public virtual bool processExtensionParams(object[] objecArray, int[] intArray, long[] longArray, float[] floatArray)
    {
        return true;
    }

    public virtual void processStats()
    {
        this.nodeStatsFactory.push(2, this.name);
    }

    public virtual void processStatsE()
    {
        this.nodeStatsFactory.push(3, this.name);
    }

    // throws Exception
    public virtual bool processReleased()
    {
        this.processReleasedStats();
        return true;
    }

    public virtual void processReleasedStats()
    {
        this.nodeStatsFactory.push(4, this.name);
    }

    // throws Exception
    public virtual bool processGameKey(GameKeyEvent gameKeyEvent)
    {
        return false;
    }

    // throws Exception
    public virtual bool processReleased(GameKeyEvent gameKeyEvent)
    {
        return false;
    }

    // throws Exception
    public virtual bool processKeyAsInteger(int? keyAsInteger)
    {
        return false;
    }

    // throws Exception
    public virtual bool processReleased(int? keyAsInteger)
    {
        return false;
    }

    // throws Exception
    public virtual bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        return false;
    }

    // throws Exception
    public virtual bool processScrolling(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        return false;
    }

    public virtual void processMotionStats(MotionGestureEvent motionGestureEvent)
    {
        this.nodeStatsFactory.push(5, this.name);
    }

    // throws Exception
    public virtual bool processIndex(int index)
    {
        return false;
    }

    // throws Exception
    public virtual void processIndexStats(int index)
    {
        this.nodeStatsFactory.push(6, this.name);
    }

    // throws Exception
    public virtual void processEnd()
    {
    }

    // throws Exception
    public virtual void processIndexEnd(int index, int createIndex)
    {
    }

    // throws Exception
    public virtual void processEndStats()
    {
        this.nodeStatsFactory.push(7, this.name);
    }

    // throws Exception
    public virtual bool processCreate()
    {
        if (true) {
            throw new SystemException();
        }
        return true;
    }

    // throws Exception
    public virtual bool processCreateWithGDObject(GDObject gdObject)
    {
        if (true) {
            throw new SystemException();
        }
        return true;
    }

    // throws Exception
    public virtual bool processCreateByName(GDObject gdObject, string createString, int createIndex)
    {
        if (true) {
            throw new SystemException();
        }
        return true;
    }

    // throws Exception
    public virtual bool processCreateGD(GDGameLayer[] gameLayerArray)
    {
        if (true) {
            throw new SystemException();
        }
        return true;
    }

    public virtual void processCreateStats(GDObject gdObject)
    {
        this.nodeStatsFactory.push(10, this.name);
    }

    public virtual void processReleasedStats(GDObject gdObject)
    {
        this.nodeStatsFactory.push(11, this.name);
    }

    // throws Exception
    public virtual bool processGD(GDGameLayer[] gameLayerArray)
    {
        this.processGDStats(gameLayerArray);
        return false;
    }

    public virtual void processGDStats(GDGameLayer[] gameLayerArray)
    {
        this.nodeStatsFactory.push(14, this.name);
    }

    public virtual void processGDGameLayer(GDGameLayer gameLayer, int x, int y)
    {
        throw new SystemException();
    }

    public virtual void processGDObject(GDObject gdObject, int x, int y)
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual void processSub()
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual void processMotionSub(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual void processArraySub(GDGameLayer[] gameLayerArray)
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual bool processC()
    {
        throw new SystemException();
    }

    public virtual object getReturnValue()
    {
        return NullUtil.getInstance().NULL_OBJECT;
    }

    public virtual long getName()
    {
        return unchecked(((long) this.name));
    }

}

