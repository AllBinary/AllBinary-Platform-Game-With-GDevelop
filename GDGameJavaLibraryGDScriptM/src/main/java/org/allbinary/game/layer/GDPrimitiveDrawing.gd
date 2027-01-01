# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDPrimitiveDrawing
extends JAnimation

const jinterfaces_GDPrimitiveDrawing = " "
const jclassname_GDPrimitiveDrawing = "org.allbinary.game.layer.GDPrimitiveDrawing"
var logUtil = null
var animationListArray = null
var circularIndexUtil_pGDPrimitiveDrawing = null
var colorAnimationInUseList = null
var colorAnimationCacheList = null
var aRetangleFilledAnimationInUseList = null
var aRetangleFilledAnimationCacheList = null
var animationList = null
var composite_pGDPrimitiveDrawing = null
var fill_pGDPrimitiveDrawing = 0xffffff
var outline_pGDPrimitiveDrawing = 0
var clearBetweenFrames = true
var strokes_pGDPrimitiveDrawing = null
var strokeIndex_pGDPrimitiveDrawing = 0
var nextStroke_pGDPrimitiveDrawing = 0
var absolute = false
var filled = true
var fillOpacity = 255
var outlineSize = 1
var outlineOpacity = 255

func jfields_GDPrimitiveDrawing():
    self.logUtil = LogUtil.getInstance_0()
    self.animationListArray = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.circularIndexUtil_pGDPrimitiveDrawing = CircularIndexUtil.createInstance_1(J.jlen(self.animationListArray))
    self.colorAnimationInUseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.colorAnimationCacheList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.aRetangleFilledAnimationInUseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.aRetangleFilledAnimationCacheList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.animationList = self.animationListArray[(((int(J.jlen(self.animationListArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    self.composite_pGDPrimitiveDrawing = J.jnewarray(0, 0)
    self.strokes_pGDPrimitiveDrawing = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDPrimitiveDrawing_0():
    super.jinit_JAnimation_0()
    self.jfields_GDPrimitiveDrawing()
    return self

static func over_2(foreground, background):
    var front = J.jushr(foreground, 24)
    var back = J.jdiv((((int((J.jushr(background, 24)) * ((((int(255 - front) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
    if (back == 0):
        return foreground
    var alpha = (((int(front + back) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var result = J.jint(alpha << (24 & 31))
    if true:
        var shift = 0
        while ((shift <= 16)):
            var channel = J.jdiv(((((int((((int((((foreground >> (shift & 31)) & 255)) * front) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int((((background >> (shift & 31)) & 255)) * back) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), alpha)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            result = (result | J.jint(channel << (shift & 31)))
            shift = (((int(shift + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return result

func paintStrokes_5(graphics, list, start, x, y):
    var end = start
    var left = Integer.MAX_VALUE
    var top = Integer.MAX_VALUE
    var right = Integer.MIN_VALUE
    var bottom = Integer.MIN_VALUE
    while (((end < list.size_0()) and J.jinstanceof(list.get_1(end), "Stroke"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var stroke = list.get_1(end)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if ((((stroke.rectangle or (stroke.outlineAlpha < 255)) or (((stroke.opacity == 255) and self.clearBetweenFrames))) or (stroke.thickness > 0)) or (stroke.fill < 0)):
            break
        var radius = (stroke.size if stroke.circle else J.jdiv(((((int(stroke.size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
        var bx = (stroke.x1 if stroke.circle else stroke.x2)
        var by = (stroke.y1 if stroke.circle else stroke.y2)
        left = Math.min_2(left, (((int((((int(x + Math.min_2(stroke.x1, bx)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        right = Math.max_2(right, (((int((((int((((int(x + Math.max_2(stroke.x1, bx)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        top = Math.min_2(top, (((int((((int(y + Math.min_2(stroke.y1, by)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        bottom = Math.max_2(bottom, (((int((((int((((int(y + Math.max_2(stroke.y1, by)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        end = J.jint(end + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (end <= (((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return start
    var jcN94981 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    left = Math.max_2(left, jcN94981)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN95041 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    top = Math.max_2(top, jcN95041)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN95105 = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN95121 = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    right = Math.min_2(right, (((int(jcN95105 + jcN95121) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN95186 = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN95202 = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    bottom = Math.min_2(bottom, (((int(jcN95186 + jcN95202) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var width = (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var height = (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((width <= 0) or (height <= 0)):
        return end
    if (J.jlen(self.composite_pGDPrimitiveDrawing) < (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.composite_pGDPrimitiveDrawing = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    Arrays.fill_4(self.composite_pGDPrimitiveDrawing, 0, (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if true:
        var i = start
        while ((i < end)):
            var stroke = list.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            stroke.raster_7(self.composite_pGDPrimitiveDrawing, left, top, width, height, x, y)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    graphics.drawRGB_8(self.composite_pGDPrimitiveDrawing, 0, width, left, top, width, height, true)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return end

func drawBand_3(x, upper, lower):
    if (((J.jlen(x) < 2) or (J.jlen(x) != J.jlen(upper))) or (J.jlen(x) != J.jlen(lower))):
        return
    var jcN99271 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN99304 = Band.new().jinit_Band_4(x, upper, lower, self)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationListArray[jcN99271].add_1(jcN99304)
    if jexc_pending[0] and JThrowable.pending != null: return

func clearShapes_0():
    var jcN99465 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationListArray[jcN99465].clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.strokeIndex_pGDPrimitiveDrawing = self.nextStroke_pGDPrimitiveDrawing

func rectangle_4(x, y, x2, y2):
    draw_6(false, x, y, x2, y2, 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN99626 = self.strokes_pGDPrimitiveDrawing.get_1((((int(self.strokeIndex_pGDPrimitiveDrawing - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN99626.rectangle = true
    if jexc_pending[0] and JThrowable.pending != null: return

func color_2(changeFill, value):
    if changeFill:
        self.fill_pGDPrimitiveDrawing = value
    else:
        self.outline_pGDPrimitiveDrawing = value

func draw_6(circle, x, y, endX, endY, size):
    while ((self.strokes_pGDPrimitiveDrawing.size_0() <= self.strokeIndex_pGDPrimitiveDrawing)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN99964 = Stroke.new().jinit_Stroke_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.strokes_pGDPrimitiveDrawing.add_1(jcN99964)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var stroke = self.strokes_pGDPrimitiveDrawing.get_1(self.strokeIndex_pGDPrimitiveDrawing)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.strokeIndex_pGDPrimitiveDrawing = (((int(self.strokeIndex_pGDPrimitiveDrawing + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    stroke.circle = circle
    stroke.rectangle = false
    stroke.outlineAlpha = self.outlineOpacity
    stroke.x1 = x
    stroke.y1 = y
    stroke.x2 = endX
    stroke.y2 = endY
    stroke.size = Math.max_2(1, size)
    if jexc_pending[0] and JThrowable.pending != null: return
    stroke.fill = (self.fill_pGDPrimitiveDrawing if self.filled else J.jint(-1))
    stroke.opacity = self.fillOpacity
    stroke.outline = self.outline_pGDPrimitiveDrawing
    stroke.thickness = self.outlineSize
    var jcN100579 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationListArray[jcN100579].add_1(stroke)
    if jexc_pending[0] and JThrowable.pending != null: return

func nextFrame_0():
    if (not self.clearBetweenFrames):
        var jcN100816 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.animationList = self.animationListArray[jcN100816]
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.nextStroke_pGDPrimitiveDrawing = (self.nextStroke_pGDPrimitiveDrawing ^ 1)
    self.strokeIndex_pGDPrimitiveDrawing = self.nextStroke_pGDPrimitiveDrawing
    var jcN100931 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationList = self.animationListArray[jcN100931]
    if jexc_pending[0] and JThrowable.pending != null: return
    self.circularIndexUtil_pGDPrimitiveDrawing.next_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN101000 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationListArray[jcN101000].clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.colorAnimationCacheList.addAllList_1(self.colorAnimationInUseList)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.colorAnimationInUseList.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.aRetangleFilledAnimationCacheList.addAllList_1(self.aRetangleFilledAnimationInUseList)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.aRetangleFilledAnimationInUseList.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func addFillColor_1(basicColor):
    if ((self.colorAnimationCacheList.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var colorAnimation = JAnimation.new().jinit_JAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        colorAnimation.setBasicColorP_1(basicColor)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN101544 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.animationListArray[jcN101544].add_1(colorAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.colorAnimationInUseList.add_1(colorAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN101274 = self.colorAnimationCacheList.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var colorAnimation = self.colorAnimationCacheList.removeAt_1((((int(jcN101274 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        colorAnimation.setBasicColorP_1(basicColor)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN101369 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.animationListArray[jcN101369].add_1(colorAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.colorAnimationInUseList.add_1(colorAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func addFillRectangle_4(x, y, x2, y2):
    if ((self.aRetangleFilledAnimationCacheList.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var rectangleFilledAnimation = ARectangleFilledAnimation.new().jinit_ARectangleFilledAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        rectangleFilledAnimation.x = x
        rectangleFilledAnimation.y = y
        rectangleFilledAnimation.setWidth_1((((int(x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        rectangleFilledAnimation.setHeight_1((((int(y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN102274 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.animationListArray[jcN102274].add_1(rectangleFilledAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN101758 = self.aRetangleFilledAnimationCacheList.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var rectangleFilledAnimation = self.aRetangleFilledAnimationCacheList.removeAt_1((((int(jcN101758 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        rectangleFilledAnimation.x = x
        rectangleFilledAnimation.y = y
        rectangleFilledAnimation.setWidth_1((((int(x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        rectangleFilledAnimation.setHeight_1((((int(y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN101976 = self.circularIndexUtil_pGDPrimitiveDrawing.getIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.animationListArray[jcN101976].add_1(rectangleFilledAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paintXY_3(graphics, x, y):
    var animationList = self.animationList
    var size = animationList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        var jfor12 = true
        while true:
            if jfor12:
                jfor12 = false
            else:
                index = J.jint(index + 1)
            if not (((index < size))): break
            if (J.jinstanceof(animationList.get_1(index), "Stroke")) and not (jexc_pending[0] and JThrowable.pending != null):
                var end = paintStrokes_5(graphics, animationList, index, x, y)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (end > index):
                    index = (((int(end - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN102781 = animationList.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            (jcN102781).paintXY_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func paintXY_3_Graphics_int_int(graphics, x, y):
    return paintXY_3(graphics, x, y)

func paintThreedXYZ_4(graphics, x, y, z):
    var animationList = self.animationList
    var size = animationList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var animation = null
    if true:
        var index = 0
        while ((index < size)):
            animation = animationList.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            animation.paintThreedXYZ_4(graphics, x, y, z)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
func paintThreedXYZ_4_Graphics_int_int_int(graphics, x, y, z):
    return paintThreedXYZ_4(graphics, x, y, z)
class Stroke extends JAnimation:
    const jinterfaces_Stroke = " "
    const jclassname_Stroke = "org.allbinary.game.layer.Stroke"
    var x1 = 0
    var y1 = 0
    var x2 = 0
    var y2 = 0
    var size = 0
    var fill = 0
    var outline = 0
    var thickness = 0
    var opacity = 0
    var circle = false
    var rectangle = false
    var outlineAlpha = 0
    var pixels_pStroke = null
    
    func jfields_Stroke():
        self.pixels_pStroke = J.jnewarray(0, 0)
        return self
    
    func jinit_Stroke_0():
        super.jinit_JAnimation_0()
        self.jfields_Stroke()
        return self
    
    func paintWithOutline_5(graphics, ax, ay, bx, by):
        var sizeRadius = (float(0) if self.rectangle else ((float(self.size) if self.circle else (float(self.size) * 0.5))))
        var extent = (((int(J.jd2i(Math.ceil_1(sizeRadius)) + self.thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var minX = Math.min_2(ax, bx)
        if jexc_pending[0] and JThrowable.pending != null: return
        var minY = Math.min_2(ay, by)
        if jexc_pending[0] and JThrowable.pending != null: return
        var maxX = Math.max_2(ax, bx)
        if jexc_pending[0] and JThrowable.pending != null: return
        var maxY = Math.max_2(ay, by)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85044 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = Math.max_2(jcN85044, (((int(minX - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85130 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = Math.max_2(jcN85130, (((int(minY - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85220 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85236 = graphics.getClipWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = Math.min_2((((int(jcN85220 + jcN85236) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(maxX + extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85336 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN85352 = graphics.getClipHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = Math.min_2((((int(jcN85336 + jcN85352) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(maxY + extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var width = (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var height = (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if ((width <= 0) or (height <= 0)):
            return
        if (J.jlen(self.pixels_pStroke) < (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            self.pixels_pStroke = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        var inside = (0 if (self.fill < 0) else ((J.jint(self.opacity << (24 & 31))) | ((self.fill & 0xffffff))))
        var outside = (0 if (self.outline < 0) else ((J.jint(self.outlineAlpha << (24 & 31))) | ((self.outline & 0xffffff))))
        var dx = float((((int(bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var dy = float((((int(by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var length = ((dx * dx) + (dy * dy))
        var edge = (sizeRadius + float(self.thickness))
        var index = 0
        if true:
            var row = top
            while ((row < bottom)):
                if true:
                    var col = left
                    while ((col < right)):
                        if self.rectangle:
                            var distance = Math.max_2(Math.max_2((((int(minX - col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(col - maxX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), Math.max_2((((int(minY - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(row - maxY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var jtemp2 = index
                            index = J.jint(index + 1)
                            self.pixels_pStroke[jtemp2] = (inside if (distance <= 0) else (outside if (distance <= self.thickness) else 0))
                        else:
                            var s = (float(0) if (length == 0.0) else Math.min_2(1, Math.max_2(0, (float((((float(((((int(col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx) + (float(((((int(row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy)))) / length))))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var x = (float((((int(col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (s * dx))
                            var y = (float((((int(row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (s * dy))
                            var square = ((x * x) + (y * y))
                            var jtemp1 = index
                            index = J.jint(index + 1)
                            self.pixels_pStroke[jtemp1] = (inside if (square <= (sizeRadius * sizeRadius)) else (outside if (square <= (edge * edge)) else 0))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        col = J.jint(col + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.drawRGB_8(self.pixels_pStroke, 0, width, left, top, width, height, true)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func paintFill_5(graphics, ax, ay, bx, by):
        if ((self.opacity == 0) or (self.fill < 0)):
            return
        var radius = (self.size if self.circle else J.jdiv(((((int(self.size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
        var jcN87652 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = Math.max_2(jcN87652, (((int(Math.min_2(ax, bx) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN87765 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = Math.max_2(jcN87765, (((int(Math.min_2(ay, by) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN87882 = graphics.getClipX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN87898 = graphics.getClipWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = Math.min_2((((int(jcN87882 + jcN87898) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(Math.max_2(ax, bx) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN88025 = graphics.getClipY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN88041 = graphics.getClipHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = Math.min_2((((int(jcN88025 + jcN88041) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(Math.max_2(ay, by) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var width = (((int(right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var height = (((int(bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if ((width <= 0) or (height <= 0)):
            return
        if (J.jlen(self.pixels_pStroke) < (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            self.pixels_pStroke = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        Arrays.fill_4(self.pixels_pStroke, 0, (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if jexc_pending[0] and JThrowable.pending != null: return
        raster_7(self.pixels_pStroke, left, top, width, height, (((int(ax - self.x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(ay - self.y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.drawRGB_8(self.pixels_pStroke, 0, width, left, top, width, height, true)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func raster_7(buffer, minX, minY, width, height, originX, originY):
        if ((self.opacity == 0) or (self.fill < 0)):
            return
        var ax = (((int(originX + self.x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var ay = (((int(originY + self.y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var bx = (ax if self.circle else (((int(originX + self.x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var by = (ay if self.circle else (((int(originY + self.y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var radius = (self.size if self.circle else J.jdiv(((((int(self.size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
        var left = Math.max_2(minX, (((int(Math.min_2(ax, bx) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = Math.max_2(minY, (((int(Math.min_2(ay, by) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var right = Math.min_2((((int(minX + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(Math.max_2(ax, bx) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var bottom = Math.min_2((((int(minY + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(Math.max_2(ay, by) + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var color = ((J.jint(self.opacity << (24 & 31))) | ((self.fill & 0xffffff)))
        var dx = float((((int(bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var dy = float((((int(by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        var length = ((dx * dx) + (dy * dy))
        var extent = (float(self.size) if self.circle else (float(self.size) * 0.5))
        if true:
            var row = top
            while ((row < bottom)):
                var index = (((int((((int((((int(((((int(row - minY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - minX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var col = left
                    while ((col < right)):
                        var t = (float(0) if (length == 0.0) else Math.max_2(0, Math.min_2(1, (float((((float(((((int(col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx) + (float(((((int(row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy)))) / length))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var x = (float((((int(col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (t * dx))
                        var y = (float((((int(row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (t * dy))
                        if (((x * x) + (y * y)) <= (extent * extent)):
                            var jcN90558 = GDPrimitiveDrawing.over_2(color, buffer[index])
                            if jexc_pending[0] and JThrowable.pending != null: return
                            buffer[index] = jcN90558
                            if jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        index = J.jint(index + 1)
                        col = J.jint(col + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func paintXY_3(graphics, x, y):
        var ax = (((int(x + self.x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var ay = (((int(y + self.y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (self.rectangle or (self.outlineAlpha < 255)):
            paintWithOutline_5(graphics, ax, ay, (ax if self.circle else (((int(x + self.x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (ay if self.circle else (((int(y + self.y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.opacity < 255):
            paintFill_5(graphics, ax, ay, (ax if self.circle else (((int(x + self.x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (ay if self.circle else (((int(y + self.y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.circle:
            if ((self.fill >= 0) and (self.opacity == 255)):
                graphics.setColor_1((J.jint(0xff000000) | self.fill))
                if jexc_pending[0] and JThrowable.pending != null: return
                graphics.fillArc_6((((int(ax - self.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(ay - self.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(2 * self.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(2 * self.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.outline >= 0):
                graphics.setColor_1((J.jint(0xff000000) | self.outline))
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var i = 0
                    while ((i < self.thickness)):
                        var radius = (((int(self.size + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        graphics.drawArc_6((((int(ax - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(ay - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(2 * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(2 * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var bx = (((int(x + self.x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var by = (((int(y + self.y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var horizontal = (Math.abs_1((((int(bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= Math.abs_1((((int(by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var first = J.jint(-(J.jdiv(self.size, 2)))
        if true:
            var index = J.jint(-self.thickness)
            var jfor5 = true
            while true:
                if jfor5:
                    jfor5 = false
                else:
                    index = J.jint(index + 1)
                if not (((index < (((int(self.size + self.thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))): break
                if (((index >= 0) and (index < self.size)) and (self.opacity < 255)):
                    continue
                var color = (self.outline if ((index < 0) or (index >= self.size)) else self.fill)
                if (color < 0):
                    continue
                graphics.setColor_1((J.jint(0xff000000) | color))
                if jexc_pending[0] and JThrowable.pending != null: return
                var dx = (0 if horizontal else (((int(first + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                var dy = ((((int(first + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else 0)
                graphics.drawLine_4((((int(ax + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(ay + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(bx + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(by + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    func paintXY_3_Graphics_int_int(graphics, x, y):
        return paintXY_3(graphics, x, y)
class Band extends JAnimation:
    const jinterfaces_Band = " "
    const jclassname_Band = "org.allbinary.game.layer.Band"
    var x_pBand = null
    var upper_pBand = null
    var lower_pBand = null
    var fill_pBand = 0
    var outline_pBand = 0
    var thickness_pBand = 0
    
    func jfields_Band():
        return self
    
    func jinit_Band_4(x, upper, lower, painter):
        super.jinit_JAnimation_0()
        self.jfields_Band()
        self.x_pBand = x
        self.upper_pBand = upper
        self.lower_pBand = lower
        self.fill_pBand = (painter.fill_pGDPrimitiveDrawing if (painter.filled and (painter.fillOpacity > 0)) else J.jint(-1))
        self.outline_pBand = (painter.outline_pGDPrimitiveDrawing if (painter.outlineOpacity > 0) else J.jint(-1))
        self.thickness_pBand = painter.outlineSize
        return self
    
    func paintXY_3(graphics, left, top):
        if (self.fill_pBand >= 0):
            graphics.setColor_1((J.jint(0xff000000) | self.fill_pBand))
            if jexc_pending[0] and JThrowable.pending != null: return
            var min = (((int(graphics.getClipX_0() - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            var max = (((int(min + graphics.getClipWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var i = 1
                while ((i < J.jlen(self.x_pBand))):
                    var start = self.x_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    var width = (((int(self.x_pBand[i] - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var end = Math.min_2(max, self.x_pBand[i])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if true:
                        var column = Math.max_2(min, start)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        while ((column < end)):
                            var fraction = (float(float(((((int(column - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) / float(width))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var a = (((int(self.upper_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + J.jd2i(Math.round_1((fraction * float(((((int(self.upper_pBand[i] - self.upper_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var b = (((int(self.lower_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + J.jd2i(Math.round_1((fraction * float(((((int(self.lower_pBand[i] - self.lower_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            graphics.drawLine_4((((int(left + column) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(left + column) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + b) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return
                            column = J.jint(column + 1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.outline_pBand < 0):
            return
        graphics.setColor_1((J.jint(0xff000000) | self.outline_pBand))
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var offset = 0
            while ((offset < self.thickness_pBand)):
                if true:
                    var i = 1
                    while ((i < J.jlen(self.x_pBand))):
                        graphics.drawLine_4((((int(left + self.x_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + self.upper_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(left + self.x_pBand[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + self.upper_pBand[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        graphics.drawLine_4((((int(left + self.x_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + self.lower_pBand[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(left + self.x_pBand[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + self.lower_pBand[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var last = (((int(J.jlen(self.x_pBand) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawLine_4((((int((((int(left + self.x_pBand[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + self.upper_pBand[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(left + self.x_pBand[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + self.lower_pBand[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                offset = J.jint(offset + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    func paintXY_3_Graphics_int_int(graphics, left, top):
        return paintXY_3(graphics, left, top)

