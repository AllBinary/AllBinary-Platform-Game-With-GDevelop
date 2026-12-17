# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
class_name PathFindingBehavior
extends GDBehavior

const jinterfaces_PathFindingBehavior = " "
const jclassname_PathFindingBehavior = "org.allbinary.game.layer.behavior.PathFindingBehavior"
static var instance = null
static func jget_instance():
    jclinit_PathFindingBehavior()
    return instance
static func jset_instance(value):
    jclinit_PathFindingBehavior()
    instance = value
    return value

static var jclinitstate_PathFindingBehavior = false
static func jclinit_PathFindingBehavior():
    if jclinitstate_PathFindingBehavior:
        return
    jclinitstate_PathFindingBehavior = true
    instance = PathFindingBehavior.new().jinit_PathFindingBehavior_0()

func jfields_PathFindingBehavior():
    return self

static func getInstance_0():
    jclinit_PathFindingBehavior()
    return PathFindingBehavior.instance

func jinit_PathFindingBehavior_0():
    jclinit_PathFindingBehavior()
    super.jinit_GDBehavior_0()
    self.jfields_PathFindingBehavior()
    pass
    return self

func process_3(gameLayerList, index, graphics):
    var gameLayer = gameLayerList.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var gdObject = gameLayer.gdObject
    if (gdObject == null):
        return false
    return false

func setTarget_4(sourceGameLayer, targetGameLayer, x, y):
    targetGameLayer.setAllBinaryGameLayerManager_1(sourceGameLayer.allBinaryGameLayerManagerP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pathFindingLayerInterface = (sourceGameLayer)
    pathFindingLayerInterface.setTarget_1(targetGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

