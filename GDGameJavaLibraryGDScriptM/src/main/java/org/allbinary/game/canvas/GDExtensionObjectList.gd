# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDExtensionObjectList
extends JObject

const jinterfaces_GDExtensionObjectList = " "
const jclassname_GDExtensionObjectList = "org.allbinary.game.canvas.GDExtensionObjectList"
var layout_pGDExtensionObjectList = 0
var name_pGDExtensionObjectList = null
var objects_pGDExtensionObjectList = null
var layers_pGDExtensionObjectList = null
var width_pGDExtensionObjectList = 0
var height_pGDExtensionObjectList = 0
var scale_pGDExtensionObjectList = 0.0
var instances = null
var sequence_pGDExtensionObjectList = 0

func jfields_GDExtensionObjectList():
    return self

func jinit_GDExtensionObjectList_8(layout, name, objects, layers, instances, width, height, scale):
    super.jinit_JObject_0()
    self.jfields_GDExtensionObjectList()
    self.layout_pGDExtensionObjectList = layout
    self.name_pGDExtensionObjectList = name
    self.objects_pGDExtensionObjectList = objects
    self.layers_pGDExtensionObjectList = layers
    self.instances = instances
    self.width_pGDExtensionObjectList = width
    self.height_pGDExtensionObjectList = height
    self.scale_pGDExtensionObjectList = scale
    var jcN115646 = instances.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.sequence_pGDExtensionObjectList = jcN115646
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func createGrid_10(state, rows, columns, x, y, rowSpacing, columnSpacing, batch, layer, depth):
    var stepX = (float(self.width_pGDExtensionObjectList) + columnSpacing)
    var stepY = (float(self.height_pGDExtensionObjectList) + rowSpacing)
    var creation = 0
    if true:
        var row = 0
        while ((row < rows)):
            if true:
                var column = 0
                while ((column < columns)):
                    var item = create_4(state, J.jd2i(((x + (float(column) * stepX)))), J.jd2i(((y + (float(row) * stepY)))), layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    state.variables.set_3(item.gdObject, "RowID", (((int(row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    state.variables.set_3(item.gdObject, "ColumnID", (((int(column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    creation = J.jint(creation + 1)
                    var jtemp1 = creation
                    state.variables.set_3(item.gdObject, "CreationID", jtemp1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    state.variables.set_3(item.gdObject, "BatchID", batch)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (depth != 0):
                        item.gdObject.zOrder = (((int(item.gdObject.placementDepthBase + depth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var jrN116558 = item.gdObject.zOrder
                        var jcN116582 = item.getZP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        item.moveDXYZ_3(0, 0, (((int(jrN116558 - jcN116582) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        state.updateDepth_1(item)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                    column = J.jint(column + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func fill_6(state, target, rowSpacing, columnSpacing, layer, depth):
    var stepX = (float(self.width_pGDExtensionObjectList) + columnSpacing)
    var stepY = (float(self.height_pGDExtensionObjectList) + rowSpacing)
    if ((stepX <= 0.0) or (stepY <= 0.0)):
        return
    var jcN117215 = (float(float(target.width)) / stepX)
    if jexc_pending[0] and JThrowable.pending != null: return
    var columns = J.jd2i(Math.floor_1(jcN117215))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN117301 = (float(float(target.height)) / stepY)
    if jexc_pending[0] and JThrowable.pending != null: return
    var rows = J.jd2i(Math.floor_1(jcN117301))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var row = 0
        while ((row < rows)):
            if true:
                var column = 0
                while ((column < columns)):
                    var jcN117407 = target.X_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN117461 = target.Y_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var item = create_4(state, (((int(jcN117407 + J.jd2i(((float(column) * stepX)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN117461 + J.jd2i(((float(row) * stepY)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    item.gdObject.zOrder = (((int(item.gdObject.placementDepthBase + depth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var jrN117639 = item.gdObject.zOrder
                    var jcN117663 = item.getZP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    item.moveDXYZ_3(0, 0, (((int(jrN117639 - jcN117663) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    state.updateDepth_1(item)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    column = J.jint(column + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func create_4(state, x, y, layer):
    return createSized_7(state, x, y, layer, self.width_pGDExtensionObjectList, self.height_pGDExtensionObjectList, GDObject.jget_NO_SHARED_FRAME())

func createSized_7(state, x, y, layer, width, height, frame):
    var anyType = self.objects_pGDExtensionObjectList.get_3(width, height, self.name_pGDExtensionObjectList)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    anyType.sharedFrame = frame
    var jcN118386 = state.creationDepth_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    anyType.set_4_String_int_int_int("", x, y, jcN118386)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    anyType.gdLayerName = layer
    var jcN118472 = state.layerDepthOffset_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    anyType.placementDepthBase = jcN118472
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jtemp2 = self.sequence_pGDExtensionObjectList
    self.sequence_pGDExtensionObjectList = J.jint(self.sequence_pGDExtensionObjectList + 1)
    var instance = self.layers_pGDExtensionObjectList.create_6(self.layout_pGDExtensionObjectList, (J.jstrs((J.jstrs(self.name_pGDExtensionObjectList) + J.jstrs("_extension_"))) + J.jstr(jtemp2)), anyType, self.scale_pGDExtensionObjectList, self.scale_pGDExtensionObjectList, GDConditionWithGroupActions.jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    instance.setAllBinaryGameLayerManager_1(state.layerManager)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    instance.updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.instances.add_1(instance)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    state.layerManager.insert_1(instance)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return instance

