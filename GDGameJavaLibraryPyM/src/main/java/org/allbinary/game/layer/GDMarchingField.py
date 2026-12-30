# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField:
    EMPTY: GDMarchingField = None

    def _init_fields(self) -> None:
        if "cellWidth_field" not in vars(self): self.cellWidth_field: float = 0.0
        if "cellHeight_field" not in vars(self): self.cellHeight_field: float = 0.0
        self.threshold_field: float = 1.0
        if "outside" not in vars(self): self.outside: bool = False
        if "interpolated" not in vars(self): self.interpolated: bool = False
        self.territoryBorder: float = 19.0
        if "values" not in vars(self): self.values: list[list[float]] = None
        if "width_field" not in vars(self): self.width_field: int = 0
        if "height_field" not in vars(self): self.height_field: int = 0
        self.runs: list[int] = [0] * (0)
        self.bounds: list[int] = [0] * (0)
        if "dirty" not in vars(self): self.dirty: bool = False
        if "hitboxesDirty" not in vars(self): self.hitboxesDirty: bool = False
        self.pixels: list[int] = [0] * (0)
        if "fill" not in vars(self): self.fill: int = 0
        if "firstRow" not in vars(self): self.firstRow: int = 0
        if "lastRow" not in vars(self): self.lastRow: int = 0
        self.floodQueue: list[int] = [0] * (0)
    

    def setFill(self, red: int, green: int, blue: int, alpha: int) -> None:
        self.fill = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
        self.pixels = [0] * (((((self.width_field * self.height_field) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.dirty = True
    

    def fillOpacity(self) -> int:
        return (_jw if (_jw := ((self.fill) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def setFillColor(self, color: int) -> None:
        next: int = (self.fill & (0xff000000 - 0x100000000)) | (color & 0xffffff)
        if self.fill != next and self is not GDMarchingField.EMPTY:
            self.fill = next
            self.dirty = True
    

    def setFillOpacity(self, opacity: int) -> None:
        next: int = (self.fill & 0xffffff) | (((((max(0, min(255, opacity))) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))
        if self.fill != next and self is not GDMarchingField.EMPTY:
            self.fill = next
            self.dirty = True
    

    def threshold(self) -> float:
        return self.threshold_field
    

    def cellWidth(self) -> float:
        return self.cellWidth_field
    

    def cellHeight(self) -> float:
        return self.cellHeight_field
    

    def fillOutside(self) -> bool:
        return self.outside
    

    def setInterpolated(self, value: bool) -> None:
        self.interpolated = value
    

    def setThreshold(self, threshold: float) -> None:
        if self is not GDMarchingField.EMPTY and self.threshold_field != threshold:
            self.threshold_field = threshold
            self.dirty = True
            self.hitboxesDirty = True
    

    def setFillOutside(self, value: bool) -> None:
        if self is not GDMarchingField.EMPTY and self.outside != value:
            self.outside = value
            self.dirty = True
    

    def setCellSize(self, width: float, height: float) -> None:
        if self is GDMarchingField.EMPTY or width < 1.0 or height < 1.0 or math.isnan(width) or math.isnan(height):
            return
        if width != self.cellWidth_field or height != self.cellHeight_field:
            self.cellWidth_field = width
            self.cellHeight_field = height
            if self.interpolated:
                self.clear()
            self.dirty = True
            self.hitboxesDirty = True
    

    def valueAt(self, x: float, y: float) -> float:
        column: int = java_d2i(math.floor((x / self.cellWidth_field if self.cellWidth_field else java_fdiv(x, self.cellWidth_field))))
        row: int = java_d2i(math.floor((y / self.cellHeight_field if self.cellHeight_field else java_fdiv(y, self.cellHeight_field))))
        if row < 0 or column < 0 or row >= len(self.values) or column >= len(self.values[0]):
            return 0.0
        if not (self.interpolated):
            return self.values[row][column]
        if (_jw if (_jw := row + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.rows() or (_jw if (_jw := column + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.columns():
            return 0.0
        gridX: float = (x / self.cellWidth_field if self.cellWidth_field else java_fdiv(x, self.cellWidth_field))
        gridY: float = (y / self.cellHeight_field if self.cellHeight_field else java_fdiv(y, self.cellHeight_field))
        weighted: float = 0.0
        total: float = 0.0
        for v in range(row, (_jw if (_jw := row + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1):
            for u in range(column, (_jw if (_jw := column + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1):
                distance: float = math.hypot(float(u) - gridX, float(v) - gridY)
                if distance == 0.0:
                    return self.values[v][u]
                weighted += (self.values[v][u] / distance if distance else java_fdiv(self.values[v][u], distance))
                total += (1.0 / distance if distance else java_fdiv(1.0, distance))
        return (weighted / total if total else java_fdiv(weighted, total))
    

    def contains(self, x: float, y: float) -> bool:
        if self.interpolated and self.outside:
            return self.valueAt(x, y) < self.threshold_field
        return self.valueAt(x, y) > self.threshold_field
    

    def initializeTerritory(self, border: float) -> None:
        if self is GDMarchingField.EMPTY:
            return
        self.territoryBorder = border
        self.clear()
        self.stroke(0.0, 0.0, float(self.width_field), 0.0, border, 1.5, False)
        self.stroke(float(self.width_field), 0.0, float(self.width_field), float(self.height_field), border, 1.5, False)
        self.stroke(float(self.width_field), float(self.height_field), 0.0, float(self.height_field), border, 1.5, False)
        self.stroke(0.0, float(self.height_field), 0.0, 0.0, border, 1.5, False)
        self.draw()
        self.updateHitboxes()
    

    def completion(self) -> int:
        start: float = self.territoryBorder * 1.5
        strideX: float = (float(self.width_field) - 2.0 * start) / 9.0
        strideY: float = (float(self.height_field) - 2.0 * start) / 9.0
        count: int = 0
        for y in range(0, 10):
            for x in range(0, 10):
                if self.valueAt(start + float(x) * strideX, start + float(y) * strideY) > 1.0:
                    count = count + 1 if count != 2147483647 else -2147483648
        return count
    

    def visit(self, x: int, y: int, threshold: float, fillValue: float, erase: bool, count: int) -> int:
        if x < 0 or x >= self.columns() or y < 0 or y >= self.rows():
            return count
        old: float = self.values[y][x]
        if old == fillValue or ((old <= threshold if erase else old >= threshold)):
            return count
        self.values[y][x] = fillValue
        self.floodQueue.__setitem__(count, (_jw if (_jw := y * self.columns() + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return (_jw if (_jw := count + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def flood(self, originX: float, originY: float, limit: float, thickness: float, cappingRatio: float, erase: bool) -> None:
        if self is GDMarchingField.EMPTY:
            return
        columns: int = self.columns()
        rows: int = self.rows()
        if len(self.floodQueue) < (_jw if (_jw := rows * columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.floodQueue = [0] * (((((rows * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        radius: float = (thickness / self.cellWidth_field if self.cellWidth_field else java_fdiv(thickness, self.cellWidth_field))
        fillValue: float = (0 if erase else java_fmax(limit, radius * radius * 1024.0 * 1024.0))
        count: int = self.visit((_jw if (_jw := java_round((originX / self.cellWidth_field if self.cellWidth_field else java_fdiv(originX, self.cellWidth_field)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round((originY / self.cellHeight_field if self.cellHeight_field else java_fdiv(originY, self.cellHeight_field)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, 0)
        if count == 0:
            return
        i = 0
        while i < count:
            x: int = java_irem(self.floodQueue[i], columns)
            y: int = java_idiv(self.floodQueue[i], columns)
            count = self.visit((_jw if (_jw := x - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self.visit((_jw if (_jw := x + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, limit, fillValue, erase, count)
            count = self.visit(x, (_jw if (_jw := y - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            count = self.visit(x, (_jw if (_jw := y + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limit, fillValue, erase, count)
            i += 1
        if cappingRatio > 0.0 and thickness > 0.0:
            for i in range(0, count):
                x: int = java_irem(self.floodQueue[i], columns)
                y: int = java_idiv(self.floodQueue[i], columns)
                if (x > 0 and self.values[y][x - 1] != fillValue) or ((_jw if (_jw := x + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < columns and self.values[y][x + 1] != fillValue) or (y > 0 and self.values[y - 1][x] != fillValue) or ((_jw if (_jw := y + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < rows and self.values[y + 1][x] != fillValue):
                    self.stroke(float(x) * self.cellWidth_field, float(y) * self.cellHeight_field, float(x) * self.cellWidth_field, float(y) * self.cellHeight_field, thickness, cappingRatio, erase)
                    self.values[y][x] = fillValue
        self.dirty = True
        self.hitboxesDirty = True
    

    def width(self) -> int:
        return self.width_field
    

    def height(self) -> int:
        return self.height_field
    

    def columns(self) -> int:
        return len(self.values[0])
    

    def rows(self) -> int:
        return len(self.values)
    

    def setGridValue(self, column: int, row: int, value: float) -> None:
        if self is GDMarchingField.EMPTY or column < 0 or row < 0 or column >= self.columns() or row >= self.rows():
            return
        if self.values[row][column] != value:
            self.values[row][column] = value
            self.dirty = True
            self.hitboxesDirty = True
    

    def transform(self, coefficient: float, offset: float) -> None:
        if self is GDMarchingField.EMPTY:
            return
        for row in self.values:
            for x in range(0, len(row)):
                row[x] = (offset if coefficient == 0.0 else coefficient * row[x] + offset)
        self.dirty = True
        self.hitboxesDirty = True
    

    def clamp(self, minimum: float, maximum: float) -> None:
        if self is GDMarchingField.EMPTY:
            return
        for row in self.values:
            for x in range(0, len(row)):
                row[x] = java_fmax(minimum, java_fmin(maximum, row[x]))
        self.dirty = True
        self.hitboxesDirty = True
    

    @staticmethod
    def combine(old: float, value: float, operation: str) -> float:
        switch_value = operation
        if switch_value in ("Addition",):
                return old + value
        elif switch_value in ("Subtraction",):
                return old - value
        elif switch_value in ("Multiplication",):
                return old * value
        elif switch_value in ("Minimum",):
                return java_fmin(old, value)
        else:
                return java_fmax(old, value)
    

    def hill(self, centerX: float, centerY: float, height: float, radius: float, opacity: float, cappingRatio: float, operation: str) -> None:
        if self is GDMarchingField.EMPTY or radius <= 0.0:
            return
        peak: float = java_fmax(1, height)
        scale: float = java_fdiv(math.log(peak) * self.cellWidth_field * self.cellWidth_field, (radius * radius))
        reach: float = radius * cappingRatio
        firstX: int = max(0, java_d2i(math.floor(((centerX - reach) / self.cellWidth_field if self.cellWidth_field else java_fdiv((centerX - reach), self.cellWidth_field)))))
        lastX: int = min((_jw if (_jw := self.columns() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.ceil(((centerX + reach) / self.cellWidth_field if self.cellWidth_field else java_fdiv((centerX + reach), self.cellWidth_field)))))
        firstY: int = max(0, java_d2i(math.floor(((centerY - reach) / self.cellHeight_field if self.cellHeight_field else java_fdiv((centerY - reach), self.cellHeight_field)))))
        lastY: int = min((_jw if (_jw := self.rows() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.ceil(((centerY + reach) / self.cellHeight_field if self.cellHeight_field else java_fdiv((centerY + reach), self.cellHeight_field)))))
        for y in range(firstY, lastY + 1):
            dy: float = float(y) - (centerY / self.cellHeight_field if self.cellHeight_field else java_fdiv(centerY, self.cellHeight_field))
            for x in range(firstX, lastX + 1):
                dx: float = float(x) - (centerX / self.cellWidth_field if self.cellWidth_field else java_fdiv(centerX, self.cellWidth_field))
                distanceSquared: float = java_fmax(java_fdiv(1.0, float((1024 * 1024))), dx * dx + dy * dy)
                strength: float = opacity * peak * math.exp(-distanceSquared * scale)
                self.setGridValue(x, y, GDMarchingField.combine(self.values[y][x], strength, operation))
    

    def normal(self, pointX: float, pointY: float, component: int) -> float:
        if pointX < 0.0 or pointY < 0.0 or pointX > float(self.width_field) or pointY > float(self.height_field):
            return 0.0
        if self.rows() < 3 or self.columns() < 3:
            return float((1 if component == 2 else 0))
        gridX: float = java_fmax(1, java_fmin((_jw if (_jw := self.columns() - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (pointX / self.cellWidth_field if self.cellWidth_field else java_fdiv(pointX, self.cellWidth_field))))
        gridY: float = java_fmax(1, java_fmin((_jw if (_jw := self.rows() - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (pointY / self.cellHeight_field if self.cellHeight_field else java_fdiv(pointY, self.cellHeight_field))))
        column: int = java_d2i(gridX)
        row: int = java_d2i(gridY)
        nx: float = 0.0
        ny: float = 0.0
        nz: float = 0.0
        for y in range(row, math.ceil(gridY) + 1):
            for x in range(column, math.ceil(gridX) + 1):
                z: float = self.values[y][x]
                left: float = self.values[y][x - 1] - z
                right: float = self.values[y][x + 1] - z
                top: float = self.values[y - 1][x] - z
                bottom: float = self.values[y + 1][x] - z
                l: float = java_divide(1, math.hypot(1, left))
                r: float = java_divide(1, math.hypot(1, right))
                t: float = java_divide(1, math.hypot(1, top))
                b: float = java_divide(1, math.hypot(1, bottom))
                distance: float = math.hypot(gridX - float(x), gridY - float(y))
                weight: float = (1 if distance == 0.0 else (1.0 / distance if distance else java_fdiv(1.0, distance)))
                nx += (left * l - right * r) * (t + b) * weight
                ny += (top * t - bottom * b) * (l + r) * weight
                nz += (l + r) * (t + b) * weight
        length: float = math.sqrt(nx * nx + ny * ny + nz * nz)
        if length == 0.0:
            return float((1 if component == 2 else 0))
        return (((nx if component == 0 else (ny if component == 1 else nz))) / length if length else java_fdiv(((nx if component == 0 else (ny if component == 1 else nz))), length))
    

    def merge(self, source: GDMarchingField, operation: str) -> None:
        if self is GDMarchingField.EMPTY or source is GDMarchingField.EMPTY:
            return
        rows: int = min(len(self.values), len(source.values))
        columns: int = min(len(self.values[0]), len(source.values[0]))
        for row in range(0, rows):
            output: list[float] = self.values[row]
            input: list[float] = source.values[row]
            for column in range(0, columns):
                old: float = output[column]
                value: float = input[column]
                output[column] = GDMarchingField.combine(old, value, operation)
                if output[column] != old:
                    self.dirty = True
                    self.hitboxesDirty = True
    

    def clear(self) -> None:
        columns: int = (_jw if (_jw := 1 + java_d2i(math.ceil((float(self.width_field) / self.cellWidth_field if self.cellWidth_field else java_fdiv(float(self.width_field), self.cellWidth_field))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows: int = (_jw if (_jw := 1 + java_d2i(math.ceil((float(self.height_field) / self.cellHeight_field if self.cellHeight_field else java_fdiv(float(self.height_field), self.cellHeight_field))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if len(self.values) != rows or len(self.values[0]) != columns:
            self.values = [[0.0] * (columns) for _ in range(rows)]
        else:
            for row in self.values:
                Arrays.fill(row, 0.0)
        self.dirty = True
        self.hitboxesDirty = True
    

    def __init__(self, width: int, height: int, cellWidth: int, cellHeight: int) -> None:
        __class__._init_fields(self)
        self.width_field = width
        self.height_field = height
        self.cellWidth_field = float(max(1, cellWidth))
        self.cellHeight_field = float(max(1, cellHeight))
        self.values = (lambda _jd1, _jd2: [[0.0] * _jd2 for _ in range(_jd1)])(((((1 + java_d2i(math.ceil((float(height) / self.cellHeight_field if self.cellHeight_field else java_fdiv(float(height), self.cellHeight_field))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((1 + java_d2i(math.ceil((float(width) / self.cellWidth_field if self.cellWidth_field else java_fdiv(float(width), self.cellWidth_field))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def stroke_j7(self, startX: float, startY: float, endX: float, endY: float, radius: float, cap: float, erase: bool) -> None:
        self.stroke(startX, startY, endX, endY, radius, cap, erase, False)
    

    def stroke_j8(self, startX: float, startY: float, endX: float, endY: float, radius: float, cap: float, erase: bool, additive: bool) -> None:
        if radius <= 0.0 or self is GDMarchingField.EMPTY:
            return
        dx: float = endX - startX
        dy: float = endY - startY
        length2: float = dx * dx + dy * dy
        r2: float = radius * radius
        reach: float = (float("inf") if cap <= 0.0 else cap * radius)
        firstX: int = max(0, java_d2i(math.ceil(((java_fmin(startX, endX) - reach) / self.cellWidth_field if self.cellWidth_field else java_fdiv((java_fmin(startX, endX) - reach), self.cellWidth_field)))))
        lastX: int = min((_jw if (_jw := len(self.values[0]) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.floor(((java_fmax(startX, endX) + reach) / self.cellWidth_field if self.cellWidth_field else java_fdiv((java_fmax(startX, endX) + reach), self.cellWidth_field)))))
        firstY: int = max(0, java_d2i(math.ceil(((java_fmin(startY, endY) - reach) / self.cellHeight_field if self.cellHeight_field else java_fdiv((java_fmin(startY, endY) - reach), self.cellHeight_field)))))
        lastY: int = min((_jw if (_jw := len(self.values) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.floor(((java_fmax(startY, endY) + reach) / self.cellHeight_field if self.cellHeight_field else java_fdiv((java_fmax(startY, endY) + reach), self.cellHeight_field)))))
        for row in range(firstY, lastY + 1):
            y: float = float(row) * self.cellHeight_field - startY
            for col in range(firstX, lastX + 1):
                x: float = float(col) * self.cellWidth_field - startX
                t: float = (0 if length2 == 0.0 else java_fmax(0, java_fmin(1, ((x * dx + y * dy) / length2 if length2 else java_fdiv((x * dx + y * dy), length2)))))
                a: float = x - t * dx
                b: float = y - t * dy
                d2: float = a * a + b * b
                if cap > 0.0 and d2 > cap * cap * r2:
                    continue
                old: float = self.values[row][col]
                strength: float = java_fdiv(r2, java_fmax(d2, 0.000001))
                value: float = (java_fmin(old, (d2 / r2 if r2 else java_fdiv(d2, r2))) if erase else (old + strength if additive else java_fmax(old, strength)))
                if old != value:
                    self.values[row][col] = value
                    self.dirty = True
                    self.hitboxesDirty = True

    def stroke(self, *args):
        implementation = __class__.__dict__.get("stroke_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().stroke(*args)
    

    def spans(self, vertical: bool) -> list[int]:
        across: int = (self.height_field if vertical else self.width_field)
        along: int = (self.width_field if vertical else self.height_field)
        step: float = (self.cellHeight_field if vertical else self.cellWidth_field)
        stride: float = (self.cellWidth_field if vertical else self.cellHeight_field)
        axis: int = (1 if vertical else 0)
        cells: int = (_jw if (_jw := ((len(self.values) if vertical else len(self.values[0]))) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        strips: int = (_jw if (_jw := ((len(self.values[0]) if vertical else len(self.values))) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        inverse: bool = not (vertical) and self.outside
        result: list[int] = [0] * (128)
        size: int = 0
        for offset in range(0, along, 2):
            index: int = java_d2i(((float(offset) / stride if stride else java_fdiv(float(offset), stride))))
            if index >= strips:
                break
            fraction: float = java_fmin(1, ((java_frem(float(offset), stride) + 0.5) / stride if stride else java_fdiv((java_frem(float(offset), stride) + 0.5), stride)))
            start: int = -1
            previous: float = 0.0
            wasInside: bool = False
            for i in range(0, cells + 1):
                lo: float = (self.values[i][index] if vertical else self.values[index][i])
                hi: float = (self.values[i][index + 1] if vertical else self.values[index + 1][i])
                value: float = lo + (hi - lo) * fraction
                inside: bool = inverse != (value >= self.threshold_field)
                if inside != wasInside or (inside and i == cells):
                    edge: int = 0
                    if inside and wasInside:
                        edge = across
                    elif i == 0:
                        edge = 0
                    else:
                        edge = min(across, (_jw if (_jw := java_round((float((_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + java_fdiv((self.threshold_field - previous), (value - previous))) * step)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if inside and not (wasInside):
                        start = edge
                    wasInside = inside
                    if not (inside) or i == cells:
                        if (_jw if (_jw := size + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > len(result):
                            result = Arrays.copyOf(result, (_jw if (_jw := len(result) * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        end: int = (across if inside else edge)
                        thickness: int = min(2, (_jw if (_jw := along - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if end == start:
                            previous = value
                            continue
                        if size >= 4 and result[size - 4 + axis] == start and result[size - 2 + axis] == (_jw if (_jw := end - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and (_jw if (_jw := result[size - 3 - axis] + result[size - 1 - axis]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == offset:
                            result[size - 1 - axis] = (_jw if (_jw := result[size - 1 - axis] + thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            previous = value
                            continue
                        result[((size := size + 1) - 1 if size < 1073741823 else ((size := size + 1) - 1 if size != 2147483647 else (size := -2147483648) + 4294967295))] = (offset if vertical else start)
                        result[((size := size + 1) - 1 if size < 1073741823 else ((size := size + 1) - 1 if size != 2147483647 else (size := -2147483648) + 4294967295))] = (start if vertical else offset)
                        result[((size := size + 1) - 1 if size < 1073741823 else ((size := size + 1) - 1 if size != 2147483647 else (size := -2147483648) + 4294967295))] = (thickness if vertical else (_jw if (_jw := end - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        result[((size := size + 1) - 1 if size < 1073741823 else ((size := size + 1) - 1 if size != 2147483647 else (size := -2147483648) + 4294967295))] = ((_jw if (_jw := end - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if vertical else thickness)
                previous = value
        return Arrays.copyOf(result, size)
    

    def draw(self) -> None:
        if self.dirty:
            self.runs = self.spans(False)
            if len(self.pixels) > 0:
                Arrays.fill(self.pixels, 0)
                self.firstRow = self.height_field
                self.lastRow = 0
                for i in range(0, len(self.runs), 4):
                    top: int = self.runs[i + 1]
                    bottom: int = (_jw if (_jw := top + self.runs[i + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    self.firstRow = min(self.firstRow, top)
                    self.lastRow = max(self.lastRow, bottom)
                    for y in range(top, bottom):
                        start: int = (_jw if (_jw := self.width_field * y + self.runs[i]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        Arrays.fill(self.pixels, start, (_jw if (_jw := start + self.runs[i + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.fill)
            self.dirty = False
    

    def updateHitboxes(self) -> None:
        if self.hitboxesDirty:
            self.bounds = self.spans(True)
            self.hitboxesDirty = False
    

    def hitboxes(self) -> list[int]:
        return self.bounds
    

    def paintFill(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.lastRow > self.firstRow:
            graphics.drawRGB(self.pixels, (_jw if (_jw := self.firstRow * self.width_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_field, 0, self.firstRow, self.width_field, (_jw if (_jw := self.lastRow - self.firstRow) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), True)
    

    def paint(self, graphics: Graphics, image: GDWorldImage, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        spans: list[int] = self.runs
        for i in range(0, len(spans), 4):
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3])
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics


def _GDMarchingField_EMPTY() -> object:
    return GDMarchingField(0, 0, 1, 1)

lazy_static(GDMarchingField, "EMPTY", _GDMarchingField_EMPTY)

