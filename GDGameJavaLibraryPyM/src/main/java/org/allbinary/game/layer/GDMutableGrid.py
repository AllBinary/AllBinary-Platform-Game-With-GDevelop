# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import lazy_static


# One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid:
    EMPTY: GDMutableGrid = None

    def _init_fields(self) -> None:
        if "columns" not in vars(self): self.columns: int = 0
        if "rows" not in vars(self): self.rows: int = 0
        if "size" not in vars(self): self.size: int = 0
        if "stride" not in vars(self): self.stride: int = 0
        self.ids: list[int] = [0] * (0)
        self.source: list[int] = [0] * (0)
        self.picture: list[int] = [0] * (0)
        self.solid: list[bool] = [False] * (0)
        self.bounds: list[int] = [0] * (0)

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 7:
            __class__._constructor7(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor7(self, map: GDGameLayer, resource: str, columns: int, rows: int, size: int, cells: str, collision: str) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.columns = columns
        self.rows = rows
        self.size = size
        image: Image = GDWorldImage.load(resource)
        self.stride = image.getWidth()
        self.source = [0] * (self.stride * image.getHeight())
        image.getRGB(self.source, 0, self.stride, 0, 0, self.stride, image.getHeight())
        self.solid = [False] * (java_idiv(self.stride, size) * (java_divide(image.getHeight(), size)))
        for token in java_split(collision, ","):
            if not (java_predicate(java_trim(token), "isEmpty")):
                self.solid[java_parse_int(java_trim(token), 10)] = True
        self.picture = [0] * (((((columns * rows * size * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        tokens: list[str] = java_split(cells, ",")
        if len(tokens) != (_jw if (_jw := columns * rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            raise ValueError("Bad grid length")
        self.ids = [0] * (len(tokens))
        for i in range(0, len(self.ids)):
            self.ids.__setitem__(i, java_parse_int(tokens[i], 10))
            self.copyCell(i)
        self.rebuild(map)
    

    def copyCell(self, at: int) -> None:
        id: int = self.ids[at]
        across: int = java_idiv(self.stride, self.size)
        from_: int = (_jw if (_jw := (java_idiv(id, across) * self.stride + java_irem(id, across)) * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        width: int = (_jw if (_jw := self.columns * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        to: int = (_jw if (_jw := (java_idiv(at, self.columns) * width + java_irem(at, self.columns)) * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for y in range(0, self.size):
            if id < 0:
                Arrays.fill(self.picture, (_jw if (_jw := to + y * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := to + y * width + self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            else:
                __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.source, (_jw if (_jw := from_ + y * self.stride) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.picture, (_jw if (_jw := to + y * width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.size)
    

    def rebuild(self, map: GDGameLayer) -> None:
        map.worldImage[0].setFrame(self.picture)
        rectangles: list[int] = [0] * (((((len(self.ids) * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        used: int = 0
        for i in range(0, len(self.ids)):
            id: int = self.ids[i]
            if id < 0 or not (self.solid[id]):
                continue
            x: int = java_irem(i, self.columns)
            y: int = java_idiv(i, self.columns)
            left: int = java_idiv((_jw if (_jw := x * map.gdObject.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.columns)
            top: int = java_idiv((_jw if (_jw := y * map.gdObject.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.rows)
            rectangles[((used := used + 1) - 1 if used < 1073741823 else ((used := used + 1) - 1 if used != 2147483647 else (used := -2147483648) + 4294967295))] = left
            rectangles[((used := used + 1) - 1 if used < 1073741823 else ((used := used + 1) - 1 if used != 2147483647 else (used := -2147483648) + 4294967295))] = top
            rectangles[((used := used + 1) - 1 if used < 1073741823 else ((used := used + 1) - 1 if used != 2147483647 else (used := -2147483648) + 4294967295))] = (_jw if (_jw := java_idiv((_jw if (_jw := (x + 1) * map.gdObject.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.columns) - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            rectangles[((used := used + 1) - 1 if used < 1073741823 else ((used := used + 1) - 1 if used != 2147483647 else (used := -2147483648) + 4294967295))] = (_jw if (_jw := java_idiv((_jw if (_jw := (y + 1) * map.gdObject.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.rows) - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(self.bounds, len(self.bounds))
        for r in range(0, used, 4):
            map.tileSurfaces[r + 2] = (_jw if (_jw := map.tileSurfaces[r + 2] + map.tileSurfaces[r]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            map.tileSurfaces[r + 3] = (_jw if (_jw := map.tileSurfaces[r + 3] + map.tileSurfaces[r + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def at(self, map: GDGameLayer, cursor: GDGameLayer) -> int:
        x: int = cursor.gdObject.CenterX() - map.gdObject.X()
        y: int = cursor.gdObject.CenterY() - map.gdObject.Y()
        if x < 0 or y < 0 or x >= map.gdObject.width or y >= map.gdObject.height:
            return -1
        return (_jw if (_jw := (java_idiv((_jw if (_jw := y * self.rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), map.gdObject.height)) * self.columns + java_idiv((_jw if (_jw := x * self.columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), map.gdObject.width)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def id(self, cell: int) -> int:
        return (-1 if cell < 0 or cell >= len(self.ids) else self.ids[cell])
    

    def set(self, map: GDGameLayer, cell: int, value: int) -> None:
        if cell < 0 or cell >= len(self.ids) or value < -1 or value >= len(self.solid) or self.ids[cell] == value:
            return
        self.ids[cell] = value
        self.copyCell(cell)
        self.rebuild(map)
    

    # throws Exception
    def snap(self, map: GDGameLayer, cursor: GDGameLayer, cell: int) -> None:
        if cell < 0:
            return
        x: int = map.gdObject.X() + java_idiv((_jw if (_jw := (2 * (java_irem(cell, self.columns)) + 1) * map.gdObject.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((_jw if (_jw := 2 * self.columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        y: int = map.gdObject.Y() + java_idiv((_jw if (_jw := (2 * (java_idiv(cell, self.columns)) + 1) * map.gdObject.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((_jw if (_jw := 2 * self.rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        cursor.setPosition((_jw if (_jw := x - java_idiv(cursor.gdObject.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y - java_idiv(cursor.gdObject.height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), cursor.getZP())
        cursor.updateGDObject(0)
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Image import Image


def _GDMutableGrid_EMPTY() -> object:
    return GDMutableGrid()

lazy_static(GDMutableGrid, "EMPTY", _GDMutableGrid_EMPTY)

