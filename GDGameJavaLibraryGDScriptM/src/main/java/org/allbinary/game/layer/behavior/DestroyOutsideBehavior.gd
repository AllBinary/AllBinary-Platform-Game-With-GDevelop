# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
class_name DestroyOutsideBehavior
extends GDBehavior

const jinterfaces_DestroyOutsideBehavior = " "
const jclassname_DestroyOutsideBehavior = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior"
var gdUtil_pDestroyOutsideBehavior = null

func jfields_DestroyOutsideBehavior():
    self.gdUtil_pDestroyOutsideBehavior = GDUtil.getInstance_0()
    return self

func jinit_DestroyOutsideBehavior_0():
    super.jinit_GDBehavior_0()
    self.jfields_DestroyOutsideBehavior()
    return self

func process_3(gameLayerList, index, graphics):
    return process_4(gameLayerList, index, graphics, 0.0)
func process_3_BasicArrayList_int_Graphics(gameLayerList, index, graphics):
    return process_3(gameLayerList, index, graphics)

func process_4(gameLayerList, index, graphics, border):
    var jcN111335 = SceneWindowWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN111346 = SceneWindowHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return process_6(gameLayerList, index, graphics, border, jcN111335, jcN111346)

func process_6(gameLayerList, index, graphics, border, sceneWidth, sceneHeight):
    var gameLayer = gameLayerList.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var gdObject = gameLayer.gdObject
    if (gdObject == null):
        return false
    if ((float(gdObject.xP) > (float((((int(sceneWidth + gdObject.Width_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + border))) and not (jexc_pending[0] and JThrowable.pending != null):
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((float(gdObject.yP) > (float((((int(sceneHeight + gdObject.Height_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + border))) and not (jexc_pending[0] and JThrowable.pending != null):
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((float((((int(gdObject.yP + gdObject.Height_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) < (-border))) and not (jexc_pending[0] and JThrowable.pending != null):
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((float((((int(gdObject.xP + gdObject.Width_1(graphics)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) < (-border))) and not (jexc_pending[0] and JThrowable.pending != null):
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func SceneWindowWidth_0():
    return self.gdUtil_pDestroyOutsideBehavior.SceneWindowWidth_0()

func SceneWindowHeight_0():
    return self.gdUtil_pDestroyOutsideBehavior.SceneWindowHeight_0()

