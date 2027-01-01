# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRenderView
extends JObject

const jinterfaces_GDRenderView = " "
const jclassname_GDRenderView = "org.allbinary.game.layer.GDRenderView"
var layers_pGDRenderView = null
var left = 0
var top = 0
var width_pGDRenderView = 0
var height_pGDRenderView = 0
var excluded_pGDRenderView = ""
var projectPart_pGDRenderView = ""
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDRenderView()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDRenderView()
    EMPTY = value
    return value

static var jclinitstate_GDRenderView = false
static func jclinit_GDRenderView():
    if jclinitstate_GDRenderView:
        return
    jclinitstate_GDRenderView = true
    EMPTY = GDRenderView.new().jinit_GDRenderView_0()

func jfields_GDRenderView():
    self.layers_pGDRenderView = AllBinaryGameLayerManager.getNullInstance_0()
    return self

func jinit_GDRenderView_0():
    jclinit_GDRenderView()
    super.jinit_JObject_0()
    self.jfields_GDRenderView()
    return self

func showProject_3(part, width, height):
    self.width_pGDRenderView = width
    self.height_pGDRenderView = height
    self.projectPart_pGDRenderView = part

func capture_6(layers, left, top, width, height, excluded):
    self.layers_pGDRenderView = layers
    self.left = left
    self.top = top
    self.width_pGDRenderView = width
    self.height_pGDRenderView = height
    self.excluded_pGDRenderView = excluded

func paint_5(graphics, x, y, width, height):
    if ((J.s_length_0(self.projectPart_pGDRenderView) > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var color = graphics.getColor_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN110000 = GDProjectEditor.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        jcN110000.paintPart_6(graphics, self.projectPart_pGDRenderView, x, y, self.width_pGDRenderView, self.height_pGDRenderView)
        if jexc_pending[0] and JThrowable.pending != null: return false
        graphics.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((self.width_pGDRenderView <= 0) or (self.height_pGDRenderView <= 0)) or (width <= 0)) or (height <= 0)):
        return false
    var clipX = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var clipY = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var clipW = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var clipH = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((x >= (((int(clipX + clipW) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) or (y >= (((int(clipY + clipH) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or ((((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipX)) or ((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipY)):
        return true
    var projection = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var saved = projection.clipViewport_5(graphics, x, y, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var mapped = false
    var jjrN110748 = 0
    var jrvN110748 = null
    while true:
        var jcN110944 = J.jtofloat(J.jtofloat(width) / J.jtofloat(self.width_pGDRenderView))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN110976 = J.jtofloat(J.jtofloat(height) / J.jtofloat(self.height_pGDRenderView))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN110903 = projection.viewport_5(graphics, x, y, jcN110944, jcN110976)
        if jexc_pending[0] and JThrowable.pending != null: break
        mapped = jcN110903
        if jexc_pending[0] and JThrowable.pending != null: break
        if (not mapped):
            jrvN110748 = false
            if jexc_pending[0] and JThrowable.pending != null: break
            jjrN110748 = 1
            break
        if true:
            var i = (((int(self.layers_pGDRenderView.getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jfor0 = true
            while true:
                if jfor0:
                    jfor0 = false
                else:
                    i = J.jint(i - 1)
                if not (((i >= 0))): break
                if ((not (J.jinstanceof(self.layers_pGDRenderView.getLayerAt_1(i), "GDGameLayer")))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                var item = self.layers_pGDRenderView.getLayerAt_1(i)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN111212 = item.isVisible_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                if (((((not jcN111212) or item.isDestroyed_0()) or not J.jsame(item.renderView, GDRenderView.EMPTY)) or J.s_equals_1(self.excluded_pGDRenderView, item.gdObject.name))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                item.paintView_4(graphics, self.left, self.top, true)
                if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN110751 = JThrowable.take() if jexc_pending[0] else null
        if mapped:
            projection.transform_2(graphics, 1.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        projection.restoreViewport_6(graphics, saved, clipX, clipY, clipW, clipH)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jfxN110751 != null: JThrowable.jraise(jfxN110751)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if jjrN110748 != 0: return jrvN110748
    return true

