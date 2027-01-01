# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDViewControl
extends JObject

const jinterfaces_GDViewControl = " "
const jclassname_GDViewControl = "org.allbinary.game.layer.GDViewControl"
var width_pGDViewControl = 0
var size_pGDViewControl = 0
var color_pGDViewControl = 0
var trackHeight_pGDViewControl = 0
var low_pGDViewControl = 0.0
var high_pGDViewControl = 0.0
var spacing_pGDViewControl = 0.0
var value_pGDViewControl = 0.0
var checkbox_pGDViewControl = false
var checked_pGDViewControl = false
var readOnly_pGDViewControl = false
var topAligned_pGDViewControl = false
var border_pGDViewControl = false
var left_pGDViewControl = 0
var top_pGDViewControl = 0
var right_pGDViewControl = 0
var bottom_pGDViewControl = 0
var outline = 0
var thickness = 1
var drawBorder_pGDViewControl = false
var pixels_pGDViewControl = null
var lineColor_pGDViewControl = 0
var filledWidth_pGDViewControl = J.jint(-1)
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDViewControl()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDViewControl()
    EMPTY = value
    return value

static var jclinitstate_GDViewControl = false
static func jclinit_GDViewControl():
    if jclinitstate_GDViewControl:
        return
    jclinitstate_GDViewControl = true
    EMPTY = GDViewControl.new().jinit_GDViewControl_0()

func jfields_GDViewControl():
    self.pixels_pGDViewControl = J.jnewarray(0, 0)
    return self

func jinit_GDViewControl_0():
    jclinit_GDViewControl()
    super.jinit_JObject_0()
    self.jfields_GDViewControl()
    return self

func meter_4(width, height, maximum, value):
    if (((((width < 1) or (height < 1)) or (width > 4096)) or (height > 4096)) or ((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 4194304)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid continuous bar dimensions"))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    slider_8(width, height, 1, 0x1877d3, 0.0, maximum, 0.0, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.readOnly_pGDViewControl = true
    self.topAligned_pGDViewControl = true

func maximum_0():
    return self.high_pGDViewControl

func isMeter_0():
    return self.topAligned_pGDViewControl

func parseColor_1(tint):
    var jcN70464 = J.s_replace_2(tint, " ", "")
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return GDRichText.rgb_1(jcN70464)

func slider_8(length, height, thumb, tint, minimum, maximum, interval, initial):
    self.width_pGDViewControl = Math.max_2(1, length)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.trackHeight_pGDViewControl = Math.max_2(1, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.size_pGDViewControl = Math.max_2(1, thumb)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.color_pGDViewControl = tint
    self.low_pGDViewControl = minimum
    self.high_pGDViewControl = maximum
    self.spacing_pGDViewControl = interval
    setValue_1(initial)
    if jexc_pending[0] and JThrowable.pending != null: return

func checkbox_3(side, tint, initial):
    self.checkbox_pGDViewControl = true
    self.color_pGDViewControl = tint
    self.size_pGDViewControl = side
    self.checked_pGDViewControl = initial

func setChecked_1(value):
    self.checked_pGDViewControl = value

func setReadOnly_1(readOnly):
    self.readOnly_pGDViewControl = readOnly

func checked_0():
    return self.checked_pGDViewControl

func setValue_1(next):
    self.value_pGDViewControl = Math.min_2(self.high_pGDViewControl, Math.max_2(self.low_pGDViewControl, next))
    if jexc_pending[0] and JThrowable.pending != null: return

func setMaximum_1(maximum):
    self.high_pGDViewControl = Math.max_2(self.low_pGDViewControl, maximum)
    if jexc_pending[0] and JThrowable.pending != null: return
    setValue_1(self.value_pGDViewControl)
    if jexc_pending[0] and JThrowable.pending != null: return

func value_0():
    return self.value_pGDViewControl

func contains_2(x, y):
    if self.readOnly_pGDViewControl:
        return false
    if self.checkbox_pGDViewControl:
        return ((((x >= 0) and (y >= 0)) and (x < self.size_pGDViewControl)) and (y < self.size_pGDViewControl))
    return ((((not self.border_pGDViewControl) and (x >= J.jdiv(J.jint(-self.size_pGDViewControl), 2))) and (x <= (((int(self.width_pGDViewControl + J.jdiv(self.size_pGDViewControl, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (Math.abs_1(y) <= self.size_pGDViewControl))

func input_2(x, press):
    if self.readOnly_pGDViewControl:
        return
    if self.checkbox_pGDViewControl:
        if press:
            self.checked_pGDViewControl = (not self.checked_pGDViewControl)
        return
    var offset = (float((float(x) * ((self.high_pGDViewControl - self.low_pGDViewControl)))) / float(self.width_pGDViewControl))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.spacing_pGDViewControl > 0.0):
        var jcN72421 = (float(offset) / self.spacing_pGDViewControl)
        if jexc_pending[0] and JThrowable.pending != null: return
        var ticks = Math.round_1(jcN72421)
        if jexc_pending[0] and JThrowable.pending != null: return
        var inverse = (float(1.0) / self.spacing_pGDViewControl)
        if jexc_pending[0] and JThrowable.pending != null: return
        setValue_1((self.low_pGDViewControl + (((float(float(ticks)) / inverse) if (inverse == Math.rint_1(inverse)) else (float(ticks) * self.spacing_pGDViewControl)))))
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        setValue_1((self.low_pGDViewControl + offset))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func rectangle_5(x1, y1, x2, y2, tint):
    self.border_pGDViewControl = true
    self.drawBorder_pGDViewControl = true
    self.left_pGDViewControl = x1
    self.top_pGDViewControl = y1
    self.right_pGDViewControl = x2
    self.bottom_pGDViewControl = y2
    self.color_pGDViewControl = tint

func beginFrame_0():
    self.drawBorder_pGDViewControl = false

func paintMeter_3(graphics, x, y):
    var filled = (J.jd2i(Math.round_1((float((float(self.width_pGDViewControl) * ((self.value_pGDViewControl - self.low_pGDViewControl)))) / ((self.high_pGDViewControl - self.low_pGDViewControl))))) if (self.high_pGDViewControl > self.low_pGDViewControl) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var length = (((int(self.width_pGDViewControl * self.trackHeight_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (((length != J.jlen(self.pixels_pGDViewControl)) or (filled != self.filledWidth_pGDViewControl)) or (self.lineColor_pGDViewControl != self.color_pGDViewControl)):
        if (J.jlen(self.pixels_pGDViewControl) != length):
            self.pixels_pGDViewControl = J.jnewarray(length, 0)
        self.lineColor_pGDViewControl = self.color_pGDViewControl
        self.filledWidth_pGDViewControl = filled
        var paint = (J.jint(0xff000000) | self.color_pGDViewControl)
        if true:
            var column = 0
            while ((column < self.width_pGDViewControl)):
                self.pixels_pGDViewControl[column] = (paint if (column < filled) else 0x609ba9b8)
                column = J.jint(column + 1)
        if true:
            var offset = self.width_pGDViewControl
            while ((offset < length)):
                System.arraycopy_5(self.pixels_pGDViewControl, 0, self.pixels_pGDViewControl, offset, self.width_pGDViewControl)
                if jexc_pending[0] and JThrowable.pending != null: return
                offset = (((int(offset + self.width_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDViewControl, 0, self.width_pGDViewControl, x, (y if self.topAligned_pGDViewControl else (((int(y - J.jdiv(self.trackHeight_pGDViewControl, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.width_pGDViewControl, self.trackHeight_pGDViewControl, true)
    if jexc_pending[0] and JThrowable.pending != null: return

func edge_5(graphics, x, y, width, height):
    var jcN74298 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = Math.max_2(x, jcN74298)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN74371 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = Math.max_2(y, jcN74371)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN74461 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN74477 = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var right = Math.min_2((((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN74461 + jcN74477) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN74568 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN74584 = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottom = Math.min_2((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN74568 + jcN74584) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((left >= right) or (top >= bottom)):
        return
    var length = (((int(((((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((length > J.jlen(self.pixels_pGDViewControl)) or (self.lineColor_pGDViewControl != self.color_pGDViewControl)):
        self.pixels_pGDViewControl = J.jnewarray(length, 0)
        self.lineColor_pGDViewControl = self.color_pGDViewControl
        Arrays.fill_2(self.pixels_pGDViewControl, (J.jint(0xff000000) | self.color_pGDViewControl))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDViewControl, 0, (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    if self.border_pGDViewControl:
        if self.drawBorder_pGDViewControl:
            var width = (((int(self.right_pGDViewControl - self.left_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var height = (((int(self.bottom_pGDViewControl - self.top_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            edge_5(graphics, (((int(x + self.left_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.top_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
            if jexc_pending[0] and JThrowable.pending != null: return
            edge_5(graphics, (((int(x + self.left_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bottom_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
            if jexc_pending[0] and JThrowable.pending != null: return
            edge_5(graphics, (((int(x + self.left_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.top_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
            if jexc_pending[0] and JThrowable.pending != null: return
            edge_5(graphics, (((int((((int(x + self.right_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.top_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.readOnly_pGDViewControl and (not self.checkbox_pGDViewControl)) and ((self.topAligned_pGDViewControl or (self.trackHeight_pGDViewControl >= self.size_pGDViewControl)))):
        paintMeter_3(graphics, x, y)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var radius = J.jdiv(self.size_pGDViewControl, 2)
    var width = (self.size_pGDViewControl if self.checkbox_pGDViewControl else (((int(self.width_pGDViewControl + self.size_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if ((width <= 0) or (self.size_pGDViewControl <= 0)):
        return
    if (J.jlen(self.pixels_pGDViewControl) != (((int(width * self.size_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.pixels_pGDViewControl = J.jnewarray((((int(width * self.size_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var thumb = (((int(radius + ((J.jd2i(Math.round_1((float((float(self.width_pGDViewControl) * ((self.value_pGDViewControl - self.low_pGDViewControl)))) / ((self.high_pGDViewControl - self.low_pGDViewControl))))) if (self.high_pGDViewControl > self.low_pGDViewControl) else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var ink = (J.jint(0xff000000) | self.color_pGDViewControl)
    if true:
        var row = 0
        while ((row < self.size_pGDViewControl)):
            if true:
                var column = 0
                while ((column < width)):
                    var pixel = 0
                    if self.checkbox_pGDViewControl:
                        var edge = ((((row < 2) or (column < 2)) or (row >= (((int(self.size_pGDViewControl - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (column >= (((int(self.size_pGDViewControl - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        var tick = (((Math.abs_1((((int((((int(row + Math.abs_1((((int(column - J.jdiv(self.size_pGDViewControl, 3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv((((int(self.size_pGDViewControl * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1) and (column >= J.jdiv(self.size_pGDViewControl, 6))) and (column < J.jdiv((((int(self.size_pGDViewControl * 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 6)))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        pixel = (ink if (edge or ((self.checked_pGDViewControl and (not tick)))) else J.jint(0xffffffff))
                    else:
                        var dx = (((int(column - thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var dy = (((int(row - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if ((((int((((int(dx * dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(dy * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= (((int(radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                            pixel = ink
                        elif ((((column >= radius) and (column < (((int(width - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (row >= (((int(radius - J.jdiv(self.trackHeight_pGDViewControl, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (row < (((int((((int(radius - J.jdiv(self.trackHeight_pGDViewControl, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.trackHeight_pGDViewControl) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                            pixel = (ink if (column < thumb) else J.jint(0xff9ba9b8))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.pixels_pGDViewControl[(((int((((int(row * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + column) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = pixel
                    column = J.jint(column + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDViewControl, 0, width, (x if self.checkbox_pGDViewControl else (((int(x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (y if self.checkbox_pGDViewControl else (((int(y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), width, self.size_pGDViewControl, true)
    if jexc_pending[0] and JThrowable.pending != null: return

