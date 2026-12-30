# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Creation bindings for an object-list parameter, including when the live list is empty. 
class GDExtensionObjectList:

    def _init_fields(self) -> None:
        if "layout" not in vars(self): self.layout: int = 0
        if "name" not in vars(self): self.name: str = None
        if "objects" not in vars(self): self.objects: GDObjectFactory = None
        if "layers" not in vars(self): self.layers: GDGameLayerFactory = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "scale" not in vars(self): self.scale: float = 0.0
        if "instances" not in vars(self): self.instances: BasicArrayList = None
        if "sequence" not in vars(self): self.sequence: int = 0
    

    def __init__(self, layout: int, name: str, objects: GDObjectFactory, layers: GDGameLayerFactory, instances: BasicArrayList, width: int, height: int, scale: float) -> None:
        from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
        from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        __class__._init_fields(self)
        self.layout = layout
        self.name = name
        self.objects = objects
        self.layers = layers
        self.instances = instances
        self.width = width
        self.height = height
        self.scale = scale
        self.sequence = instances.size()
    

    # throws Exception
    def createGrid(self, state: GDInstructionState, rows: int, columns: int, x: float, y: float, rowSpacing: float, columnSpacing: float, batch: str, layer: str, depth: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        stepX: float = float(self.width) + columnSpacing
        stepY: float = float(self.height) + rowSpacing
        creation: int = 0
        for row in range(0, rows):
            for column in range(0, columns):
                item: GDGameLayer = self.create(state, java_d2i((x + float(column) * stepX)), java_d2i((y + float(row) * stepY)), layer)
                state.variables.set(item.gdObject, "RowID", (_jw if (_jw := row + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                state.variables.set(item.gdObject, "ColumnID", (_jw if (_jw := column + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                state.variables.set(item.gdObject, "CreationID", (creation := creation + 1 if creation < 1073741823 else (creation + 1 if creation != 2147483647 else -2147483648)))
                state.variables.set(item.gdObject, "BatchID", batch)
                if depth != 0:
                    item.gdObject.zOrder = (_jw if (_jw := item.gdObject.placementDepthBase + depth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                    state.updateDepth(item)
    

    # throws Exception
    def fill(self, state: GDInstructionState, target: GDObject, rowSpacing: float, columnSpacing: float, layer: str, depth: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        stepX: float = float(self.width) + columnSpacing
        stepY: float = float(self.height) + rowSpacing
        if stepX <= 0.0 or stepY <= 0.0:
            return
        columns: int = java_d2i(math.floor((float(target.width) / stepX if stepX else java_fdiv(float(target.width), stepX))))
        rows: int = java_d2i(math.floor((float(target.height) / stepY if stepY else java_fdiv(float(target.height), stepY))))
        for row in range(0, rows):
            for column in range(0, columns):
                item: GDGameLayer = self.create(state, target.X() + java_d2i((float(column) * stepX)), target.Y() + java_d2i((float(row) * stepY)), layer)
                item.gdObject.zOrder = (_jw if (_jw := item.gdObject.placementDepthBase + depth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                item.moveDXYZ(0, 0, item.gdObject.zOrder - item.getZP())
                state.updateDepth(item)
    

    # throws Exception
    def create(self, state: GDInstructionState, x: int, y: int, layer: str) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        return self.createSized(state, x, y, layer, self.width, self.height, GDObject.NO_SHARED_FRAME)
    

    # throws Exception
    def createSized(self, state: GDInstructionState, x: int, y: int, layer: str, width: int, height: int, frame: list[GDWorldImage]) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layout.GDObject import GDObject
        anyType: GDObject = self.objects.get(width, height, self.name)
        anyType.sharedFrame = frame
        (getattr(anyType, "set_j4_2", anyType.set) if type(anyType).__name__ == "GDObject" else anyType.set)("", x, y, state.creationDepth(layer))
        anyType.gdLayerName = layer
        anyType.placementDepthBase = state.layerDepthOffset(layer)
        instance: GDGameLayer = self.layers.create(self.layout, (self.name if self.name is not None else "null") + "_extension_" + str((setattr(self, "sequence", _jo0 + 1 if (_jo0 := self.sequence) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0)), anyType, self.scale, self.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        instance.setAllBinaryGameLayerManager(state.layerManager)
        instance.updateGDObject(0)
        self.instances.add(instance)
        state.layerManager.insert(instance)
        return instance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList


