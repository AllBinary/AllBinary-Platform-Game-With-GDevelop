# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDStrokeSurface
extends JObject

const jinterfaces_GDStrokeSurface = " "
const jclassname_GDStrokeSurface = "org.allbinary.game.layer.GDStrokeSurface"
var stride_pGDStrokeSurface = 0
var rows_pGDStrokeSurface = 0
var pixels_pGDStrokeSurface = null
var left_pGDStrokeSurface = 0
var top_pGDStrokeSurface = 0
var right_pGDStrokeSurface = 0
var bottom_pGDStrokeSurface = 0
var color_pGDStrokeSurface = J.jint(0xff000000)
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDStrokeSurface()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDStrokeSurface()
    EMPTY = value
    return value

static var jclinitstate_GDStrokeSurface = false
static func jclinit_GDStrokeSurface():
    if jclinitstate_GDStrokeSurface:
        return
    jclinitstate_GDStrokeSurface = true
    EMPTY = GDStrokeSurface.new().jinit_GDStrokeSurface_2(0, 0)

func jfields_GDStrokeSurface():
    return self

func jinit_GDStrokeSurface_2(width, height):
    jclinit_GDStrokeSurface()
    super.jinit_JObject_0()
    self.jfields_GDStrokeSurface()
    self.stride_pGDStrokeSurface = width
    self.rows_pGDStrokeSurface = height
    self.pixels_pGDStrokeSurface = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    self.left_pGDStrokeSurface = width
    self.top_pGDStrokeSurface = height
    return self

func width_0():
    return Math.max_2(0, (((int(self.right_pGDStrokeSurface - self.left_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func height_0():
    return Math.max_2(0, (((int(self.bottom_pGDStrokeSurface - self.top_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func left_0():
    return self.left_pGDStrokeSurface

func top_0():
    return self.top_pGDStrokeSurface

func setColor_1(rgb):
    if not J.jsame(self, GDStrokeSurface.EMPTY):
        self.color_pGDStrokeSurface = (J.jint(0xff000000) | rgb)

func clear_0():
    if ((width_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var y = self.top_pGDStrokeSurface
        while ((y < self.bottom_pGDStrokeSurface)):
            Arrays.fill_4(self.pixels_pGDStrokeSurface, (((int((((int(y * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.left_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.right_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.left_pGDStrokeSurface = self.stride_pGDStrokeSurface
    self.right_pGDStrokeSurface = 0
    self.top_pGDStrokeSurface = self.rows_pGDStrokeSurface
    self.bottom_pGDStrokeSurface = 0

func stroke_5(x1, y1, x2, y2, diameter):
    if ((diameter <= 0.0) or J.jsame(self, GDStrokeSurface.EMPTY)):
        return
    var radius = Math.max_2(0.5, (float(diameter) / 2.0))
    if jexc_pending[0] and JThrowable.pending != null: return
    var minX = Math.max_2(0, J.jd2i(Math.floor_1((Math.min_2(x1, x2) - radius))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var minY = Math.max_2(0, J.jd2i(Math.floor_1((Math.min_2(y1, y2) - radius))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var maxX = Math.min_2((((int(self.stride_pGDStrokeSurface - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.ceil_1((Math.max_2(x1, x2) + radius))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var maxY = Math.min_2((((int(self.rows_pGDStrokeSurface - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.ceil_1((Math.max_2(y1, y2) + radius))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dx = (x2 - x1)
    var dy = (y2 - y1)
    var squared = ((dx * dx) + (dy * dy))
    if true:
        var y = minY
        while ((y <= maxY)):
            if true:
                var x = minX
                while ((x <= maxX)):
                    var t = (float(0) if (squared == 0.0) else Math.max_2(0, Math.min_2(1, (float((((((float(x) - x1)) * dx) + (((float(y) - y1)) * dy)))) / squared))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var rx = ((float(x) - x1) - (t * dx))
                    var ry = ((float(y) - y1) - (t * dy))
                    if (((rx * rx) + (ry * ry)) <= (radius * radius)):
                        self.pixels_pGDStrokeSurface[(((int((((int(y * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = self.color_pGDStrokeSurface
                        self.left_pGDStrokeSurface = Math.min_2(self.left_pGDStrokeSurface, x)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.top_pGDStrokeSurface = Math.min_2(self.top_pGDStrokeSurface, y)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.right_pGDStrokeSurface = Math.max_2(self.right_pGDStrokeSurface, (((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.bottom_pGDStrokeSurface = Math.max_2(self.bottom_pGDStrokeSurface, (((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                    x = J.jint(x + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func pixel_2(x, y):
    if ((((x < self.left_pGDStrokeSurface) or (x >= self.right_pGDStrokeSurface)) or (y < self.top_pGDStrokeSurface)) or (y >= self.bottom_pGDStrokeSurface)):
        return 0
    return self.pixels_pGDStrokeSurface[(((int((((int(y * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]

func snapshot_0():
    if ((width_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return GDStrokeSurface.EMPTY
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN72541 = width_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN72552 = height_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var image = GDStrokeSurface.new().jinit_GDStrokeSurface_2(jcN72541, jcN72552)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    image.left_pGDStrokeSurface = 0
    image.top_pGDStrokeSurface = 0
    image.right_pGDStrokeSurface = image.stride_pGDStrokeSurface
    image.bottom_pGDStrokeSurface = image.rows_pGDStrokeSurface
    if true:
        var row = 0
        while ((row < image.rows_pGDStrokeSurface)):
            System.arraycopy_5(self.pixels_pGDStrokeSurface, (((int((((int(((((int(row + self.top_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.left_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.pixels_pGDStrokeSurface, (((int(row * image.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.stride_pGDStrokeSurface)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return image

func paint_3(graphics, x, y):
    var jcN73011 = width_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN73011 > 0) and (height_0() > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN73186 = width_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN73197 = height_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.drawRGB_8(self.pixels_pGDStrokeSurface, (((int((((int(self.top_pGDStrokeSurface * self.stride_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.left_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.stride_pGDStrokeSurface, (((int(x + self.left_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.top_pGDStrokeSurface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN73186, jcN73197, true)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

