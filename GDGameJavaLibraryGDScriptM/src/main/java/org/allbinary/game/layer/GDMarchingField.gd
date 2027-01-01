# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDMarchingField
extends JObject

const jinterfaces_GDMarchingField = " "
const jclassname_GDMarchingField = "org.allbinary.game.layer.GDMarchingField"
var cellWidth_pGDMarchingField = 0.0
var cellHeight_pGDMarchingField = 0.0
var threshold_pGDMarchingField = 1.0
var outside_pGDMarchingField = false
var interpolated_pGDMarchingField = false
var territoryBorder_pGDMarchingField = 19.0
var values_pGDMarchingField = null
var width_pGDMarchingField = 0
var height_pGDMarchingField = 0
var runs_pGDMarchingField = null
var bounds_pGDMarchingField = null
var dirty_pGDMarchingField = false
var hitboxesDirty_pGDMarchingField = false
var pixels_pGDMarchingField = null
var fill_pGDMarchingField = 0
var firstRow_pGDMarchingField = 0
var lastRow_pGDMarchingField = 0
var floodQueue_pGDMarchingField = null
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDMarchingField()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDMarchingField()
    EMPTY = value
    return value

static var jclinitstate_GDMarchingField = false
static func jclinit_GDMarchingField():
    if jclinitstate_GDMarchingField:
        return
    jclinitstate_GDMarchingField = true
    EMPTY = GDMarchingField.new().jinit_GDMarchingField_4(0, 0, 1, 1)

func jfields_GDMarchingField():
    self.runs_pGDMarchingField = J.jnewarray(0, 0)
    self.bounds_pGDMarchingField = J.jnewarray(0, 0)
    self.pixels_pGDMarchingField = J.jnewarray(0, 0)
    self.floodQueue_pGDMarchingField = J.jnewarray(0, 0)
    return self

func setFill_4(red, green, blue, alpha):
    self.fill_pGDMarchingField = ((((J.jint(alpha << (24 & 31))) | (J.jint(red << (16 & 31)))) | (J.jint(green << (8 & 31)))) | blue)
    self.pixels_pGDMarchingField = J.jnewarray((((int(self.width_pGDMarchingField * self.height_pGDMarchingField) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    self.dirty_pGDMarchingField = true

func fillOpacity_0():
    return J.jushr(self.fill_pGDMarchingField, 24)

func setFillColor_1(color):
    var next = (((self.fill_pGDMarchingField & J.jint(0xff000000))) | ((color & 0xffffff)))
    if ((self.fill_pGDMarchingField != next) and not J.jsame(self, GDMarchingField.EMPTY)):
        self.fill_pGDMarchingField = next
        self.dirty_pGDMarchingField = true

func setFillOpacity_1(opacity):
    var next = (((self.fill_pGDMarchingField & 0xffffff)) | (J.jint(Math.max_2(0, Math.min_2(255, opacity)) << (24 & 31))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.fill_pGDMarchingField != next) and not J.jsame(self, GDMarchingField.EMPTY)):
        self.fill_pGDMarchingField = next
        self.dirty_pGDMarchingField = true

func threshold_0():
    return self.threshold_pGDMarchingField

func cellWidth_0():
    return self.cellWidth_pGDMarchingField

func cellHeight_0():
    return self.cellHeight_pGDMarchingField

func fillOutside_0():
    return self.outside_pGDMarchingField

func setInterpolated_1(value):
    self.interpolated_pGDMarchingField = value

func setThreshold_1(threshold):
    if (not J.jsame(self, GDMarchingField.EMPTY) and (self.threshold_pGDMarchingField != threshold)):
        self.threshold_pGDMarchingField = threshold
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true

func setFillOutside_1(value):
    if (not J.jsame(self, GDMarchingField.EMPTY) and (self.outside_pGDMarchingField != value)):
        self.outside_pGDMarchingField = value
        self.dirty_pGDMarchingField = true

func setCellSize_2(width, height):
    if (((((J.jsame(self, GDMarchingField.EMPTY) or (width < 1.0)) or (height < 1.0)) or Double.isNaN_1(width)) or Double.isNaN_1(height))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((width != self.cellWidth_pGDMarchingField) or (height != self.cellHeight_pGDMarchingField)):
        self.cellWidth_pGDMarchingField = width
        self.cellHeight_pGDMarchingField = height
        if self.interpolated_pGDMarchingField:
            clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true
    if jexc_pending[0] and JThrowable.pending != null: return

func valueAt_2(x, y):
    var jcN81063 = (float(x) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var column = J.jd2i(Math.floor_1(jcN81063))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN81144 = (float(y) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var row = J.jd2i(Math.floor_1(jcN81144))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((((row < 0) or (column < 0)) or (row >= J.jlen(self.values_pGDMarchingField))) or (column >= J.jlen(self.values_pGDMarchingField[0]))):
        return 0.0
    if (not self.interpolated_pGDMarchingField):
        return self.values_pGDMarchingField[row][column]
    var jcN81421 = rows_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((((((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= jcN81421) or ((((int(column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= columns_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var gridX = (float(x) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var gridY = (float(y) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var weighted = 0.0
    var total = 0.0
    if true:
        var v = row
        while ((v <= (((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            if true:
                var u = column
                while ((u <= (((int(column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    var distance = Math.hypot_2((float(u) - gridX), (float(v) - gridY))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (distance == 0.0):
                        return self.values_pGDMarchingField[v][u]
                    weighted = (weighted + (float(self.values_pGDMarchingField[v][u]) / distance))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    total = (total + (float(1.0) / distance))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    u = J.jint(u + 1)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            v = J.jint(v + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (float(weighted) / total)

func contains_2(x, y):
    if (self.interpolated_pGDMarchingField and self.outside_pGDMarchingField):
        return (valueAt_2(x, y) < self.threshold_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (valueAt_2(x, y) > self.threshold_pGDMarchingField)

func initializeTerritory_1(border):
    if J.jsame(self, GDMarchingField.EMPTY):
        return
    self.territoryBorder_pGDMarchingField = border
    clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    stroke_7(0.0, 0.0, float(self.width_pGDMarchingField), 0.0, border, 1.5, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    stroke_7(float(self.width_pGDMarchingField), 0.0, float(self.width_pGDMarchingField), float(self.height_pGDMarchingField), border, 1.5, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    stroke_7(float(self.width_pGDMarchingField), float(self.height_pGDMarchingField), 0.0, float(self.height_pGDMarchingField), border, 1.5, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    stroke_7(0.0, float(self.height_pGDMarchingField), 0.0, 0.0, border, 1.5, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    draw_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    updateHitboxes_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func completion_0():
    var start = (self.territoryBorder_pGDMarchingField * 1.5)
    var strideX = (float(((float(self.width_pGDMarchingField) - (2.0 * start)))) / 9.0)
    var strideY = (float(((float(self.height_pGDMarchingField) - (2.0 * start)))) / 9.0)
    var count = 0
    if true:
        var y = 0
        while ((y < 10)):
            if true:
                var x = 0
                while ((x < 10)):
                    if ((valueAt_2((start + (float(x) * strideX)), (start + (float(y) * strideY))) > 1.0)) and not (jexc_pending[0] and JThrowable.pending != null):
                        count = J.jint(count + 1)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    x = J.jint(x + 1)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return count

func visit_6(x, y, threshold, fillValue, erase, count):
    if (((((x < 0) or (x >= columns_0())) or (y < 0)) or (y >= rows_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return count
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var old = self.values_pGDMarchingField[y][x]
    if ((old == fillValue) or (((old <= threshold) if erase else (old >= threshold)))):
        return count
    self.values_pGDMarchingField[y][x] = fillValue
    var jcN83762 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    self.floodQueue_pGDMarchingField[count] = (((int((((int(y * jcN83762) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func flood_6(originX, originY, limit, thickness, cappingRatio, erase):
    if J.jsame(self, GDMarchingField.EMPTY):
        return
    var columns = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var rows = rows_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.floodQueue_pGDMarchingField) < (((int(rows * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.floodQueue_pGDMarchingField = J.jnewarray((((int(rows * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var radius = (float(thickness) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var fillValue = (float(0) if erase else Math.max_2(limit, (((radius * radius) * 1024.0) * 1024.0)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN84396 = (float(originX) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN84447 = (float(originY) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var count = visit_6(J.jd2i(Math.round_1(jcN84396)), J.jd2i(Math.round_1(jcN84447)), limit, fillValue, erase, 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (count == 0):
        return
    if true:
        var i = 0
        while ((i < count)):
            var x = J.jrem(self.floodQueue_pGDMarchingField[i], columns)
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = J.jdiv(self.floodQueue_pGDMarchingField[i], columns)
            if jexc_pending[0] and JThrowable.pending != null: return
            count = visit_6((((int(x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            if jexc_pending[0] and JThrowable.pending != null: return
            count = visit_6((((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            if jexc_pending[0] and JThrowable.pending != null: return
            count = visit_6(x, (((int(y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            if jexc_pending[0] and JThrowable.pending != null: return
            count = visit_6(x, (((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((cappingRatio > 0.0) and (thickness > 0.0)):
        if true:
            var i = 0
            while ((i < count)):
                var x = J.jrem(self.floodQueue_pGDMarchingField[i], columns)
                if jexc_pending[0] and JThrowable.pending != null: return
                var y = J.jdiv(self.floodQueue_pGDMarchingField[i], columns)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((((((x > 0) and (self.values_pGDMarchingField[y][(((int(x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] != fillValue))) or ((((((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < columns) and (self.values_pGDMarchingField[y][(((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] != fillValue)))) or (((y > 0) and (self.values_pGDMarchingField[(((int(y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)][x] != fillValue)))) or ((((((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < rows) and (self.values_pGDMarchingField[(((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)][x] != fillValue)))):
                    stroke_7((float(x) * self.cellWidth_pGDMarchingField), (float(y) * self.cellHeight_pGDMarchingField), (float(x) * self.cellWidth_pGDMarchingField), (float(y) * self.cellHeight_pGDMarchingField), thickness, cappingRatio, erase)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.values_pGDMarchingField[y][x] = fillValue
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dirty_pGDMarchingField = true
    self.hitboxesDirty_pGDMarchingField = true

func width_0():
    return self.width_pGDMarchingField

func height_0():
    return self.height_pGDMarchingField

func columns_0():
    return J.jlen(self.values_pGDMarchingField[0])

func rows_0():
    return J.jlen(self.values_pGDMarchingField)

func setGridValue_3(column, row, value):
    if (((((J.jsame(self, GDMarchingField.EMPTY) or (column < 0)) or (row < 0)) or (column >= columns_0())) or (row >= rows_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.values_pGDMarchingField[row][column] != value):
        self.values_pGDMarchingField[row][column] = value
        self.dirty_pGDMarchingField = true
        self.hitboxesDirty_pGDMarchingField = true

func transform_2(coefficient, offset):
    if J.jsame(self, GDMarchingField.EMPTY):
        return
    for row in J.jiterable(self.values_pGDMarchingField):
        if true:
            var x = 0
            while ((x < J.jlen(row))):
                row[x] = (offset if (coefficient == 0.0) else ((coefficient * row[x]) + offset))
                x = J.jint(x + 1)
    self.dirty_pGDMarchingField = true
    self.hitboxesDirty_pGDMarchingField = true

func clamp_2(minimum, maximum):
    if J.jsame(self, GDMarchingField.EMPTY):
        return
    for row in J.jiterable(self.values_pGDMarchingField):
        if true:
            var x = 0
            while ((x < J.jlen(row))):
                row[x] = Math.max_2(minimum, Math.min_2(maximum, row[x]))
                if jexc_pending[0] and JThrowable.pending != null: return
                x = J.jint(x + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dirty_pGDMarchingField = true
    self.hitboxesDirty_pGDMarchingField = true

static func combine_3(old, value, operation):
    jclinit_GDMarchingField()
    var jsw0 = operation
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "Addition":
            jfall0 = true
            return (old + value)
        if jfall0 or jsw0 == "Subtraction":
            jfall0 = true
            return (old - value)
        if jfall0 or jsw0 == "Multiplication":
            jfall0 = true
            return (old * value)
        if jfall0 or jsw0 == "Minimum":
            jfall0 = true
            return Math.min_2(old, value)
        if jfall0 or not (jsw0 in ["Addition", "Subtraction", "Multiplication", "Minimum"]):
            jfall0 = true
            return Math.max_2(old, value)
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func hill_7(centerX, centerY, height, radius, opacity, cappingRatio, operation):
    if (J.jsame(self, GDMarchingField.EMPTY) or (radius <= 0.0)):
        return
    var peak = Math.max_2(1, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    var scale = (float(((Math.log_1(peak) * self.cellWidth_pGDMarchingField) * self.cellWidth_pGDMarchingField)) / ((radius * radius)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var reach = (radius * cappingRatio)
    var jcN88187 = (float(((centerX - reach))) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var firstX = Math.max_2(0, J.jd2i(Math.floor_1(jcN88187)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN88288 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN88324 = (float(((centerX + reach))) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastX = Math.min_2((((int(jcN88288 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.ceil_1(jcN88324)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN88445 = (float(((centerY - reach))) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var firstY = Math.max_2(0, J.jd2i(Math.floor_1(jcN88445)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN88546 = rows_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN88582 = (float(((centerY + reach))) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastY = Math.min_2((((int(jcN88546 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.ceil_1(jcN88582)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var y = firstY
        while ((y <= lastY)):
            var dy = (float(y) - (float(centerY) / self.cellHeight_pGDMarchingField))
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var x = firstX
                while ((x <= lastX)):
                    var dx = (float(x) - (float(centerX) / self.cellWidth_pGDMarchingField))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN88829 = (float(1.0) / float((J.jint(1024 * 1024))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var distanceSquared = Math.max_2(jcN88829, ((dx * dx) + (dy * dy)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var strength = ((opacity * peak) * Math.exp_1(((-distanceSquared) * scale)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN89048 = GDMarchingField.combine_3(self.values_pGDMarchingField[y][x], strength, operation)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    setGridValue_3(x, y, jcN89048)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    x = J.jint(x + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func normal_3(pointX, pointY, component):
    if ((((pointX < 0.0) or (pointY < 0.0)) or (pointX > float(self.width_pGDMarchingField))) or (pointY > float(self.height_pGDMarchingField))):
        return 0.0
    var jcN89564 = rows_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((jcN89564 < 3) or (columns_0() < 3))) and not (jexc_pending[0] and JThrowable.pending != null):
        return float((1 if (component == 2) else 0))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN89702 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN89718 = (float(pointX) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var gridX = Math.max_2(1, Math.min_2((((int(jcN89702 - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN89718))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN89818 = rows_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN89834 = (float(pointY) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var gridY = Math.max_2(1, Math.min_2((((int(jcN89818 - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN89834))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var column = J.jd2i(gridX)
    var row = J.jd2i(gridY)
    var nx = 0.0
    var ny = 0.0
    var nz = 0.0
    if true:
        var y = row
        while ((float(y) <= Math.ceil_1(gridY))) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var x = column
                while ((float(x) <= Math.ceil_1(gridX))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var z = self.values_pGDMarchingField[y][x]
                    var left = (self.values_pGDMarchingField[y][(((int(x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - z)
                    var right = (self.values_pGDMarchingField[y][(((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - z)
                    var top = (self.values_pGDMarchingField[(((int(y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)][x] - z)
                    var bottom = (self.values_pGDMarchingField[(((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)][x] - z)
                    var l = J.jdivx(1, Math.hypot_2(1, left))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var r = J.jdivx(1, Math.hypot_2(1, right))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var t = J.jdivx(1, Math.hypot_2(1, top))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var b = J.jdivx(1, Math.hypot_2(1, bottom))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var distance = Math.hypot_2((gridX - float(x)), (gridY - float(y)))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var weight = (float(1) if (distance == 0.0) else (float(1.0) / distance))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    nx = (nx + (((((left * l) - (right * r))) * ((t + b))) * weight))
                    ny = (ny + (((((top * t) - (bottom * b))) * ((l + r))) * weight))
                    nz = (nz + ((((l + r)) * ((t + b))) * weight))
                    x = J.jint(x + 1)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var length = Math.sqrt_1((((nx * nx) + (ny * ny)) + (nz * nz)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (length == 0.0):
        return float((1 if (component == 2) else 0))
    return (float(((nx if (component == 0) else (ny if (component == 1) else nz)))) / length)

func merge_2(source, operation):
    if (J.jsame(self, GDMarchingField.EMPTY) or J.jsame(source, GDMarchingField.EMPTY)):
        return
    var rows = Math.min_2(J.jlen(self.values_pGDMarchingField), J.jlen(source.values_pGDMarchingField))
    if jexc_pending[0] and JThrowable.pending != null: return
    var columns = Math.min_2(J.jlen(self.values_pGDMarchingField[0]), J.jlen(source.values_pGDMarchingField[0]))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var row = 0
        while ((row < rows)):
            var output = self.values_pGDMarchingField[row]
            var input = source.values_pGDMarchingField[row]
            if true:
                var column = 0
                while ((column < columns)):
                    var old = output[column]
                    var value = input[column]
                    var jcN92303 = GDMarchingField.combine_3(old, value, operation)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    output[column] = jcN92303
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (output[column] != old):
                        self.dirty_pGDMarchingField = true
                        self.hitboxesDirty_pGDMarchingField = true
                    column = J.jint(column + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func clear_0():
    var jcN92694 = (float(float(self.width_pGDMarchingField)) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var columns = (((int(1 + J.jd2i(Math.ceil_1(jcN92694))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN92787 = (float(float(self.height_pGDMarchingField)) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var rows = (((int(1 + J.jd2i(Math.ceil_1(jcN92787))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((J.jlen(self.values_pGDMarchingField) != rows) or (J.jlen(self.values_pGDMarchingField[0]) != columns)):
        self.values_pGDMarchingField = J.jnewarray2(rows, columns, 0.0)
    else:
        for row in J.jiterable(self.values_pGDMarchingField):
            Arrays.fill_2(row, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dirty_pGDMarchingField = true
    self.hitboxesDirty_pGDMarchingField = true

func jinit_GDMarchingField_4(width, height, cellWidth, cellHeight):
    jclinit_GDMarchingField()
    super.jinit_JObject_0()
    self.jfields_GDMarchingField()
    self.width_pGDMarchingField = width
    self.height_pGDMarchingField = height
    self.cellWidth_pGDMarchingField = float(Math.max_2(1, cellWidth))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.cellHeight_pGDMarchingField = float(Math.max_2(1, cellHeight))
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN93361 = (float(float(height)) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN93425 = (float(float(width)) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.values_pGDMarchingField = J.jnewarray2((((int(1 + J.jd2i(Math.ceil_1(jcN93361))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(1 + J.jd2i(Math.ceil_1(jcN93425))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0.0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func stroke_7(startX, startY, endX, endY, radius, cap, erase):
    stroke_8(startX, startY, endX, endY, radius, cap, erase, false)
    if jexc_pending[0] and JThrowable.pending != null: return

func stroke_8(startX, startY, endX, endY, radius, cap, erase, additive):
    if ((radius <= 0.0) or J.jsame(self, GDMarchingField.EMPTY)):
        return
    var dx = (endX - startX)
    var dy = (endY - startY)
    var length2 = ((dx * dx) + (dy * dy))
    var r2 = (radius * radius)
    var reach = (Double.POSITIVE_INFINITY if (cap <= 0.0) else (cap * radius))
    var jcN94250 = (float(((Math.min_2(startX, endX) - reach))) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var firstX = Math.max_2(0, J.jd2i(Math.ceil_1(jcN94250)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN94430 = (float(((Math.max_2(startX, endX) + reach))) / self.cellWidth_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastX = Math.min_2((((int(J.jlen(self.values_pGDMarchingField[0]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.floor_1(jcN94430)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN94578 = (float(((Math.min_2(startY, endY) - reach))) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var firstY = Math.max_2(0, J.jd2i(Math.ceil_1(jcN94578)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN94750 = (float(((Math.max_2(startY, endY) + reach))) / self.cellHeight_pGDMarchingField)
    if jexc_pending[0] and JThrowable.pending != null: return
    var lastY = Math.min_2((((int(J.jlen(self.values_pGDMarchingField) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.floor_1(jcN94750)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var row = firstY
        while ((row <= lastY)):
            var y = ((float(row) * self.cellHeight_pGDMarchingField) - startY)
            if true:
                var col = firstX
                var jfor15 = true
                while true:
                    if jfor15:
                        jfor15 = false
                    else:
                        col = J.jint(col + 1)
                    if not (((col <= lastX))): break
                    var x = ((float(col) * self.cellWidth_pGDMarchingField) - startX)
                    var t = (float(0) if (length2 == 0.0) else Math.max_2(0, Math.min_2(1, (float((((x * dx) + (y * dy)))) / length2))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var a = (x - (t * dx))
                    var b = (y - (t * dy))
                    var d2 = ((a * a) + (b * b))
                    if ((cap > 0.0) and (d2 > ((cap * cap) * r2))):
                        continue
                    var old = self.values_pGDMarchingField[row][col]
                    var strength = (float(r2) / Math.max_2(d2, 0.000001))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var value = (Math.min_2(old, (float(d2) / r2)) if erase else ((old + strength) if additive else Math.max_2(old, strength)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (old != value):
                        self.values_pGDMarchingField[row][col] = value
                        self.dirty_pGDMarchingField = true
                        self.hitboxesDirty_pGDMarchingField = true
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func spans_1(vertical):
    var across = (self.height_pGDMarchingField if vertical else self.width_pGDMarchingField)
    var along = (self.width_pGDMarchingField if vertical else self.height_pGDMarchingField)
    var step = (self.cellHeight_pGDMarchingField if vertical else self.cellWidth_pGDMarchingField)
    var stride = (self.cellWidth_pGDMarchingField if vertical else self.cellHeight_pGDMarchingField)
    var axis = (1 if vertical else 0)
    var cells = (((int(((J.jlen(self.values_pGDMarchingField) if vertical else J.jlen(self.values_pGDMarchingField[0]))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var strips = (((int(((J.jlen(self.values_pGDMarchingField[0]) if vertical else J.jlen(self.values_pGDMarchingField))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var inverse = ((not vertical) and self.outside_pGDMarchingField)
    var result = J.jnewarray(128, 0)
    var size = 0
    if true:
        var offset = 0
        while ((offset < along)):
            var index = J.jd2i(((float(float(offset)) / stride)))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (index >= strips):
                break
            var jcN96996 = J.jfrem(float(offset), stride)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN96985 = (float(((jcN96996 + 0.5))) / stride)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var fraction = Math.min_2(1, jcN96985)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var start = J.jint(-1)
            var previous = 0.0
            var wasInside = false
            if true:
                var i = 0
                var jfor17 = true
                while true:
                    if jfor17:
                        jfor17 = false
                    else:
                        i = J.jint(i + 1)
                    if not (((i <= cells))): break
                    var lo = (self.values_pGDMarchingField[i][index] if vertical else self.values_pGDMarchingField[index][i])
                    var hi = (self.values_pGDMarchingField[i][(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] if vertical else self.values_pGDMarchingField[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)][i])
                    var value = (lo + (((hi - lo)) * fraction))
                    var inside = (inverse != ((value >= self.threshold_pGDMarchingField)))
                    if ((inside != wasInside) or ((inside and (i == cells)))):
                        var edge = 0
                        if (inside and wasInside):
                            edge = across
                        elif (i == 0):
                            edge = 0
                        else:
                            var jcN97773 = (float(((self.threshold_pGDMarchingField - previous))) / ((value - previous)))
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            edge = Math.min_2(across, J.jd2i(Math.round_1((((float((((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + jcN97773)) * step))))
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if (inside and (not wasInside)):
                            start = edge
                        wasInside = inside
                        if ((not inside) or (i == cells)):
                            if ((((int(size + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > J.jlen(result)):
                                result = Arrays.copyOf_2(result, (((int(J.jlen(result) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            var end = (across if inside else edge)
                            var thickness = Math.min_2(2, (((int(along - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            if (end == start):
                                previous = value
                                continue
                            if ((((size >= 4) and (result[(((int((((int(size - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] == start)) and (result[(((int((((int(size - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] == (((int(end - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and ((((int(result[(((int((((int(size - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + result[(((int((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == offset)):
                                result[(((int((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(result[(((int((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - axis) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                previous = value
                                continue
                            var jtemp1 = size
                            size = J.jint(size + 1)
                            result[jtemp1] = (offset if vertical else start)
                            var jtemp2 = size
                            size = J.jint(size + 1)
                            result[jtemp2] = (start if vertical else offset)
                            var jtemp3 = size
                            size = J.jint(size + 1)
                            result[jtemp3] = (thickness if vertical else (((int(end - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            var jtemp4 = size
                            size = J.jint(size + 1)
                            result[jtemp4] = ((((int(end - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if vertical else thickness)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    previous = value
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            offset = (((int(offset + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return Arrays.copyOf_2(result, size)

func draw_0():
    if self.dirty_pGDMarchingField:
        var jcN99291 = spans_1(false)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.runs_pGDMarchingField = jcN99291
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.jlen(self.pixels_pGDMarchingField) > 0):
            Arrays.fill_2(self.pixels_pGDMarchingField, 0)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.firstRow_pGDMarchingField = self.height_pGDMarchingField
            self.lastRow_pGDMarchingField = 0
            if true:
                var i = 0
                while ((i < J.jlen(self.runs_pGDMarchingField))):
                    var top = self.runs_pGDMarchingField[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    var bottom = (((int(top + self.runs_pGDMarchingField[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    self.firstRow_pGDMarchingField = Math.min_2(self.firstRow_pGDMarchingField, top)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.lastRow_pGDMarchingField = Math.max_2(self.lastRow_pGDMarchingField, bottom)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if true:
                        var y = top
                        while ((y < bottom)):
                            var start = (((int((((int(self.width_pGDMarchingField * y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.runs_pGDMarchingField[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            Arrays.fill_4(self.pixels_pGDMarchingField, start, (((int(start + self.runs_pGDMarchingField[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.fill_pGDMarchingField)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            y = J.jint(y + 1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dirty_pGDMarchingField = false
    if jexc_pending[0] and JThrowable.pending != null: return

func updateHitboxes_0():
    if self.hitboxesDirty_pGDMarchingField:
        var jcN100132 = spans_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.bounds_pGDMarchingField = jcN100132
        if jexc_pending[0] and JThrowable.pending != null: return
        self.hitboxesDirty_pGDMarchingField = false
    if jexc_pending[0] and JThrowable.pending != null: return

func hitboxes_0():
    return self.bounds_pGDMarchingField

func paintFill_1(graphics):
    if (self.lastRow_pGDMarchingField > self.firstRow_pGDMarchingField):
        graphics.drawRGB_8(self.pixels_pGDMarchingField, (((int(self.firstRow_pGDMarchingField * self.width_pGDMarchingField) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_pGDMarchingField, 0, self.firstRow_pGDMarchingField, self.width_pGDMarchingField, (((int(self.lastRow_pGDMarchingField - self.firstRow_pGDMarchingField) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_4(graphics, image, x, y):
    var spans = self.runs_pGDMarchingField
    if true:
        var i = 0
        while ((i < J.jlen(spans))):
            image.region_7(graphics, x, y, spans[i], spans[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], spans[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], spans[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            if jexc_pending[0] and JThrowable.pending != null: return
            i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return

