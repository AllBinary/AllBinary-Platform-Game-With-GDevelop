# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDMutableGrid
extends JObject

const jinterfaces_GDMutableGrid = " "
const jclassname_GDMutableGrid = "org.allbinary.game.layer.GDMutableGrid"
var columns_pGDMutableGrid = 0
var rows_pGDMutableGrid = 0
var size_pGDMutableGrid = 0
var stride_pGDMutableGrid = 0
var ids_pGDMutableGrid = null
var source_pGDMutableGrid = null
var picture_pGDMutableGrid = null
var solid_pGDMutableGrid = null
var bounds = null
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDMutableGrid()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDMutableGrid()
    EMPTY = value
    return value

static var jclinitstate_GDMutableGrid = false
static func jclinit_GDMutableGrid():
    if jclinitstate_GDMutableGrid:
        return
    jclinitstate_GDMutableGrid = true
    EMPTY = GDMutableGrid.new().jinit_GDMutableGrid_0()

func jfields_GDMutableGrid():
    self.ids_pGDMutableGrid = J.jnewarray(0, 0)
    self.source_pGDMutableGrid = J.jnewarray(0, 0)
    self.picture_pGDMutableGrid = J.jnewarray(0, 0)
    self.solid_pGDMutableGrid = J.jnewarray(0, false)
    self.bounds = J.jnewarray(0, 0)
    return self

func jinit_GDMutableGrid_0():
    jclinit_GDMutableGrid()
    super.jinit_JObject_0()
    self.jfields_GDMutableGrid()
    pass
    return self

func jinit_GDMutableGrid_7(map, resource, columns, rows, size, cells, collision):
    jclinit_GDMutableGrid()
    super.jinit_JObject_0()
    self.jfields_GDMutableGrid()
    self.columns_pGDMutableGrid = columns
    self.rows_pGDMutableGrid = rows
    self.size_pGDMutableGrid = size
    var image = GDWorldImage.load_1(resource)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113498 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.stride_pGDMutableGrid = jcN113498
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113561 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.source_pGDMutableGrid = J.jnewarray((((int(self.stride_pGDMutableGrid * jcN113561) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113648 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    image.getRGB_7(self.source_pGDMutableGrid, 0, self.stride_pGDMutableGrid, 0, 0, self.stride_pGDMutableGrid, jcN113648)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113701 = J.jdiv(self.stride_pGDMutableGrid, size)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113732 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113728 = J.jdiv(jcN113732, size)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.solid_pGDMutableGrid = J.jnewarray((((int(jcN113701 * (jcN113728)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false)
    if jexc_pending[0] and JThrowable.pending != null: return self
    for token in J.jiterable(J.s_split_1(collision, ",")):
        var jcN113786 = J.s_trim_0(token)
        if jexc_pending[0] and JThrowable.pending != null: return self
        if ((not J.s_isEmpty_0(jcN113786))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN113836 = J.s_trim_0(token)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN113819 = Integer.parseInt_1(jcN113836)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.solid_pGDMutableGrid[jcN113819] = true
            if jexc_pending[0] and JThrowable.pending != null: return self
        elif jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.picture_pGDMutableGrid = J.jnewarray((((int((((int((((int(columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var tokens = J.s_split_1(cells, ",")
    if jexc_pending[0] and JThrowable.pending != null: return self
    if (J.jlen(tokens) != (((int(columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Bad grid length"))
        return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.ids_pGDMutableGrid = J.jnewarray(J.jlen(tokens), 0)
    if true:
        var i = 0
        while ((i < J.jlen(self.ids_pGDMutableGrid))):
            var jcN114240 = Integer.parseInt_1(tokens[i])
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.ids_pGDMutableGrid[i] = jcN114240
            if jexc_pending[0] and JThrowable.pending != null: return self
            copyCell_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return self
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    rebuild_1(map)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func copyCell_1(at):
    var id = self.ids_pGDMutableGrid[at]
    var across = J.jdiv(self.stride_pGDMutableGrid, self.size_pGDMutableGrid)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN114745 = J.jdiv(id, across)
    if jexc_pending[0] and JThrowable.pending != null: return
    var from = (((int(((((int((((int(jcN114745 * self.stride_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jrem(id, across)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.size_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = (((int(self.columns_pGDMutableGrid * self.size_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jcN114915 = J.jdiv(at, self.columns_pGDMutableGrid)
    if jexc_pending[0] and JThrowable.pending != null: return
    var to = (((int(((((int((((int(jcN114915 * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jrem(at, self.columns_pGDMutableGrid)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.size_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var y = 0
        while ((y < self.size_pGDMutableGrid)):
            if (id < 0):
                Arrays.fill_4(self.picture_pGDMutableGrid, (((int(to + (((int(y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(to + (((int(y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.size_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                System.arraycopy_5(self.source_pGDMutableGrid, (((int(from + (((int(y * self.stride_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.picture_pGDMutableGrid, (((int(to + (((int(y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.size_pGDMutableGrid)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func rebuild_1(map):
    map.worldImage[0].setFrame_1(self.picture_pGDMutableGrid)
    if jexc_pending[0] and JThrowable.pending != null: return
    var rectangles = J.jnewarray((((int(J.jlen(self.ids_pGDMutableGrid) * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    var used = 0
    if true:
        var i = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.jlen(self.ids_pGDMutableGrid)))): break
            var id = self.ids_pGDMutableGrid[i]
            if ((id < 0) or (not self.solid_pGDMutableGrid[id])):
                continue
            var x = J.jrem(i, self.columns_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = J.jdiv(i, self.columns_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            var left = J.jdiv((((int(x * map.gdObject.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.columns_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            var top = J.jdiv((((int(y * map.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.rows_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jtemp2 = used
            used = J.jint(used + 1)
            rectangles[jtemp2] = left
            var jtemp3 = used
            used = J.jint(used + 1)
            rectangles[jtemp3] = top
            var jtemp4 = used
            used = J.jint(used + 1)
            var jcN116081 = J.jdiv((((int(((((int(x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.columns_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            rectangles[jtemp4] = (((int(jcN116081 - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jtemp5 = used
            used = J.jint(used + 1)
            var jcN116194 = J.jdiv((((int(((((int(y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.rows_pGDMutableGrid)
            if jexc_pending[0] and JThrowable.pending != null: return
            rectangles[jtemp5] = (((int(jcN116194 - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN116366 = Arrays.copyOf_2(rectangles, used)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds = jcN116366
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN116426 = Arrays.copyOf_2(self.bounds, J.jlen(self.bounds))
    if jexc_pending[0] and JThrowable.pending != null: return
    map.tileSurfaces = jcN116426
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var r = 0
        while ((r < used)):
            map.tileSurfaces[(((int(r + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(map.tileSurfaces[(((int(r + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + map.tileSurfaces[r]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            map.tileSurfaces[(((int(r + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(map.tileSurfaces[(((int(r + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + map.tileSurfaces[(((int(r + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            r = (((int(r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func at_2(map, cursor):
    var jcN116786 = cursor.gdObject.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var x = (((int(jcN116786 - map.gdObject.X_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN116869 = cursor.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var y = (((int(jcN116869 - map.gdObject.Y_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((((x < 0) or (y < 0)) or (x >= map.gdObject.width)) or (y >= map.gdObject.height)):
        return J.jint(-1)
    var jcN117091 = J.jdiv((((int(y * self.rows_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), map.gdObject.height)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int((((int((jcN117091) * self.columns_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv((((int(x * self.columns_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), map.gdObject.width)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func id_1(cell):
    return (J.jint(-1) if ((cell < 0) or (cell >= J.jlen(self.ids_pGDMutableGrid))) else self.ids_pGDMutableGrid[cell])

func set_3(map, cell, value):
    if (((((cell < 0) or (cell >= J.jlen(self.ids_pGDMutableGrid))) or (value < J.jint(-1))) or (value >= J.jlen(self.solid_pGDMutableGrid))) or (self.ids_pGDMutableGrid[cell] == value)):
        return
    self.ids_pGDMutableGrid[cell] = value
    copyCell_1(cell)
    if jexc_pending[0] and JThrowable.pending != null: return
    rebuild_1(map)
    if jexc_pending[0] and JThrowable.pending != null: return

func snap_3(map, cursor, cell):
    if (cell < 0):
        return
    var jrN117849 = map.gdObject
    var jcN117842 = jrN117849.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117892 = J.jrem(cell, self.columns_pGDMutableGrid)
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = (((int(jcN117842 + J.jdiv((((int(((((int((((int(2 * (jcN117892)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((int(2 * self.columns_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN118016 = map.gdObject
    var jcN118009 = jrN118016.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN118059 = J.jdiv(cell, self.columns_pGDMutableGrid)
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (((int(jcN118009 + J.jdiv((((int(((((int((((int(2 * (jcN118059)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((int(2 * self.rows_pGDMutableGrid) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN118190 = cursor.gdObject.width
    var jrN118236 = cursor.gdObject.height
    var jcN118266 = cursor.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    cursor.setPosition_3((((int(x - J.jdiv(jrN118190, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - J.jdiv(jrN118236, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN118266)
    if jexc_pending[0] and JThrowable.pending != null: return
    cursor.updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return

