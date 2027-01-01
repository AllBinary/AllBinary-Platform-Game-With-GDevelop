# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDScrollView
extends JObject

const jinterfaces_GDScrollView = " "
const jclassname_GDScrollView = "org.allbinary.game.layer.GDScrollView"
var width_pGDScrollView = 0
var height_pGDScrollView = 0
var track_pGDScrollView = 0
var thumb_pGDScrollView = 0
var stride_pGDScrollView = 0
var limit_pGDScrollView = 0
var pixels_pGDScrollView = null
var view_pGDScrollView = null
var pointer_pGDScrollView = J.jint(-1)
var start_pGDScrollView = 0
var initial_pGDScrollView = 0
var thumbDrag_pGDScrollView = false
var page_pGDScrollView = false
var offset_pGDScrollView = 0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDScrollView()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDScrollView()
    EMPTY = value
    return value

static var jclinitstate_GDScrollView = false
static func jclinit_GDScrollView():
    if jclinitstate_GDScrollView:
        return
    jclinitstate_GDScrollView = true
    EMPTY = GDScrollView.new().jinit_GDScrollView_0()

func jfields_GDScrollView():
    self.pixels_pGDScrollView = J.jnewarray(0, 0)
    self.view_pGDScrollView = J.jnewarray(0, 0)
    return self

func jinit_GDScrollView_0():
    jclinit_GDScrollView()
    super.jinit_JObject_0()
    self.jfields_GDScrollView()
    pass
    return self

func jinit_GDScrollView_5(asset, width, height, track, thumb):
    jclinit_GDScrollView()
    super.jinit_JObject_0()
    self.jfields_GDScrollView()
    var atlas = GDWorldImage.load_1(asset)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width_pGDScrollView = width
    self.height_pGDScrollView = height
    self.track_pGDScrollView = track
    self.thumb_pGDScrollView = thumb
    var jcN84185 = atlas.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.stride_pGDScrollView = jcN84185
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84225 = atlas.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.limit_pGDScrollView = (((int(jcN84225 - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if (((self.limit_pGDScrollView < 0) or (self.stride_pGDScrollView < (((int(width + track) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (thumb > height)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(asset))
        return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84423 = atlas.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.pixels_pGDScrollView = J.jnewarray((((int(self.stride_pGDScrollView * jcN84423) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.view_pGDScrollView = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var jcN84566 = atlas.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    atlas.getRGB_7(self.pixels_pGDScrollView, 0, self.stride_pGDScrollView, 0, 0, self.stride_pGDScrollView, jcN84566)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func position_0():
    return self.offset_pGDScrollView

func range_0():
    return self.limit_pGDScrollView

func thumbY_1(position):
    return (0 if (self.limit_pGDScrollView == 0) else Math.round_f(J.jtofloat(J.jtofloat(J.jtofloat(position) * J.jtofloat(((((int(self.height_pGDScrollView - self.thumb_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) / J.jtofloat(self.limit_pGDScrollView))))

func drag_5(id, x, y, currentY, released):
    if (((((self.limit_pGDScrollView == 0) or (x < 0)) or (y < 0)) or (x >= self.width_pGDScrollView)) or (y >= self.height_pGDScrollView)):
        return
    if (self.pointer_pGDScrollView == J.jint(-1)):
        self.pointer_pGDScrollView = id
        self.initial_pGDScrollView = self.offset_pGDScrollView
        self.start_pGDScrollView = y
        self.thumbDrag_pGDScrollView = ((self.track_pGDScrollView > 0) and (x >= (((int(self.width_pGDScrollView - self.track_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        var top = thumbY_1(self.offset_pGDScrollView)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.page_pGDScrollView = (self.thumbDrag_pGDScrollView and (((y < top) or (y >= (((int(top + self.thumb_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.pointer_pGDScrollView != id):
        return
    if self.page_pGDScrollView:
        if released:
            var jcN85905 = thumbY_1(self.initial_pGDScrollView)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.offset_pGDScrollView = (0 if (currentY < jcN85905) else self.limit_pGDScrollView)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        var delta = (((int(currentY - self.start_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var change = (Math.round_f(J.jtofloat(J.jtofloat(J.jtofloat(delta) * J.jtofloat(self.limit_pGDScrollView)) / J.jtofloat(Math.max_2(1, (((int(self.height_pGDScrollView - self.thumb_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) if self.thumbDrag_pGDScrollView else J.jint(-delta))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.offset_pGDScrollView = Math.max_2(0, Math.min_2(self.limit_pGDScrollView, (((int(self.initial_pGDScrollView + change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if released:
        self.pointer_pGDScrollView = J.jint(-1)

func end_0():
    self.pointer_pGDScrollView = J.jint(-1)

func paint_3(graphics, x, y):
    var position = self.offset_pGDScrollView
    var top = thumbY_1(position)
    if jexc_pending[0] and JThrowable.pending != null: return
    var textWidth = (((int(self.width_pGDScrollView - self.track_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var row = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                row = J.jint(row + 1)
            if not (((row < self.height_pGDScrollView))): break
            var dest = (((int(row * self.width_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            System.arraycopy_5(self.pixels_pGDScrollView, (((int(((((int(position + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.view_pGDScrollView, dest, textWidth)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.track_pGDScrollView == 0):
                continue
            System.arraycopy_5(self.pixels_pGDScrollView, (((int((((int(row * self.stride_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + textWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.view_pGDScrollView, (((int(dest + textWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.track_pGDScrollView)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((row >= top) and (row < (((int(top + self.thumb_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                var start = (((int((((int(((((int(row - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.width_pGDScrollView) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var col = 0
                    while ((col < self.track_pGDScrollView)):
                        var color = self.pixels_pGDScrollView[(((int(start + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        if ((J.jushr(color, 24)) > 127):
                            self.view_pGDScrollView[(((int((((int(dest + textWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = color
                        col = J.jint(col + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.view_pGDScrollView, 0, self.width_pGDScrollView, x, y, self.width_pGDScrollView, self.height_pGDScrollView, true)
    if jexc_pending[0] and JThrowable.pending != null: return

