# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
class_name DestroyOutsideBehavior
extends GDBehavior

const jinterfaces_DestroyOutsideBehavior = " "
const jclassname_DestroyOutsideBehavior = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior"
var gameTickDisplayInfoSingleton_pDestroyOutsideBehavior = null

func jfields_DestroyOutsideBehavior():
    self.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior = GameTickDisplayInfoSingleton.getInstance_0()
    return self

func jinit_DestroyOutsideBehavior_0():
    super.jinit_GDBehavior_0()
    self.jfields_DestroyOutsideBehavior()
    return self

func process_3(gameLayerList, index, graphics):
    var gameLayer = gameLayerList.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var gdObject = gameLayer.gdObject
    if (gdObject == null):
        return false
    if (gdObject.xP > (((int(SceneWindowWidth_0() + gdObject.Width_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (gdObject.yP > (((int(SceneWindowHeight_0() + gdObject.Width_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (gdObject.yP < J.jint(-gdObject.Width_1(graphics))):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (gdObject.xP < J.jint(-gdObject.Height_1(graphics))):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func SceneWindowWidth_0():
    return self.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior.getLastWidth_0()

func SceneWindowHeight_0():
    return self.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior.getLastHeight_0()

