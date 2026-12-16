#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.NullRunnable

mutable struct GDNode <: JObject
    logUtil::Any
    commonStrings::Any
    nodeStatsFactory_pGDNode::Any
    currentRunnable::Any
    name_pGDNode::Int32
    GDNode() = new(nothing, nothing, nothing, nothing, Int32(0))
end


function initFieldsGDNode(this::GDNode)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.nodeStatsFactory_pGDNode = AllBinary.getInstance(GDNodeStatsFactory)
    this.currentRunnable = AllBinary.getInstance(NullRunnable)
    
    nothing
end


function initGDNode(this::GDNode, name)
        initFieldsGDNode(this)
        this.name_pGDNode = name
        AllBinary.init(this)
        nothing
end

function newGDNode(name)
    initializeJavaClass(GDNode)
    this = GDNode()
    initGDNode(this, name)
    this
end


function init(this::GDNode)
        nothing
        nothing
end


function reset(this::GDNode)
        this.currentRunnable = AllBinary.getInstance(NullRunnable)
        nothing
end


function process(this::GDNode)
        return true
end


function processExtensionParams(this::GDNode, objecArray, intArray, longArray, floatArray)
        return true
end


function processStats(this::GDNode)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (2 % Int32), this.name_pGDNode)
        nothing
end


function processStatsE(this::GDNode)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (3 % Int32), this.name_pGDNode)
        nothing
end


function processReleased(this::GDNode)
        AllBinary.processReleasedStats(this)
        return true
end


function processReleasedStats(this::GDNode)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (4 % Int32), this.name_pGDNode)
        nothing
end


function processGameKey(this::GDNode, gameKeyEvent::jOverloadType(:GameKeyEvent))
        return false
end


function processReleased(this::GDNode, gameKeyEvent::jOverloadType(:GameKeyEvent))
        return false
end


function processKeyAsInteger(this::GDNode, keyAsInteger::jOverloadType(:Integer))
        return false
end


function processReleased(this::GDNode, keyAsInteger::jOverloadType(:Integer))
        return false
end


function processMotion(this::GDNode, motionGestureEvent::jOverloadType(:MotionGestureEvent), lastMotionGestureInput::jOverloadType(:MotionGestureInput))
        return false
end


function processScrolling(this::GDNode, motionGestureEvent::jOverloadType(:MotionGestureEvent), lastMotionGestureInput::jOverloadType(:MotionGestureInput))
        return false
end


function processMotionStats(this::GDNode, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        AllBinary.push(this.nodeStatsFactory_pGDNode, (5 % Int32), this.name_pGDNode)
        nothing
end


function processIndex(this::GDNode, index)
        return false
end


function processIndexStats(this::GDNode, index)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (6 % Int32), this.name_pGDNode)
        nothing
end


function processEnd(this::GDNode)
        nothing
        nothing
end


function processIndexEnd(this::GDNode, index, createIndex)
        nothing
        nothing
end


function processEndStats(this::GDNode)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (7 % Int32), this.name_pGDNode)
        nothing
end


function processCreate(this::GDNode)
        if true
            throw(jNewException("RuntimeException", ""))
        end
        return true
end


function processCreateWithGDObject(this::GDNode, gdObject::jOverloadType(:GDObject))
        if true
            throw(jNewException("RuntimeException", ""))
        end
        return true
end


function processCreateByName(this::GDNode, gdObject::jOverloadType(:GDObject), createString, createIndex)
        if true
            throw(jNewException("RuntimeException", ""))
        end
        return true
end


function processCreateGD(this::GDNode, gameLayerArray)
        if true
            throw(jNewException("RuntimeException", ""))
        end
        return true
end


function processCreateStats(this::GDNode, gdObject::jOverloadType(:GDObject))
        AllBinary.push(this.nodeStatsFactory_pGDNode, (10 % Int32), this.name_pGDNode)
        nothing
end


function processReleasedStats(this::GDNode, gdObject::jOverloadType(:GDObject))
        AllBinary.push(this.nodeStatsFactory_pGDNode, (11 % Int32), this.name_pGDNode)
        nothing
end


function processGD(this::GDNode, gameLayerArray)
        AllBinary.processGDStats(this, gameLayerArray)
        return false
end


function processGDStats(this::GDNode, gameLayerArray)
        AllBinary.push(this.nodeStatsFactory_pGDNode, (14 % Int32), this.name_pGDNode)
        nothing
end


function processGDGameLayer(this::GDNode, gameLayer::jOverloadType(:GDGameLayer), x, y)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processGDObject(this::GDNode, gdObject::jOverloadType(:GDObject), x, y)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processSub(this::GDNode)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processMotionSub(this::GDNode, motionGestureEvent::jOverloadType(:MotionGestureEvent), lastMotionGestureInput::jOverloadType(:MotionGestureInput))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processArraySub(this::GDNode, gameLayerArray)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processC(this::GDNode)
        throw(jNewException("RuntimeException", ""))
end


function getReturnValue(this::GDNode)
        return AllBinary.getInstance(NullUtil).NULL_OBJECT
end


function getName(this::GDNode)
        return jNarrow(Int64, this.name_pGDNode)
end

