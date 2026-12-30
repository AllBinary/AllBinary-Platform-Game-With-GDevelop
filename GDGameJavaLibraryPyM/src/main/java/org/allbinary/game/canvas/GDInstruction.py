# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
import random
import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
import sys
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.GDGameLayer import GDGameLayer
from org.allbinary.game.layer.GDWorldImage import GDWorldImage
from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands


# One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
@java_inherited_overloads
class GDInstruction(GDInstructionOperands):
    NO_PICK: list[GDGameLayer] = [None] * (0)
    NO_ORBIT: Orbit = None
    NO_RECOLOR_IMAGES: list[list[GDWorldImage]] = [[None] * (0) for _ in range(0)]
    NO_RECOLOR_NAMES: list[list[str]] = [[None] * (0) for _ in range(0)]
    NO_SAVE_BINDINGS: Definition = None
    NO_TESTER_CONTROLS: list[list[str]] = [[None] * (0) for _ in range(0)]
    NO_DEFAULTS: list[str] = [None] * (0)
    NO_HEALTH_DEFAULTS: list[list[str]] = [[None] * (0) for _ in range(0)]
    NO_CONTACT: list[float] = [0.0] * (0)
    BOMB_CELL: int = 48
    BOMB_CLEARANCE: int = 59
    BOMB_DEPTH: int = 10
    NO_MASKS: list[RayMask] = [None] * (0)
    class RayMask:

        def _init_fields(self) -> None:
            if "name" not in vars(self): self.name: str = None
            if "animation" not in vars(self): self.animation: int = 0
            if "polygons" not in vars(self): self.polygons: list[list[float]] = None
        

        def __init__(self, name: str, animation: int, polygons: list[list[float]]) -> None:
            __class__._init_fields(self)
            self.name = name
            self.animation = animation
            self.polygons = polygons
    def _java_defaults(self):
        vars(self).setdefault("type_", None)
        vars(self).setdefault("parameters", None)
        vars(self).setdefault("inverted", False)
        vars(self).setdefault("channels", None)
        vars(self).setdefault("creationBindings", None)
        vars(self).setdefault("orbitDefaults", None)
        vars(self).setdefault("namedObjects", None)
        vars(self).setdefault("dungeonImages", None)
        vars(self).setdefault("sliceImages", None)
        vars(self).setdefault("recolorImages", None)
        vars(self).setdefault("recolorNames", None)
        vars(self).setdefault("targetCollision", 0)
        vars(self).setdefault("maskAnchorX", 0.0)
        vars(self).setdefault("maskAnchorY", 0.0)
        vars(self).setdefault("collisionContext", None)
        vars(self).setdefault("createSource", None)
        vars(self).setdefault("collisionActionOffset", 0)
        vars(self).setdefault("choiceBounds", None)
        vars(self).setdefault("choiceName", None)
        vars(self).setdefault("selectionBoxes", None)
        vars(self).setdefault("boxColor", 0)
        vars(self).setdefault("drawingStyle", False)
        vars(self).setdefault("roomView", False)
        vars(self).setdefault("initialMotionSetting", 0.0)
        vars(self).setdefault("floodTiles", None)
        vars(self).setdefault("bubble", None)
        vars(self).setdefault("bubbleText", None)
        vars(self).setdefault("bubbleInitial", None)
        vars(self).setdefault("resultNode", 0)
        vars(self).setdefault("saveBindings", None)
        vars(self).setdefault("sceneConditionArguments", 0)
        vars(self).setdefault("noticeDistance", 0.0)
        vars(self).setdefault("noticeSeconds", 0.0)
        vars(self).setdefault("directoryResult", None)
        vars(self).setdefault("testerControls", None)
        vars(self).setdefault("testerWidth", 0)
        vars(self).setdefault("testerHeight", 0)
        vars(self).setdefault("testerSceneWidth", 0)
        vars(self).setdefault("testerSceneHeight", 0)
        vars(self).setdefault("absorptionSource", 0)
        vars(self).setdefault("absorptionTarget", 0)
        vars(self).setdefault("numberFilters", None)
        vars(self).setdefault("stringFilters", None)
        vars(self).setdefault("captionFilters", None)
        vars(self).setdefault("behaviorExpressions", None)
        vars(self).setdefault("behaviorAction", False)
        vars(self).setdefault("behaviorDefaults", None)
        vars(self).setdefault("accumulatedForce", False)
        vars(self).setdefault("healthDefaults", None)
        vars(self).setdefault("swipeSeconds", 0.0)
        vars(self).setdefault("swipeDistance", 0.0)
        vars(self).setdefault("pointerFilter", False)
        vars(self).setdefault("buttonFilter", None)
        vars(self).setdefault("buttonInverted", False)
        vars(self).setdefault("originX", 0.0)
        vars(self).setdefault("originY", 0.0)
        vars(self).setdefault("objectSlot", 0)
        vars(self).setdefault("createdOrbitTarget", False)
        vars(self).setdefault("fieldCellWidth", 0)
        vars(self).setdefault("fieldCellHeight", 0)
        vars(self).setdefault("newestStackMember", False)
        vars(self).setdefault("platformCollisionSelection", False)
        vars(self).setdefault("collisionSlot", 0)
        vars(self).setdefault("iteratedCollisionTarget", False)
        vars(self).setdefault("pairSelection", False)
        vars(self).setdefault("movingPair", False)
        vars(self).setdefault("pairFrame", 0)
        vars(self).setdefault("previousPairX", 0)
        vars(self).setdefault("previousPairY", 0)
        vars(self).setdefault("unlinkOnDelete", False)
        vars(self).setdefault("cameraPointer", 0)
        vars(self).setdefault("previousPointerX", 0)
        vars(self).setdefault("previousPointerY", 0)
        vars(self).setdefault("distanceTargets", False)
        vars(self).setdefault("spawnTarget", None)
        vars(self).setdefault("rayMasks", None)

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDChatBubble import GDChatBubble
        if "type_" not in vars(self): self.type_: str = None
        if "parameters" not in vars(self): self.parameters: list[str] = None
        if "inverted" not in vars(self): self.inverted: bool = False
        if "channels" not in vars(self): self.channels: list[BasicArrayList] = None
        self.creationBindings: ArrayList[GDExtensionObjectList] = ArrayList()
        self.orbitDefaults: Orbit = GDInstruction.NO_ORBIT
        self.namedObjects: HashMap[str, GDExtensionObjectList] = HashMap()
        self.dungeonImages: HashMap[str, str] = HashMap()
        self.sliceImages: HashMap[str, str] = HashMap()
        self.recolorImages: list[list[GDWorldImage]] = GDInstruction.NO_RECOLOR_IMAGES
        self.recolorNames: list[list[str]] = GDInstruction.NO_RECOLOR_NAMES
        self.targetCollision: int = -1
        if "maskAnchorX" not in vars(self): self.maskAnchorX: float = 0.0
        if "maskAnchorY" not in vars(self): self.maskAnchorY: float = 0.0
        self.collisionContext: list[GDGameLayer] = GDInstruction.NO_PICK
        self.createSource: list[GDGameLayer] = GDInstruction.NO_PICK
        self.collisionActionOffset: int = -1
        self.choiceBounds: list[int] = [0] * (0)
        self.choiceName: str = ""
        self.selectionBoxes: list[GDExtensionObjectList] = [None] * (0)
        if "boxColor" not in vars(self): self.boxColor: int = 0
        if "drawingStyle" not in vars(self): self.drawingStyle: bool = False
        if "roomView" not in vars(self): self.roomView: bool = False
        if "initialMotionSetting" not in vars(self): self.initialMotionSetting: float = 0.0
        self.floodTiles: list[GDExtensionObjectList] = [None] * (0)
        self.bubble: GDChatBubble = GDChatBubble.NONE
        self.bubbleText: list[GDExtensionObjectList] = [None] * (0)
        self.bubbleInitial: list[str] = [None] * (0)
        self.resultNode: int = -1
        self.saveBindings: Definition = GDInstruction.NO_SAVE_BINDINGS
        self.sceneConditionArguments: int = -1
        if "noticeDistance" not in vars(self): self.noticeDistance: float = 0.0
        if "noticeSeconds" not in vars(self): self.noticeSeconds: float = 0.0
        self.directoryResult: str = ""
        self.testerControls: list[list[str]] = GDInstruction.NO_TESTER_CONTROLS
        if "testerWidth" not in vars(self): self.testerWidth: int = 0
        if "testerHeight" not in vars(self): self.testerHeight: int = 0
        if "testerSceneWidth" not in vars(self): self.testerSceneWidth: int = 0
        if "testerSceneHeight" not in vars(self): self.testerSceneHeight: int = 0
        self.absorptionSource: int = -1
        self.absorptionTarget: int = -1
        self.numberFilters: ArrayList[list[str]] = ArrayList()
        self.stringFilters: ArrayList[list[str]] = ArrayList()
        self.captionFilters: ArrayList[list[str]] = ArrayList()
        self.behaviorExpressions: HashMap[str, GDNode] = HashMap()
        if "behaviorAction" not in vars(self): self.behaviorAction: bool = False
        self.behaviorDefaults: list[str] = GDInstruction.NO_DEFAULTS
        if "accumulatedForce" not in vars(self): self.accumulatedForce: bool = False
        self.healthDefaults: list[list[str]] = GDInstruction.NO_HEALTH_DEFAULTS
        if "swipeSeconds" not in vars(self): self.swipeSeconds: float = 0.0
        if "swipeDistance" not in vars(self): self.swipeDistance: float = 0.0
        if "pointerFilter" not in vars(self): self.pointerFilter: bool = False
        self.buttonFilter: str = ""
        if "buttonInverted" not in vars(self): self.buttonInverted: bool = False
        if "originX" not in vars(self): self.originX: float = 0.0
        if "originY" not in vars(self): self.originY: float = 0.0
        self.objectSlot: int = -1
        if "createdOrbitTarget" not in vars(self): self.createdOrbitTarget: bool = False
        if "fieldCellWidth" not in vars(self): self.fieldCellWidth: int = 0
        if "fieldCellHeight" not in vars(self): self.fieldCellHeight: int = 0
        if "newestStackMember" not in vars(self): self.newestStackMember: bool = False
        if "platformCollisionSelection" not in vars(self): self.platformCollisionSelection: bool = False
        self.collisionSlot: int = -1
        if "iteratedCollisionTarget" not in vars(self): self.iteratedCollisionTarget: bool = False
        if "pairSelection" not in vars(self): self.pairSelection: bool = False
        if "movingPair" not in vars(self): self.movingPair: bool = False
        self.pairFrame: int = -1
        if "previousPairX" not in vars(self): self.previousPairX: int = 0
        if "previousPairY" not in vars(self): self.previousPairY: int = 0
        if "unlinkOnDelete" not in vars(self): self.unlinkOnDelete: bool = False
        self.cameraPointer: int = -1
        if "previousPointerX" not in vars(self): self.previousPointerX: int = 0
        if "previousPointerY" not in vars(self): self.previousPointerY: int = 0
        if "distanceTargets" not in vars(self): self.distanceTargets: bool = False
        self.spawnTarget: list[GDExtensionObjectList] = [None] * (1)
        self.rayMasks: list[RayMask] = GDInstruction.NO_MASKS
    

    def __init__(self, scene: GDSceneGlobals, game: GDGlobals, channels: list[BasicArrayList], type_: str, inverted: bool, parameters: list[str]) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GDGameInputProcessor import GDGameInputProcessor
        from org.allbinary.util.BasicArrayList import BasicArrayList
        super().__init__(scene, game)
        __class__._init_fields(self)
        self.type_ = type_
        if java_equals("DialogueTree::KeyPressed", type_) or java_equals("DialogueTree::KeyReleased", type_) or java_equals("KeyFromTextPressed", type_) or java_equals("KeyFromTextReleased", type_) or java_equals("AnyKeyPressed", type_) or java_equals("AnyKeyReleased", type_):
            GDGameInputProcessor.registerLetterInput(scene)
        self.inverted = inverted
        self.channels = channels
        self.parameters = parameters
    

    def withDungeonObject(self, name: str, image: str, binding: GDExtensionObjectList) -> GDInstruction:
        self.dungeonImages.put(name, image)
        return self.withNamedObject(name, binding)
    

    def withRecolorFrames(self, names: list[list[str]]) -> GDInstruction:
        self.recolorNames = names
        return self
    

    # throws Exception
    def recolor(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        if len(self.recolorImages) == 0:
            if len(self.recolorNames) == 0:
                raise RuntimeError("Missing Recolorizer frames " + (layer.gdObject.name if layer.gdObject.name is not None else "null"))
            images: list[list[GDWorldImage]] = [None] * (len(self.recolorNames))
            for i in range(0, len(self.recolorNames)):
                names: list[str] = self.recolorNames[i]
                if len(names) == 0:
                    raise RuntimeError("Empty Recolorizer animation " + str(i))
                images[i] = [None] * (len(names))
                for j in range(0, len(names)):
                    images[i].__setitem__(j, self.state.worldImage(names[j])[0])
            self.recolorImages = images
        from_: int = GDInstruction.tintColor(self.s(2))
        to: int = (self.util.Random(0xffffff) if ("RandomColor::" in self.p(3)) else GDInstruction.tintColor(self.s(3)))
        layer.recolorizer = GDRecolorizer(layer.recolorizer, self.recolorImages, GDRecolorizer.Rule(from_, to, self.n(4), self.n(5), self.n(6)))
    

    def withSliceSource(self, name: str, resource: str) -> GDInstruction:
        self.sliceImages.put(name, resource)
        return self
    

    # throws Exception
    def sliceObjects(self, picked: list[GDGameLayer]) -> bool:
        from javax.microedition.lcdui.Image import Image
        factory: GDExtensionObjectList = self.namedObjects.get(self.p(2))
        if factory is None:
            return False
        self.collect(self.p(1), self.selection)
        if java_predicate(self.selection, "isEmpty"):
            return False
        source: GDGameLayer = self.sourceLayer(self.selection)
        if source is None or not (java_predicate(source, "isVisible")):
            return False
        path: str = self.sliceImages.get(source.gdObject.name)
        if path is None or java_predicate(path, "isEmpty"):
            return False
        image: Image = GDWorldImage.load(path)
        width: int = source.gdObject.width
        height: int = source.gdObject.height
        columns: int = max(1, java_d2i(self.n(3)))
        rows: int = max(1, java_d2i(self.n((4 if java_predicate(self.p(6), "isEmpty") else 6))))
        dx: int = max(1, java_round((float(width) / float(columns) if float(columns) else java_fdiv(float(width), float(columns))), 32))
        dy: int = max(1, java_round((float(height) / float(rows) if float(rows) else java_fdiv(float(height), float(rows))), 32))
        pixels: list[int] = [0] * (image.getWidth() * image.getHeight())
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
        surface: list[GDWorldImage] = [GDWorldImage(Image.createRGBImage([(0xffffffff - 0x100000000)], 1, 1, True))]
        created: bool = False
        for y in range(0, height, dy):
            h: int = min((_jw if (_jw := height - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dy)
            scan: int = java_divide(((_jw if (_jw := y + java_idiv(h, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * image.getHeight(), height) * image.getWidth()
            for x in range(0, width, dx):
                w: int = min((_jw if (_jw := width - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dx)
                pixel: int = pixels[scan + java_divide(((_jw if (_jw := x + java_idiv(w, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * image.getWidth(), width)]
                if ((_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) == 0:
                    continue
                part: GDGameLayer = factory.create(self.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName)
                part.gdObject.updateSize(w, h)
                part.updateSize()
                part.worldImage = surface
                setattr(part.gdObject, "basicColor", self.util.createTint(pixel))
                part.setBasicColor(part.gdObject.basicColor)
                part.linkedGDGameLayerList.add(source)
                source.linkedGDGameLayerList.add(part)
                self.pick(picked, part)
                created = True
        return created
    

    def withNamedObject(self, name: str, binding: GDExtensionObjectList) -> GDInstruction:
        self.namedObjects.put(name, binding)
        return self
    

    def withMaskAnchor(self, x: float, y: float) -> GDInstruction:
        self.maskAnchorX = x
        self.maskAnchorY = y
        return self
    

    def withCreateSource(self, context: list[GDGameLayer]) -> GDInstruction:
        self.createSource = context
        return self
    

    def withCollisionActionContext(self, context: list[GDGameLayer], secondOffset: int) -> GDInstruction:
        self.collisionContext = context
        self.collisionActionOffset = secondOffset
        return self
    

    def withCollisionTargets(self, node: int, context: list[GDGameLayer]) -> GDInstruction:
        self.targetCollision = node
        self.collisionContext = context
        return self
    

    def withChoices(self, name: str, bounds: list[int]) -> GDInstruction:
        self.choiceName = name
        self.choiceBounds = bounds
        return self
    

    def withDrawingStyle(self) -> GDInstruction:
        self.drawingStyle = True
        return self
    

    def withSelectionBox(self, binding: GDExtensionObjectList, color: int) -> GDInstruction:
        self.selectionBoxes = [binding]
        self.boxColor = color
        return self
    

    # throws Exception
    def gridCell(self) -> bool:
        from java.util.ArrayList import ArrayList
        snap: bool = java_equals(self.type_, "TileMapTools::SnapOnTile")
        remove: bool = java_equals(self.type_, "TileMapTools::RemoveTileAtObject")
        cursorIndex: int = (1 if snap or remove else 3)
        self.collect(self.p(cursorIndex), self.selection)
        maps: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p((_jw if (_jw := cursorIndex + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), maps)
        if java_predicate(maps, "isEmpty") or java_predicate(self.selection, "isEmpty"):
            return False
        map: GDGameLayer = maps.get(0)
        cursor: GDGameLayer = self.sourceLayer(self.selection)
        cell: int = map.grid.at(map, cursor)
        if snap:
            map.grid.snap(map, cursor, cell)
        elif remove:
            map.grid.set(map, cell, -1)
        elif java_equals(self.type_, "TileMapTools::TileIdAtObject"):
            return self.inverted != (cell >= 0 and self.matches(map.grid.id(cell), 1))
        else:
            map.grid.set(map, cell, java_d2i(self.adjusted(map.grid.id(cell), 1)))
        return True
    

    def withMotionSetting(self, initial: float) -> GDInstruction:
        self.initialMotionSetting = initial
        return self
    

    def withRoomView(self) -> GDInstruction:
        self.roomView = True
        return self
    

    def withFloodTiles(self, tiles: GDExtensionObjectList) -> GDInstruction:
        self.floodTiles = [tiles]
        return self
    

    def withBubbleText(self, binding: GDExtensionObjectList, initial: str) -> GDInstruction:
        count: int = len(self.bubbleText)
        labels: list[GDExtensionObjectList] = [None] * (((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        initialValues: list[str] = [None] * (((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.bubbleText, 0, labels, 0, count)
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.bubbleInitial, 0, initialValues, 0, count)
        labels[count] = binding
        initialValues[count] = initial
        self.bubbleText = labels
        self.bubbleInitial = initialValues
        return self
    

    def withBubbleColor(self, background: str, tag: str) -> GDInstruction:
        from org.allbinary.game.layer.GDChatBubble import GDChatBubble
        self.bubble = GDChatBubble(background, tag)
        return self
    

    # throws Exception
    def bubbleString(self, index: int) -> str:
        if index >= len(self.bubbleText):
            return ""
        label: GDExtensionObjectList = self.bubbleText[index]
        if label.instances.size() == 0:
            layer: GDGameLayer = label.create(self.state, 0, 0, self.s(5))
            (getattr(layer, "setText_j1_2", layer.setText) if type(layer).__name__ == "GDGameLayer" else layer.setText)(self.bubbleInitial[index])
        layer: GDGameLayer = label.instances.get(0)
        if index == 0:
            layer.chatBubble = self.bubble
        else:
            self.bubble.nameLayer(layer)
            layer.gdObject.setX((_jw if (_jw := (_jw if (_jw := -layer.gdObject.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            layer.updatePosition()
        return layer.Text()
    

    def withSatellite(self, binding: GDExtensionObjectList) -> GDInstruction:
        self.creationBindings.add(binding)
        return self
    

    def withOrbit(self, quantity: float, speed: float, radiusX: float, radiusY: float, spin: float, offset: float, depth: float, fillGap: bool) -> GDInstruction:
        from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
        defaults: Orbit = GDInstructionState.Orbit()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = java_d2i(depth)
        defaults.fillGap = fillGap
        self.orbitDefaults = defaults
        return self
    

    # throws Exception
    def orbit(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
        from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
        from java.util.HashMap import HashMap
        if not (self.state.orbits.containsKey(layer)):
            self.state.orbits.put(layer, HashMap())
        behaviors: HashMap[str, Orbit] = self.state.orbits.get(layer)
        name: str = self.p(1)
        if not (behaviors.containsKey(name)):
            defaults: Orbit = self.orbitDefaults
            initial: Orbit = GDInstructionState.Orbit()
            initial.quantity = defaults.quantity
            initial.speed = defaults.speed
            initial.radiusX = defaults.radiusX
            initial.radiusY = defaults.radiusY
            initial.spin = defaults.spin
            initial.angle = defaults.angle
            initial.depth = defaults.depth
            initial.fillGap = defaults.fillGap
            behaviors.put(name, initial)
        orbit: Orbit = behaviors.get(name)
        switch_value = java_substring(self.type_, self.type_.rfind("::") + 2)
        try:
            if switch_value in ("SetRadiusX",):
                    orbit.radiusX = self.adjusted(orbit.radiusX, 2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetRadiusY",):
                    orbit.radiusY = self.adjusted(orbit.radiusY, 2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetQuantity",):
                    orbit.quantity = self.adjusted(orbit.quantity, 2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetOrbitAngularSpeed",):
                    orbit.speed = self.adjusted(orbit.speed, 2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetSpiningSpeed",):
                    orbit.spin = self.adjusted(orbit.spin, 2)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AnimateOrbitingObjects",):
                    if not (java_predicate(self.creationBindings, "isEmpty")):
                        orbit.animate(self.state, layer, self.creationBindings.get(0), self.util.TimeDelta())
                    raise JAVA_SWITCH_BREAK
            else:
                    raise ValueError(self.type_)
        except JavaSwitchBreak:
            pass
    

    def withJoystick(self, binding: GDExtensionObjectList) -> GDInstruction:
        self.creationBindings.add(binding)
        return self
    

    def withPoint(self, x: int, y: int) -> GDInstruction:
        self.pointOffsetX = x
        self.pointOffsetY = y
        return self
    

    def withInstanceFilters(self, outputNode: int, inputs: list[int]) -> GDInstruction:
        if outputNode >= 0:
            self.resultNode = outputNode
        if len(self.instanceFilters) == 0:
            self.instanceFilters = inputs
        elif len(inputs) > 0:
            combined: list[int] = [0] * (((((len(self.instanceFilters) + len(inputs)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.instanceFilters, 0, combined, 0, len(self.instanceFilters))
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(inputs, 0, combined, len(self.instanceFilters), len(inputs))
            self.instanceFilters = combined
        return self
    

    def withPositionFilter(self, target: str, horizontal: bool, op: str, threshold: str, inverted: bool) -> GDInstruction:
        self.addPositionFilter(target, horizontal, op, threshold, inverted)
        return self
    

    def parameterCount(self) -> int:
        return len(self.parameters)
    

    def p(self, index: int) -> str:
        value: str = (self.parameters[index] if index < len(self.parameters) else "")
        if java_predicate(value, "isEmpty") and index < len(self.behaviorDefaults):
            return self.behaviorDefaults[index]
        return value
    

    # throws Exception
    def n(self, index: int) -> float:
        return self.number(self.p(index))
    

    # throws Exception
    def s(self, index: int) -> str:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layout.GDObject import GDObject
        from org.json.me.JSONArray import JSONArray
        expression: str = self.p(index)
        if (expression.startswith("ObjectVarToJSON(") or expression.startswith("this.gdUtil.ObjectVarToJSON(")) and expression.endswith(")"):
            comma: int = expression.find(',')
            if comma > 0:
                source: str = self.structurePath(java_substring(expression, expression.find('(') + 1, comma))
                path: str = self.structurePath(java_substring(expression, (_jw if (_jw := comma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                layers: ArrayList[GDGameLayer] = ArrayList()
                self.collect(source, layers)
                if java_predicate(layers, "isEmpty"):
                    return ""
                anyType: GDObject = self.sourceLayer(layers).gdObject
                if not (self.variables.has(anyType, path)):
                    return ""
                wrapper: JSONArray = JSONArray()
                (getattr(wrapper, "put_j1_6", wrapper.put) if type(wrapper).__name__ == "JSONArray" else wrapper.put)(self.storageJson(self.variables.get(anyType, path)))
                encoded: str = str(wrapper)
                return java_substring(encoded, 1, (_jw if (_jw := len(encoded) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return self.text(expression)
    

    # throws Exception
    def executeAwaited(self, continuation: list[GDNode]) -> bool:
        from org.allbinary.game.layout.GDNode import GDNode
        self.state.request(self.s(0), self.s(1), self.s(2), self.s(3), self.p(4), self.p(5), continuation)
        return True
    

    # throws Exception
    def execute_j0(self) -> bool:
        return self.execute(-1, GDInstruction.NO_PICK)
    

    # throws Exception
    def executeIndex(self, index: int) -> bool:
        return self.execute(index, GDInstruction.NO_PICK)
    

    # throws Exception
    def executePicked(self, picked: list[GDGameLayer]) -> bool:
        return self.execute(-1, picked)
    

    # throws Exception
    def executeLinkSource(self, picked: list[GDGameLayer], slot: int) -> bool:
        if slot < 0 or slot >= len(picked) or picked[slot] is None or java_predicate(picked[slot], "isDestroyed"):
            return False
        return self.execute(-1, [picked[slot]])
    

    # throws Exception
    def linkCreated(self, created: GDGameLayer, source: GDGameLayer) -> bool:
        if created is None or source is None or java_predicate(created, "isDestroyed") or java_predicate(source, "isDestroyed"):
            return False
        GDInstruction.link(created, source)
        return True
    

    # throws Exception
    def scaleCreatedText(self, created: list[GDGameLayer]) -> bool:
        self.context = GDInstruction.NO_PICK
        self.selection.clear()
        for layer in created:
            if layer is not None and not (java_predicate(layer, "isDestroyed")):
                self.selection.add(layer)
        self.selected = 0
        while self.selected < self.selection.size():
            self.change(self.selection.get(self.selected))
            self.selected += 1
        return not (java_predicate(self.selection, "isEmpty"))
    

    # throws Exception
    def executeExtension(self, names: list[str], objects: list[object], ints: list[int], longs: list[int], floats: list[float]) -> bool:
        self.arguments.clear()
        first: int = (1 if len(names) > 0 and java_predicate(names[0], "isEmpty") else 0)
        if java_equals(self.type_, "BuiltinAsync::ResolveAsyncEventsFunction"):
            if first == 1 and objects is not None and len(objects) > 0 and isinstance(objects[0], object):
                (objects[0]).run()
            return True
        for i in range(first, len(names)):
            if objects is not None and i < len(objects) and objects[i] is not None:
                argument: object = objects[i]
                if java_equals(self.type_, "CopyArgumentToVariable2") and java_predicate(type(argument), "isArray"):
                    length: int = Array.getLength(argument)
                    copy: object = Array.newInstance(type(argument).getComponentType(), length)
                    __import__("java.lang.System", fromlist=["System"]).System.arraycopy(argument, 0, copy, 0, length)
                    self.arguments.put(names[i], copy)
                else:
                    self.arguments.put(names[i], argument)
            elif ints is not None and i < len(ints):
                self.arguments.put(names[i], ints[i])
            elif floats is not None and i < len(floats):
                self.arguments.put(names[i], floats[i])
            elif longs is not None and i < len(longs):
                self.arguments.put(names[i], longs[i])
        return self.execute()
    

    # throws Exception
    def storagePicked(self, client: object, layers: list[GDGameLayer]) -> bool:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        self.context = layers
        try:
            return self.storage(client)
        finally:
            self.context = GDInstruction.NO_PICK
    

    # throws Exception
    def storageExists(self, client: object) -> bool:
        return self.storagePicked(client, GDInstruction.NO_PICK)
    

    def withSavedVariable(self, name: str, global_: bool) -> GDInstruction:
        from org.allbinary.game.canvas.GDSceneSave import GDSceneSave
        if self.saveBindings is GDInstruction.NO_SAVE_BINDINGS:
            self.saveBindings = GDSceneSave.Definition()
        self.saveBindings.variable(name, global_)
        return self
    

    def withSavedSprite(self, name: str, factory: GDExtensionObjectList, standard: bool, profiles: str) -> GDInstruction:
        from org.allbinary.game.canvas.GDSceneSave import GDSceneSave
        if self.saveBindings is GDInstruction.NO_SAVE_BINDINGS:
            self.saveBindings = GDSceneSave.Definition()
        self.saveBindings.anyType(name, factory, standard, profiles)
        return self
    

    # throws Exception
    def storage(self, client: AbeClientInformationInterface) -> bool:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.json.me.JSONObject import JSONObject
        if java_equals("SaveState::CreateGameSaveStateInStorage", self.type_) or java_equals("SaveState::RestoreGameSaveStateFromStorage", self.type_):
            self.state.saves.run(self.state, self.scene, self.game, self.saveBindings, self.s(1), self.s(2), java_equals("SaveState::CreateGameSaveStateInStorage", self.type_), client)
            return True
        if java_equals("DeleteFichier", self.type_):
            self.state.deleteStorage(self.s(0), client)
            return True
        cache: bool = java_equals(self.type_, "LoadFile")
        record: JSONObject = self.state.load(self.s(0), client, cache)
        if java_equals("GroupExists", self.type_):
            current: JSONObject = record
            key: str = self.s(1)
            while not (current.has(key)):
                split: int = key.find('/')
                if split < 0:
                    return False
                group: str = java_substring(key, 0, split)
                if not (current.has(group)) or not (isinstance(current.get(group), JSONObject)):
                    return False
                current = current.getJSONObject(group)
                key = java_substring(key, (_jw if (_jw := split + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return True
        if java_equals("EcrireFichierExp", self.type_):
            self.state.storeValue(self.s(0), record, self.s(1), self.n(2), client)
            return True
        if java_equals("EcrireFichierTxt", self.type_):
            text: str = self.p(2)
            serialized: str = None
            if (text.startswith("ToJSON(") or text.startswith("this.gdUtil.ToJSON(")) and text.endswith(")"):
                path: str = self.structurePath(java_substring(text, text.find('(') + 1, (_jw if (_jw := len(text) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                serialized = str(self.storageJson(self.variables.get(self.owner(path), path)))
            else:
                serialized = self.s(2)
            self.state.storeValue(self.s(0), record, self.s(1), serialized, client)
            return True
        return cache or self.readNumber(record, self.s(1))
    

    # throws Exception
    def storageJson(self, value: object) -> object:
        from java.lang.reflect.Field import Field
        from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
        from java.util.Map import Map
        from org.json.me.JSONArray import JSONArray
        from org.json.me.JSONObject import JSONObject
        if value is None:
            return 0
        if isinstance(value, Map):
            fields: JSONObject = JSONObject()
            for entry in (value).entrySet():
                (getattr(fields, "put_j2_7", fields.put) if type(fields).__name__ == "JSONObject" else fields.put)(str(entry.getKey()), self.storageJson(entry.getValue()))
            return fields
        if java_predicate(type(value), "isArray"):
            items: JSONArray = JSONArray()
            index = 0
            while index < Array.getLength(value):
                (getattr(items, "put_j1_6", items.put) if type(items).__name__ == "JSONArray" else items.put)(self.storageJson(Array.get(value, index)))
                index += 1
            return items
        if isinstance(value, GDStructure):
            fields: JSONObject = JSONObject()
            for field in type(value).getDeclaredFields():
                key: str = field.getName()
                if not (Modifier.isPublic(field.getModifiers())) or Modifier.isStatic(field.getModifiers()) or java_predicate(field, "isSynthetic") or (key.endswith("Index") and self.variables.has(value, java_substring(key, 0, (_jw if (_jw := len(key) - 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))):
                    continue
                if not (key.endswith("JSONObject")) and not (key.endswith("JSONArray")):
                    (getattr(fields, "put_j2_7", fields.put) if type(fields).__name__ == "JSONObject" else fields.put)(key, self.storageJson(field.get(value)))
            for member in self.variables.structureKeys(value, [None] * (0)):
                if not (fields.has(member)):
                    (getattr(fields, "put_j2_7", fields.put) if type(fields).__name__ == "JSONObject" else fields.put)(member, self.storageJson(self.variables.get(value, member)))
            return fields
        return value
    

    # throws Exception
    def readNumber(self, record: JSONObject, path: str) -> bool:
        from org.json.me.JSONObject import JSONObject
        current: JSONObject = record
        key: str = path
        while not (current.has(key)):
            slash: int = key.find('/')
            if slash < 0:
                return False
            segment: str = java_substring(key, 0, slash)
            if not (current.has(segment)) or not (isinstance(current.get(segment), JSONObject)):
                return False
            current = current.getJSONObject(segment)
            key = java_substring(key, (_jw if (_jw := slash + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if isinstance(current.get(key), JSONObject):
            current = current.getJSONObject(key)
            key = "value"
            if not (current.has(key)):
                return False
        value: object = current.get(key)
        if java_equals("ReadStringFromStorage", self.type_) or java_equals("LireFichierTxt", self.type_):
            self.variables.set(self.owner(self.p(3)), self.p(3), str(value))
            return True
        if not (isinstance(value, Number)) and not (isinstance(value, str)):
            return False
        number: float = 0.0
        try:
            number = float(str(value))
        except ValueError as invalid:
            return False
        if math.isnan(number) or math.isinf(number):
            return False
        self.variables.set(self.scene, self.p(3), number)
        return True
    

    @staticmethod
    def copyValue(source: object) -> object:
        from java.util.HashMap import HashMap
        from java.util.Map import Map
        from java.util.ArrayList import ArrayList
        if isinstance(source, Map):
            result: HashMap[str, object] = HashMap()
            values: Map[object, object] = source
            for key in values.keySet():
                result.put(str(key), GDInstruction.copyValue(values.get(key)))
            return result
        if isinstance(source, ArrayList):
            copy: ArrayList[object] = ArrayList()
            for child in source:
                copy.add(GDInstruction.copyValue(child))
            return copy
        if java_predicate(type(source), "isArray"):
            length: int = Array.getLength(source)
            component: type = type(source).getComponentType()
            copy: object = Array.newInstance(component, length)
            if java_predicate(component, "isPrimitive"):
                __import__("java.lang.System", fromlist=["System"]).System.arraycopy(source, 0, copy, 0, length)
            else:
                for i in range(0, length):
                    child: object = Array.get(source, i)
                    if child is not None:
                        Array.set(copy, i, GDInstruction.copyValue(child))
            return copy
        return source
    

    # throws Exception
    def copyToArgument(self, argument: str, source: str) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from java.util.Map import Map
        from java.util.ArrayList import ArrayList
        target: object = self.arguments.get(GDInstructionOperands.unquote(argument))
        if target is None:
            return False
        owner: object = (self.scene if java_equals(self.type_, "CopyVariableToArgument") else self.owner(source))
        if not (self.variables.has(owner, source)):
            return False
        copy: object = GDInstruction.copyValue(self.variables.get(owner, source))
        if isinstance(target, str):
            path: str = target
            self.variables.set(self.owner(path), path, copy)
            return True
        if isinstance(target, Map) and isinstance(copy, Map):
            destination: Map[object, object] = target
            destination.clear()
            destination.putAll(copy)
            return True
        if isinstance(target, ArrayList) and isinstance(copy, ArrayList):
            destination: ArrayList[object] = target
            destination.clear()
            destination.addAll(copy)
            return True
        if type(target) == type(copy) and java_predicate(type(target), "isArray") and Array.getLength(target) == Array.getLength(copy):
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(copy, 0, target, 0, Array.getLength(copy))
            return True
        return False
    

    # throws Exception
    def adjusted_j1(self, original: float) -> float:
        return self.adjusted(original, 2)
    

    # throws Exception
    def adjusted_j2(self, original: float, operator: int) -> float:
        delta: float = self.n((_jw if (_jw := operator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        switch_value = self.p(operator)
        if switch_value in ("+",):
                return original + delta
        elif switch_value in ("-",):
                return original - delta
        elif switch_value in ("*",):
                return original * delta
        elif switch_value in ("/",):
                return (original if delta == 0.0 else (original / delta if delta else java_fdiv(original, delta)))
        elif switch_value in ("=",):
                return delta
        else:
                raise ValueError("Audio operator " + (_js if (_js := self.p(operator)) is not None else "null"))

    def adjusted(self, *args):
        implementation = __class__.__dict__.get("adjusted_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().adjusted(*args)
    

    # throws Exception
    def adjustAudioChannel(self) -> bool:
        from org.allbinary.game.canvas.GDGlobals import GDGlobals
        from org.allbinary.game.canvas.GDGlobals import GDGlobals
        index: int = java_d2i(self.n(1))
        channel: Channel = ((self.game.soundChannels if java_equals("ModPlayingOffsetSoundChannel", self.type_) or java_equals("SetSoundChannelPitch", self.type_) or java_equals("SetSoundChannelVolume", self.type_) else self.game.musicChannels)).get(index)
        if channel is None:
            return False
        if java_equals("ModPitchMusicChannel", self.type_) or java_equals("SetSoundChannelPitch", self.type_):
            GDGlobals.applyPitch(channel.player, self.adjusted(GDGlobals.pitch(channel)))
        elif self.type_.startswith("ModPlayingOffset"):
            position: float = self.adjusted(java_fdiv(channel.player.getMediaTime(), 1000000.0))
            channel.player.setMediaTime(java_d2l((java_fmax(0, position) * 1000000.0)))
        else:
            music: Channel = channel
            volume: float = java_fmax(0, java_fmin(100, self.adjusted(music.volume + music.volumeFraction)))
            rounded: int = (_jw if (_jw := java_round(volume)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if rounded != music.volume:
                music.setVolume(rounded)
            music.volume = rounded
            music.volumeFraction = volume - float(rounded)
        return True
    

    # throws Exception
    def toggle(self, owner: object, path: str) -> None:
        self.variables.set(owner, path, not (java_equals(True, self.variables.get(owner, path))))
    

    # throws Exception
    def matches(self, left: float, op: int) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        return GDInstructionOperands.compare(left, self.p(op), self.n((_jw if (_jw := op + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    

    # throws Exception
    def readStructure(self, destination: object, source: JSONObject) -> None:
        from org.json.me.JSONObject import JSONObject
        for key in source.keysAsArray():
            child: str = str(key)
            value: object = source.get(child)
            if isinstance(value, JSONObject) and self.variables.has(destination, child):
                nested: object = self.variables.get(destination, child)
                if not (isinstance(nested, str)) and not (isinstance(nested, Number)) and not (isinstance(nested, bool)):
                    self.readStructure(nested, value)
                    continue
            self.variables.set(destination, child, self.jsonValue(value))
    

    # throws Exception
    def jsonValue(self, item: object) -> object:
        from java.util.HashMap import HashMap
        from org.json.me.JSONArray import JSONArray
        from org.json.me.JSONObject import JSONObject
        if item is JSONObject.NULL:
            return ""
        if isinstance(item, JSONObject):
            structure: HashMap[str, object] = HashMap()
            self.readStructure(structure, item)
            return structure
        if isinstance(item, JSONArray):
            array: JSONArray = item
            values: list[object] = [None] * (array.length())
            for i in range(0, array.length()):
                values[i] = self.jsonValue(array.get(i))
            return values
        return item
    

    # throws Exception
    def followGroup(self) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layout.GDObject import GDObject
        self.collect(self.p(1), self.selection)
        if java_predicate(self.selection, "isEmpty"):
            return False
        layerName: str = self.selection.get(0).gdObject.gdLayerName
        left: float = float("inf")
        top: float = float("inf")
        right: float = float("-inf")
        bottom: float = float("-inf")
        for layer in self.selection:
            if java_predicate(layer, "isDestroyed"):
                continue
            anyType: GDObject = layer.gdObject
            left = java_fmin(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
            top = java_fmin(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
            right = java_fmax(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
            bottom = java_fmax(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
        if not (Double.isFinite(left)):
            return False
        width: float = right - left + 2.0 * self.n(2)
        height: float = bottom - top + 2.0 * self.n(3)
        wrapper: bool = java_equals(self.type_, "FollowObjectsWithCamera::FollowObjectsWithCamera")
        maximum: float = self.n((5 if wrapper else 4))
        speed: float = self.n((8 if wrapper else 5))
        ratio: float = (speed if speed > 0.0 else 0.05)
        screenWidth: int = self.util.SceneWindowWidth()
        screenHeight: int = self.util.SceneWindowHeight()
        targetZoom: float = java_fmin((1 if maximum == 0.0 else maximum), java_fmin(java_fdiv(float(screenWidth), java_fmax(1, width)), java_fdiv(float(screenHeight), java_fmax(1, height))))
        self.variables.set(self.scene, "__FollowObjects.CameraWidth", width)
        self.variables.set(self.scene, "__FollowObjects.CameraHeight", height)
        self.variables.set(self.scene, "__FollowObjects.CameraZoom", targetZoom)
        self.state.easeView(layerName, (left + right - float(screenWidth)) / 2.0, (top + bottom - float(screenHeight)) / 2.0, targetZoom, ratio)
        return True
    

    # throws Exception
    def copyView(self) -> bool:
        source: str = self.s(1)
        destination: str = self.s(3)
        left: int = (self.state.cameraLeft(source) if self.copySetting(5) else self.state.cameraLeft(destination))
        top: int = (self.state.cameraTop(source) if self.copySetting(6) else self.state.cameraTop(destination))
        self.state.centerWorldView(destination, left, top)
        if self.copySetting(7):
            self.state.setCameraZoom(destination, self.state.cameraZoom(source))
        if self.copySetting(8):
            self.state.cameraAngles.put(destination, self.state.cameraAngles.getOrDefault(source, 0.0))
        return True
    

    def copySetting(self, index: int) -> bool:
        flag: str = self.p(index)
        return java_predicate(flag, "isEmpty") or ("yes".lower() == str(flag).lower()) or ("true".lower() == str(flag).lower()) or ("oui".lower() == str(flag).lower())
    

    # throws Exception
    def travel(self, index: int, picked: list[GDGameLayer]) -> bool:
        self.collect(self.p(1), self.selection)
        if java_predicate(self.selection, "isEmpty"):
            return False
        self.selected = 0
        while self.selected < self.selection.size():
            actor: GDGameLayer = self.selection.get(self.selected)
            if index >= 0 and index != self.selected:
                self.selected += 1; continue
            if len(picked) > 0 and actor is not self.sourceLayerForTravel(picked):
                self.selected += 1; continue
            if self.state.paths.speed(actor) > 0 or self.state.paths.found(actor):
                self.selected += 1; continue
            minimum: int = java_d2i(abs(self.n(3)))
            maximum: int = java_d2i(abs(self.n(4)))
            distance: int = self.util.RandomInRange((100 if minimum == 0 else minimum), (200 if maximum == 0 else maximum))
            spread: int = java_d2i((180.0 * (1.0 - self.n(6))))
            direction: float = math.radians(self.n(5) + self.util.RandomInRange((_jw if (_jw := -spread) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), spread))
            self.state.paths.destination(actor, actor.getXP() + (_jw if (_jw := java_round(float(distance) * math.cos(direction))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), actor.getYP() + (_jw if (_jw := java_round(float(distance) * math.sin(direction))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.selected += 1
        return True
    

    def sourceLayerForTravel(self, picked: list[GDGameLayer]) -> GDGameLayer:
        for layer in picked:
            if layer is not None and self.selection.contains(layer):
                return layer
        return self.selection.get(self.selected)
    

    def withSceneCondition(self, node: GDNode, count: int) -> GDInstruction:
        from org.allbinary.game.layout.GDNode import GDNode
        self.behaviorExpressions.put(self.type_, node)
        self.sceneConditionArguments = count
        return self
    

    # throws Exception
    def evaluateSceneCondition(self, index: int, picked: list[GDGameLayer]) -> bool:
        from org.allbinary.game.layout.GDNode import GDNode
        node: GDNode = self.behaviorExpressions.get(self.type_)
        if self.sceneConditionArguments == 0:
            node.processExtensionParams([None] * (1), [0] * (1), [0] * (1), [0.0] * (1))
            return self.inverted != java_equals(True, node.getReturnValue())
        self.collect(self.p(1), self.selection)
        for i in range(0, self.selection.size()):
            layer: GDGameLayer = self.selection.get(i)
            if index >= 0 and index != i:
                continue
            if len(picked) > 0 and self.sourceLayer(self.selection) is not layer:
                continue
            node.processExtensionParams(["", layer], [0] * (2), [0] * (2), [0.0] * (2))
            if java_equals(True, node.getReturnValue()):
                return not (self.inverted)
        return self.inverted
    

    def withSettingsClient(self, client: AbeClientInformationInterface) -> GDInstruction:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        self.state.dialogs.bind(client)
        return self
    

    def withFloatingLabel(self, distance: float, seconds: float) -> GDInstruction:
        self.noticeDistance = distance
        self.noticeSeconds = seconds
        return self
    

    def afterDirectoryCreation(self, result: str) -> GDInstruction:
        self.directoryResult = result
        return self
    

    # throws Exception
    def transition(self, start: bool) -> bool:
        from org.allbinary.game.canvas.GDFlashTransition import GDFlashTransition
        from org.allbinary.game.layer.GDRichText import GDRichText
        self.collect(self.p(0), self.selection)
        matched: bool = False
        for layer in self.selection:
            if java_predicate(layer, "isDestroyed"):
                continue
            if not (start):
                matched |= len(layer.transition) != 0 and layer.transition[0].ended()
            elif len(layer.transition) == 0 or layer.transition[0].ended():
                color: str = self.s(2)
                layer.transition = [GDFlashTransition(self.state, (0 if java_predicate(color, "isEmpty") else GDRichText.rgb(color)), self.n(3), self.s(4), self.s(5), (255 if java_predicate(self.p(6), "isEmpty") else java_d2i(self.n(6))))]
                matched = True
        return self.inverted != matched
    

    # throws Exception
    def dialogueBox(self) -> bool:
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        self.collect(self.p(0), self.selection)
        operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
        frame: int = self.state.frameIndex()
        matches: bool = False
        for layer in self.selection:
            box: GDDialogueBox = layer.dialogueBox
            if box is GDDialogueBox.EMPTY:
                continue
            box.input(self.state, layer)
            switch_value = operation
            try:
                if switch_value in ("IsOpen",):
                        matches |= java_predicate(box, "isOpen")
                        continue
                elif switch_value in ("IsTyping",):
                        matches |= box.typing()
                        continue
                elif switch_value in ("IsWaitingForChoice",):
                        matches |= box.waiting()
                        continue
                elif switch_value in ("WasFinished",):
                        matches |= box.finished(frame)
                        continue
                elif switch_value in ("HasJustAdvanced",):
                        matches |= box.advanced(frame)
                        continue
                elif switch_value in ("WasTypedCharacter",):
                        matches |= box.typed(frame)
                        continue
                elif switch_value in ("WasChoicePicked",):
                        matches |= box.chose(frame)
                        continue
                elif switch_value in ("IsChoicePicked",):
                        matches |= box.chose(frame) and java_equals(box.picked(frame), self.s(1))
                        continue
                elif switch_value in ("Open",):
                        box.open(self.state)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Close",):
                        box.close(self.state)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Clear",):
                        box.clear()
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SkipTyping",):
                        box.skip()
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Advance",):
                        box.advance(self.state)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddLine", "ShowLine"):
                        box.addLine(self.state, self.s(1), self.s(2), self.s(3), java_equals(operation, "ShowLine"))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddChoice",):
                        box.addChoice(self.s(1), self.s(2))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetTypingSpeed",):
                        box.setSpeed(self.n(1))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetShouldPauseGame",):
                        box.setPause(self.state, ("yes".lower() == str(self.p(1)).lower()) or (str(self.p(1)).lower() == "true"))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetShouldShowPortrait",):
                        box.setPortrait(("yes".lower() == str(self.p(1)).lower()) or (str(self.p(1)).lower() == "true"))
                        raise JAVA_SWITCH_BREAK
                else:
                        return False
            except JavaSwitchBreak:
                pass
            matches = True
        return self.inverted != matches
    

    def withGamepadTester(self, controls: list[list[str]], width: int, height: int, sceneWidth: int, sceneHeight: int) -> GDInstruction:
        self.testerControls = controls
        self.testerWidth = width
        self.testerHeight = height
        self.testerSceneWidth = sceneWidth
        self.testerSceneHeight = sceneHeight
        return self
    

    # throws Exception
    def weaponHud(self) -> bool:
        from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
        self.collect(self.p(0), self.selection)
        operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
        matched: bool = False
        for layer in self.selection:
            hud: GDWeaponHud = layer.weaponHud
            if hud is GDWeaponHud.EMPTY:
                continue
            switch_value = operation
            try:
                if switch_value in ("WasWeaponChanged",):
                        matched |= hud.changed(self.state, layer)
                        continue
                elif switch_value in ("SetSlot",):
                        hud.setSlot(java_d2i(self.n(1)), self.s(3), java_d2i(self.n(5)), java_d2i(self.n(6)), java_d2i(self.n(7)), java_equals("yes", self.p(8)) or (str(self.p(8)).lower() == "true"))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SelectSlot",):
                        hud.select(java_d2i(self.n(1)), self.state.frameIndex())
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetAmmo",):
                        hud.ammo(java_d2i(self.n(1)), java_d2i(self.n(2)), java_d2i(self.n(3)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetReloadTimeLeft",):
                        hud.reload(self.n(1), self.n(2))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("TriggerFireFlash", "TriggerEmptyFlash"):
                        hud.flash(int(time.time() * 1000), java_equals(operation, "TriggerEmptyFlash"))
                        raise JAVA_SWITCH_BREAK
                else:
                        return False
            except JavaSwitchBreak:
                pass
            matched = True
        return self.inverted != matched
    

    # throws Exception
    def upgradePicker(self) -> bool:
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        self.collect(self.p(0), self.selection)
        operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
        frame: int = self.state.frameIndex()
        matches: bool = False
        for layer in self.selection:
            picker: GDUpgradePicker = layer.upgradePicker
            if picker is GDUpgradePicker.EMPTY:
                continue
            picker.input(self.state, layer)
            switch_value = operation
            try:
                if switch_value in ("IsOpen",):
                        matches |= java_predicate(picker, "isOpen")
                        continue
                elif switch_value in ("WasCardPicked",):
                        matches |= picker.wasPicked(frame)
                        continue
                elif switch_value in ("IsCardPicked",):
                        matches |= picker.picked(frame, self.s(1))
                        continue
                elif switch_value in ("WasRerolled",):
                        matches |= picker.rerolled(frame)
                        continue
                elif switch_value in ("Clear",):
                        picker.clear()
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddCard",):
                        picker.add(self.s(1), self.s(2), self.s(3), self.s(4), self.s(5), self.s(6), self.s(7))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetTitle",):
                        picker.title = self.s(1)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetSubtitle",):
                        picker.subtitle = self.s(1)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetRerollText",):
                        picker.rerollText = self.s(1)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetRerollCount",):
                        picker.rerolls = max(0, java_d2i(self.n(1)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Open",):
                        picker.open(self.state)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Close",):
                        picker.close(self.state)
                        raise JAVA_SWITCH_BREAK
                else:
                        return False
            except JavaSwitchBreak:
                pass
            matches = True
        return self.inverted != matches
    

    # throws Exception
    def inventory(self) -> bool:
        from org.allbinary.game.canvas.GDShopDialog import GDShopDialog
        self.collect(self.p(0), self.selection)
        op: str = java_substring(self.type_, self.type_.rfind("::") + 2)
        matched: bool = False
        for layer in self.selection:
            shop: GDShopDialog = layer.shop
            if shop is GDShopDialog.EMPTY:
                continue
            shop.input(self.state, layer)
            switch_value = op
            try:
                if switch_value in ("IsOpen",):
                        matched |= java_predicate(layer, "isVisible")
                        continue
                elif switch_value in ("IsItemBought",):
                        matched |= not (java_predicate(shop.bought(), "isEmpty"))
                        continue
                elif switch_value in ("WasItemBought",):
                        matched |= java_equals(shop.bought(), self.s(1))
                        continue
                elif switch_value in ("IsPurchaseFailed",):
                        matched |= not (java_predicate(shop.failure(), "isEmpty"))
                        continue
                elif switch_value in ("WasClosed",):
                        matched |= shop.closed(self.state.frameIndex())
                        continue
                elif switch_value in ("IsItemLocked",):
                        matched |= shop.known(self.s(1)) and shop.item(self.s(1)).locked
                        continue
                elif switch_value in ("Open",):
                        shop.open(layer, self.state.frameIndex())
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Amount",):
                        matched |= self.matches(shop.amount(), 1)
                        continue
                elif switch_value in ("SetAmount",):
                        shop.amount(java_d2i(self.adjusted(shop.amount(), 1)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetAmountInstantly",):
                        shop.amount(java_d2i(self.n(1)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetMoney",):
                        shop.money(self.s(1), java_d2i(self.n(2)))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddItem",):
                        shop.add(self.s(1), self.s(2), self.s(3), java_d2i(self.n(4)), self.s(5), self.s(6))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddItemsFromVariable",):
                        source: str = self.p(1)
                        values: object = self.variables.get(self.owner(source), source)
                        i = 0
                        while self.variables.has(values, java_str(i)):
                            row: object = self.variables.get(values, java_str(i))
                            shop.add(str(self.variables.get(row, "Id")), str(self.variables.get(row, "Title")), str(self.variables.get(row, "Description")), int(self.numericVariable(row, "Price")), str(self.variables.get(row, "Icon")), str(self.variables.get(row, "Category")))
                            i += 1
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SaveToVariable", "LoadFromVariable"):
                        path: str = (_js if (_js := self.p(1)) is not None else "null") + ".ShopInventory"
                        if java_equals("SaveToVariable", op):
                            self.variables.set(self.owner(path), path, shop.save())
                        elif self.variables.has(self.owner(path), path):
                            shop.load(str(self.variables.get(self.owner(path), path)))
                        raise JAVA_SWITCH_BREAK
                else:
                        id: str = self.s(1)
                        if not (shop.known(id)):
                            continue
                        item: Item = shop.item(id)
                        switch_value = op
                        try:
                            if switch_value in ("SetItemMaxLevel",):
                                    item.max = max(0, java_d2i(self.n(2)))
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("SetItemLevel",):
                                    item.level = max(0, java_d2i(self.n(2)))
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("SetItemPriceMultiplier",):
                                    item.multiplier = java_fmax(0, self.n(2))
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("SetItemCurrency",):
                                    item.currency = self.s(2)
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("SetItemCanBeEquipped",):
                                    item.equip = java_equals("yes", self.p(2)) or (str(self.p(2)).lower() == "true")
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("EquipItem",):
                                    shop.equip(item)
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("LockItem",):
                                    item.locked = java_equals("yes", self.p(2)) or (str(self.p(2)).lower() == "true")
                                    item.lockReason = self.s(3)
                                    raise JAVA_SWITCH_BREAK
                            else:
                                    return False
                        except JavaSwitchBreak:
                            pass
                        raise JAVA_SWITCH_BREAK
            except JavaSwitchBreak:
                pass
            matched = True
        return self.inverted != matched
    

    # throws Exception
    def dialog(self) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDSettingsDialog import GDSettingsDialog
        if java_equals(self.type_, "SettingsDialog::IsToggleOn"):
            return self.inverted != (self.state.dialogs.number(self.s(1)) >= 0.5)
        if java_equals(self.type_, "SettingsDialog::ChoiceValue"):
            return self.inverted != GDInstructionOperands.compare(java_compare_to(self.state.dialogs.label(self.s(3)), self.s(2)), self.p(1), 0.0)
        self.collect(self.p(0), self.selection)
        operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
        matched: bool = False
        for layer in self.selection:
            dialog: GDSettingsDialog = layer.dialog
            if dialog is GDSettingsDialog.EMPTY:
                continue
            dialog.input(self.state, layer)
            switch_value = operation
            try:
                if switch_value in ("AddSlider",):
                        dialog.slider(self.state, self.s(1), self.s(2), self.n(3), self.n(4), self.n(5), self.n(6), self.s(7), self.s(8))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddChoice",):
                        dialog.choice(self.state, self.s(1), self.s(2), self.s(3), java_d2i(self.n(4)), self.s(5))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("AddToggle",):
                        dialog.toggle(self.state, self.s(1), self.s(2), ("yes".lower() == str(self.p(3)).lower()) or (str(self.p(3)).lower() == "true"), self.s(4))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetDescription",):
                        dialog.describe(self.s(1), self.s(2))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("Open",):
                        dialog.open(self.state, layer)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("IsOpen",):
                        matched |= java_predicate(layer, "isVisible")
                        continue
                elif switch_value in ("WasClosed",):
                        matched |= dialog.wasClosed(self.state.frameIndex())
                        continue
                elif switch_value in ("WasAnySettingChanged",):
                        matched |= dialog.changed(self.state.frameIndex())
                        continue
                elif switch_value in ("IsSelectionMoved",):
                        matched |= dialog.moved(self.state.frameIndex())
                        continue
                elif switch_value in ("IsButtonClicked",):
                        matched |= dialog.clicked(self.s(1))
                        continue
                else:
                        return False
            except JavaSwitchBreak:
                pass
            matched = True
        return self.inverted != matched
    

    def withAbsorptionSlots(self, source: int, target: int) -> GDInstruction:
        self.absorptionSource = source
        self.absorptionTarget = target
        return self
    

    # throws Exception
    def execute_j2(self, index: int, picked: list[GDGameLayer]) -> bool:
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDAbsorbus import GDAbsorbus
        from org.allbinary.game.canvas.GDJointConnector import GDJointConnector
        from org.allbinary.game.canvas.GDDungeonGenerator import GDDungeonGenerator
        from org.allbinary.game.canvas.GDGameOverDialog import GDGameOverDialog
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        from org.allbinary.game.canvas.GDTitleMenu import GDTitleMenu
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDGlobals import GDGlobals
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDLinkedGrid import GDLinkedGrid
        from org.allbinary.game.canvas.GDLinkedGrid import GDLinkedGrid
        from org.allbinary.game.canvas.GDLinkedGrid import GDLinkedGrid
        from org.allbinary.game.canvas.GDLinkedGrid import GDLinkedGrid
        from java.util.HashMap import HashMap
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDRenderView import GDRenderView
        from org.allbinary.game.layer.GDChatBubble import GDChatBubble
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.game.layout.GDScreenshot import GDScreenshot
        from org.allbinary.game.layout.GDPointer import GDPointer
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
        from org.allbinary.input.motion.button.TouchScreenTypesFactory import TouchScreenTypesFactory
        from org.json.me.JSONObject import JSONObject
        self.context = picked
        self.selection.clear()
        self.selected = 0
        if not (java_predicate(self.directoryResult, "isEmpty")) and not (java_equals(GDDirectories.OK, self.variables.get(self.scene, self.directoryResult))):
            return False
        if java_equals(self.type_, "Absorbus::PlaceImage") or java_equals(self.type_, "Absorbus::RemoveWithImage") or java_equals(self.type_, "Absorbus::Absorb") or java_equals(self.type_, "Absorbus::AreGoingNearer"):
            return self.inverted != GDAbsorbus.execute(self, self.type_, picked, self.absorptionSource, self.absorptionTarget)
        if self.type_.startswith("JointConnector::"):
            return GDJointConnector.execute(self, self.type_, picked, index)
        if java_equals(self.type_, "DungeonGenerator::GenerateDungeonRooms") or java_equals(self.type_, "DungeonGenerator::GenerateDungeonCave"):
            return GDDungeonGenerator.generate(self, self.type_.endswith("Cave"), self.namedObjects, self.dungeonImages)
        if java_equals(self.type_, "DungeonGenerator::IsRoomEntrance"):
            self.collect(self.p(1), self.selection)
            return self.inverted != (not (java_predicate(self.selection, "isEmpty")) and self.numericVariable(self.sourceLayer(self.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0)
        if self.type_.startswith("DialogueTree::"):
            return self.inverted != self.state.dialogue.execute(self, java_substring(self.type_, len("DialogueTree::")), self.state.frameIndex())
        if self.type_.startswith("BoidsMovement::BoidsMovement::"):
            operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
            if java_equals("MoveToObject", operation):
                self.collect(self.p(2), self.selection)
                if java_predicate(self.selection, "isEmpty"):
                    return False
                target: GDGameLayer = self.selection.get(0)
                self.collect(self.p(0), self.selection)
                weight: float = self.n(3)
                for bird in self.selection:
                    self.state.flock.seek(bird, target, weight)
            elif java_equals("MoveToPosition", operation):
                x: float = self.n(2)
                y: float = self.n(3)
                weight: float = self.n(4)
                self.collect(self.p(0), self.selection)
                for bird in self.selection:
                    self.state.flock.seek(bird, x, y, weight)
            elif java_equals("AvoidObject", operation):
                radius: float = self.n(3)
                weight: float = self.n(4)
                obstacles: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), obstacles)
                self.collect(self.p(0), self.selection)
                for bird in self.selection:
                    for obstacle in obstacles:
                        if bird is not obstacle:
                            self.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight)
            elif operation.startswith("Set"):
                self.collect(self.p(0), self.selection)
                key: str = java_substring(operation, 3)
                value: float = self.n(2)
                for bird in self.selection:
                    self.state.flock.set(bird, key, value)
            return True
        if java_equals(self.type_, "GameOverDialog::GameOverDialog::SetScore") or java_equals(self.type_, "GameOverDialog::GameOverDialog::IsRetryClicked"):
            self.collect(self.p(0), self.selection)
            accepted: bool = False
            for dialogLayer in self.selection:
                gameOver: GDGameOverDialog = dialogLayer.gameOverDialog
                if gameOver is GDGameOverDialog.EMPTY:
                    continue
                if self.type_.endswith("::SetScore"):
                    gameOver.setScore(java_d2i(self.n(1)))
                    accepted = True
                else:
                    accepted |= gameOver.retryClicked(self.state, dialogLayer)
            return self.inverted != accepted
        if self.state.quests.enabled and (self.type_.startswith("InventoryUI::") or self.type_.startswith("Objectives::") or self.type_.startswith("ObjectiveMarker::") or self.type_.startswith("PauseMenu::PauseDialog::") or java_equals(self.type_, "Inventories::SetItemCount") or java_equals(self.type_, "Inventories::SetIsItemEquipped") or java_equals(self.type_, "Inventories::RemoveItem")):
            return self.inverted != self.state.quests.process(self, self.type_)
        if self.type_.startswith("CharacterSelector::CharacterSelector::"):
            self.collect(self.p(0), self.selection)
            operation: str = java_substring(self.type_, self.type_.rfind("::") + 2)
            matched: bool = False
            for layer in self.selection:
                if layer.characterSelector is not GDCharacterSelector.EMPTY:
                    matched |= layer.characterSelector.process(self, layer, operation)
            return self.inverted != matched
        if self.type_.startswith("WeaponHUD::WeaponHUD::"):
            return self.weaponHud()
        if self.type_.startswith("UpgradePicker::UpgradePicker::"):
            return self.upgradePicker()
        if self.type_.startswith("DialogueBox::DialogueBox::"):
            return self.dialogueBox()
        if java_equals(self.type_, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect"):
            return self.transition(True)
        if java_equals(self.type_, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd"):
            return self.transition(False)
        if self.type_.startswith("Shop::ShopDialog::") or self.type_.startswith("Shop::CurrencyCounter::"):
            return self.inventory()
        if java_equals(self.type_, "FloatingText::FloatingText::SetText"):
            self.collect(self.p(0), self.selection)
            if java_predicate(self.selection, "isEmpty"):
                return False
            label: GDGameLayer = self.selection.get((_jw if (_jw := self.selection.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            label.floatingLabel = self.s(2)
            self.state.tweens.start(label, "Notice", False, label.getYP() - self.noticeDistance, "easeOutQuad", self.state.sceneTime(), java_d2l((1000.0 * self.noticeSeconds)), True)
            return True
        if self.type_.startswith("SettingsDialog::") or self.type_.startswith("PauseMenu::PauseDialog::"):
            return self.dialog()
        if self.type_.startswith("TitleMenu::TitleMenu::"):
            name: str = self.p(0)
            self.collect(name, self.selection)
            check: bool = self.type_.endswith("::WasAnyButtonClicked")
            clicked: bool = False
            for layer in self.selection:
                menu: GDTitleMenu = layer.titleMenu
                if menu is GDTitleMenu.EMPTY:
                    continue
                if check and menu.input(self.state, layer):
                    self.state.titleClicks.put(name, menu.clicked())
                    clicked = True
                elif self.type_.endswith("::SetButtonEnabled"):
                    menu.enable(self.s(1), ("yes".lower() == str(self.p(2)).lower()) or ("true".lower() == str(self.p(2)).lower()))
                elif self.type_.endswith("::ShowMenu") or self.type_.endswith("::HideMenu"):
                    menu.show(layer, self.type_.endswith("::ShowMenu"))
            if check and not (clicked):
                self.state.titleClicks.remove(name)
            return not (check) or self.inverted != clicked
        if len(self.choiceBounds) > 0:
            self.collect(self.choiceName, self.selection)
            for choice in self.selection:
                if self.state.choiceClicked(choice, self.choiceBounds):
                    return not (self.inverted)
            return self.inverted
        if java_equals("RTSUnitSelection::IsSelected", self.type_) or java_equals("RTSUnitSelection::IsPreSelected", self.type_):
            self.collect(self.p(1), self.selection)
            pending: bool = self.type_.endswith("::IsPreSelected")
            for unit in picked:
                if unit is not None and self.selection.contains(unit):
                    return self.inverted != self.state.unitSelection.contains(unit, pending)
            for i in range(0, self.selection.size()):
                candidate: GDGameLayer = self.selection.get(i)
                if index >= 0 and i != index:
                    continue
                if self.inverted != self.state.unitSelection.contains(candidate, pending):
                    return True
            return False
        if java_equals(self.type_, "TileMapTools::TileIdAtObject"):
            return self.gridCell()
        if self.sceneConditionArguments >= 0:
            return self.evaluateSceneCondition(index, picked)
        name: str = self.p(0)
        switch_value = self.type_
        if switch_value in ("ObjectSlicer::SliceObjectIntoPieces",):
                return self.sliceObjects(picked)
        elif switch_value in ("CreateByName",):
                if True:
                    requested: str = self.s(2)
                    if not (self.namedObjects.containsKey(requested)):
                        return False
                    created: GDGameLayer = self.namedObjects.get(requested).create(self.state, java_d2i(self.n(3)), java_d2i(self.n(4)), self.s(5))
                    self.pick(picked, created)
                    return True
        elif switch_value in ("TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject"):
                return self.gridCell()
        elif switch_value in ("RTSUnitSelection::RTSUnitSelection",):
                if True:
                    if len(self.selectionBoxes) == 0:
                        return False
                    boxes: GDExtensionObjectList = self.selectionBoxes[0]
                    if boxes.instances.size() == 0:
                        boxes.create(self.state, 0, 0, self.s(3))
                    painter: GDGameLayer = boxes.instances.get(0)
                    setattr(painter.gdObject, "zOrder", java_d2i(self.n(4)))
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                    self.state.updateDepth(painter)
                    self.collect(self.p(1), self.selection)
                    self.state.unitSelection.update(self.state, self.selection, painter, self.util.MouseX(), self.util.MouseY(), self.p(7), self.p(5), self.p(6), self.boxColor)
                    return True
        elif switch_value in ("RoomBasedCameraMovement::ActiveRoomChanged",):
                return self.inverted != self.state.roomCamera.changed
        elif switch_value in ("RoomBasedCameraMovement::IsCameraMoving",):
                return self.inverted != self.state.roomCamera.moving
        elif switch_value in ("RoomBasedCameraMovement::IsCameraZooming",):
                return self.inverted != self.state.roomCamera.zooming
        elif switch_value in ("RoomBasedCameraMovement::MoveCameraToActiveRoom",):
                if True:
                    self.collect(self.p(1), self.selection)
                    triggers: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), triggers)
                    if java_predicate(triggers, "isEmpty"):
                        return False
                    self.state.roomCamera.follow(self.state, self.selection, triggers.get(0).gdObject, self.s(3), self.n(4), self.n(5), self.n(6), self.n(7), self.util.SceneWindowWidth(), self.util.SceneWindowHeight())
                    return True
        elif switch_value in ("Noise::Create",):
                self.state.noiseFrequencies.putIfAbsent(self.s(1), 1.0)
                return True
        elif switch_value in ("Noise::SetSeed",):
                self.state.noise.setSeed(java_d2i(self.n(1)))
                return True
        elif switch_value in ("Noise::SetFrequency",):
                self.state.noiseFrequencies.put(self.s(2), self.n(1))
                return True
        elif switch_value in ("Noise::SetOctaves",):
                self.state.noiseOctaves.put(self.s(2), max(1, java_d2i(self.n(1))))
                return True
        elif switch_value in ("Noise::SetPersistence",):
                self.state.noisePersistence.put(self.s(2), self.n(1))
                return True
        elif switch_value in ("Noise::SetLacunarity",):
                self.state.noiseLacunarity.put(self.s(2), self.n(1))
                return True
        elif switch_value in ("Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint"):
                if True:
                    self.collect(self.p(1), self.selection)
                    save: bool = self.type_.endswith("::SaveCheckpoint")
                    exists: bool = self.type_.endswith("::CheckpointExist")
                    if java_predicate(self.selection, "isEmpty"):
                        return exists and self.inverted
                    key: str = self.s((4 if save else (2 if exists else 3)))
                    horizontal: str = "__Checkpoints.Position.X" + (key if key is not None else "null")
                    vertical: str = "__Checkpoints.Position.Y" + (key if key is not None else "null")
                    if save:
                        x: float = self.n(2)
                        y: float = self.n(3)
                        selectedOwner: bool = False
                        for candidate in self.context:
                            if self.selection.contains(candidate):
                                selectedOwner = True
                                break
                        for owner in self.selection:
                            if selectedOwner and owner is not self.sourceLayer(self.selection):
                                continue
                            self.variables.set(owner.gdObject, horizontal, x)
                            self.variables.set(owner.gdObject, vertical, y)
                        return True
                    owner: GDObject = self.sourceLayer(self.selection).gdObject
                    present: bool = self.variables.has(owner, horizontal) and self.variables.has(owner, vertical)
                    if exists:
                        return self.inverted != present
                    if not (present) and (("yes".lower() == str(self.p(4)).lower()) or ("true".lower() == str(self.p(4)).lower())):
                        return True
                    x: int = (int(self.numericVariable(owner, horizontal)) if present else 0)
                    y: int = (int(self.numericVariable(owner, vertical)) if present else 0)
                    targets: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), targets)
                    for target in targets:
                        target.setPosition(x, y, target.getZP())
                        target.updateGDObject(0)
                    return True
        elif switch_value in ("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject",):
                if True:
                    copies: GDExtensionObjectList = self.namedObjects.get(self.p(1))
                    if copies is None:
                        return False
                    copies.createGrid(self.state, java_d2i(self.n(2)), java_d2i(self.n(3)), self.n(4), self.n(5), self.n(6), self.n(7), self.s(8), self.s(9), java_d2i(self.n(10)))
                    return True
        elif switch_value in ("RectangularFloodFill::RectangularFloodFill",):
                if True:
                    if len(self.floodTiles) == 0:
                        return False
                    self.collect(self.p(1), self.selection)
                    for rectangle in self.selection:
                        self.floodTiles[0].fill(self.state, rectangle.gdObject, self.n(3), self.n(4), self.s(5), java_d2i(self.n(6)))
                    return True
        elif switch_value in ("ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"):
                self.collect(name, self.selection)
                if java_predicate(self.selection, "isEmpty") or self.bubble is GDChatBubble.NONE:
                    return False
                self.bubble.update(java_d2i(self.n(2)), java_d2i(self.n(3)), self.bubbleString(0), self.bubbleString(1))
                return True
        elif switch_value in ("SpriteMasking::Mask",):
                masks: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), masks)
                if java_predicate(masks, "isEmpty"):
                    return False
                self.collect(self.p(1), self.selection)
                for masked in self.selection:
                    masked.clipToSprite(masks.get(0), self.maskAnchorX, self.maskAnchorY)
                return not (java_predicate(self.selection, "isEmpty"))
        elif switch_value in ("SpriteMasking::MaskWithShapePainter",):
                painters: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), painters)
                if java_predicate(painters, "isEmpty"):
                    return False
                self.collect(self.p(1), self.selection)
                for masked in self.selection:
                    masked.fieldMask = painters.get(0).field
                return not (java_predicate(self.selection, "isEmpty"))
        elif switch_value in ("CurvedMovement::CreatePathFromSvg",):
                self.state.curves.create(self.s(1), self.s(2))
                return True
        elif switch_value in ("CurvedMovement::ScalePath",):
                self.state.curves.scale(self.s(1), self.n(2), self.n(3))
                return True
        elif switch_value in ("SetSceneVariableAsBoolean",):
                sceneFlag: bool = (str(self.p(1)).lower() == "true")
                if self.variables.has(self.scene, name) and isinstance(self.variables.get(self.scene, name), Number):
                    self.variables.set(self.scene, name, (1 if sceneFlag else 0))
                else:
                    self.variables.set(self.scene, name, sceneFlag)
                return True
        elif switch_value in ("SceneVariableAsBoolean",):
                flagValue: object = self.variables.get(self.scene, name)
                actualFlag: bool = (float((flagValue)) != 0.0 if isinstance(flagValue, Number) else java_equals(True, flagValue))
                return self.inverted != (actualFlag == (str(self.p(1)).lower() == "true"))
        elif switch_value in ("ToggleSceneVariableAsBoolean",):
                self.toggle(self.scene, name)
                return True
        elif switch_value in ("ToggleGlobalVariableAsBoolean",):
                self.toggle(self.game, name)
                return True
        elif switch_value in ("PushNumber", "SceneVariablePushNumber"):
                self.variables.resize((self.owner(name) if java_equals(self.type_, "PushNumber") else self.scene), name, 0, self.n(1), True)
                return True
        elif switch_value in ("GlobalVariablePushString", "PushString"):
                self.variables.pushString((self.game if java_equals(self.type_, "GlobalVariablePushString") else self.owner(name)), name, self.s(1))
                return True
        elif switch_value in ("ArrayTools::AppendAll",):
                self.variables.appendAll(self.scene, self.p(1), self.p(2))
                return True
        elif switch_value in ("ArrayTools::ObjectShuffle",):
                self.collect(self.p(1), self.selection)
                for targetLayer in self.selection:
                    self.variables.reorder(targetLayer.gdObject, self.p(2), True)
                return True
        elif switch_value in ("ArrayTools::Shuffle", "ArrayTools::Sort"):
                self.variables.reorder(self.scene, self.p(1), java_equals(self.type_, "ArrayTools::Shuffle"))
                return True
        elif switch_value in ("VariableClearChildren", "ClearVariableChildren"):
                owner: object = self.owner(name)
                children: object = self.variables.get(owner, name)
                if (type(children) is list):
                    self.variables.set(owner, name, [[None] * (0) for _ in range(0)])
                elif children is not None and java_predicate(type(children), "isArray"):
                    self.variables.set(owner, name, Array.newInstance(type(children).getComponentType(), 0))
                elif isinstance(children, HashMap):
                    (children).clear()
                return True
        elif switch_value in ("SceneVariableRemoveAt", "GlobalVariableRemoveAt"):
                self.variables.removeAt((self.game if java_equals(self.type_, "GlobalVariableRemoveAt") else self.scene), name, java_d2i(self.n(1)))
                return True
        elif switch_value in ("SceneVariableChildCount",):
                return self.inverted != self.matches(self.variables.count(self.scene, name), 1)
        elif switch_value in ("RemoveVariableAt",):
                self.variables.resize(self.owner(name), name, java_d2i(self.n(1)), 0, False)
                return True
        elif switch_value in ("VariableRemoveChild",):
                self.variables.removeChild(self.owner(name), name, self.s(1))
                return True
        elif switch_value in ("VariableChildExists2",):
                return self.inverted != self.variables.has(self.owner(name), (name if name is not None else "null") + "." + (_js if (_js := self.s(1)) is not None else "null"))
        elif switch_value in ("VariableChildCount",):
                return self.inverted != self.matches(self.variables.count(self.owner(name), name), 1)
        elif switch_value in ("CompareArgumentAsNumber",):
                return self.inverted != self.matches(self.number(GDInstructionOperands.unquote(name)), 1)
        elif switch_value in ("CopyVariableToArgument", "CopyVariableToArgument2"):
                return self.copyToArgument(name, self.structurePath(self.p(1)))
        elif switch_value in ("CopyArgumentToVariable2",):
                key: str = GDInstructionOperands.unquote(name)
                if not (self.arguments.containsKey(key)):
                    return False
                destination: str = self.structurePath(self.p(1))
                self.variables.set(self.owner(destination), destination, GDInstruction.copyValue(self.arguments.get(key)))
                return True
        elif switch_value in ("SendAsyncRequest",):
                self.state.request(self.s(0), self.s(1), self.s(2), self.s(3), self.p(4), self.p(5), [None] * (0))
                return True
        elif switch_value in ("UnloadFile",):
                self.state.unloadStorage(self.s(0))
                return True
        elif switch_value in ("SpatialSound::SetSoundPosition",):
                self.game.positionSound(java_d2i(self.n(1)), self.n(2), self.n(3), self.n(4))
                return True
        elif switch_value in ("SpatialSound::SetListenerPosition",):
                self.game.moveListener(self.n(0), self.n(1), self.n(2))
                return True
        elif switch_value in ("GlobalVariableAsBoolean",):
                globalFlag: object = self.variables.get(self.game, name)
                activeFlag: bool = (float((globalFlag)) != 0.0 if isinstance(globalFlag, Number) else java_equals(True, globalFlag))
                return self.inverted != (activeFlag == (str(self.p(1)).lower() == "true"))
        elif switch_value in ("SetGlobalVariableAsBoolean",):
                self.variables.set(self.game, name, (str(self.p(1)).lower() == "true"))
                return True
        elif switch_value in ("GlobalVolume",):
                return self.inverted != self.matches(self.game.masterVolume(), 1)
        elif switch_value in ("Toolbar::SelectedTool",):
                return self.inverted != GDInstructionOperands.compare(java_compare_to(self.state.selectedTool, self.s(2)), self.p(1), 0.0)
        elif switch_value in ("Toolbar::SetTool",):
                setattr(self.state, "selectedTool", self.s(2))
                self.collect(self.p(1), self.selection)
                for button in self.selection:
                    self.state.setSwitch(button, java_equals(self.state.selectedTool, self.variables.get(button.gdObject, "BuildingName")))
                return True
        elif switch_value in ("Toolbar::UpdateToolSelection",):
                self.collect(self.p(1), self.selection)
                for button in self.selection:
                    if self.state.justSwitched(button, True):
                        for otherButton in self.selection:
                            if otherButton is not button:
                                self.state.setSwitch(otherButton, False)
                        break
                self.state.selectedTool = "None"
                for button in self.selection:
                    if self.state.checked(button):
                        setattr(self.state, "selectedTool", java_str(self.variables.get(button.gdObject, "BuildingName")))
                        break
                return True
        elif switch_value in ("SetGlobalVolume", "ModGlobalVolume"):
                self.game.setMasterVolume(self.adjusted(self.game.masterVolume(), 1))
                return True
        elif switch_value in ("SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel"):
                return self.adjustAudioChannel()
        elif switch_value in ("SoundChannelPlayingOffset", "MusicChannelPlayingOffset"):
                playback: Channel = ((self.game.soundChannels if java_equals("SoundChannelPlayingOffset", self.type_) else self.game.musicChannels)).get(java_d2i(self.n(1)))
                return self.inverted != self.matches((0 if playback is None else java_fdiv(playback.player.getMediaTime(), 1000000.0)), 2)
        elif switch_value in ("SoundChannelPitch",):
                return self.inverted != self.matches(GDGlobals.pitch(self.game.soundChannels.get(java_d2i(self.n(1)))), 2)
        elif switch_value in ("StopSoundChannel",):
                self.game.stopSoundChannel(java_d2i(self.n(1)))
                return True
        elif switch_value in ("StopMusicChannel",):
                self.game.stopMusicChannel(java_d2i(self.n(1)))
                return True
        elif switch_value in ("UnloadAllAudio",):
                self.game.unloadAllAudio(self.channels)
                return True
        elif switch_value in ("MusicPlaying",):
                return self.inverted != self.game.musicPlaying(java_d2i(self.n(1)))
        elif switch_value in ("MusicPaused",):
                return self.inverted != self.game.musicPaused(java_d2i(self.n(1)))
        elif switch_value in ("SoundChannelVolume",):
                if True:
                    channel: Channel = self.game.soundChannels.get(java_d2i(self.n(1)))
                    return self.inverted != self.matches((0 if channel is None else channel.volume + channel.volumeFraction), 2)
        elif switch_value in ("MusicChannelVolume", "MusicCanalVolume"):
                music: Channel = self.game.musicChannels.get(java_d2i(self.n(1)))
                return self.inverted != self.matches((0 if music is None else music.volume + music.volumeFraction), 2)
        elif switch_value in ("FileSystem::MakeDirectory", "FileSystem.MakeDirectory"):
                if True:
                    created: bool = GDDirectories.getInstance().makeDirectory(self.s(0))
                    if not (java_predicate(self.p(1), "isEmpty")):
                        self.variables.set(self.scene, self.p(1), (GDDirectories.OK if created else GDDirectories.ERROR))
                    return created
        elif switch_value in ("Screenshot::TakeScreenshot",):
                GDScreenshot.getInstance().save(self.s(1))
                return True
        elif switch_value in ("ShowLayer", "HideLayer"):
                self.state.setLayerVisible(self.s(1), java_equals(self.type_, "ShowLayer"))
                return True
        elif switch_value in ("LayerVisible",):
                return self.inverted != self.state.layerVisible(self.s(1))
        elif switch_value in ("SetWindowTitle",):
                ABToGBUtil.getInstance().abCanvas.setTitle(self.s(1))
                return True
        elif switch_value in ("SetAdaptGameResolutionAtRuntime",):
                self.util.setAdaptResolution(java_equals("yes", self.p(1)) or java_equals("oui", self.p(1)) or (str(self.p(1)).lower() == "true"), (java_d2i(self.n(2)) if len(self.parameters) >= 4 else 0), (java_d2i(self.n(3)) if len(self.parameters) >= 4 else 0))
                return True
        elif switch_value in ("SetGameResolutionResizeMode",):
                self.util.setResizeMode(self.s(1))
                return True
        elif switch_value in ("HideCursor", "CacheSouris"):
                GDPointer.getInstance().setVisible(False)
                return True
        elif switch_value in ("ShowCursor", "MontreSouris"):
                GDPointer.getInstance().setVisible(True)
                return True
        elif switch_value in ("IsMouseInsideCanvas",):
                return self.inverted != self.util.mouseInsideCanvas()
        elif switch_value in ("CameraBorderLeft",):
                return self.inverted != self.matches(self.state.cameraLeft(self.s(1)), 3)
        elif switch_value in ("CameraBorderTop",):
                return self.inverted != self.matches(self.state.cameraTop(self.s(1)), 3)
        elif switch_value in ("CameraBorderRight",):
                return self.inverted != self.matches(self.state.cameraLeft(self.s(1)) + self.util.SceneWindowWidth(), 3)
        elif switch_value in ("CameraBorderBottom",):
                return self.inverted != self.matches(self.state.cameraTop(self.s(1)) + self.util.SceneWindowHeight(), 3)
        elif switch_value in ("CameraAngle",):
                return self.inverted != self.matches(self.state.cameraAngles.getOrDefault(self.s(3), 0.0), 1)
        elif switch_value in ("SetCameraAngle", "RotateCamera"):
                angleLayer: str = self.s(3)
                previousAngle: float = self.state.cameraAngles.getOrDefault(angleLayer, 0.0)
                angleValue: float = self.n(2)
                switch_value = self.p(1)
                try:
                    if switch_value in ("+",):
                            angleValue = previousAngle + angleValue
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("-",):
                            angleValue = previousAngle - angleValue
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("*",):
                            angleValue = previousAngle * angleValue
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("/",):
                            if angleValue == 0.0:
                                return False
                            angleValue = (previousAngle / angleValue if angleValue else java_fdiv(previousAngle, angleValue))
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("=", ""):
                        pass
                    else:
                            raise ValueError("Camera rotation operator " + (_js if (_js := self.p(1)) is not None else "null"))
                except JavaSwitchBreak:
                    pass
                self.state.cameraAngles.put(angleLayer, angleValue)
                return True
        elif switch_value in ("SetGameResolutionSize",):
                self.util.setResolution(java_d2i(self.n(1)), java_d2i(self.n(2)))
                return True
        elif switch_value in ("FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"):
                return self.followGroup()
        elif switch_value in ("CopyCameraSettings::CopyCameraSettings",):
                return self.copyView()
        elif switch_value in ("TravelToRandomPositions::TravelToRandomPositions",):
                return self.travel(index, picked)
        elif switch_value in ("Tween::TweenSceneVariableNumber3",):
                self.state.tweens.startSceneVariable(self.scene, self.variables, self.s(1), self.structurePath(self.p(2)), self.n(3), self.s(4), self.state.sceneTime(), java_round(1000.0 * self.n(5)))
                return True
        elif switch_value in ("Tween::TweenCameraPosition",):
                self.state.tweens.startCamera(self.state, self.s(1), self.s(4), self.n(2) - java_fdiv(self.util.SceneWindowWidth(), 2.0), self.n(3) - java_fdiv(self.util.SceneWindowHeight(), 2.0), self.s(6), java_round(self.n(5)))
                return True
        elif switch_value in ("ZoomCamera",):
                self.state.setCameraZoom(self.s(2), self.n(1))
                return True
        elif switch_value in ("SetCameraCenterX",):
                return self.moveCamera(True)
        elif switch_value in ("SetCameraCenterY",):
                return self.moveCamera(False)
        elif switch_value in ("ClampCamera",):
                self.clampCamera()
                return True
        elif switch_value in ("DragCameraWithPointer::DragCameraWithPointer",):
                self.dragCamera()
                return True
        elif switch_value in ("PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume"):
                channel: int = java_d2i(self.n(1))
                if channel >= 0:
                    self.state.channel(self.game, channel, self.type_, java_d2i(self.n(2)), self.n(3))
                return True
        elif switch_value in ("MouseX", "CursorX"):
                return self.inverted != self.matches(self.util.MouseX() + self.state.cameraX.getOrDefault(self.s(3), 0), 1)
        elif switch_value in ("MouseY", "SourisY"):
                return self.inverted != self.matches(self.util.MouseY() + self.state.cameraY.getOrDefault(self.s(3), 0), 1)
        elif switch_value in ("SoundPaused",):
                return self.inverted != self.game.soundPaused(java_d2i(self.n(1)))
        elif switch_value in ("SoundStopped",):
                return self.inverted != self.game.soundStopped(java_d2i(self.n(1)))
        elif switch_value in ("SoundPlaying",):
                soundIndex: int = java_d2i(self.n(1))
                return self.inverted != (not (self.game.soundPaused(soundIndex)) and not (self.game.soundStopped(soundIndex)))
        elif switch_value in ("VarScene",):
                if ("[" in name):
                    reference: str = self.structurePath(name)
                    left: float = (float((self.variables.get(self.scene, reference))) if self.variables.has(self.scene, reference) else 0)
                    return self.inverted != self.matches(left, 1)
                return self.inverted != self.matches(self.number(name), 1)
        elif switch_value in ("NumberVariable",):
                return self.inverted != self.matches(self.number(name), 1)
        elif switch_value in ("StringVariable",):
                stringField: str = (self.structurePath(name) if ("]." in name) else name)
                stringOwner: object = self.owner(stringField)
                currentText: str = (str(self.variables.get(stringOwner, stringField)) if self.variables.has(stringOwner, stringField) else "")
                return self.inverted != GDInstructionOperands.compare(java_compare_to(currentText, self.s(2)), self.p(1), 0.0)
        elif switch_value in ("SetStringVariable",):
                self.variables.set(self.owner(name), (self.structurePath(name) if ("]." in name) else name), self.s(2))
                return True
        elif switch_value in ("JSONToVariableStructure2", "JSONToGlobalVariableStructure"):
                serialized: str = self.s(0)
                if java_predicate(serialized, "isEmpty"):
                    return False
                parsed: JSONObject = JSONObject(serialized)
                destinationPath: str = self.p(1)
                destinationOwner: object = (self.scene if java_equals(self.type_, "JSONToVariableStructure2") else self.game)
                if self.variables.has(destinationOwner, destinationPath):
                    self.readStructure(self.variables.get(destinationOwner, destinationPath), parsed)
                else:
                    self.variables.set(destinationOwner, destinationPath, self.jsonValue(parsed))
                return True
        elif switch_value in ("ModVarGlobalTxt",):
                globalTextPath: str = self.structurePath(name)
                fieldDot: int = globalTextPath.find('.')
                rootField: str = (java_substring(globalTextPath, 0, fieldDot) if fieldDot > 0 else globalTextPath)
                if self.game.implicitStructureStrings.containsKey(globalTextPath) or not (self.variables.has(self.game, rootField)):
                    self.game.implicitStructureStrings.put(globalTextPath, self.s(2))
                    return True
                self.variables.set(self.game, globalTextPath, self.s(2))
                return True
        elif switch_value in ("ModVarGlobal",):
                self.variables.set(self.game, name, self.adjusted(self.numericVariable(self.game, name), 1))
                return True
        elif switch_value in ("ModVarSceneTxt",):
                textPath: str = self.structurePath(name)
                textPrefix: str = (java_str(self.variables.get(self.scene, textPath)) if java_equals("+", self.p(1)) and self.variables.has(self.scene, textPath) else "")
                self.variables.set(self.scene, textPath, (textPrefix if textPrefix is not None else "null") + (_js if (_js := self.s(2)) is not None else "null"))
                return True
        elif switch_value in ("ModVarScene",):
                numericPath: str = self.structurePath(name)
                next: float = self.n(2)
                accumulate: bool = ("TimeDelta(" in self.p(2)) and (java_equals("+", self.p(1)) or java_equals("-", self.p(1)))
                stored: float = (0 if java_equals("=", self.p(1)) or not (self.variables.has(self.scene, numericPath)) else float((self.variables.get(self.scene, numericPath))))
                prior: float = (stored + self.state.sceneFractions.getOrDefault(numericPath, 0.0) if accumulate else stored)
                result: float = 0.0
                switch_value = self.p(1)
                try:
                    if switch_value in ("+",):
                            result = prior + next
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("-",):
                            result = prior - next
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("*",):
                            result = prior * next
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("/",):
                            result = (prior / next if next else java_fdiv(prior, next))
                            raise JAVA_SWITCH_BREAK
                    else:
                            result = next
                except JavaSwitchBreak:
                    pass
                self.variables.set(self.scene, numericPath, result)
                if (".DraggableSliderControl::" in self.p(2)) or (java_equals("=", self.p(1)) and (("/" in self.p(2)) or ("ExtendedMath::" in self.p(2))) and result != math.rint(result)):
                    self.state.sliderNumbers.put(numericPath, result)
                else:
                    self.state.sliderNumbers.remove(numericPath)
                if accumulate:
                    written: float = float((self.variables.get(self.scene, numericPath)))
                    self.state.sceneFractions.put(numericPath, result - written)
                else:
                    self.state.sceneFractions.remove(numericPath)
                return True
        elif switch_value in ("SetNumberVariable",):
                if ("]." in name) and name.find('[') > 0:
                    field: str = self.structurePath(name)
                    root: object = self.owner(field)
                    priorChildValue: float = (0 if java_equals("=", self.p(1)) else self.numericVariable(root, field))
                    self.variables.set(root, field, self.adjusted(priorChildValue, 1))
                    return True
                if (("." in name) and not (name.startswith("this.")) and self.variables.has(self.owner(name), java_substring(name, 0, name.find('.')))) or (name.find('[') > 0 and name.endswith("]") and self.variables.has(self.owner(name), java_substring(name, 0, name.find('[')))):
                    path: str = self.structurePath(name)
                    variableOwner: object = self.owner(path)
                    oldValue: float = (0 if java_equals("=", self.p(1)) else self.numericVariable(variableOwner, path))
                    self.variables.set(variableOwner, path, self.adjusted(oldValue, 1))
                    return True
                if java_equals("=", self.p(1)) and self.variables.has(self.owner(name), name):
                    self.variables.set(self.owner(name), name, self.n(2))
                    return True
                previous: float = self.state.eventNumbers.getOrDefault(name, 0.0)
                operand: float = self.n(2)
                switch_value = self.p(1)
                try:
                    if switch_value in ("+",):
                            self.state.eventNumbers.put(name, previous + operand)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("-",):
                            self.state.eventNumbers.put(name, previous - operand)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("*",):
                            self.state.eventNumbers.put(name, previous * operand)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("/",):
                            self.state.eventNumbers.put(name, (previous / operand if operand else java_fdiv(previous, operand)))
                            raise JAVA_SWITCH_BREAK
                    else:
                            self.state.eventNumbers.put(name, operand)
                except JavaSwitchBreak:
                    pass
                return True
        elif switch_value in ("PinchGesture::IsPinching",):
                return self.inverted != self.state.pinching()
        elif switch_value in ("TouchX", "TouchY"):
                horizontal: bool = java_equals(self.type_, "TouchX")
                return self.inverted != self.matches(self.state.touchCoordinate(java_d2i(self.n(1)), horizontal) + ((self.state.cameraLeft(self.s(4)) if horizontal else self.state.cameraTop(self.s(4)))), 2)
        elif switch_value in ("HasTouchEnded",):
                return self.inverted != self.state.ended(java_d2i(self.n(1)))
        elif switch_value in ("SystemInfo::HasTouchScreen",):
                touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
                return self.inverted != (java_predicate(touchScreenFactory, "isTouch") and (not (java_predicate(GDConfig.getInstance(), "isFingerControls")) or touchScreenFactory.getTouchScreenType() is not TouchScreenTypesFactory.getInstance().NOTOUCH))
        elif switch_value in ("SystemInfo::IsPreview",):
                return self.inverted
        elif switch_value in ("AnyKeyReleased",):
                return self.inverted != self.state.anyKeyReleased()
        elif switch_value in ("VoiceRecognition::StartListening",):
                self.state.voiceRecognition.listen(self.s(1))
                return True
        elif switch_value in ("VoiceRecognition::OnSuccess",):
                return self.inverted != self.state.voiceRecognition.success()
        elif switch_value in ("VoiceRecognition::OnError",):
                return self.inverted != self.state.voiceRecognition.failed()
        elif switch_value in ("Gamepads::C_Any_Button_pressed",):
                return self.inverted != self.state.buttonHeld(java_d2i(self.n(1)), "")
        elif switch_value in ("Gamepads::C_Button_released",):
                return self.inverted != self.state.buttonReleased(java_d2i(self.n(1)), self.s(2))
        elif switch_value in ("SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle"):
                return self.inverted != GDInstructionOperands.compare(self.state.touchStick(java_d2i(self.n(3)), self.s(4), self.type_.endswith("StickAngle")), self.p(1), self.n(2))
        elif switch_value in ("Gamepads::StickForce",):
                return self.inverted != GDInstructionOperands.compare(self.state.stick(java_d2i(self.n(3)), self.s(4), False), self.p(1), self.n(2))
        elif switch_value in ("Gamepads::IsButtonJustPressed",):
                return self.inverted != self.state.gamepadJustPressed(java_d2i(self.n(1)), self.s(2))
        elif switch_value in ("Gamepads::C_any_button_released",):
                return self.inverted != self.state.anyGamepadButtonReleased(java_d2i(self.n(1)))
        elif switch_value in ("SpriteMultitouchJoystick::HasTouchStartedOnScreenSide",):
                return self.inverted != self.state.touchBeganOnSide(("Left".lower() == str(self.s(2)).lower()), self.util.SceneWindowWidth())
        elif switch_value in ("Player::IsSteppingOnFloor",):
                if True:
                    end: int = (_jw if (_jw := len(self.parameters) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    animationIndex: int = java_parse_int(self.p(end), 10)
                    self.collect(self.p(1), self.selection)
                    for player in self.selection:
                        if not (self.state.platforms.grounded(player)) or not (java_equals(self.p(animationIndex), player.gdObject.getAnimationFromIndex(player.gdObject.animation))):
                            continue
                        frame: int = player.getIndexedAnimationInterface().getFrame()
                        for i in range((_jw if (_jw := animationIndex + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end):
                            if frame == java_parse_int(self.p(i), 10):
                                return not (self.inverted)
                    return self.inverted
        elif switch_value in ("MousePointerLock::RequestPointerLock",):
                self.state.relativePointer.request(self.util.MouseX(), self.util.MouseY())
                return True
        elif switch_value in ("MousePointerLock::ExitPointerLock",):
                self.state.relativePointer.exit()
                return True
        elif switch_value in ("MousePointerLock::isPointerActuallyLocked",):
                return self.inverted
        elif switch_value in ("MousePointerLock::isPointerLockUnavailable",):
                return not (self.inverted)
        elif switch_value in ("MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock"):
                return self.inverted != self.state.relativePointer.active()
        elif switch_value in ("MousePointerLock::IsMoving",):
                self.state.relativePointer.hover(self.util.MouseX(), self.util.MouseY())
                return self.inverted != (self.state.relativePointer.dx != 0.0 or self.state.relativePointer.dy != 0.0)
        elif switch_value in ("MousePointerLock::MovementX", "MousePointerLock::MovementY"):
                self.state.relativePointer.hover(self.util.MouseX(), self.util.MouseY())
                return self.inverted != self.matches((self.state.relativePointer.dx if self.type_.endswith("MovementX") else self.state.relativePointer.dy), 1)
        elif switch_value in ("MousePointerLock::TouchSpeedFactor",):
                return self.inverted != self.matches(self.state.relativePointer.touchSpeed, 1)
        elif switch_value in ("MousePointerLock::SetMovementX",):
                setattr(self.state.relativePointer, "dx", self.adjusted(self.state.relativePointer.dx, 1))
                return True
        elif switch_value in ("MousePointerLock::SetMovementY",):
                setattr(self.state.relativePointer, "dy", self.adjusted(self.state.relativePointer.dy, 1))
                return True
        elif switch_value in ("MousePointerLock::SetTouchSpeedFactor",):
                setattr(self.state.relativePointer, "touchSpeed", self.adjusted(self.state.relativePointer.touchSpeed, 1))
                return True
        elif switch_value in ("CursorMovement::CursorIsMoving",):
                return self.inverted != self.state.cursorMoving(self.util.MouseX(), self.util.MouseY())
        elif switch_value in ("CursorMovement::CursorStayStill",):
                return self.inverted != self.state.cursorStill(self.util.MouseX(), self.util.MouseY(), self.n(1))
        elif switch_value in ("Gamepads::C_Controller_X_is_connected",):
                return self.inverted != not (java_predicate(self.state.gamepadType(java_d2i(self.n(1))), "isEmpty"))
        elif switch_value in ("Gamepads::C_Controller_type",):
                if True:
                    controllerPlayer: float = self.n(1)
                    controllerType: str = self.s(2)
                    if controllerPlayer < 1.0 or controllerPlayer > 5.0 or controllerPlayer != float(java_d2i(controllerPlayer)) or java_predicate(controllerType, "isEmpty"):
                        return self.inverted
                    controllerName: str = self.state.gamepadType(java_d2i(controllerPlayer))
                    length: int = len(controllerType)
                    for offset in range(0, (_jw if (_jw := len(controllerName) - length) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1):
                        if controllerName.regionMatches(True, offset, controllerType, 0, length):
                            return not (self.inverted)
                    return self.inverted
        elif switch_value in ("Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way"):
                return self.inverted != self.state.held(self.s(3))
        elif switch_value in ("Gamepads::C_Button_pressed",):
                if self.state.gamepadCount() > 0:
                    return self.inverted != self.state.buttonHeld(java_d2i(self.n(1)), self.s(2))
                return self.inverted != self.state.held(self.s(2))
        elif switch_value in ("SpriteMultitouchJoystick::IsButtonPressed",):
                return self.inverted != self.state.held(self.s(2))
        elif switch_value in ("BackButton::onBackButtonPressed",):
                return self.inverted != self.state.justPressed("Escape")
        elif switch_value in ("KeyFromTextPressed", "KeyPressed"):
                return self.inverted != self.state.held(self.s(1))
        elif switch_value in ("DeviceVibration::StartVibration",):
                self.state.vibration.start(java_d2i(self.n(0)))
                return True
        elif switch_value in ("DeviceVibration::StartVibrationPattern",):
                self.state.vibration.startPattern(self.s(0))
                return True
        elif switch_value in ("SaveState::SetVariableSaveConfiguration",):
                self.state.saves.configure(self.p(1), ("yes".lower() == str(self.p(2)).lower()) or (str(self.p(2)).lower() == "true"), self.s(3))
                return True
        elif switch_value in ("SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed"):
                return self.inverted != self.state.saves.completed(self.type_.startswith("SaveState::Save"), self.type_.endswith("Succeeded"), self.state.frameIndex())
        elif switch_value in ("SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad"):
                return self.inverted != self.matches(self.state.saves.elapsed(self.type_.endswith("Save"), self.state.sceneTime()), 1)
        elif switch_value in ("DeviceSensors::ActivateOrientationListener",):
                self.state.listenForOrientation(True)
                return True
        elif switch_value in ("DeviceSensors::DeactivateOrientationListener",):
                self.state.listenForOrientation(False)
                return True
        elif switch_value in ("DeviceSensors::OrientationSensorActive",):
                return self.inverted != self.state.orientationActive()
        elif switch_value in ("DeviceVibration::StopVibration",):
                self.state.vibration.stop()
                return True
        elif switch_value in ("ResetTimer",):
                self.state.resetTimer(self.s(1))
                return True
        elif switch_value in ("NoCollisionPoint", "AnyCollisionPoint"):
                if True:
                    requireHit: bool = java_equals(self.type_, "AnyCollisionPoint")
                    pointX: float = self.n(1)
                    pointY: float = self.n(2)
                    self.collect(name, self.selection)
                    for candidate in self.selection:
                        if not (java_predicate(candidate, "isDestroyed")) and self.state.platforms.contains(candidate, (_jw if (_jw := java_round(pointX + self.originX * abs(candidate.gdObject.scaleX))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(pointY + self.originY * abs(candidate.gdObject.scaleY))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                            return self.inverted != requireHit
                    return self.inverted == requireHit
        elif switch_value in ("NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny"):
                matchRequired: bool = java_equals(self.type_, "CursorOnAny")
                visibleOnly: bool = java_equals(self.type_, "NoCursorOnVisibleObject")
                self.collect(name, self.selection)
                for candidate in self.selection:
                    if visibleOnly and not (java_predicate(candidate, "isVisible")):
                        continue
                    if not (java_predicate(candidate, "isDestroyed")) and self.state.overPointer(candidate, self.util.MouseX(), self.util.MouseY()):
                        return self.inverted != matchRequired
                return self.inverted == matchRequired
        elif switch_value in ("NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"):
                self.collect(name, self.selection)
                joystickPressed: bool = False
                for joystick in self.selection:
                    if self.state.pressing(joystick):
                        joystickPressed = True
                        break
                return self.inverted != ((not (joystickPressed) if java_equals("NoJoystickPressed", self.type_) else joystickPressed))
        elif switch_value in ("MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed"):
                return self.inverted != self.state.pointerDown(self.s(1))
        elif switch_value in ("SwipeGesture::EnableSwipeDetection",):
                setattr(self.state.swipe, "enabled", (str(self.p(1)).lower() == "true"))
                if not (self.state.swipe.enabled):
                    self.state.swipe.active = False
                return True
        elif switch_value in ("SwipeGesture::SetLayer",):
                setattr(self.state.swipe, "layer", self.s(2))
                return True
        elif switch_value in ("SwipeGesture::DrawSwipe",):
                self.collect(self.p(1), self.selection)
                if self.state.swipe.active:
                    for painter in self.selection:
                        if isinstance(painter.primitiveDrawing, GDPrimitiveDrawing):
                            swipe: Swipe = self.state.swipe
                            (painter.primitiveDrawing).draw(False, swipe.x - painter.getXP(), swipe.y - painter.getYP(), swipe.lastX - painter.getXP(), swipe.lastY - painter.getYP(), java_d2i(self.n(2)))
                return True
        elif switch_value in ("SwipeGesture::IsSwipeInProgress",):
                return self.inverted != self.state.swipe.active
        elif switch_value in ("SwipeGesture::HasSwipeJustEnded",):
                return self.inverted != (self.state.frameIndex() == self.state.swipe.endFrame)
        elif switch_value in ("SwipeGesture::SwipeDirection_4way",):
                return self.inverted != self.state.swipe.direction(self.s(1))
        elif switch_value in ("SwipeGesture::Distance", "SwipeGesture::Duration"):
                return self.inverted != self.matches(self.state.swipe.value(self.type_, self.state.sceneTime()), 1)
        elif switch_value in ("AnyKeyPressed",):
                return self.inverted != self.state.anyKeyPressed()
        elif switch_value in ("NbObjet",):
                return self.inverted != self.matches(self.countInstances(name, len(self.instanceFilters) > 0), 1)
        elif switch_value in ("KeyReleased",):
                return self.inverted != self.state.justReleased(self.s(1))
        elif switch_value in ("MouseButtonReleased",):
                return self.inverted != self.state.pointerReleased(self.s(1))
        elif switch_value in ("Physics2::GravityY",):
                self.state.physics().changeGravityY(self)
                return True
        elif switch_value in ("Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled"):
                return self.inverted != (self.state.physics().jointValue(java_substring(self.type_, len("Physics2::")), java_d2i(self.n(2))) != 0)
        elif switch_value in ("Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed"):
                self.state.physics().adjustJoint(self.type_, self)
                return True
        elif switch_value in ("Physics2::Gravity",):
                self.state.physics().gravity(self.n(2), self.n(3))
                return True
        elif switch_value in ("Physics2::TimeScale",):
                self.state.physics().timeScale(self.n(2))
                return True
        elif switch_value in ("Physics2::JointReactionForce",):
                return self.inverted != self.matches(self.state.physics().reactionForce(java_d2i(self.n(2))), 3)
        elif switch_value in ("Physics2::MouseJointTarget",):
                self.state.physics().target(java_d2i(self.n(2)), self.n(3), self.n(4))
                return True
        elif switch_value in ("Physics2::Remove joint",):
                self.state.physics().remove(java_d2i(self.n(2)))
                return True
        elif switch_value in ("HasAnyTouchOrMouseStarted", "HasAnyTouchStarted"):
                return self.inverted != self.state.touchStarted
        elif switch_value in ("KeyFromTextJustPressed",):
                return self.inverted != self.state.justPressed(self.s(1))
        elif switch_value in ("SetBooleanVariable",):
                if ("." in name):
                    booleanOwner: object = self.owner(name)
                    current: bool = self.variables.has(booleanOwner, name) and java_equals(True, self.variables.get(booleanOwner, name))
                    self.variables.set(booleanOwner, name, (not (current) if java_equals("Toggle", self.p(1)) else (str(self.p(1)).lower() == "true")))
                    return True
                self.state.eventNumbers.put(name, (1.0 if (str(self.p(1)).lower() == "true") else 0.0))
                return True
        elif switch_value in ("BooleanVariable",):
                if ("." in name):
                    booleanOwner: object = self.owner(name)
                    current: bool = self.variables.has(booleanOwner, name) and java_equals(True, self.variables.get(booleanOwner, name))
                    return self.inverted != (current == (str(self.p(1)).lower() == "true"))
                return self.inverted != ((self.state.eventNumbers.getOrDefault(name, 0.0) != 0) == (str(self.p(1)).lower() == "true"))
        elif switch_value in ("VarGlobalTxt",):
                if True:
                    variable: str = self.structurePath(name)
                    value: str = (java_str(self.variables.get(self.game, variable)) if self.variables.has(self.game, variable) else self.game.implicitStructureStrings.getOrDefault(variable, ""))
                    return self.inverted != GDInstructionOperands.compare(value.compareTo(self.s(2)), self.p(1), 0.0)
        elif switch_value in ("BuiltinCommonInstructions::CompareStrings",):
                if name.endswith(".ObjectName()") and java_predicate(self.state, "hasPointerInput"):
                    self.collect(java_substring(name, 0, (_jw if (_jw := len(name) - len(".ObjectName()")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.selection)
                    for candidate in self.selection:
                        if (self.state.pressing(candidate) or self.state.clicked(candidate)) and GDInstructionOperands.compare(java_compare_to(candidate.gdObject.name, self.s(2)), self.p(1), 0.0):
                            return not (self.inverted)
                    return self.inverted
                return self.inverted != GDInstructionOperands.compare(java_compare_to(self.s(0), self.s(2)), self.p(1), 0.0)
        elif switch_value in ("TimerPaused",):
                return self.inverted != self.state.timerPaused(self.s(1))
        elif switch_value in ("PauseTimer",):
                self.state.pauseTimer(self.s(1), True)
                return True
        elif switch_value in ("UnPauseTimer",):
                self.state.pauseTimer(self.s(1), False)
                return True
        elif switch_value in ("RepeatEveryXSeconds::Repeat",):
                return self.inverted != self.state.repeatEvery(self.s(1), self.n(2))
        elif switch_value in ("Timer",):
                return self.inverted != (self.state.timerSeconds(self.s(2)) >= self.n(1))
        elif switch_value in ("KeyFromTextReleased",):
                return self.inverted != self.state.justReleased(self.s(1))
        elif switch_value in ("CompareTimer",):
                return self.inverted != self.matches(self.state.timerSeconds(self.s(1)), 2)
        elif switch_value in ("Inventories::HasItem",):
                item: str = self.s(2)
                itemCount: str = "Inventories." + (_js if (_js := self.s(1)) is not None else "null") + "." + (item if item is not None else "null") + ".Count"
                return self.inverted != (not (java_predicate(item, "isEmpty")) and self.variables.has(self.scene, itemCount) and float((self.variables.get(self.scene, itemCount))) > 0.0)
        elif switch_value in ("Inventories::AddItem", "Inventories::RemoveItem"):
                return self.behaviorExpressions.get(self.type_).processExtensionParams(["", self.s(1), self.s(2)], [0] * (3), [0] * (3), [0.0] * (3))
        elif switch_value in ("Sticker::IsStuck", "Sticker::Sticker::IsStuck"):
                if True:
                    first: int = (1 if java_equals(self.type_, "Sticker::IsStuck") else 0)
                    self.collect(self.p(first), self.selection)
                    parents: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p((_jw if (_jw := first + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), parents)
                    if self.resultNode >= 0:
                        matches: GDInstanceSelection = self.state.picks(self.resultNode)
                        matches.reset()
                        found: bool = False
                        for child in self.selection:
                            matches.consider(child)
                            attached: bool = False
                            for parent in parents:
                                if self.state.attached(child, parent):
                                    attached = True
                                    break
                            if attached != self.inverted:
                                matches.include(child)
                                found = True
                        return found
                    for child in self.selection:
                        for parent in parents:
                            if self.state.attached(child, parent):
                                return not (self.inverted)
                    return self.inverted
        elif switch_value in ("Distance",):
                if self.distanceTargets:
                    return self.selectDistanceTargets()
                if self.resultNode >= 0:
                    return self.objects(name, index, picked)
                self.collect(name, self.selection)
                destinationsForDistance: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(1), destinationsForDistance)
                distanceLimit: float = self.n(2)
                for from_ in self.selection:
                    if java_predicate(from_, "isDestroyed"):
                        continue
                    for to in destinationsForDistance:
                        if from_ is to or java_predicate(to, "isDestroyed"):
                            continue
                        dx: float = to.gdObject.CenterX() - from_.gdObject.CenterX()
                        dy: float = to.gdObject.CenterY() - from_.gdObject.CenterY()
                        if self.inverted != (math.sqrt(dx * dx + dy * dy) < distanceLimit):
                            self.pick(picked, from_)
                            return True
                return False
        elif switch_value in ("LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving"):
                return self.inverted != GDLinkedGrid.pathAction(self, java_substring(self.type_, self.type_.rfind("::") + 2))
        elif switch_value in ("LinkTools::CanReach",):
                return self.canReach(picked)
        elif switch_value in ("LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength"):
                return self.inverted != GDLinkedGrid.reach(self, self.resultNode, java_equals(self.type_, "LinkTools::CanReachWithMaxWeight"))
        elif switch_value in ("Isometry::SnapObjectToIsometricVirtualGrid",):
                return GDLinkedGrid.snap(self)
        elif switch_value in ("LinkTools::LinkIsometricRectangularNeighbors",):
                return GDLinkedGrid.linkIsometric(self)
        elif switch_value in ("MinesweeperFunctions::CalculateGridNeighbors",):
                return self.calculateGridNeighbors()
        elif switch_value in ("LinkTools::LinkHexagonalNeighbors",):
                return self.linkHexagonalNeighbors(picked)
        elif switch_value in ("LinkedObjects::PickObjectsLinkedTo",):
                self.collect(self.p(1), self.selection)
                sources: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), sources)
                if not (java_predicate(sources, "isEmpty")) and len(picked) > 0:
                    source: GDGameLayer = self.sourceLayer(sources)
                    sources.clear()
                    sources.add(source)
                linked: GDInstanceSelection = self.state.picks(self.resultNode)
                linked.reset()
                foundLink: bool = False
                for candidate in self.selection:
                    linked.consider(candidate)
                    for source in sources:
                        if candidate.linkedGDGameLayerList.contains(source) or source.linkedGDGameLayerList.contains(candidate):
                            linked.include(candidate)
                            if not (foundLink):
                                self.pick(picked, candidate)
                            foundLink = True
                            break
                return self.inverted != foundLink
        elif switch_value in ("LinkedObjects::RemoveLinkBetween",):
                self.collect(self.p(1), self.selection)
                linkedPartners: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), linkedPartners)
                for source in self.selection:
                    for partner in linkedPartners:
                        source.linkedGDGameLayerList.remove(partner)
                        partner.linkedGDGameLayerList.remove(source)
                return True
        elif switch_value in ("LinkedObjects::RemoveAllLinksOf",):
                self.collect(self.p(1), self.selection)
                for selectedOwner in picked:
                    if selectedOwner is not None and self.selection.contains(selectedOwner):
                        self.selection.clear()
                        self.selection.add(selectedOwner)
                        break
                for linkedOwner in self.selection:
                    GDInstruction.unlinkAll(linkedOwner)
                return True
        elif switch_value in ("RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject"):
                return self.followRectangleBorder(picked)
        elif switch_value in ("LinkedObjects::LinkObjects",):
                self.collect(self.p(1), self.selection)
                if self.createdOrbitTarget and self.selection.size() > 1:
                    self.selection.subList(0, (_jw if (_jw := self.selection.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
                partners: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), partners)
                if len(self.instanceFilters) > 0 and len(picked) == 1:
                    GDInstruction.restrictLinkSource(self.selection, picked[0])
                    GDInstruction.restrictLinkSource(partners, picked[0])
                if self.nearestNode >= 0 and self.state.nearestByNode.containsKey(self.nearestNode):
                    nearest: GDGameLayer = self.state.nearestByNode.get(self.nearestNode)
                    if self.selection.contains(nearest):
                        self.selection.clear()
                        self.selection.add(nearest)
                    if partners.contains(nearest):
                        partners.clear()
                        partners.add(nearest)
                for first in self.selection:
                    for second in partners:
                        GDInstruction.link(first, second)
                return True
        elif switch_value in ("CharacterMovement::ChooseAnimationDirection",):
                return self.objects(self.p(1), index, picked)
        elif switch_value in ("PickRandomInstance", "AjoutHasard"):
                return self.objects((name if java_predicate(self.p(1), "isEmpty") else self.p(1)), index, picked)
        elif switch_value in ("ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween"):
                return self.objects(self.p(3), index, picked)
        elif switch_value in ("SnapToGrid::SnapObjectToVirtualGrid",):
                return self.objects(self.p(1), index, picked)
        elif switch_value in ("AjoutObjConcern", "PickAllInstances"):
                self.collect((name if java_predicate(self.p(1), "isEmpty") else self.p(1)), self.selection)
                return not (self.inverted)
        elif switch_value in ("Raycaster3D::RaycastFromCameraCenter",):
                return self.inverted != self.castViewRay(picked)
        elif switch_value in ("SceneInstancesCount",):
                return self.inverted != self.matches(self.countInstances(self.p(1), False), 2)
        elif switch_value in ("BuiltinCommonInstructions::CompareNumbers", "Egal"):
                return self.inverted != self.matches(self.n(0), 1)
        elif switch_value in ("RenderToSprite::RenderObject",):
                if True:
                    self.collect(self.p(1), self.selection)
                    if java_predicate(self.selection, "isEmpty"):
                        return False
                    sprites: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), sprites)
                    if java_predicate(sprites, "isEmpty"):
                        return False
                    target: GDGameLayer = (sprites.get((_jw if (_jw := sprites.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if self.createdOrbitTarget else self.sourceLayer(sprites))
                    return self.state.renderStroke(self.sourceLayer(self.selection), target)
        elif switch_value in ("RenderToSprite::RenderScene",):
                if True:
                    self.collect(self.p(1), self.selection)
                    if java_predicate(self.selection, "isEmpty"):
                        return True
                    target: GDGameLayer = self.pickedViewLayer()
                    if target.renderView is GDRenderView.EMPTY:
                        target.renderView = GDRenderView()
                    target.renderView.capture(self.state.layerManager, self.state.cameraLeft(""), self.state.cameraTop(""), self.util.SceneWindowWidth(), self.util.SceneWindowHeight(), self.p(2))
                    return True
        elif switch_value in ("FixCamera",):
                if True:
                    self.collect(self.p(1), self.selection)
                    if java_predicate(self.selection, "isEmpty"):
                        return True
                    focus: GDObject = self.pickedViewLayer().gdObject
                    camera: str = self.s(6)
                    width: int = self.util.SceneWindowWidth()
                    height: int = self.util.SceneWindowHeight()
                    left: int = max(java_d2i(self.n(2)), min((_jw if (_jw := java_d2i(self.n(4)) - width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), focus.X() + java_idiv(((_jw if (_jw := focus.width - width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)))
                    top: int = max(java_d2i(self.n(3)), min((_jw if (_jw := java_d2i(self.n(5)) - height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), focus.Y() + java_idiv(((_jw if (_jw := focus.height - height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)))
                    self.state.centerWorldView(camera, left, top)
                    return True
        elif switch_value in ("CentreCamera", "CenterCameraOnObject"):
                self.collect(self.p(1), self.selection)
                if not (java_predicate(self.selection, "isEmpty")):
                    focus: GDObject = self.selection.get(0).gdObject
                    camera: str = self.s(3)
                    left: int = focus.X() + java_idiv(focus.width, 2) - java_divide(self.util.SceneWindowWidth(), 2)
                    top: int = focus.Y() + java_idiv(focus.height, 2) - java_divide(self.util.SceneWindowHeight(), 2)
                    if self.roomView:
                        self.state.centerWorldView(camera, left, top)
                        return True
                    physicsTarget: bool = java_predicate(self.state, "hasPhysics") and self.state.physics().hasAnchor(self.selection.get(0), "Center")
                    if physicsTarget and (("yes".lower() == str(self.p(2)).lower()) or ("true".lower() == str(self.p(2)).lower())):
                        self.state.physics().followCamera(camera, self.selection.get(0))
                    if self.state.usesGroupCamera(camera) or java_predicate(self.state.platforms, "hasBodies") or self.state.topDown.usesGrid(self.selection.get(0)) or java_predicate(self.state, "hasPhysics"):
                        self.state.centerWorldView(camera, left, top)
                    else:
                        self.setCameraOrigin(camera, self.state.cameraLeft(camera) + left, self.state.cameraTop(camera) + top)
                return True
        elif switch_value in ("SceneJustResumed",):
                return self.inverted != self.state.resumed
        elif switch_value in ("WithThreeJS::Rotate3DCameraLikeHead",):
                sign: int = (-1 if java_equals("-", self.p(1)) else 1)
                if java_equals("=", self.p(1)):
                    self.state.cameraPitch = 0.0
                    self.state.cameraYaw = 0.0
                if not (java_predicate(self.p(2), "isEmpty")):
                    self.state.cameraPitch += float(sign) * self.n(2)
                if not (java_predicate(self.p(3), "isEmpty")):
                    self.state.cameraYaw += float(sign) * self.n(3)
                return True
        elif switch_value in ("ChangeTimeScale",):
                scale: float = self.n(1)
                if scale >= 0.0 and Double.isFinite(scale):
                    self.state.timeScale = scale
                return True
        elif switch_value in ("ChangeLayerTimeScale",):
                layerScale: float = self.n(2)
                if layerScale >= 0.0 and Double.isFinite(layerScale):
                    self.state.layerTimeScale.put(self.s(1), layerScale)
                return True
        elif switch_value in ("TimeScale",):
                return self.inverted != self.matches(self.state.timeScale, 1)
        elif switch_value in ("CameraCenterX",):
                return self.inverted != self.matches(self.state.cameraLeft(self.s(3)) + java_fdiv(self.util.SceneWindowWidth(), 2.0), 1)
        elif switch_value in ("CameraCenterY",):
                return self.inverted != self.matches(self.state.cameraTop(self.s(3)) + java_fdiv(self.util.SceneWindowHeight(), 2.0), 1)
        elif switch_value in ("LayerTimeScale",):
                return self.inverted != self.matches(self.state.layerTimeScale.getOrDefault(self.s(1), 1.0), 2)
        else:
                return self.objects(name, index, picked)

    def execute(self, *args):
        implementation = __class__.__dict__.get("execute_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().execute(*args)
    

    def withNumberFilter(self, name: str, operator: str, value: str, inverted: bool) -> GDInstruction:
        self.numberFilters.add([name, operator, value, java_str(inverted)])
        return self
    

    # throws Exception
    def matchesNumbers(self, anyType: GDObject) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layout.GDObject import GDObject
        for filter in self.numberFilters:
            value: float = self.numericVariable(anyType, filter[0])
            if (str(filter[3]).lower() == "true") == GDInstructionOperands.compare(value, filter[1], self.number(filter[2])):
                return False
        return True
    

    def withStringFilter(self, name: str, operator: str, text: str, inverted: bool) -> GDInstruction:
        self.stringFilters.add([name, operator, text, java_str(inverted)])
        return self
    

    def withCaptionFilter(self, operator: str, text: str, inverted: bool) -> GDInstruction:
        self.captionFilters.add([operator, text, java_str(inverted)])
        return self
    

    # throws Exception
    def matchesCaptions(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        for filter in self.captionFilters:
            comparison: int = java_compare_to(layer.Text(), self.text(filter[1]))
            if (str(filter[2]).lower() == "true") == GDInstructionOperands.compare(float(comparison), filter[0], 0.0):
                return False
        return True
    

    # throws Exception
    def matchesStrings(self, anyType: GDObject) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layout.GDObject import GDObject
        for filter in self.stringFilters:
            stored: str = (str(self.variables.get(anyType, filter[0])) if self.variables.has(anyType, filter[0]) else "")
            if (str(filter[3]).lower() == "true") == GDInstructionOperands.compare(java_compare_to(stored, self.text(filter[2])), filter[1], 0.0):
                return False
        return True
    

    def withAccumulatedForce(self) -> GDInstruction:
        self.accumulatedForce = True
        return self
    

    def withBehaviorAction(self, node: GDNode, *defaults: str) -> GDInstruction:
        from org.allbinary.game.layout.GDNode import GDNode
        self.behaviorAction = True
        self.behaviorExpressions.put(self.type_, node)
        self.behaviorDefaults = defaults
        return self
    

    def withHealthDefaults(self, initial: str, maximum: str) -> GDInstruction:
        self.healthDefaults = [["Health", "Number", initial], ["CurrentHealth", "Number", initial], ["MaxHealth", "Number", maximum]]
        return self
    

    def withSwipe(self, seconds: float, distance: float) -> GDInstruction:
        self.swipeSeconds = seconds
        self.swipeDistance = distance
        return self
    

    def withBehaviorExpression(self, function: str, node: GDNode) -> GDInstruction:
        from org.allbinary.game.layout.GDNode import GDNode
        self.behaviorExpressions.put(function, node)
        return self
    

    # throws Exception
    def behaviorValue(self, layer: GDGameLayer, function: str, argument: str) -> float:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layout.GDNode import GDNode
        name: str = function.replace("::this.gdUtil.", "::")
        if name.endswith("::JoystickAngle"):
            return self.state.joystick(layer, True)
        if name.endswith("::JoystickForce"):
            return self.state.joystick(layer, False)
        if name.endswith(".ObjectStack::Height"):
            return float(self.state.stack(layer).size())
        if name.endswith(".ObjectStack::HeightOf"):
            elements: ArrayList[GDGameLayer] = ArrayList()
            self.collect(java_trim(argument), elements)
            if java_predicate(elements, "isEmpty"):
                return float(-1)
            stack: ArrayList[GDGameLayer] = self.state.stack(layer)
            if self.selected < self.selection.size() and elements.contains(self.selection.get(self.selected)):
                return stack.indexOf(self.selection.get(self.selected))
            return stack.indexOf(self.sourceLayer(elements))
        if name.endswith(".ObjectSpawner::SpawnerCapacity"):
            return float(self.state.spawner(layer).capacity_field)
        if name.endswith(".ObjectSpawner::SpawnPeriod"):
            return self.state.spawner(layer).period_field
        if name.endswith("::AimingAngle") or (".PlayingCard::" in name):
            return java_super_call(super(), "behaviorValue", layer, function, argument)
        expression: GDNode = self.behaviorExpressions.get(name)
        if expression is None:
            return java_super_call(super(), "behaviorValue", layer, function, argument)
        behavior: str = java_substring(name, name.find('.') + 1, name.find("::"))
        arguments: list[object] = (["", layer, behavior] if java_predicate(argument, "isEmpty") else ["", layer, behavior, self.number(argument)])
        expression.processExtensionParams(arguments, [0] * (len(arguments)), [0] * (len(arguments)), [0.0] * (len(arguments)))
        return float((expression.getReturnValue()))
    

    def withButtonFilter(self, type_: str, inverted: bool) -> GDInstruction:
        self.buttonFilter = type_
        self.buttonInverted = inverted
        return self
    

    # throws Exception
    def buttonMatches(self, layer: GDGameLayer, type_: str) -> bool:
        if not (self.state.layerVisible(layer.gdObject.gdLayerName)):
            return False
        if type_.endswith("::IsClicked"):
            return self.state.clicked(layer)
        if type_.endswith("::IsPressed"):
            return self.state.pressing(layer)
        if type_.endswith("::IsPressedOutside"):
            return self.state.pressedOutside(layer)
        over: bool = self.state.hovered(layer, self.util.MouseX(), self.util.MouseY())
        if type_.endswith("::IsHovered"):
            return over and not (self.state.pressing(layer))
        return not (over) and not (self.state.pressing(layer)) and not (self.state.pressedOutside(layer))
    

    def withPointerSelection(self, name: str) -> GDInstruction:
        self.pointerSelection = name
        return self
    

    def withCollisionOrigin(self, x: float, y: float) -> GDInstruction:
        self.originX = x
        self.originY = y
        return self
    

    def withPointerSource(self) -> GDInstruction:
        self.pointerSource = True
        return self
    

    def withPointerFilter(self) -> GDInstruction:
        self.pointerFilter = True
        return self
    

    def withCreatedMarchingField(self, width: int, height: int) -> GDInstruction:
        self.fieldCellWidth = width
        self.fieldCellHeight = height
        return self.withNewestInstance()
    

    def withNewestStackMember(self) -> GDInstruction:
        self.newestStackMember = True
        return self
    

    def withCreatedOrbitTarget(self) -> GDInstruction:
        return self.withNewestInstance()
    

    def withNewestInstance(self) -> GDInstruction:
        self.createdOrbitTarget = True
        return self
    

    def withPlatformCollisionSelection(self) -> GDInstruction:
        self.platformCollisionSelection = True
        return self
    

    def withIteratedCollisionTarget(self) -> GDInstruction:
        self.iteratedCollisionTarget = True
        return self
    

    def withCollisionSlot(self, slot: int) -> GDInstruction:
        self.collisionSlot = slot
        return self
    

    @staticmethod
    def tileOverlap(map: GDGameLayer, left: float, top: float, right: float, bottom: float) -> bool:
        surfaces: list[int] = map.tileSurfaces
        for i in range(0, len(surfaces), 4):
            if right > map.getXP() + surfaces[i] and bottom > map.getYP() + surfaces[i + 1] and left < map.getXP() + surfaces[i + 2] and top < map.getYP() + surfaces[i + 3]:
                return True
        return False
    

    # throws Exception
    @staticmethod
    def intersectsTiles(map: GDGameLayer, other: GDGameLayer) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        surfaces: list[int] = other.tileSurfaces
        if surfaces is GDGameLayer.NO_TILE_SURFACES:
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
        for i in range(0, len(surfaces), 4):
            if GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3]):
                return True
        return False
    

    @staticmethod
    def orbitContact(surface: GDObject, moving: GDObject, contact: list[float]) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        angle: float = math.radians(surface.Angle())
        cos: float = math.cos(angle)
        sin: float = math.sin(angle)
        dx: float = moving.CenterX() - surface.CenterX()
        dy: float = moving.CenterY() - surface.CenterY()
        c: float = abs(cos)
        s: float = abs(sin)
        if 2.0 * abs(dx) > float(moving.width) + c * float(surface.width) + s * float(surface.height) or 2.0 * abs(dy) > float(moving.height) + s * float(surface.width) + c * float(surface.height):
            return False
        u: float = dx * cos + dy * sin
        v: float = dy * cos - dx * sin
        along: float = (float(surface.width) + c * float(moving.width) + s * float(moving.height)) * 0.5 - abs(u)
        across: float = (float(surface.height) + s * float(moving.width) + c * float(moving.height)) * 0.5 - abs(v)
        if along < 0.0 or across < 0.0:
            return False
        if len(contact) == 3:
            sign: float = math.copySign(1.0, (u if along < across else v))
            contact[0] = sign * ((cos if along < across else -sin))
            contact[1] = sign * ((sin if along < across else cos))
            contact[2] = java_fmin(along, across) + 1.0
        return True
    

    @staticmethod
    def fieldContact(field: GDMarchingField, body: GDGameLayer, displacement: list[float]) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        left: float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        right: float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        top: float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        bottom: float = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        west: float = 0.0
        east: float = 0.0
        north: float = 0.0
        south: float = 0.0
        bounds: list[int] = field.hitboxes()
        for i in range(0, len(bounds), 4):
            x: int = bounds[i]
            y: int = bounds[i + 1]
            endX: int = (_jw if (_jw := x + bounds[i + 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            endY: int = (_jw if (_jw := y + bounds[i + 3]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if right <= float(x) or left >= float(endX) or top >= float(endY) or bottom <= float(y):
                continue
            if len(displacement) == 0:
                return True
            west = java_fmax(west, right - float(x))
            east = java_fmax(east, float(endX) - left)
            north = java_fmax(north, bottom - float(y))
            south = java_fmax(south, float(endY) - top)
        if west == 0.0:
            return False
        dx: float = (-math.ceil(west) if west < east else math.ceil(east))
        dy: float = (-math.ceil(north) if north < south else math.ceil(south))
        displacement[0] = (dx if abs(dx) < abs(dy) else 0)
        displacement[1] = (0 if abs(dx) < abs(dy) else dy)
        return True
    

    # throws Exception
    @staticmethod
    def intersects(first: GDGameLayer, second: GDGameLayer) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        from org.allbinary.game.layout.GDObject import GDObject
        if first is second or java_predicate(first, "isDestroyed") or java_predicate(second, "isDestroyed"):
            return False
        if first.field is not GDMarchingField.EMPTY:
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT)
        if second.field is not GDMarchingField.EMPTY:
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT)
        if java_predicate(first, "hasPathBox") and java_predicate(second, "hasPathBox"):
            return first.pathContact(second)
        a: GDObject = first.gdObject
        b: GDObject = second.gdObject
        if b.orbitSurface and a.Angle() == 0:
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
        if a.orbitSurface and b.Angle() == 0:
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
        if a.Angle() == 0 and b.Angle() == 0 and a.width > 0 and a.height > 0 and b.width > 0 and b.height > 0:
            if len(a.collisionParts()) > 0 and len(b.collisionParts()) == 0:
                return a.intersectsCenteredParts(b)
            if len(b.collisionParts()) > 0 and len(a.collisionParts()) == 0:
                return b.intersectsCenteredParts(a)
        if a.width > 0 and b.width > 0 and a.height > 0 and b.height > 0 and (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") or GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") or GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") or GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop")):
            return False
        if first.tileSurfaces is not GDGameLayer.NO_TILE_SURFACES:
            return GDInstruction.intersectsTiles(first, second)
        if second.tileSurfaces is not GDGameLayer.NO_TILE_SURFACES:
            return GDInstruction.intersectsTiles(second, first)
        if b.width == 0 and b.height == 0 and a.width > 0 and a.height > 0:
            return second.getCollidableInferface().isCollision(second, first)
        return first.getCollidableInferface().isCollision(first, second)
    

    @staticmethod
    def restrictLinkSource(layers: ArrayList[GDGameLayer], source: GDGameLayer) -> None:
        from java.util.ArrayList import ArrayList
        if layers.contains(source):
            layers.clear()
            layers.add(source)
    

    # throws Exception
    def followRectangleBorder(self, picked: list[GDGameLayer]) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDRectanglePath import GDRectanglePath
        self.collect(self.p(1), self.selection)
        if len(picked) == 1:
            GDInstruction.restrictLinkSource(self.selection, picked[0])
        centers: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(3), centers)
        chooseCorner: bool = java_equals(self.type_, "RectangleMovement::MoveToNearestCorner")
        for moving in self.selection:
            if java_predicate(moving, "isDestroyed") or moving.rectanglePath is GDRectanglePath.EMPTY:
                continue
            selectedCenter: int = -1
            distance: float = float("inf")
            for i in range(0, centers.size()):
                center: GDGameLayer = centers.get(i)
                if moving is center or java_predicate(center, "isDestroyed"):
                    continue
                if moving.linkedGDGameLayerList.contains(center):
                    selectedCenter = i
                    break
                nextDistance: float = GDInstructionOperands.distanceToClosestEdge(center, moving)
                if nextDistance < distance:
                    distance = nextDistance
                    selectedCenter = i
            if selectedCenter < 0:
                continue
            center: GDGameLayer = centers.get(selectedCenter)
            if not (moving.linkedGDGameLayerList.contains(center)):
                GDInstruction.link(moving, center)
                self.variables.set(moving.gdObject, "__RectangleMovement.Linked", True)
                self.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            path: GDRectanglePath = moving.rectanglePath
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"))
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"))
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"))
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"))
            if chooseCorner:
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, True), GDInstructionOperands.movingCenter(moving, False))
        return True
    

    def withUnlinkOnDelete(self) -> GDInstruction:
        self.unlinkOnDelete = True
        return self
    

    # throws Exception
    @staticmethod
    def unlinkAll(owner: GDGameLayer) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        links: BasicArrayList = owner.linkedGDGameLayerList
        for n in range((_jw if (_jw := links.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            partner: GDGameLayer = links.get(n)
            partner.linkedGDGameLayerList.remove(owner)
        links.clear()
    

    # throws Exception
    @staticmethod
    def link(first: GDGameLayer, second: GDGameLayer) -> None:
        if first is second or java_predicate(first, "isDestroyed") or java_predicate(second, "isDestroyed"):
            return
        if not (first.linkedGDGameLayerList.contains(second)):
            first.linkedGDGameLayerList.add(second)
        if not (second.linkedGDGameLayerList.contains(first)):
            second.linkedGDGameLayerList.add(first)
    

    @staticmethod
    def bombCoordinate(position: int) -> int:
        return (_jw if (_jw := (_jw if (_jw := java_round(java_fdiv(float(position), float(GDInstruction.BOMB_CELL)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * GDInstruction.BOMB_CELL) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def canPutBomb(self, player: GDGameLayer) -> bool:
        settings: str = "__behavior." + (_js if (_js := self.p(1)) is not None else "null") + "."
        capacity: int = int(self.numericVariable(player.gdObject, (settings if settings is not None else "null") + "BombCapacity"))
        id: int = int(self.numericVariable(player.gdObject, (settings if settings is not None else "null") + "Id"))
        x: int = GDInstruction.bombCoordinate(player.gdObject.X())
        y: int = GDInstruction.bombCoordinate(player.gdObject.Y())
        self.collectScene(self.p(2), self.state.bombCandidates)
        owned: int = 0
        for bomb in self.state.bombCandidates:
            if java_predicate(bomb, "isDestroyed"):
                continue
            if bomb.gdObject.X() == x and bomb.gdObject.Y() == y:
                return False
            if self.numericVariable(bomb.gdObject, "__behavior." + (_js if (_js := self.p(3)) is not None else "null") + ".PlayerId") == id:
                owned = owned + 1 if owned != 2147483647 else -2147483648
        return owned < capacity
    

    # throws Exception
    def putBomb(self, player: GDGameLayer) -> None:
        factory: GDExtensionObjectList = self.namedObjects.get(self.p(2))
        if factory is None or not (self.canPutBomb(player)):
            return
        settings: str = "__behavior." + (_js if (_js := self.p(1)) is not None else "null") + "."
        id: int = int(self.numericVariable(player.gdObject, (settings if settings is not None else "null") + "Id"))
        range: int = int(self.numericVariable(player.gdObject, (settings if settings is not None else "null") + "BombRange"))
        x: int = GDInstruction.bombCoordinate(player.gdObject.X())
        y: int = GDInstruction.bombCoordinate(player.gdObject.Y())
        bomb: GDGameLayer = factory.create(self.state, x, y, "")
        behavior: str = "__behavior." + (_js if (_js := self.p(3)) is not None else "null") + "."
        self.variables.set(bomb.gdObject, (behavior if behavior is not None else "null") + "PlayerId", id)
        self.variables.set(bomb.gdObject, (_js if (_js := self.p(3)) is not None else "null") + "::PlayerId", id)
        self.variables.set(bomb.gdObject, (behavior if behavior is not None else "null") + "ExplosionRange", range)
        self.variables.set(bomb.gdObject, "IsOverlaping." + str(id), True)
        self.state.resetObjectTimer(bomb, "Detonator")
        bomb.gdObject.zOrder = (_jw if (_jw := bomb.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP())
        self.state.updateDepth(bomb)
    

    # throws Exception
    def bombContact(self, player: GDGameLayer, allow: bool) -> None:
        key: str = "IsOverlaping." + str(int(self.numericVariable(player.gdObject, "__behavior." + (_js if (_js := self.p(1)) is not None else "null") + ".Id")))
        self.collectScene(self.p(2), self.state.bombCandidates)
        for bomb in self.state.bombCandidates:
            if java_predicate(bomb, "isDestroyed"):
                continue
            touching: bool = GDInstruction.intersects(player, bomb)
            if allow:
                if touching:
                    self.variables.set(bomb.gdObject, key, True)
                continue
            if java_equals(True, self.variables.get(bomb.gdObject, key)):
                distance: float = math.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY())
                if distance <= float(GDInstruction.BOMB_CLEARANCE):
                    continue
                self.variables.set(bomb.gdObject, key, False)
            if touching:
                self.state.topDown.separate(player, bomb)
    

    # throws Exception
    def calculateGridNeighbors(self) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layout.GDObject import GDObject
        self.collect(self.p(1), self.selection)
        neighbors: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(2), neighbors)
        for cell in self.selection:
            if java_predicate(cell, "isDestroyed"):
                continue
            tile: GDObject = cell.gdObject
            centerX: int = tile.CenterX()
            centerY: int = tile.CenterY()
            count: int = 0
            for row in range(-1, 1 + 1):
                for column in range(-1, 1 + 1):
                    x: int = (_jw if (_jw := centerX + column * tile.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y: int = (_jw if (_jw := centerY + row * tile.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    for neighbor in neighbors:
                        if neighbor is cell or java_predicate(neighbor, "isDestroyed"):
                            continue
                        if self.linkPoint(neighbor, float(x) + self.originX * abs(neighbor.gdObject.scaleX), float(y) + self.originY * abs(neighbor.gdObject.scaleY)):
                            count = count + 1 if count != 2147483647 else -2147483648
                            break
            self.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count)
        return True
    

    # throws Exception
    def linkHexagonalNeighbors(self, picked: list[GDGameLayer]) -> bool:
        from java.util.ArrayList import ArrayList
        self.collect(self.p(1), self.selection)
        if len(picked) == 1:
            GDInstruction.restrictLinkSource(self.selection, picked[0])
        neighbors: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(2), neighbors)
        width: float = self.n(3)
        row: float = self.n(4) * 0.75
        for source in self.selection:
            if java_predicate(source, "isDestroyed"):
                continue
            for neighbor in neighbors:
                if neighbor is source or java_predicate(neighbor, "isDestroyed"):
                    continue
                x: float = source.gdObject.X() + self.originX * abs(neighbor.gdObject.scaleX)
                y: float = source.gdObject.Y() + self.originY * abs(neighbor.gdObject.scaleY)
                if self.linkPoint(neighbor, x + width, y) or self.linkPoint(neighbor, x - width, y) or self.linkPoint(neighbor, x + width / 2.0, y + row) or self.linkPoint(neighbor, x - width / 2.0, y + row) or self.linkPoint(neighbor, x + width / 2.0, y - row) or self.linkPoint(neighbor, x - width / 2.0, y - row):
                    GDInstruction.link(source, neighbor)
        return True
    

    def linkPoint(self, neighbor: GDGameLayer, x: float, y: float) -> bool:
        return self.state.platforms.contains(neighbor, (_jw if (_jw := java_round(x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    # throws Exception
    def canReach(self, picked: list[GDGameLayer]) -> bool:
        from java.util.IdentityHashMap import IdentityHashMap
        from java.util.ArrayList import ArrayList
        from org.allbinary.util.BasicArrayList import BasicArrayList
        result: GDInstanceSelection = self.state.picks(self.resultNode)
        result.reset()
        self.collectScene(self.p(1), self.selection)
        for candidate in self.selection:
            result.consider(candidate)
        self.collect(self.p(1), self.selection)
        remaining: IdentityHashMap[GDGameLayer, bool] = IdentityHashMap()
        for candidate in self.selection:
            if not (java_predicate(candidate, "isDestroyed")):
                remaining.put(candidate, True)
        queue: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(2), queue)
        head: int = 0
        distance: int = 0
        found: bool = False
        while head < queue.size():
            end: int = queue.size()
            while head < end:
                source: GDGameLayer = queue.get(((head := head + 1) - 1 if head < 1073741823 else ((head := head + 1) - 1 if head != 2147483647 else (head := -2147483648) + 4294967295)))
                if java_predicate(source, "isDestroyed"):
                    continue
                if distance == 0:
                    self.variables.set(source.gdObject, "__linkTools.weightSum", 0)
                links: BasicArrayList = source.linkedGDGameLayerList
                i = 0
                while i < links.size():
                    adjacent: GDGameLayer = links.get(i)
                    if remaining.remove(adjacent) is None:
                        i += 1; continue
                    result.include(adjacent)
                    self.variables.set(adjacent.gdObject, "__linkTools.weightSum", (_jw if (_jw := distance + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    queue.add(adjacent)
                    if not (found):
                        self.pick(picked, adjacent)
                    found = True
                    i += 1
            distance = distance + 1 if distance != 2147483647 else -2147483648
        return self.inverted != found
    

    def withCollisionPair(self, output: int, moving: bool) -> GDInstruction:
        self.resultNode = output
        self.pairSelection = True
        self.movingPair = moving
        return self
    

    # throws Exception
    def selectPhysicsPairs(self) -> bool:
        from java.util.ArrayList import ArrayList
        matches: GDInstanceSelection = self.state.picks(self.resultNode)
        matches.reset()
        targets: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(2), targets)
        started: bool = java_equals(self.type_, "Physics2::CollisionStarted")
        for layer in self.selection:
            matches.consider(layer)
        if not (self.inverted):
            for target in targets:
                matches.consider(target)
        found: bool = False
        for layer in self.selection:
            if java_predicate(layer, "isDestroyed"):
                continue
            hit: bool = False
            for target in targets:
                if layer is not target and not (java_predicate(target, "isDestroyed")) and (lambda _jvr: getattr(_jvr, "touching_j3_2", _jvr.touching))(self.state.physics())(layer, target, started):
                    hit = True
                    if not (self.inverted):
                        matches.include(target)
            if hit != self.inverted:
                matches.include(layer)
                found = True
        return found
    

    # throws Exception
    def selectPair(self) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layout.GDObject import GDObject
        matches: GDInstanceSelection = self.state.picks(self.resultNode)
        matches.reset()
        targets: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(1), targets)
        for layer in self.selection:
            matches.consider(layer)
        for layer in targets:
            matches.consider(layer)
        found: bool = False
        for source in self.selection:
            if java_predicate(source, "isDestroyed"):
                continue
            blocked: bool = False
            for target in targets:
                if source is target or java_predicate(target, "isDestroyed"):
                    continue
                a: GDObject = source.gdObject
                b: GDObject = target.gdObject
                x: float = a.X() - a.boxOriginX * abs(a.scaleX)
                y: float = a.Y() - a.boxOriginY * abs(a.scaleY)
                u: float = b.X() - b.boxOriginX * abs(b.scaleX)
                v: float = b.Y() - b.boxOriginY * abs(b.scaleY)
                if x + float(a.width) <= u or x >= u + float(b.width) or y + float(a.height) <= v or y >= v + float(b.height):
                    continue
                if self.inverted:
                    blocked = True
                    break
                if self.movingPair:
                    if self.pairFrame == self.state.frameIndex() and self.previousPairX == a.X() and self.previousPairY == a.Y():
                        raise RuntimeError("Collision loop did not move " + (a.name if a.name is not None else "null"))
                    self.pairFrame = self.state.frameIndex()
                    self.previousPairX = a.X()
                    self.previousPairY = a.Y()
                matches.include(source)
                matches.include(target)
                return True
            if self.inverted and not (blocked):
                matches.include(source)
                found = True
        return found
    

    def saveActionPair(self, source: GDGameLayer, target: GDGameLayer) -> None:
        self.collisionContext[0] = source
        self.collisionContext[1] = target
        self.pick(self.collisionContext, source)
        targetIndex: int = (_jw if (_jw := self.collisionActionOffset + self.collisionSlot) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if self.collisionSlot >= 0 and targetIndex < len(self.collisionContext):
            self.collisionContext[targetIndex] = target
    

    # throws Exception
    def filteredContact(self, source: GDGameLayer, target: GDGameLayer) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        a: GDObject = source.gdObject
        b: GDObject = target.gdObject
        if len(self.parameters) > 4 and a.Angle() == 0 and b.Angle() == 0:
            tolerance: int = (1 if java_equals("yes", self.p(4)) else 0)
            return a.X() + a.width >= b.X() + tolerance and b.X() + b.width >= a.X() + tolerance and a.Y() + a.height >= b.Y() + tolerance and b.Y() + b.height >= a.Y() + tolerance
        return GDInstruction.intersects(source, target)
    

    # throws Exception
    def collisionSelection(self, picked: list[GDGameLayer]) -> bool:
        from java.util.ArrayList import ArrayList
        targets: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(1), targets)
        filter: bool = java_equals(self.type_, "CollisionNP")
        selection: GDInstanceSelection = self.state.picks(self.resultNode)
        if filter:
            selection.reset()
        matched: bool = False
        for source in self.selection:
            if java_predicate(source, "isDestroyed"):
                continue
            overlap: bool = False
            for target in targets:
                if source is target or java_predicate(target, "isDestroyed"):
                    continue
                overlap = (self.filteredContact(source, target) if filter else GDInstruction.intersects(source, target))
                if overlap:
                    if filter and not (matched) and not (self.inverted) and self.collisionActionOffset >= 0:
                        self.saveActionPair(source, target)
                    break
            if filter:
                selection.consider(source)
                if self.inverted != overlap:
                    if not (matched):
                        self.pick(picked, source)
                        self.pick(self.createSource, source)
                    selection.include(source)
                    matched = True
            elif overlap != java_equals(self.type_, "AllCollide"):
                return self.inverted
        return (matched if filter else not (self.inverted))
    

    # throws Exception
    def colliding(self, picked: list[GDGameLayer]) -> bool:
        from java.util.ArrayList import ArrayList
        candidates: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(1), candidates)
        if self.iteratedCollisionTarget and self.collisionSlot >= 0 and self.collisionSlot < len(picked):
            iteration: GDGameLayer = picked[self.collisionSlot]
            if not (candidates.contains(iteration)):
                return self.inverted
            candidates.clear()
            candidates.add(iteration)
        if self.targetCollision >= 0:
            hits: GDInstanceSelection = self.state.picks(self.targetCollision)
            hits.reset()
            found: bool = False
            for second in candidates:
                hits.consider(second)
                if java_predicate(second, "isDestroyed"):
                    continue
                contact: bool = False
                for first in self.selection:
                    if first is not second and not (java_predicate(first, "isDestroyed")) and self.filteredContact(first, second):
                        contact = True
                        if self.collisionActionOffset >= 0:
                            self.saveActionPair(first, second)
                        else:
                            self.pick(self.collisionContext, first)
                        if self.collisionSlot >= 0 and self.collisionSlot < len(self.collisionContext):
                            self.collisionContext[self.collisionSlot] = second
                        break
                if contact != self.inverted:
                    hits.include(second)
                    found = True
            return found
        for first in self.selection:
            if java_predicate(first, "isDestroyed"):
                continue
            for second in candidates:
                if first is second or java_predicate(second, "isDestroyed"):
                    continue
                if GDInstruction.intersects(first, second):
                    if self.inverted:
                        return False
                    if self.collisionActionOffset >= 0:
                        self.saveActionPair(first, second)
                    self.pick(picked, first)
                    if self.collisionSlot >= 0 and self.collisionSlot < len(picked):
                        picked[self.collisionSlot] = second
                    return True
        return self.inverted
    

    # throws Exception
    def dragCamera(self) -> None:
        if self.state.startedTouches() > 0 and not (self.state.hasPointer(self.cameraPointer)):
            self.cameraPointer = self.state.startedId(0)
            self.previousPointerX = self.state.touchCoordinate(self.cameraPointer, True)
            self.previousPointerY = self.state.touchCoordinate(self.cameraPointer, False)
        if not (self.state.hasPointer(self.cameraPointer)):
            self.cameraPointer = -1
            return
        name: str = self.s(2)
        direction: str = self.s(3)
        x: int = self.state.touchCoordinate(self.cameraPointer, True)
        y: int = self.state.touchCoordinate(self.cameraPointer, False)
        dx: int = (0 if java_equals(direction, "vertical") else (_jw if (_jw := self.previousPointerX - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        dy: int = (0 if java_equals(direction, "horizontal") else (_jw if (_jw := self.previousPointerY - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.previousPointerX = x
        self.previousPointerY = y
        if self.roomView:
            zoom: float = self.state.cameraZoom(name)
            self.state.centerWorldView(name, self.state.cameraLeft(name) + (_jw if (_jw := java_round((float(dx) / zoom if zoom else java_fdiv(float(dx), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.state.cameraTop(name) + (_jw if (_jw := java_round((float(dy) / zoom if zoom else java_fdiv(float(dy), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return
        self.setCameraOrigin(name, self.state.cameraLeft(name) + dx, self.state.cameraTop(name) + dy)
    

    def withDistanceTargets(self, output: int) -> GDInstruction:
        self.distanceTargets = True
        self.resultNode = output
        return self
    

    # throws Exception
    def selectDistanceTargets(self) -> bool:
        result: GDInstanceSelection = self.state.picks(self.resultNode)
        result.reset()
        self.collect(self.p(1), self.selection)
        nearest: GDGameLayer = self.state.nearestByNode.get(self.nearestNode)
        matched: bool = False
        self.selected = 0
        while self.selected < self.selection.size():
            target: GDGameLayer = self.selection.get(self.selected)
            result.consider(target)
            if nearest is None or nearest is target or java_predicate(nearest, "isDestroyed") or java_predicate(target, "isDestroyed"):
                self.selected += 1; continue
            dx: float = target.gdObject.CenterX() - nearest.gdObject.CenterX()
            dy: float = target.gdObject.CenterY() - nearest.gdObject.CenterY()
            if self.inverted != (math.hypot(dx, dy) < self.n(2)):
                result.include(target)
                matched = True
            self.selected += 1
        return matched
    

    def withNearestNode(self, node: int) -> GDInstruction:
        self.nearestNode = node
        return self
    

    def withObjectSlot(self, slot: int) -> GDInstruction:
        self.objectSlot = slot
        return self
    

    def pick(self, picked: list[GDGameLayer], layer: GDGameLayer) -> None:
        if self.objectSlot >= 0 and self.objectSlot < len(picked):
            picked[self.objectSlot] = layer
    

    # throws Exception
    def objects(self, name: str, index: int, picked: list[GDGameLayer]) -> bool:
        from java.util.ArrayList import ArrayList
        sceneIndex: bool = index >= 0 and java_equals(name, self.pointerSelection) and not (java_predicate(name, "isEmpty"))
        if isinstance(self.arguments.get(name), GDGameLayer):
            self.selection.add(self.arguments.get(name))
        elif sceneIndex:
            self.collectScene(name, self.selection)
        else:
            self.collect(name, self.selection)
        if (java_equals(self.type_, "VarObjet") and (".Variable(" in self.p(3)) and not (self.p(3).startswith((name if name is not None else "null") + "."))) or self.platformCollisionSelection or java_equals(self.type_, "Raycast") or java_equals(self.type_, "RaycastToPosition") or java_equals(self.type_, "CollisionPoint") or java_equals(self.type_, "PickRandomInstance") or java_equals(self.type_, "AjoutHasard") or self.type_.startswith("ObjectStack::Contains") or java_equals(self.type_, "ObjectStack::HasOnTop"):
            pass
        elif self.objectSlot >= 0 and self.objectSlot < len(picked):
            layer: GDGameLayer = picked[self.objectSlot]
            if layer is not None and len(self.instanceFilters) > 0 and java_equals(name, layer.gdObject.name) and not (self.selection.contains(layer)):
                return False
            if layer is not None and (java_equals(name, layer.gdObject.name) or self.selection.contains(layer)):
                self.selection.clear()
                self.selection.add(layer)
        else:
            for layer in picked:
                if layer is not None and len(self.instanceFilters) > 0 and java_equals(name, layer.gdObject.name) and not (self.selection.contains(layer)):
                    return False
                if layer is not None and (java_equals(name, layer.gdObject.name) or self.selection.contains(layer)):
                    self.selection.clear()
                    self.selection.add(layer)
                    break
        if self.createdOrbitTarget and index < 0 and self.selection.size() > 1:
            self.selection.subList(0, (_jw if (_jw := self.selection.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
        if index >= 0:
            if index >= self.selection.size():
                self.selection.clear()
            else:
                layer: GDGameLayer = self.selection.get(index)
                self.selection.clear()
                if not (sceneIndex) or self.state.overPointer(layer, self.util.MouseX(), self.util.MouseY()):
                    self.selection.add(layer)
                    if sceneIndex:
                        for node in self.instanceFilters:
                            self.state.picks(node).restrict(self.selection)
        if self.behaviorAction:
            action: GDExtensionExpression = self.behaviorExpressions.get(self.type_)
            for i in range(0, self.selection.size()):
                self.selected = i
                action.applyTo(self, self.selection.get(i), self.healthDefaults)
            return True
        if self.pairSelection:
            return self.selectPair()
        if self.resultNode >= 0 and (java_equals(self.type_, "Physics2::Collision") or java_equals(self.type_, "Physics2::CollisionStarted")):
            return self.selectPhysicsPairs()
        if java_equals(self.type_, "NoneCollide") or java_equals(self.type_, "AllCollide") or (java_equals(self.type_, "CollisionNP") and self.resultNode >= 0):
            return self.collisionSelection(picked)
        if java_equals(self.type_, "CollisionNP"):
            return self.colliding(picked)
        if java_equals(self.type_, "RaycastToPosition") or java_equals(self.type_, "Raycast"):
            if self.resultNode >= 0:
                self.state.picks(self.resultNode).reset()
            return self.raycast(picked)
        if self.resultNode >= 0 or java_equals(self.type_, "PickRandomInstance") or java_equals(self.type_, "AjoutHasard") or java_equals(self.type_, "EstTourne"):
            matches: GDInstanceSelection = self.state.picks(self.resultNode)
            matches.reset()
            if java_equals(self.type_, "PickRandomInstance") or java_equals(self.type_, "AjoutHasard"):
                chosen: bool = matches.choose(self.selection, self.state.instanceRandom)
                if chosen and not (self.inverted):
                    matches.restrict(self.selection)
                    self.pick(picked, self.selection.get(0))
                return self.inverted != chosen
            if java_equals(self.type_, "EstTourne"):
                targets: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(1), targets)
                return matches.facing(self.selection, targets, self.n(2), self.inverted)
            found: bool = False
            self.selected = 0
            while self.selected < self.selection.size():
                layer: GDGameLayer = self.selection.get(self.selected)
                matches.consider(layer)
                if not (java_predicate(layer, "isDestroyed")) and self.inverted != self.test(layer):
                    matches.include(layer)
                    if not (found):
                        if java_equals("CollisionPoint", self.type_):
                            self.pick(picked, layer)
                        self.pick(self.createSource, layer)
                    found = True
                self.selected += 1
            return found
        if java_equals(self.type_, "PickNearest"):
            self.state.nearestByNode.remove(self.nearestNode)
            if java_predicate(self.selection, "isEmpty"):
                return False
            x: float = self.n(1)
            y: float = self.n(2)
            nearest: GDGameLayer = self.selection.get(0)
            best: float = math.hypot(nearest.gdObject.CenterX() - x, nearest.gdObject.CenterY() - y)
            for candidate in self.selection:
                distance: float = math.hypot(candidate.gdObject.CenterX() - x, candidate.gdObject.CenterY() - y)
                if (distance > best if self.inverted else distance < best):
                    nearest = candidate
                    best = distance
            self.pick(picked, nearest)
            if self.nearestNode >= 0:
                self.state.nearestByNode.put(self.nearestNode, nearest)
            return True
        if self.nearestNode >= 0 and self.selection.contains(self.state.nearestByNode.get(self.nearestNode)):
            self.selection.clear()
            self.selection.add(self.state.nearestByNode.get(self.nearestNode))
        if java_equals(self.type_, "PickedInstancesCount"):
            return self.inverted != self.matches(self.pickedCount(name, self.selection), 1)
        action: bool = (self.type_.startswith("LevelSelector::LevelSelector::") and not (self.type_.endswith("::IsAnyLevelChosen"))) or self.orbitDefaults is not GDInstruction.NO_ORBIT or java_equals(self.type_, "ObjectStack::ObjectStack::AddOnTop") or java_equals(self.type_, "ObjectStack::ObjectStack::Remove") or java_equals(self.type_, "ObjectStack::ObjectStack::Clear") or self.type_.startswith("Recolorizer::") or java_equals(self.type_, "PlayingCard::PlayingCard::SetCardId") or java_equals(self.type_, "GamepadTester::GamepadTester::SetPlayerId") or java_equals(self.type_, "CancellableDraggable::CancellableDraggable::CancelLastDragging") or java_equals(self.type_, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") or java_equals(self.type_, "Sticker::Sticker::Unstick") or java_equals(self.type_, "ObjectStack::ObjectStack::MoveInto") or java_equals(self.type_, "ObjectStack::ObjectStack::Shuffle") or java_equals(self.type_, "ThreeDFlip::ThreeDFlip::Flip") or java_equals(self.type_, "Territory::Territory::Initialize") or java_equals(self.type_, "PathPainter::PathPainter::Abort") or java_equals(self.type_, "PathPainter::PathPainter::Reset") or java_equals(self.type_, "PathPainter::PathPainter::DrawPathOnField") or java_equals(self.type_, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") or (self.type_.startswith("Turret::Turret::") and not (java_equals(self.type_, "Turret::Turret::IsMoving"))) or java_equals(self.type_, "ThreeDFlip::ThreeDFlip::FlipToSecond") or (self.type_.startswith("Flash::Flash") and not (self.type_.endswith("::IsFlashing"))) or java_equals(self.type_, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") or self.type_.startswith("VideoAction::") or java_equals(self.type_, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") or java_equals(self.type_, "ObjectSpawner::ObjectSpawner::SpawnObject") or (self.type_.startswith("MarchingSquares::MarchingSquaresBehavior::") and not (self.type_.endswith("::ContainsPoint")) and not (self.type_.endswith("::CheckFieldValue")) and not (self.type_.endswith("::CheckFillOutside"))) or self.type_.startswith("PrimitiveDrawing::") or (self.type_.startswith("Physics2::Add") and ("Joint" in self.type_)) or java_equals(self.type_, "Physics2::SetFixedRotation") or java_equals(self.type_, "Physics2::SetDynamic") or java_equals(self.type_, "Physics2::ApplyImpulse") or java_equals(self.type_, "Physics2::ApplyForceTowardPosition") or java_equals(self.type_, "Physics2::SetStatic") or java_equals(self.type_, "Physics2::LinearVelocityX") or java_equals(self.type_, "Physics2::LinearVelocityY") or java_equals(self.type_, "Physics2::LinearVelocityAngle") or java_equals(self.type_, "Physics2::LinearDamping") or java_equals(self.type_, "Physics2::ApplyForce") or java_equals(self.type_, "Physics2::ApplyImpulseTowardPosition") or java_equals(self.type_, "Physics2::ApplyPolarImpulse") or java_equals(self.type_, "Physics2::ApplyPolarForce") or java_equals(self.type_, "Physics2::ApplyTorque") or java_equals(self.type_, "ModVarObjet") or java_equals(self.type_, "OpacityCapability::OpacityBehavior::SetValue") or java_equals(self.type_, "Player::PlayerBehavior::PutBomb") or java_equals(self.type_, "Player::PlayerBehavior::AllowToWalkOnBomb") or java_equals(self.type_, "Player::PlayerBehavior::SeparateFromBomb") or java_equals(self.type_, "PauseObjectTimer") or java_equals(self.type_, "UnPauseObjectTimer") or java_equals(self.type_, "RemoveObjectTimer") or java_equals(self.type_, "Delete") or java_equals(self.type_, "ResetObjectTimer") or java_equals(self.type_, "SetNumberObjectVariable") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectPositionTween2") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectOpacityTween2") or java_equals(self.type_, "Tween::AddObjectOpacityTween") or java_equals(self.type_, "Tween::AddObjectScaleTween") or java_equals(self.type_, "Tween::AddObjectAngleTween") or java_equals(self.type_, "Tween::AddObjectPositionTween") or java_equals(self.type_, "Tween::AddObjectPositionXTween") or java_equals(self.type_, "Tween::AddObjectPositionYTween") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectPositionXTween2") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectPositionYTween2") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectScaleTween2") or java_equals(self.type_, "SetCenter") or java_equals(self.type_, "SetCenterX") or java_equals(self.type_, "SetCenterY") or java_equals(self.type_, "FlippableCapability::FlippableBehavior::FlipY") or java_equals(self.type_, "FlippableCapability::FlippableBehavior::FlipX") or java_equals(self.type_, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") or java_equals(self.type_, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") or java_equals(self.type_, "ActivateBehavior") or self.type_.startswith("TopDownMovementBehavior::Simulate") or java_equals(self.type_, "AdvancedJump::HorizontalDash::SimulateDashKey") or java_equals(self.type_, "AdvancedJump::DiveDash::SimulateDiveKey") or self.type_.startswith("HedgehogPlatformer::HedgehogCharacter::Simulate") or java_equals(self.type_, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") or java_equals(self.type_, "PlatformBehavior::SimulateLeftKey") or java_equals(self.type_, "PlatformBehavior::SimulateRightKey") or java_equals(self.type_, "PlatformBehavior::SimulateJumpKey") or java_equals(self.type_, "PlatformBehavior::SimulateUpKey") or java_equals(self.type_, "PlatformBehavior::SimulateDownKey") or java_equals(self.type_, "PlatformBehavior::SimulateLadderKey") or java_equals(self.type_, "TextContainerCapability::TextContainerBehavior::SetValue") or java_equals(self.type_, "TextInput::TextInputObject::SetText") or java_equals(self.type_, "TextObject::String") or java_equals(self.type_, "EnableEffect") or java_equals(self.type_, "SetEffectStringParameter") or java_equals(self.type_, "SetEffectDoubleParameter") or java_equals(self.type_, "SnapToGrid::SnapObjectToVirtualGrid") or java_equals(self.type_, "SetStringObjectVariable") or java_equals(self.type_, "SetBooleanObjectVariable") or java_equals(self.type_, "SetObjectVariableAsBoolean") or java_equals(self.type_, "Sticker::Sticker::Stick") or java_equals(self.type_, "ToggleObjectVariableAsBoolean") or java_equals(self.type_, "PushStringToObjectVariable") or java_equals(self.type_, "PushNumberToObjectVariable") or java_equals(self.type_, "ObjectVariableRemoveAt") or java_equals(self.type_, "PlatformBehavior::SetCanJump") or java_equals(self.type_, "PlatformBehavior::JumpSpeed") or java_equals(self.type_, "PlatformBehavior::SimulateControl") or java_equals(self.type_, "PlatformBehavior::JumpSustainTime") or java_equals(self.type_, "PlatformBehavior::Gravity") or java_equals(self.type_, "PlatformBehavior::MaxFallingSpeed") or java_equals(self.type_, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") or java_equals(self.type_, "PlatformerTrajectory::PlatformerEvaluator::DrawJump") or java_equals(self.type_, "SetX") or java_equals(self.type_, "SetY") or java_equals(self.type_, "Show") or java_equals(self.type_, "Hide") or java_equals(self.type_, "BehaviorRemapper::RemapForPlatformer::SetCustom") or java_equals(self.type_, "PauseAnimation") or java_equals(self.type_, "PlayAnimation") or java_equals(self.type_, "AnimatableCapability::AnimatableBehavior::PauseAnimation") or java_equals(self.type_, "AnimatableCapability::AnimatableBehavior::PlayAnimation") or java_equals(self.type_, "BBText::SetWrappingWidth") or java_equals(self.type_, "BBText::SetColor") or java_equals(self.type_, "TextObject::Text::SetFontSize") or java_equals(self.type_, "TextObject::Scale") or java_equals(self.type_, "TextObject::WrappingWidth") or java_equals(self.type_, "ResourceBar::ResourceBar::SetValue") or java_equals(self.type_, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") or java_equals(self.type_, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") or java_equals(self.type_, "Tween::StopTween") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectVariableTween3") or java_equals(self.type_, "Tween::TweenBehavior::AddObjectOpacityTween3") or (self.type_.startswith("AbilityBar::AbilityBar::") and not (self.type_.endswith("::WasTriggered"))) or java_equals(self.type_, "ScoreCounter::ScoreCounter::SetScore") or java_equals(self.type_, "PanelSpriteButton::PanelSpriteButton::SetLabelText") or java_equals(self.type_, "PanelSpriteButton::PanelSpriteButton::SetOpacity") or java_equals(self.type_, "PanelSpriteButton::PanelSpriteButton::Activate") or java_equals(self.type_, "TopDownMovementBehavior::MaxSpeed") or java_equals(self.type_, "TopDownMovementBehavior::Deceleration") or self.type_.startswith("TileMap::Set") or java_equals(self.type_, "TopDownMovementBehavior::IgnoreDefaultControls") or java_equals(self.type_, "ChangeLayer") or java_equals(self.type_, "ChangeScaleWidth") or java_equals(self.type_, "ChangeScaleHeight") or java_equals(self.type_, "SetXY") or java_equals(self.type_, "MettreXY") or java_equals(self.type_, "MettreX") or java_equals(self.type_, "MettreY") or java_equals(self.type_, "Health::Health::Hit") or java_equals(self.type_, "Health::Health::SetHealth") or java_equals(self.type_, "MagneticEffect::MagneticEffect::Attraction") or java_equals(self.type_, "MagneticEffect::MagneticEffect::StopAttraction") or (self.type_.startswith("RectangleMovement::RectangleMovement::") and not (("::Is" in self.type_))) or java_equals(self.type_, "CurvedMovement::SpeedPathMovement::SetPath") or java_equals(self.type_, "CurvedMovement::SpeedPathMovement::SetPositionOnPath") or java_equals(self.type_, "CurvedMovement::SpeedPathMovement::AccelarateAt") or java_equals(self.type_, "AddForceVers") or java_equals(self.type_, "AddForceTowardObject") or java_equals(self.type_, "PutAroundPosition") or java_equals(self.type_, "PutAroundObject") or java_equals(self.type_, "AddForceAL") or java_equals(self.type_, "AddForceXY") or java_equals(self.type_, "ChangeScale") or java_equals(self.type_, "ChangePlan") or java_equals(self.type_, "SetZOrder") or java_equals(self.type_, "AnimatableCapability::AnimatableBehavior::SetSpeedScale") or java_equals(self.type_, "SpineObject::SpineObject::SetAnimation") or java_equals(self.type_, "ChangeAnimationSpeedScale") or java_equals(self.type_, "PlatformBehavior::MaxSpeed") or java_equals(self.type_, "FlipX") or java_equals(self.type_, "AnimatableCapability::AnimatableBehavior::SetName") or self.type_.startswith("Bounce::Bounce::BounceOff") or java_equals(self.type_, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") or java_equals(self.type_, "DraggablePhysics::DraggablePhysics::SetMaxForce") or java_equals(self.type_, "DraggablePhysics::DraggablePhysics::SetMouseButton") or java_equals(self.type_, "DraggablePhysics::DraggablePhysics::SetFrequency") or java_equals(self.type_, "DraggablePhysics::DraggablePhysics::SetDamping") or java_equals(self.type_, "DraggablePhysics::DraggablePhysics::ReleaseDrag") or java_equals(self.type_, "PanelSpriteSlider::PanelSpriteSlider::SetValue") or java_equals(self.type_, "PanelSpriteSlider::PanelSpriteSlider::Activate") or java_equals(self.type_, "ScalableCapability::ScalableBehavior::SetX") or java_equals(self.type_, "ScalableCapability::ScalableBehavior::SetY") or java_equals(self.type_, "ResizableCapability::ResizableBehavior::SetWidth") or java_equals(self.type_, "ResizableCapability::ResizableBehavior::SetHeight") or java_equals(self.type_, "FaceForward::FaceForward::SetRotationSpeed") or java_equals(self.type_, "Checkbox::Checkbox::SetChecked") or java_equals(self.type_, "DraggableSliderControl::DraggableSliderControl::SetValue") or java_equals(self.type_, "DraggableSliderControl::DraggableSliderControl::SetValueMax") or java_equals(self.type_, "BitmapText::SetTint") or java_equals(self.type_, "BitmapText::BitmapTextObject::SetText") or java_equals(self.type_, "BitmapText::BitmapTextObject::SetOpacity") or java_equals(self.type_, "ScalableCapability::ScalableBehavior::SetValue") or java_equals(self.type_, "ChangeColor") or java_equals(self.type_, "Opacity") or java_equals(self.type_, "Rotate") or java_equals(self.type_, "RotateTowardPosition") or java_equals(self.type_, "TourneVersPos") or java_equals(self.type_, "TourneVers") or java_equals(self.type_, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") or java_equals(self.type_, "RotateTowardAngle") or java_equals(self.type_, "TiledUnitsBar::TiledUnitsBar::SetValue") or java_equals(self.type_, "TiledSpriteObject::Width") or java_equals(self.type_, "TiledSpriteObject::SetOpacity") or java_equals(self.type_, "TiledSpriteObject::XOffset") or java_equals(self.type_, "TiledSpriteObject::YOffset") or java_equals(self.type_, "SeparateFromObjects") or java_equals(self.type_, "AddForceTowardPosition") or java_equals(self.type_, "PathfindingBehavior::MaxSpeed") or java_equals(self.type_, "PathfindingBehavior::SetDestination") or java_equals(self.type_, "NavMeshPathfinding::MoveTo") or java_equals(self.type_, "CharacterMovement::ChooseAnimationDirection") or java_equals(self.type_, "DrawPathfinding::DrawPathfinding::DrawPathfinding") or java_equals(self.type_, "SetAngle") or java_equals(self.type_, "ChangeDirection") or java_equals(self.type_, "Arreter") or java_equals(self.type_, "ClearForces") or java_equals(self.type_, "ChangeSprite") or java_equals(self.type_, "ChangeAnimation") or java_equals(self.type_, "SetAnimationName") or java_equals(self.type_, "AnimatableCapability::AnimatableBehavior::SetIndex")
        end: int = self.selection.size()
        self.selected = 0
        while self.selected < end:
            layer: GDGameLayer = self.selection.get(self.selected)
            if action:
                if not (java_predicate(self.buttonFilter, "isEmpty")) and self.buttonInverted == self.buttonMatches(layer, self.buttonFilter):
                    self.selected += 1; continue
                if self.matchesNumbers(layer.gdObject) and self.matchesStrings(layer.gdObject) and self.matchesCaptions(layer):
                    self.change(layer)
            elif self.pointerFilter and not (self.state.overPointer(layer, self.util.MouseX(), self.util.MouseY())):
                self.selected += 1; continue
            elif self.inverted != self.test(layer):
                self.pick(picked, layer)
                return True
            self.selected += 1
        return action
    

    # throws Exception
    def test(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.game.layout.GDObject import GDObject
        if java_equals("GamepadTester::GamepadTester::PlayerId", self.type_):
            return len(layer.gamepadTester) > 0 and self.matches(float(layer.gamepadTester[0].player), 1)
        if java_equals("ResizableCapability::ResizableBehavior::Width", self.type_):
            return self.matches((layer.gdObject.width if layer.strokeSurface is GDStrokeSurface.EMPTY else layer.strokeSurface.width()), 2)
        if java_equals("ResizableCapability::ResizableBehavior::Height", self.type_):
            return self.matches((layer.gdObject.height if layer.strokeSurface is GDStrokeSurface.EMPTY else layer.strokeSurface.height()), 2)
        if self.type_.startswith("PathPainter::PathPainter::"):
            if not (self.state.fieldPaths.containsKey(layer)):
                return False
            path: GDFieldPath = self.state.fieldPaths.get(layer)
            x: float = self.number("CursorX()")
            y: float = self.number("CursorY()")
            if path.step(self.state.frameIndex(), self.state.pointerDown("Left"), x, y):
                path.display(layer, x, y)
            if self.type_.endswith("::HasIntersectionWithBall"):
                fields: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), fields)
                for field in fields:
                    if not (java_predicate(field, "isDestroyed")) and path.intersects(field.field, x, y):
                        return True
                return False
            return path.condition(self.type_)
        anyType: GDObject = layer.gdObject
        if self.type_.startswith("PlayingCard::PlayingCard::Check"):
            return self.checkCard(layer, self.type_, self.p(1), self.p(2))
        if java_equals("ObjectStack::ObjectStack::CheckHeight", self.type_):
            return float(self.state.stack(layer).size()) == self.n(2)
        if java_equals("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", self.type_):
            return layer.field.contains(self.n(2), self.n(3))
        if java_equals("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", self.type_):
            return layer.field.valueAt(self.n(2), self.n(3)) > self.n(4)
        if java_equals("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", self.type_):
            return layer.field.fillOutside() == self.copySetting(2)
        if java_equals("ToggleSwitch::ToggleSwitch::IsChecked", self.type_):
            return layer.control().checked()
        if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", self.type_):
            return self.state.justSwitched(layer, self.state.checked(layer))
        if java_equals("PanelSpriteButton::PanelSpriteButton::IsActivated", self.type_):
            return self.state.enabled(layer, "ButtonFSM")
        if (self.type_.startswith("ButtonStates::ButtonFSM::") or self.type_.startswith("PanelSpriteButton::PanelSpriteButton::")) and (self.type_.endswith("::IsIdle") or self.type_.endswith("::IsClicked") or self.type_.endswith("::IsPressed") or self.type_.endswith("::IsPressedOutside") or self.type_.endswith("::IsHovered")):
            buttonBehavior: str = ("ButtonFSM" if self.type_.startswith("PanelSpriteButton::") else self.p(1))
            return self.state.enabled(layer, buttonBehavior) and self.buttonMatches(layer, self.type_)
        if java_equals(self.type_, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned"):
            return self.state.spawner(layer).spawned
        if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", self.type_):
            return self.state.checked(layer)
        if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", self.type_):
            return self.state.justSwitched(layer, True)
        if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", self.type_):
            return self.state.justSwitched(layer, False)
        if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", self.type_):
            return java_predicate(layer, "isVisible") and self.state.hovered(layer, self.util.MouseX(), self.util.MouseY())
        if java_equals("DraggablePhysics::DraggablePhysics::IsBeingDragged", self.type_):
            return self.state.physics().dragging(layer)
        if java_equals("MultitouchJoystick::MultitouchJoystick::IsPressed", self.type_) or java_equals("MultitouchJoystick::MultitouchButton::IsPressed", self.type_):
            return self.state.pressing(layer)
        if java_equals("MultitouchJoystick::MultitouchButton::IsReleased", self.type_):
            return self.state.clicked(layer)
        if java_equals("ObjectStack::ObjectStack::Height", self.type_):
            return self.matches(float(self.state.stack(layer).size()), 2)
        if java_equals("ObjectStack::ObjectStack::IsEmpty", self.type_):
            return java_predicate(self.state.stack(layer), "isEmpty")
        if java_equals("ObjectStack::Contains", self.type_) or java_equals("ObjectStack::ContainsAt", self.type_) or java_equals("ObjectStack::HasOnTop", self.type_) or java_equals("ObjectStack::ContainsBetween", self.type_):
            owners: ArrayList[GDGameLayer] = ArrayList()
            self.collect(self.p(1), owners)
            for candidate in self.context:
                if candidate is not None and owners.contains(candidate):
                    owners.clear()
                    owners.add(candidate)
                    break
            interval: bool = java_equals(self.type_, "ObjectStack::ContainsBetween")
            at: bool = java_equals(self.type_, "ObjectStack::ContainsAt")
            low: int = (java_d2i(self.n(4)) if interval or at else 0)
            high: int = (java_d2i(self.n(5)) if interval else (low if at else 2147483647))
            for owner in owners:
                stack: ArrayList[GDGameLayer] = self.state.stack(owner)
                position: int = stack.indexOf(layer)
                if position < 0:
                    continue
                if java_equals(self.type_, "ObjectStack::HasOnTop"):
                    if position == (_jw if (_jw := stack.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                        return True
                elif position >= low and position <= high:
                    return True
            return False
        if java_equals("ThreeDFlip::ThreeDFlip::IsFlipped", self.type_):
            return self.state.flipped(layer)
        if java_equals("AdvancedJump::AdvancedJump::CanCoyoteJump", self.type_):
            return self.state.platforms.canCoyoteJump(layer)
        if java_equals("AbilityBar::AbilityBar::WasTriggered", self.type_):
            return layer.abilities.triggered(self.s(1))
        if java_equals("ScoreCounter::ScoreCounter::Score", self.type_):
            return self.matches(layer.score(), 1)
        if java_equals(self.type_, "Swipe::Swipe::IsDone"):
            gesture: Swipe = self.state.objectSwipe
            gesture.enabled = True
            return gesture.endFrame == self.state.frameIndex() and float((_jw if (_jw := gesture.end - gesture.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)) <= self.swipeSeconds * 1000.0 and gesture.measure("Length") >= self.swipeDistance
        if java_equals("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", self.type_) and self.state.hasViewControl(layer):
            return self.state.draggingControl(layer)
        if self.type_.startswith("RectangleMovement::RectangleMovement::Is"):
            return layer.rectanglePath.matches(java_substring(self.type_, self.type_.rfind(':') + 1))
        if self.type_.startswith("Flash::Flash") and self.type_.endswith("::IsFlashing"):
            kind: str = java_substring(self.type_, 7, self.type_.rfind("::"))
            return self.state.flash(layer, self.p(1), kind, 0.1).running()
        if java_equals(self.type_, "CurvedMovement::SpeedPathMovement::Speed"):
            return self.matches(self.state.curves.speed(layer), 2)
        if java_equals(self.type_, "Player::PlayerBehavior::CanPutBomb"):
            return self.canPutBomb(layer)
        if self.behaviorExpressions.containsKey(self.type_):
            node: GDNode = self.behaviorExpressions.get(self.type_)
            args: list[object] = [None] * (((((len(self.parameters) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            args[1] = layer
            args[2] = self.p(1)
            others: ArrayList[GDGameLayer] = ArrayList()
            for p in range(2, len(self.parameters)):
                self.collect(self.p(p), others)
                args[p + 1] = (self.s(p) if java_predicate(others, "isEmpty") else others.get(0))
            node.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
            result: object = node.getReturnValue()
            if isinstance(result, str) and len(self.parameters) >= 4:
                return GDInstructionOperands.compare(java_compare_to((result), self.s(3)), self.p(2), 0.0)
            if isinstance(result, Number) and len(self.parameters) >= 4 and (java_equals("=", self.p(2)) or java_equals("!=", self.p(2)) or self.p(2).startswith("<") or self.p(2).startswith(">")):
                return self.matches(float((result)), 2)
            return java_equals(True, result)
        switch_value = self.type_
        if switch_value in ("Tween::Exists", "Tween::HasFinished"):
                return self.state.tweens.finished(layer, self.s(2))
        elif switch_value in ("Tween::IsPlaying",):
                return self.state.tweens.playing(layer, self.s(2))
        elif switch_value in ("CompareObjectTimer",):
                return self.matches(self.state.objectSeconds(layer, self.s(1)), 2)
        elif switch_value in ("AnimatableCapability::AnimatableBehavior::Index",):
                return self.matches(float(anyType.animation), 2)
        elif switch_value in ("OpacityCapability::OpacityBehavior::Value",):
                return self.matches(anyType.opacity, 2)
        elif switch_value in ("SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"):
                if not (isinstance(anyType, SoftJoystickInterface)) or not (self.state.pointerDown()):
                    return False
                stick: SoftJoystickInterface = anyType
                if not (self.state.hasPointer(stick.getId())):
                    return False
                stickX: float = stick.StickForceX()
                stickY: float = stick.StickForceY()
                if java_fmax(abs(stickX), abs(stickY)) < 0.1:
                    return False
                if self.type_.endswith("8Way"):
                    vertical: str = ((("Down" if stickY < 0.0 else "Up")) if abs(stickY) > 0.4142 * abs(stickX) else "")
                    horizontal: str = ((("Left" if stickX < 0.0 else "Right")) if abs(stickX) > 0.4142 * abs(stickY) else "")
                    return java_string_call(((vertical if vertical is not None else "null") + (horizontal if horizontal is not None else "null")), "equalsIgnoreCase", self.s(1))
                pushed: str = ((("Left" if stickX < 0.0 else "Right")) if abs(stickX) > abs(stickY) else (("Down" if stickY < 0.0 else "Up")))
                return (pushed.lower() == str(self.s(1)).lower())
        elif switch_value in ("TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround",):
                return self.state.topDown.movingAround(layer, self.n(2), self.n(3))
        elif switch_value in ("TopDownMovementBehavior::IsMoving",):
                return self.state.topDown.moving(layer) or layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 or layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0
        elif switch_value in ("Distance",):
                distanceTargets: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(1), distanceTargets)
                limit: float = self.n(2)
                for otherLayer in distanceTargets:
                    if layer is not otherLayer and not (java_predicate(otherLayer, "isDestroyed")) and math.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit:
                        return True
                return False
        elif switch_value in ("ZOrder", "Plan"):
                return self.matches(float((_jw if (_jw := anyType.zOrder - anyType.placementDepthBase) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1)
        elif switch_value in ("TileMap::TilemapJsonFile",):
                return java_equals(layer.tiledScene.file, self.p(1))
        elif switch_value in ("TileMap::DisplayMode",):
                return java_equals(layer.tiledScene.mode, self.s(1))
        elif switch_value in ("TileMap::LayerIndex",):
                return self.matches(float(layer.tiledScene.index), 1)
        elif switch_value in ("Sprite",):
                return self.matches(layer.getIndexedAnimationInterface().getFrame(), 1)
        elif switch_value in ("PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround",):
                return self.state.paths.movingAround(layer, self.n(2), self.n(3))
        elif switch_value in ("PathfindingBehavior::Speed",):
                return self.matches(self.state.paths.speed(layer), 2)
        elif switch_value in ("BehaviorActivated",):
                return self.state.enabled(layer, self.p(1))
        elif switch_value in ("CharacterMovement::IsMoving",):
                return self.state.topDown.moving(layer) or self.state.enabled(layer, self.p(2)) and self.state.navigation.distanceSquared(layer) > 9
        elif switch_value in ("NavMeshPathfinding::DestinationReached",):
                return self.state.navigation.reached(layer)
        elif switch_value in ("NavMeshPathfinding::PathFound",):
                return self.state.navigation.found(layer)
        elif switch_value in ("Physics2::IsSleeping",):
                return self.state.physics().sleeping(layer)
        elif switch_value in ("Physics2::JointFirstObject",):
                return self.state.physics().firstJointBody(layer, java_d2i(self.n(2)))
        elif switch_value in ("PathfindingBehavior::PathFound",):
                return self.state.paths.found(layer)
        elif switch_value in ("ScalableCapability::ScalableBehavior::X",):
                return self.matches(anyType.scaleX, 2)
        elif switch_value in ("ScalableCapability::ScalableBehavior::Y",):
                return self.matches(anyType.scaleY, 2)
        elif switch_value in ("ResizableCapability::ResizableBehavior::Width",):
                return self.matches(float(anyType.width), 2)
        elif switch_value in ("ResizableCapability::ResizableBehavior::Height",):
                return self.matches(float(anyType.height), 2)
        elif switch_value in ("ScaleWidth",):
                return self.matches(anyType.scaleX, 1)
        elif switch_value in ("BBText::IsWrappingWidth",):
                return self.matches(float(layer.textStyle().wrap), 1)
        elif switch_value in ("Video::ToggleRequested",):
                if True:
                    if not (self.state.overPointer(layer, self.util.MouseX(), self.util.MouseY())):
                        return anyType.video.toggleRequested(False)
                    if self.state.held("Space"):
                        return anyType.video.toggleRequested(True)
                    if not (self.state.pointerReleased("Left")):
                        return anyType.video.toggleRequested(False)
                    videoControls: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(1), videoControls)
                    for button in videoControls:
                        if self.state.clicked(button):
                            return anyType.video.toggleRequested(True)
                    self.collect(self.p(2), videoControls)
                    for control in videoControls:
                        if self.state.clicked(control):
                            return anyType.video.toggleRequested(False)
                    return anyType.video.toggleRequested(self.state.clicked(layer))
        elif switch_value in ("Video::WasPlaying",):
                return anyType.video.wasPlaying()
        elif switch_value in ("Video::WasPaused",):
                return not (anyType.video.wasPlaying())
        elif switch_value in ("Video::Play",):
                return anyType.video.playing()
        elif switch_value in ("Video::Pause",):
                return not (anyType.video.playing())
        elif switch_value in ("Video::Mute",):
                return anyType.video.muted()
        elif switch_value in ("Video::Loop",):
                return anyType.video.looping()
        elif switch_value in ("Video::Volume",):
                return self.matches(anyType.video.volume(), 1)
        elif switch_value in ("Video::CurrentTime",):
                return self.matches(anyType.video.time(), 1)
        elif switch_value in ("Opacity", "CompareOpacity", "TextObject::Opacity"):
                return self.matches(anyType.opacity, 1)
        elif switch_value in ("PosX",):
                return self.matches(anyType.X(), 1)
        elif switch_value in ("PosY",):
                return self.matches(anyType.Y(), 1)
        elif switch_value in ("ObjectVariableChildCount",):
                return self.matches(self.variables.count(anyType, self.structurePath(self.p(1))), 2)
        elif switch_value in ("BooleanObjectVariable",):
                booleanPath: str = (self.structurePath(self.p(1)) if ("[" in self.p(1)) else self.p(1))
                return (self.variables.has(anyType, booleanPath) and java_equals(True, self.variables.get(anyType, booleanPath))) == (str(self.p(2)).lower() == "true")
        elif switch_value in ("ObjectVariableAsBoolean",):
                return java_equals(True, self.variables.get(anyType, self.p(1))) == (str(self.p(2)).lower() == "true")
        elif switch_value in ("TextInput::TextInputObject::Focused",):
                return java_predicate(layer.getDimensionalBehavior().getAnimationBehavior(), "hasFocus")
        elif switch_value in ("CompareObjectText", "TextInput::TextInputObject::Text"):
                return GDInstructionOperands.compare(java_compare_to(layer.Text(), self.s(2)), self.p(1), 0.0)
        elif switch_value in ("TextContainerCapability::TextContainerBehavior::Value",):
                return GDInstructionOperands.compare(java_compare_to(layer.Text(), self.s(3)), self.p(2), 0.0)
        elif switch_value in ("VarObjet",):
                if (".Variable(" in self.p(3)) or isinstance(self.variables.get(anyType, self.p(1)), str):
                    return self.matches(self.numericVariable(anyType, self.p(1)), 2)
                objectNumber: object = self.variables.get(anyType, self.p(1))
                return self.matches((float((objectNumber)) if isinstance(objectNumber, Number) else 0), 2)
        elif switch_value in ("NumberObjectVariable",):
                objectNumber: object = self.variables.get(anyType, self.p(1))
                return self.matches((float((objectNumber)) if isinstance(objectNumber, Number) else 0), 2)
        elif switch_value in ("StringObjectVariable",):
                value: str = (str(self.variables.get(anyType, self.p(1))) if self.variables.has(anyType, self.p(1)) else "")
                return GDInstructionOperands.compare(java_compare_to(value, self.s(3)), self.p(2), 0.0)
        elif switch_value in ("IsEffectEnabled",):
                effect: str = self.s(1)
                return anyType.hasEffect(effect) and not (java_equals("false", self.state.effects(layer).get(effect)))
        elif switch_value in ("Checkbox::Checkbox::IsChecked",):
                return layer.control().checked()
        elif switch_value in ("PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged",):
                return self.state.enabled(layer, "PanelSpriteSlider") and self.state.pressing(layer)
        elif switch_value in ("LevelSelector::LevelSelector::IsAnyLevelChosen",):
                return layer.selector.chosen > 0
        elif switch_value in ("TopDownMovementBehavior::XVelocity",):
                return self.matches(self.state.topDown.velocity(layer, True), 2)
        elif switch_value in ("TopDownMovementBehavior::YVelocity",):
                return self.matches(self.state.topDown.velocity(layer, False), 2)
        elif switch_value in ("Visible",):
                return java_predicate(layer, "isVisible")
        elif switch_value in ("Invisible",):
                return not (java_predicate(layer, "isVisible"))
        elif switch_value in ("Arret",):
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 and layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 and layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0
        elif switch_value in ("Animation",):
                return self.matches(float(anyType.animation), 1)
        elif switch_value in ("PlatformBehavior::CanJump",):
                return self.state.platforms.canJump(layer)
        elif switch_value in ("PlatformBehavior::IsJumping",):
                return self.state.platforms.jumping(layer)
        elif switch_value in ("Turret::Turret::IsMoving",):
                return layer.gdObject.turret(self.p(1)).moving()
        elif switch_value in ("PlatformBehavior::IsMoving",):
                return self.state.platforms.moving(layer)
        elif switch_value in ("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle",):
                return self.state.platforms.movingEvenALittle(layer)
        elif switch_value in ("PlatformBehavior::IsFalling",):
                return self.state.platforms.falling(layer)
        elif switch_value in ("PlatformBehavior::IsOnLadder",):
                return self.state.platforms.onLadder(layer)
        elif switch_value in ("PlatformBehavior::IsOnFloor",):
                return self.state.platforms.grounded(layer)
        elif switch_value in ("PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked"):
                return self.state.clicked(layer)
        elif switch_value in ("ObjectTimerPaused",):
                return self.state.objectTimerPaused(layer, self.s(1))
        elif switch_value in ("ObjectTimer",):
                return self.state.objectTimerReached(layer, self.s(1), self.n(2))
        elif switch_value in ("ButtonStates::ButtonFSM::IsHovered",):
                return self.state.hovered(layer, self.util.MouseX(), self.util.MouseY())
        elif switch_value in ("PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed"):
                return self.state.pressing(layer)
        elif switch_value in ("FlippableCapability::FlippableBehavior::FlippedX",):
                return anyType.scaleX < 0.0
        elif switch_value in ("FlippableCapability::FlippableBehavior::FlippedY",):
                return anyType.scaleY < 0.0
        elif switch_value in ("HasNoForces",):
                return self.state.eventForces.speed(layer) == 0 and java_predicate(layer, "isMovingX") == 0 and java_predicate(layer, "isMovingY") == 0
        elif switch_value in ("DraggableBehavior::Dragged",):
                return self.state.dragging(layer, self.p(1))
        elif switch_value in ("CancellableDraggable::CancellableDraggable::DraggingIsCancelled",):
                return self.state.dragCancelled(layer)
        elif switch_value in ("DraggableBehavior::Dropped",):
                return self.state.dropped(layer)
        elif switch_value in ("Physics2::IsStatic",):
                return self.state.physics().stationary(layer)
        elif switch_value in ("Physics2::LinearVelocityLength",):
                return self.matches(math.hypot(self.state.physics().velocity(layer, True), self.state.physics().velocity(layer, False)), 2)
        elif switch_value in ("Physics2::CollisionStarted", "Physics2::Collision"):
                colliders: ArrayList[GDGameLayer] = ArrayList()
                self.collect(self.p(2), colliders)
                return (lambda _jvr: getattr(_jvr, "touching_j3_1", _jvr.touching))(self.state.physics())(layer, colliders, java_equals("Physics2::CollisionStarted", self.type_))
        elif switch_value in ("CollisionPoint",):
                return self.state.platforms.contains(layer, (_jw if (_jw := java_round(self.n(1) + self.originX * abs(anyType.scaleX))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(self.n(2) + self.originY * abs(anyType.scaleY))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        elif switch_value in ("SpineObject::SpineObject::Animation",):
                return GDInstructionOperands.compare(anyType.animationMixingDuration, self.p(1), self.n(2))
        elif switch_value in ("AnimatableCapability::AnimatableBehavior::Name",):
                return GDInstructionOperands.compare(java_compare_to(anyType.getAnimationFromIndex(anyType.animation), self.s(3)), self.p(2), 0.0)
        elif switch_value in ("AnimationName",):
                return java_equals(self.s(1), anyType.getAnimationFromIndex(anyType.animation))
        elif switch_value in ("SourisSurObjet", "IsCursorOnObject"):
                return self.state.hovered(layer, self.util.MouseX(), self.util.MouseY())
        elif switch_value in ("AnimatableCapability::AnimatableBehavior::HasAnimationEnded",):
                return layer.singleFrameEnded() or java_predicate(layer, "hasAnimationEnded")
        elif switch_value in ("AnimationEnded", "AnimationEnded2"):
                return java_predicate(layer, "hasAnimationEnded")
        elif switch_value in ("AngleOfDisplacement", "IsTotalForceAngleAround"):
                vx: float = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                vy: float = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                angle: float = (self.state.eventForces.angle(layer) if self.state.eventForces.speed(layer) > 0 else math.degrees(math.atan2(vy, vx)))
                if java_equals("AngleOfDisplacement", self.type_):
                    return abs(self.n(1) - ((angle + 360.0 if angle < 0.0 else angle))) < self.n(2) / 2.0
                return GDInstruction.around(angle, self.n(1), self.n(2))
        else:
                return self.matches(GDInstructionOperands.property(anyType, self.type_), 1)
    

    @staticmethod
    def around(angle: float, target: float, tolerance: float) -> bool:
        return abs(math.IEEEremainder(angle - target, 360)) <= tolerance
    

    # throws Exception
    def centerPosition(self, position: int, size: int, op: int) -> int:
        center: float = float(position) + float(size) * 0.5
        value: float = self.n((_jw if (_jw := op + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        switch_value = self.p(op)
        if switch_value in ("+",):
                return (_jw if (_jw := position + java_d2i(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        elif switch_value in ("-",):
                return (_jw if (_jw := position - java_d2i(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        elif switch_value in ("*",):
                return java_d2i((center * value - float(size) * 0.5))
        elif switch_value in ("/",):
                return (position if value == 0.0 else java_d2i(((center / value if value else java_fdiv(center, value)) - float(size) * 0.5)))
        else:
                return java_d2i((value - float(size) * 0.5))
    

    # throws Exception
    def reflect(self, factory: GDExtensionObjectList) -> bool:
        from java.util.HashMap import HashMap
        self.collect(self.p(5), self.selection)
        if java_predicate(self.selection, "isEmpty"):
            return False
        surface: int = self.selection.get(0).getYP()
        self.collect(self.p(2), self.selection)
        self.selected = 0
        while self.selected < self.selection.size():
            source: GDGameLayer = self.selection.get(self.selected)
            if java_predicate(source, "isDestroyed"):
                self.selected += 1; continue
            if not (self.state.reflections.containsKey(source)):
                self.state.reflections.put(source, HashMap())
            copies: HashMap[str, GDGameLayer] = self.state.reflections.get(source)
            target: str = self.p(1)
            x: int = source.getXP()
            y: int = (_jw if (_jw := 2 * surface) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - source.getYP() - source.gdObject.height + java_d2i(self.n(3))
            if not (copies.containsKey(target)) or java_predicate(copies.get(target), "isDestroyed"):
                copies.put(target, factory.create(self.state, x, y, self.s(7)))
            mirror: GDGameLayer = copies.get(target)
            if java_equals("yes", self.p(8)) or java_equals("true", self.p(8)):
                mirror.setDestroyed(True)
                copies.remove(target)
                self.selected += 1; continue
            mirror.setVisible(java_predicate(source, "isVisible") and y >= source.getYP() + self.n(9))
            mirror.reflect(source, x, y, java_d2i(self.n(4)))
            self.selected += 1
        return True
    

    # throws Exception
    def bounce(self, layer: GDGameLayer) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        obstacles: ArrayList[GDGameLayer] = ArrayList()
        self.collect(self.p(2), obstacles)
        for obstacle in obstacles:
            if obstacle is layer or java_predicate(obstacle, "isDestroyed"):
                continue
            if obstacle.field is not GDMarchingField.EMPTY:
                shift: list[float] = [0.0] * (2)
                if not (GDInstruction.fieldContact(obstacle.field, layer, shift)):
                    continue
                horizontal: bool = shift[0] != 0.0
                sign: int = (-1 if ((shift[0] if horizontal else shift[1])) < 0.0 else 1)
                if horizontal:
                    value: int = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint((_jw if (_jw := sign * (_jw if (_jw := (lambda _ja: _ja if _ja == -9223372036854775808 else abs(_ja))(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                else:
                    value: int = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint((_jw if (_jw := sign * (_jw if (_jw := (lambda _ja: _ja if _ja == -9223372036854775808 else abs(_ja))(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.state.eventForces.reflect(layer, horizontal, sign)
                layer.setPosition(layer.getXP() + java_d2i(shift[0]), layer.getYP() + java_d2i(shift[1]), layer.getZP())
                setattr(layer.gdObject, "forceAngle", layer.linearVelocityAngle())
                layer.updateGDObject(0)
                break
            if obstacle.gdObject.orbitSurface and layer.gdObject.Angle() == 0 and self.state.eventForces.speed(layer) > 0 and java_equals(self.type_, "Bounce::Bounce::BounceOff"):
                contact: list[float] = [0.0] * (3)
                if not (GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)):
                    continue
                self.state.eventForces.reflectNormal(layer, contact[0], contact[1])
                layer.setPosition(layer.getXP() + (_jw if (_jw := java_round(contact[0] * contact[2])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getYP() + (_jw if (_jw := java_round(contact[1] * contact[2])) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
                layer.updateGDObject(0)
                break
            dx: int = min(layer.getX2(), obstacle.getX2()) - max(layer.getXP(), obstacle.getXP())
            dy: int = min(layer.getY2(), obstacle.getY2()) - max(layer.getYP(), obstacle.getYP())
            if dx < 0 or dy < 0:
                continue
            horizontal: bool = self.type_.endswith("Horizontally") or (not (self.type_.endswith("Vertically")) and dx < dy)
            x: int = layer.getXP()
            y: int = layer.getYP()
            if horizontal:
                sign: int = (-1 if x + layer.getX2() < obstacle.getXP() + obstacle.getX2() else 1)
                value: int = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint((_jw if (_jw := sign * (_jw if (_jw := (lambda _ja: _ja if _ja == -9223372036854775808 else abs(_ja))(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.state.eventForces.reflect(layer, True, sign)
                layer.setPosition((_jw if (_jw := x + sign * (dx + 1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, layer.getZP())
            else:
                sign: int = (-1 if y + layer.getY2() < obstacle.getYP() + obstacle.getY2() else 1)
                value: int = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint((_jw if (_jw := sign * (_jw if (_jw := (lambda _ja: _ja if _ja == -9223372036854775808 else abs(_ja))(value)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.state.eventForces.reflect(layer, False, sign)
                layer.setPosition(x, (_jw if (_jw := y + sign * (dy + 1)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            setattr(layer.gdObject, "forceAngle", layer.linearVelocityAngle())
            layer.updateGDObject(0)
            break
    

    # throws Exception
    def speedValue(self, current: float, operator: int) -> float:
        operand: float = self.n((_jw if (_jw := operator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        switch_value = self.p(operator)
        if switch_value in ("+",):
                return current + operand
        elif switch_value in ("-",):
                return current - operand
        elif switch_value in ("*",):
                return current * operand
        elif switch_value in ("/",):
                return (current if operand == 0.0 else (current / operand if operand else java_fdiv(current, operand)))
        else:
                return operand
    

    # throws Exception
    def spawn(self, index: int, picked: list[GDGameLayer], target: GDExtensionObjectList) -> bool:
        self.spawnTarget[0] = target
        return self.execute(index, picked)
    

    @staticmethod
    def moveStackRange(destination: ArrayList[GDGameLayer], height: int, source: ArrayList[GDGameLayer], lower: int, upper: int) -> None:
        from java.util.ArrayList import ArrayList
        first: int = max(0, lower)
        last: int = min(upper, (_jw if (_jw := source.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if first > last:
            return
        position: int = (max(0, (_jw if (_jw := destination.size() + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if height < 0 else min(height, destination.size()))
        moved: ArrayList[GDGameLayer] = ArrayList(source.subList(first, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        source.subList(first, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
        destination.addAll(min(position, destination.size()), moved)
    

    # throws Exception
    def change(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.canvas.GDGamepadTester import GDGamepadTester
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from java.util.HashMap import HashMap
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
        from org.allbinary.game.layout.GDObject import GDObject
        if layer.strokeSurface is not GDStrokeSurface.EMPTY and self.type_.startswith("PrimitiveDrawing::"):
            surface: GDStrokeSurface = layer.strokeSurface
            switch_value = self.type_
            try:
                if switch_value in ("PrimitiveDrawing::Drawer::ClearShapes",):
                        surface.clear()
                        return
                elif switch_value in ("PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor"):
                        surface.setColor(GDRichText.rgb(self.s(1)))
                        return
                elif switch_value in ("PrimitiveDrawing::LineV2",):
                        if True:
                            x: float = self.n(3)
                            y: float = self.n(4)
                            start: bool = surface.width() == 0 and self.state.pressNumber() > 0
                            priorX: float = (x if start else self.n(1))
                            priorY: float = (y if start else self.n(2))
                            surface.stroke(priorX - layer.getXP(), priorY - layer.getYP(), x - layer.getXP(), y - layer.getYP(), self.n(5))
                            return
                elif switch_value in ("PrimitiveDrawing::Circle",):
                        centerX: float = self.n(1) - layer.getXP()
                        centerY: float = self.n(2) - layer.getYP()
                        surface.stroke(centerX, centerY, centerX, centerY, 2.0 * self.n(3))
                        return
                else:
                    pass
            except JavaSwitchBreak:
                pass
        if self.fieldCellWidth > 0 and layer.field is GDMarchingField.EMPTY:
            layer.initField(self.util.SceneWindowWidth(), self.util.SceneWindowHeight(), self.fieldCellWidth, self.fieldCellHeight)
            layer.field.setInterpolated(True)
            layer.field.setFill(255, 255, 255, 255)
        if self.type_.startswith("Flash::Flash"):
            kind: str = java_substring(self.type_, 7, self.type_.rfind("::"))
            flash: GDFlash = self.state.flash(layer, self.p(1), kind, 0.1)
            if self.type_.endswith("::Stop"):
                flash.stop(layer, self.state)
            elif self.type_.endswith("::SetHalfPeriodTime"):
                flash.period(self.adjusted(flash.period(), 2))
            elif self.type_.endswith("::Flash"):
                opacity: bool = java_equals(kind, "FlashOpacity")
                flash.start(layer, self.state, self.n((3 if opacity else 2)), (self.util.createTint(GDInstruction.tintColor(self.s(3))) if java_equals(kind, "FlashColor") else layer.gdObject.basicColor), (self.n(4) if opacity else 0), (self.s(3) if java_equals(kind, "FlashEffect") else ""))
            return
        switch_value = self.type_
        try:
            if switch_value in ("PlayingCard::PlayingCard::SetCardId",):
                    self.setCardId(layer, self.p(1), self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("GamepadTester::GamepadTester::SetPlayerId",):
                    priorId: int = (1 if len(layer.gamepadTester) == 0 else layer.gamepadTester[0].player)
                    playerId: int = java_d2i(self.adjusted(float(priorId), 1))
                    layer.gamepadTester = [GDGamepadTester(self.state, playerId, self.testerControls, self.testerWidth, self.testerHeight, self.testerSceneWidth, self.testerSceneHeight)]
                    layer.setTextGeometry(self.testerWidth, self.testerHeight)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Player::PlayerBehavior::PutBomb",):
                    self.putBomb(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Player::PlayerBehavior::AllowToWalkOnBomb",):
                    self.bombContact(layer, True)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Player::PlayerBehavior::SeparateFromBomb",):
                    self.bombContact(layer, False)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectStack::ObjectStack::MoveInto",):
                    if True:
                        sources: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p(3), sources)
                        height: int = java_d2i(self.n(2))
                        lower: int = java_d2i(self.n(5))
                        upper: int = java_d2i(self.n(6))
                        for source in sources:
                            GDInstruction.moveStackRange(self.state.stack(layer), height, self.state.stack(source), lower, upper)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectStack::ObjectStack::AddOnTop",):
                    additions: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), additions)
                    if self.newestStackMember and additions.size() > 1:
                        additions.subList(0, (_jw if (_jw := additions.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
                    stack: ArrayList[GDGameLayer] = self.state.stack(layer)
                    for addition in additions:
                        if not (stack.contains(addition)):
                            stack.add(addition)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectStack::ObjectStack::Remove",):
                    removals: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), removals)
                    self.state.stack(layer).removeAll(removals)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectStack::ObjectStack::Clear",):
                    self.state.stack(layer).clear()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectStack::ObjectStack::Shuffle",):
                    if True:
                        cards: ArrayList[GDGameLayer] = self.state.stack(layer)
                        for i in range((_jw if (_jw := cards.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, -1):
                            otherIndex: int = java_d2i((random.random() * float(((_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
                            card: GDGameLayer = cards.get(i)
                            cards.set(i, cards.get(otherIndex))
                            cards.set(otherIndex, card)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("ThreeDFlip::ThreeDFlip::Flip",):
                    layer.gdObject.scaleX = -layer.gdObject.scaleX
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ThreeDFlip::ThreeDFlip::FlipToSecond",):
                    self.state.flip(layer, java_equals("yes", self.p(2)) or java_equals("true", self.p(2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity",):
                    owner: GDObjectSpawner = self.state.spawner(layer)
                    owner.capacity_field = java_d2i(self.adjusted(float(owner.capacity_field), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectSpawner::ObjectSpawner::SetSpawnPeriod",):
                    setattr((_jt0 := self.state.spawner(layer)), "period_field", java_fmax(0, self.n(2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectSpawner::ObjectSpawner::SpawnObject",):
                    self.state.spawner(layer).spawn(self.state, layer, self.spawnTarget[0])
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FlipX",):
                    legacyFlip: bool = java_equals("yes", self.p(1)) or java_equals("oui", self.p(1)) or (str(self.p(1)).lower() == "true")
                    setattr(layer.gdObject, "scaleX", abs(layer.gdObject.scaleX) * float(((-1 if legacyFlip else 1))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY"):
                    flip: bool = java_equals("yes", self.p(2)) or java_equals("oui", self.p(2)) or (str(self.p(2)).lower() == "true")
                    if self.type_.endswith("FlipY"):
                        setattr(layer.gdObject, "scaleY", abs(layer.gdObject.scaleY) * float(((-1 if flip else 1))))
                    else:
                        setattr(layer.gdObject, "scaleX", abs(layer.gdObject.scaleX) * float(((-1 if flip else 1))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::ClearField",):
                    layer.field.clear()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::SetCellWidth",):
                    layer.field.setCellSize(self.n(2), layer.field.cellHeight())
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::SetCellHeight",):
                    layer.field.setCellSize(layer.field.cellWidth(), self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::SetFillOutside",):
                    layer.field.setFillOutside(self.copySetting(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::SetThreshold",):
                    layer.field.setThreshold(self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::MergeField",):
                    if True:
                        fields: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p(2), fields)
                        operation: str = self.s(4)
                        for field in fields:
                            if not (java_predicate(field, "isDestroyed")):
                                layer.field.merge(field.field, operation)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::TransformField",):
                    layer.field.transform(self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"):
                    layer.field.flood(self.n(2), self.n(3), self.n(4), self.n(5), (0 if java_predicate(self.p(6), "isEmpty") else self.n(6)), self.type_.endswith("::UpsidedownFloodFrom"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Territory::Territory::Initialize",):
                    layer.field.initializeTerritory(19.0)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PathPainter::PathPainter::DrawPathOnField",):
                    if True:
                        if not (self.state.fieldPaths.containsKey(layer)):
                            raise JAVA_SWITCH_BREAK
                        fields: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p(2), fields)
                        for field in fields:
                            if not (java_predicate(field, "isDestroyed")):
                                self.state.fieldPaths.get(layer).deposit(field.field)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset"):
                    if True:
                        if not (self.state.fieldPaths.containsKey(layer)):
                            raise JAVA_SWITCH_BREAK
                        path: GDFieldPath = self.state.fieldPaths.get(layer)
                        cursorX: float = self.number("CursorX()")
                        cursorY: float = self.number("CursorY()")
                        path.reset(self.type_.endswith("::Reset") and self.state.pointerDown("Left"), cursorX, cursorY)
                        path.display(layer, cursorX, cursorY)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked",):
                    self.state.setSwitch(layer, not (self.state.checked(layer)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::ClampField",):
                    layer.field.clamp(self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::SetGridValue",):
                    layer.field.setGridValue(java_d2i(self.n(2)), java_d2i(self.n(3)), self.n(4))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::AddHill",):
                    layer.field.hill(self.n(2), self.n(3), self.n(4), self.n(5), self.n(6), self.n(7), self.s(8))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::AddLine",):
                    layer.field.stroke(self.n(2), self.n(3), self.n(4), self.n(5), self.n(6), self.n(7), False)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk"):
                    diskX: float = self.n(2)
                    diskY: float = self.n(3)
                    layer.field.stroke(diskX, diskY, diskX, diskY, self.n(4), self.n(5), self.type_.endswith("MaskDisk"), self.type_.endswith("AddDisk") and java_equals("Addition", self.s(6)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::DrawField",):
                    layer.field.draw()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes",):
                    layer.field.updateHitboxes()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SnapToGrid::SnapObjectToVirtualGrid",):
                    if True:
                        cellWidth: float = self.n(2)
                        cellHeight: float = self.n(3)
                        if cellWidth <= 0.0 or cellHeight <= 0.0:
                            raise JAVA_SWITCH_BREAK
                        offsetX: float = self.n(4)
                        offsetY: float = self.n(5)
                        x: int = (_jw if (_jw := java_round(cellWidth * math.floor(java_fdiv((layer.gdObject.X() - offsetX), cellWidth) + 0.5) + offsetX)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        y: int = (_jw if (_jw := java_round(cellHeight * math.floor(java_fdiv((layer.gdObject.Y() - offsetY), cellHeight) + 0.5) + offsetY)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        layer.setPosition(x, y, layer.getZP())
                        layer.updateGDObject(0)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::OutlineOpacity",):
                    if isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        outline: GDPrimitiveDrawing = layer.primitiveDrawing
                        outline.outlineOpacity = max(0, min(255, java_d2i(self.adjusted(float(outline.outlineOpacity), 1))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::OutlineSize",):
                    if self.drawingStyle and isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        outlines: GDPrimitiveDrawing = layer.primitiveDrawing
                        outlines.outlineSize = max(0, java_d2i(self.adjusted(float(outlines.outlineSize), 1)))
                        raise JAVA_SWITCH_BREAK
                    setattr((_jt0 := layer.control()), "thickness", max(0, (_jw if (_jw := java_round(self.adjusted(float(layer.control().thickness), 1))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::Rectangle",):
                    if self.drawingStyle and isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        rectangles: GDPrimitiveDrawing = layer.primitiveDrawing
                        ox: int = (layer.getXP() if rectangles.absolute else 0)
                        oy: int = (layer.getYP() if rectangles.absolute else 0)
                        rectangles.rectangle((_jw if (_jw := java_d2i(self.n(1)) - ox) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(2)) - oy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(3)) - ox) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(4)) - oy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        raise JAVA_SWITCH_BREAK
                    self.state.addViewControl(layer)
                    absolute: bool = isinstance(layer.primitiveDrawing, GDPrimitiveDrawing) and (layer.primitiveDrawing).absolute
                    shiftX: int = (layer.getXP() if absolute else 0)
                    shiftY: int = (layer.getYP() if absolute else 0)
                    layer.control().rectangle((_jw if (_jw := java_d2i(self.n(1)) - shiftX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(2)) - shiftY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(3)) - shiftX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_d2i(self.n(4)) - shiftY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.control().outline)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::FillOpacity",):
                    if layer.field is not GDMarchingField.EMPTY:
                        layer.field.setFillOpacity(java_d2i(self.adjusted(layer.field.fillOpacity(), 1)))
                    if isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        painter: GDPrimitiveDrawing = layer.primitiveDrawing
                        painter.fillOpacity = max(0, min(255, java_d2i(self.adjusted(float(painter.fillOpacity), 1))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle"):
                    if layer.field is not GDMarchingField.EMPTY and java_equals(self.type_, "PrimitiveDrawing::FillColor"):
                        layer.field.setFillColor(GDRichText.rgb(self.s(1)))
                        raise JAVA_SWITCH_BREAK
                    if isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        drawing: GDPrimitiveDrawing = layer.primitiveDrawing
                        if self.type_.endswith("Color"):
                            rgb: str = self.s(1)
                            drawing.color(self.type_.endswith("FillColor"), (0 if java_equals(";;", rgb) else GDRichText.rgb(rgb)))
                        else:
                            originX: int = (layer.getXP() if drawing.absolute else 0)
                            originY: int = (layer.getYP() if drawing.absolute else 0)
                            circle: bool = self.type_.endswith("Circle")
                            drawing.draw(circle, (_jw if (_jw := (_jw if (_jw := java_round(self.n(1))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := (_jw if (_jw := java_round(self.n(2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0 if circle else (_jw if (_jw := (_jw if (_jw := java_round(self.n(3))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (0 if circle else (_jw if (_jw := (_jw if (_jw := java_round(self.n(4))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (_jw if (_jw := java_round(self.n((3 if circle else 5)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint"):
                    jointId: int = 0
                    if java_equals("Physics2::AddGearJoint", self.type_):
                        jointId = self.state.physics().gear(self)
                    else:
                        partners: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p((2 if java_equals("Physics2::AddMotorJoint", self.type_) else 4)), partners)
                        if java_predicate(partners, "isEmpty"):
                            raise JAVA_SWITCH_BREAK
                        jointId = self.state.physics().connect(self.type_, layer, self.sourceLayer(partners), self)
                    output: str = self.p((_jw if (_jw := len(self.parameters) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jointId > 0 and not (java_predicate(output, "isEmpty")):
                        self.variables.set(self.scene, output, jointId)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddMouseJoint",):
                    handle: int = self.state.physics().mouse(layer, self.n(2), self.n(3), (500 if java_predicate(self.p(4), "isEmpty") else self.n(4)), (10 if java_predicate(self.p(5), "isEmpty") else self.n(5)), (1 if java_predicate(self.p(6), "isEmpty") else self.n(6)))
                    if not (java_predicate(self.p(7), "isEmpty")):
                        self.variables.set(self.scene, self.p(7), handle)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::AddRevoluteJoint",):
                    if not (self.state.physics().ready()):
                        _java_listener_owner = self
                        class _JavaListenerN245897(object):
            
                            

                            def run(self) -> None:
                                try:
                                    _java_listener_owner.execute()
                                except Exception as error:
                                    raise RuntimeError(error)
                        self.state.afterSeconds(0, _JavaListenerN245897()
            )
                        raise JAVA_SWITCH_BREAK
                    joint: int = self.state.physics().pivot(layer, self.n(2), self.n(3), java_equals("yes", self.p(4)), self.n(5), self.n(6), self.n(7), java_equals("yes", self.p(8)), self.n(9), self.n(10))
                    if not (java_predicate(self.p(11), "isEmpty")):
                        self.variables.set(self.scene, self.p(11), joint)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::SetFixedRotation",):
                    self.state.physics().fixedRotation(layer, java_equals("yes", self.p(2)) or (str(self.p(2)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::SetDynamic",):
                    self.state.physics().dynamic(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::SetStatic",):
                    self.state.physics().stationaryMode(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::LinearVelocityX", "Physics2::LinearVelocityY"):
                    physics: GDPhysicsWorld = self.state.physics()
                    velocityX: bool = self.type_.endswith("X")
                    v: float = self.speedValue(physics.velocity(layer, velocityX), 2)
                    physics.velocity(layer, (v if velocityX else physics.velocity(layer, True)), (physics.velocity(layer, False) if velocityX else v))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::LinearVelocityAngle",):
                    radians: float = math.radians(self.n(2))
                    velocity: float = self.n(3)
                    self.state.physics().velocity(layer, velocity * math.cos(radians), velocity * math.sin(radians))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::LinearDamping",):
                    self.state.physics().damping(layer, self.speedValue(self.state.physics().damping(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyForce",):
                    self.state.physics().forceAt(layer, self.n(2), self.n(3), self.n(4), self.n(5))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce"):
                    forceAngleRadians: float = math.radians(self.n(2))
                    magnitude: float = self.n(3)
                    if java_equals(self.type_, "Physics2::ApplyPolarImpulse"):
                        self.state.physics().impulseAt(layer, math.cos(forceAngleRadians) * magnitude, math.sin(forceAngleRadians) * magnitude, self.n(4), self.n(5))
                    else:
                        self.state.physics().forceAt(layer, math.cos(forceAngleRadians) * magnitude, math.sin(forceAngleRadians) * magnitude, self.n(4), self.n(5))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyTorque",):
                    self.state.physics().torque(layer, self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyImpulse",):
                    self.state.physics().impulseAt(layer, self.n(2), self.n(3), self.n(4), self.n(5))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyImpulseTowardPosition",):
                    self.state.physics().impulseToward(layer, self.n(2), self.n(3), self.n(4), self.n(5), self.n(6))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Physics2::ApplyForceTowardPosition",):
                    self.state.physics().force(layer, self.n(2), self.n(3), self.n(4), self.n(5), self.n(6))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ActivateBehavior",):
                    enabled: bool = java_equals("yes", self.p(2)) or java_equals("oui", self.p(2)) or (str(self.p(2)).lower() == "true")
                    if java_equals("PlatformerObject", self.p(1)):
                        self.state.platforms.active(layer, enabled)
                    else:
                        self.state.enableBehavior(layer, self.p(1), enabled)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteButton::PanelSpriteButton::Activate",):
                    self.state.enableBehavior(layer, "ButtonFSM", java_equals("yes", self.p(1)) or java_equals("oui", self.p(1)) or (str(self.p(1)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl",):
                    self.state.enableBehavior(layer, "Joystick", java_equals("yes", self.p(1)) or (str(self.p(1)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress",):
                    if isinstance(layer.gdObject, SoftJoystickInterface) and self.state.startedTouches() > 0:
                        id: int = self.state.startedId(0)
                        (layer.gdObject).setId(id)
                        layer.setPosition(self.state.touchCoordinate(id, True) - java_idiv(layer.gdObject.width, 2), self.state.touchCoordinate(id, False) - java_idiv(layer.gdObject.height, 2), layer.getZP())
                        layer.updateGDObject(0)
                        self.state.enableBehavior(layer, "Joystick", True)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TileMap::SetAnimationSpeedScale",):
                    setattr(layer.tiledScene, "speed", self.adjusted(layer.tiledScene.speed, 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TileMap::SetDisplayMode",):
                    setattr(layer.tiledScene, "mode", self.s(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TileMap::SetLayerIndex",):
                    setattr(layer.tiledScene, "index", java_d2i(self.adjusted(float(layer.tiledScene.index), 1)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TileMap::SetTilemapJsonFile",):
                    setattr(layer.tiledScene, "file", self.p(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::IgnoreDefaultControls",):
                    self.state.topDown.ignoreDefaultControls(layer, java_equals("yes", self.p(2)) or ("true".lower() == str(self.p(2)).lower()))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration"):
                    speedSetting: bool = self.type_.endswith("::MaxSpeed")
                    motionSetting: float = self.state.topDown.setting(layer, speedSetting, self.initialMotionSetting)
                    self.state.topDown.configure(layer, speedSetting, self.adjusted(motionSetting, 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::SimulateLeftKey",):
                    self.state.topDown.control(layer, "Left")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::SimulateRightKey",):
                    self.state.topDown.control(layer, "Right")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::SimulateUpKey",):
                    self.state.topDown.control(layer, "Up")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::SimulateDownKey",):
                    self.state.topDown.control(layer, "Down")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TopDownMovementBehavior::SimulateControl",):
                    self.state.topDown.control(layer, self.s(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AdvancedJump::HorizontalDash::SimulateDashKey",):
                    if self.state.enabled(layer, self.p(1)):
                        self.state.platforms.dash(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AdvancedJump::DiveDash::SimulateDiveKey",):
                    if self.state.enabled(layer, self.p(1)):
                        self.state.platforms.dive(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey",):
                    self.state.hedgehog.control(layer, "Left")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("HedgehogPlatformer::HedgehogCharacter::SimulateRightKey",):
                    self.state.hedgehog.control(layer, "Right")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"):
                    self.state.hedgehog.control(layer, "Jump")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateLeftKey",):
                    self.state.platforms.control(layer, "Left")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateRightKey",):
                    self.state.platforms.control(layer, "Right")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateUpKey",):
                    self.state.platforms.control(layer, "Up")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateDownKey",):
                    self.state.platforms.control(layer, "Down")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateLadderKey",):
                    self.state.platforms.control(layer, "Ladder")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateJumpKey",):
                    self.state.platforms.control(layer, "Jump")
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::StopTween",):
                    self.state.tweens.stop(layer, self.s(2), java_equals("yes", self.p(3)) or (str(self.p(3)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectVariableTween3",):
                    self.state.tweens.startVariable(layer, self.s(2), self.structurePath(self.p(3)), self.variables, self.n(4), self.s(5), self.state.sceneTime(), java_d2l((1000.0 * self.n(6))), java_equals("yes", self.p(7)) or (str(self.p(7)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectOpacityTween3",):
                    self.state.tweens.startOpacity(layer, self.s(3), self.n(4), self.s(5), self.state.sceneTime(), java_d2l((1000.0 * self.n(6))), java_equals("yes", self.p(7)) or (str(self.p(7)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween"):
                    self.state.tweens.startOpacity(layer, self.s(2), self.n(3), self.s(4), self.state.sceneTime(), java_d2l((self.n(5) * float(((1000 if self.type_.endswith("Tween2") else 1))))), java_equals("yes", self.p(6)) or java_equals("oui", self.p(6)) or (str(self.p(6)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween"):
                    self.state.tweens.startScale(layer, self.s(2), self.n(3), self.n(4), self.s(5), self.state.sceneTime(), java_round(self.n(6) * float(((1000 if self.type_.endswith("Tween2") else 1)))), java_equals("yes", self.p(7)) or java_equals("oui", self.p(7)) or (str(self.p(7)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::AddObjectAngleTween",):
                    self.state.tweens.startAngle(layer, self.s(2), self.n(3), self.s(4), self.state.sceneTime(), java_d2l(self.n(5)), java_equals("yes", self.p(6)) or java_equals("oui", self.p(6)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween"):
                    self.state.tweens.startPosition(layer, self.s(2), self.n(3), self.n(4), self.s(5), self.state.sceneTime(), java_d2l((self.n(6) * float(((1000 if self.type_.endswith("Tween2") else 1))))), java_equals("yes", self.p(7)) or java_equals("oui", self.p(7)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2"):
                    self.state.tweens.start(layer, self.s(2), self.type_.endswith("XTween2"), self.n(3), self.s(4), self.state.sceneTime(), java_d2l((self.n(5) * 1000.0)), java_equals("yes", self.p(6)) or java_equals("oui", self.p(6)) or (str(self.p(6)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween"):
                    self.state.tweens.start(layer, self.s(2), self.type_.endswith("XTween"), self.n(3), self.s(4), self.state.sceneTime(), java_d2l(self.n(5)), java_equals("yes", self.p(6)) or java_equals("oui", self.p(6)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetCenter", "SetCenterX", "SetCenterY"):
                    x: int = (layer.getXP() if java_equals(self.type_, "SetCenterY") else self.centerPosition(layer.getXP(), layer.gdObject.width, 1))
                    y: int = (layer.getYP() if java_equals(self.type_, "SetCenterX") else self.centerPosition(layer.getYP(), layer.gdObject.height, (3 if java_equals(self.type_, "SetCenter") else 1)))
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(0)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::MaxSpeed",):
                    self.state.platforms.setMaximumSpeed(layer, self.speedValue(self.state.platforms.maximumSpeed(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SpineObject::SpineObject::SetAnimation",):
                    duration: float = self.adjusted(layer.gdObject.animationMixingDuration, 1)
                    if Float.isFinite(duration):
                        setattr(layer.gdObject, "animationMixingDuration", java_fmax(0.0, duration))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale"):
                    setattr(layer.gdObject, "timeScale", self.speedValue(layer.gdObject.timeScale, (1 if java_equals("ChangeAnimationSpeedScale", self.type_) else 2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Show", "Hide"):
                    layer.setVisible(java_equals(self.type_, "Show"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation"):
                    layer.pauseAnimation()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation"):
                    layer.animationPaused = False
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeSprite",):
                    layer.changeFrame(java_d2i(self.n(2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex"):
                    animationOperand: int = (2 if java_equals("ChangeAnimation", self.type_) else 3)
                    if java_equals("=", self.p((_jw if (_jw := animationOperand - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and self.p(animationOperand).startswith("\""):
                        if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(animationOperand))):
                            layer.resetAnimation()
                        raise JAVA_SWITCH_BREAK
                    oldAnimation: int = layer.gdObject.animation
                    change: int = java_d2i(self.n(animationOperand))
                    nextAnimation: int = 0
                    switch_value = self.p((_jw if (_jw := animationOperand - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    try:
                        if switch_value in ("+",):
                                nextAnimation = (_jw if (_jw := oldAnimation + change) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("-",):
                                nextAnimation = (_jw if (_jw := oldAnimation - change) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("*",):
                                nextAnimation = (_jw if (_jw := oldAnimation * change) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("/",):
                                if change == 0:
                                    return
                                nextAnimation = java_idiv(oldAnimation, change)
                                raise JAVA_SWITCH_BREAK
                        else:
                                nextAnimation = change
                    except JavaSwitchBreak:
                        pass
                    if layer.gdObject.setAnimationByIndex(nextAnimation):
                        layer.resetAnimation()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName"):
                    nameIndex: int = (1 if java_equals(self.type_, "SetAnimationName") else 3)
                    if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(nameIndex))):
                        layer.resetAnimation()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TextContainerCapability::TextContainerBehavior::SetValue",):
                    (getattr(layer, "setText_j1_2", layer.setText) if type(layer).__name__ == "GDGameLayer" else layer.setText)(self.s(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TextInput::TextInputObject::SetText", "TextObject::String"):
                    layer.setText(((_js if (_js := layer.Text()) is not None else "null") + (_js if (_js := self.s(2)) is not None else "null") if java_equals("+", self.p(1)) else self.s(2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::JumpSpeed",):
                    self.state.platforms.jumpSpeed(layer, self.adjusted(self.state.platforms.jumpSpeed(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::Gravity",):
                    self.state.platforms.gravity(layer, self.adjusted(self.state.platforms.gravity(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::MaxFallingSpeed",):
                    self.state.platforms.maxFall(layer, self.adjusted(self.state.platforms.maxFall(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::JumpSustainTime",):
                    self.state.platforms.sustain(layer, self.adjusted(self.state.platforms.sustain(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight",):
                    self.state.platforms.jumpHeight(layer, self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformerTrajectory::PlatformerEvaluator::DrawJump",):
                    if True:
                        jumpPainters: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p(2), jumpPainters)
                        for jumpPainter in jumpPainters:
                            if isinstance(jumpPainter.primitiveDrawing, GDPrimitiveDrawing):
                                self.state.platforms.drawJump(layer, jumpPainter.primitiveDrawing)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("PrimitiveDrawing::Drawer::ClearShapes",):
                    if isinstance(layer.primitiveDrawing, GDPrimitiveDrawing):
                        (layer.primitiveDrawing).clearShapes()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SetCanJump",):
                    self.state.platforms.allowJump(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PlatformBehavior::SimulateControl",):
                    self.state.platforms.control(layer, self.s(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeLayer",):
                    if True:
                        destination: str = self.s(1)
                        anyType: GDObject = layer.gdObject
                        if java_equals(destination, anyType.gdLayerName):
                            raise JAVA_SWITCH_BREAK
                        offset: int = self.state.layerDepthOffset(destination)
                        anyType.gdLayerName = destination
                        if offset > 200 or anyType.placementDepthBase > 200:
                            logical: int = (_jw if (_jw := anyType.zOrder - anyType.placementDepthBase) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            anyType.placementDepthBase = offset
                            anyType.zOrder = (_jw if (_jw := logical + offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if layer.getZP() != anyType.zOrder:
                                layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder)
                                self.state.updateDepth(layer)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetXY", "MettreXY"):
                    if java_equals("+", self.p(1)) and java_equals("+", self.p(3)):
                        self.state.eventForces.moveBy(layer, self.n(2), self.n(4), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                        raise JAVA_SWITCH_BREAK
                    nextX: int = int((self.n(2) * ((layer.gdObject.X() if java_equals("*", self.p(1)) else 1))))
                    nextY: int = int((self.n(4) * ((layer.gdObject.Y() if java_equals("*", self.p(3)) else 1))))
                    layer.gdObject.setX(nextX)
                    layer.gdObject.setY(nextY)
                    layer.updatePosition()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetX", "SetY", "MettreX", "MettreY"):
                    horizontal: bool = java_equals(self.type_, "MettreX") or java_equals(self.type_, "SetX")
                    current: int = (layer.gdObject.X() if horizontal else layer.gdObject.Y())
                    operand: float = self.n(2)
                    result: int = 0
                    switch_value = self.p(1)
                    try:
                        if switch_value in ("=", ""):
                                result = java_d2i(operand)
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("+",):
                                result = java_d2i((float(current) + operand))
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("-",):
                                result = java_d2i((float(current) - operand))
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("*",):
                                result = java_d2i((float(current) * operand))
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("/",):
                                if operand == 0.0:
                                    return
                                result = java_d2i(((float(current) / operand if operand else java_fdiv(float(current), operand))))
                                raise JAVA_SWITCH_BREAK
                        else:
                                raise ValueError(self.p(1))
                    except JavaSwitchBreak:
                        pass
                    if horizontal:
                        layer.gdObject.setX(result)
                    else:
                        layer.gdObject.setY(result)
                    layer.updatePosition()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::Play",):
                    layer.gdObject.video.play()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::Pause",):
                    layer.gdObject.video.pause()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::Mute",):
                    layer.gdObject.video.mute(("yes".lower() == str(self.p(1)).lower()) or ("true".lower() == str(self.p(1)).lower()))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::Loop",):
                    layer.gdObject.video.loop(("yes".lower() == str(self.p(1)).lower()) or ("true".lower() == str(self.p(1)).lower()))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::SetVolume",):
                    layer.gdObject.video.volume(self.adjusted(layer.gdObject.video.volume(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("VideoAction::SetTime",):
                    layer.gdObject.video.seek(self.adjusted(layer.gdObject.video.time(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ModVarObjet", "SetNumberObjectVariable"):
                    field: str = (self.structurePath(self.p(1)) if ("[" in self.p(1)) else self.p(1))
                    number: float = self.n(3)
                    priorNumber: float = (0 if java_equals("=", self.p(2)) or not (self.variables.has(layer.gdObject, field)) else float((self.variables.get(layer.gdObject, field))))
                    updated: float = 0.0
                    switch_value = self.p(2)
                    try:
                        if switch_value in ("+",):
                                updated = priorNumber + number
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("-",):
                                updated = priorNumber - number
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("*",):
                                updated = priorNumber * number
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("/",):
                                if number == 0.0:
                                    return
                                updated = (priorNumber / number if number else java_fdiv(priorNumber, number))
                                raise JAVA_SWITCH_BREAK
                        else:
                                updated = number
                    except JavaSwitchBreak:
                        pass
                    self.variables.set(layer.gdObject, field, updated)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically"):
                    self.bounce(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue",):
                    layer.control().setMaximum(self.adjusted(layer.control().maximum(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue",):
                    if java_predicate(layer.viewControl, "isMeter"):
                        layer.control().setValue(self.adjusted(layer.control().value(), 1))
                        raise JAVA_SWITCH_BREAK
                    layer.setBarValue(self.adjusted(layer.barValue(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ResourceBar::ResourceBar::SetValue",):
                    layer.setBarValue(self.adjusted(layer.barValue(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AbilityBar::AbilityBar::AddAbility",):
                    layer.abilities.add(self.s(1), self.s(2), self.s(3), self.s(4), self.n(5), java_d2i(self.n(6)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AbilityBar::AbilityBar::SetLocked",):
                    layer.abilities.lock(self.s(1), java_equals("yes", self.p(2)) or java_equals("oui", self.p(2)) or (str(self.p(2)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AbilityBar::AbilityBar::SetHighlighted",):
                    layer.abilities.highlight(self.s(1), java_equals("yes", self.p(2)) or java_equals("oui", self.p(2)) or (str(self.p(2)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AbilityBar::AbilityBar::ResetAllCooldowns",):
                    layer.abilities.reset()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ScoreCounter::ScoreCounter::SetScore",):
                    layer.setScore(self.adjusted(layer.score(), 1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteButton::PanelSpriteButton::SetLabelText",):
                    if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(1))):
                        layer.resetAnimation()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TextObject::Text::SetFontSize",):
                    setattr((_jt0 := layer.textStyle()), "fontPixels", self.adjusted(layer.textStyle().fontPixels, 1))
                    layer.textStyle().refreshDimensions()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TextObject::Scale",):
                    setattr((_jt0 := layer.textStyle()), "fontScale", abs(self.adjusted(layer.textStyle().fontScale, 1)))
                    layer.textStyle().refreshDimensions()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TextObject::WrappingWidth",):
                    setattr((_jt0 := layer.textStyle()), "naturalWrap", self.adjusted(layer.textStyle().naturalWrap, 1))
                    layer.textStyle().refreshDimensions()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("BBText::SetWrappingWidth",):
                    setattr((_jt0 := layer.textStyle()), "wrap", max(0, java_d2i(self.adjusted(float(layer.textStyle().wrap), 1))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("BBText::SetColor",):
                    setattr((_jt0 := layer.textStyle()), "color", GDRichText.rgb(self.s(1)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"):
                    self.orbit(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight"):
                    setattr(layer.gdObject, "scaleY", java_fmax(0, self.adjusted(layer.gdObject.scaleY, (1 if java_equals(self.type_, "ChangeScaleHeight") else 2))))
                    layer.setScalable()
                    layer.updateGDObject(0)
                    layer.updateSize()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth"):
                    layer.setScaleWidth(java_fmax(0, self.adjusted(layer.gdObject.scaleX, (1 if java_equals(self.type_, "ChangeScaleWidth") else 2))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeScale",):
                    scaleValue: float = self.n(2)
                    layer.gdObject.scaleX = scaleValue
                    layer.gdObject.scaleY = scaleValue
                    layer.updateSize()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("LevelSelector::LevelSelector::SetUnlockedLevelCount",):
                    setattr(layer.selector, "unlocked", java_d2i(self.adjusted(float(layer.selector.unlocked), 1)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("LevelSelector::LevelSelector::SetStarsFromArray",):
                    starPath: str = self.structurePath(self.p(1))
                    stars: object = self.variables.get(self.owner(starPath), starPath)
                    if (type(stars) is list):
                        layer.selector.setStars(stars)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("LevelSelector::LevelSelector::GoToPageOfLevel",):
                    layer.selector.goToLevel(java_d2i(self.n(1)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetZOrder", "ChangePlan"):
                    operandZ: float = self.n(2)
                    setattr(layer.gdObject, "zOrder", java_d2i(((float(layer.gdObject.zOrder) + operandZ if java_equals("+", self.p(1)) else (float(layer.gdObject.zOrder) - operandZ if java_equals("-", self.p(1)) else operandZ)))))
                    if java_equals("=", self.p(1)):
                        layer.gdObject.zOrder = (_jw if (_jw := layer.gdObject.zOrder + layer.gdObject.placementDepthBase) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if layer.getZP() != layer.gdObject.zOrder:
                        layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP())
                        self.state.updateDepth(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Health::Health::Hit",):
                    hitArgs: list[object] = [self.healthDefaults, layer, self.p(1), self.n(2), self.p(3), self.p(4)]
                    self.behaviorExpressions.get(self.type_).processExtensionParams(hitArgs, [0] * (6), [0] * (6), [0.0] * (6))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Health::Health::SetHealth",):
                    healthArgs: list[object] = ["", layer, self.p(1), self.n(2)]
                    self.behaviorExpressions.get(self.type_).processExtensionParams(healthArgs, [0] * (4), [0] * (4), [0.0] * (4))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Turret::Turret::MoveClockwise",):
                    layer.gdObject.turret(self.p(1)).moveClockwise()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Turret::Turret::MoveCounterClockwise",):
                    layer.gdObject.turret(self.p(1)).moveCounterClockwise()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Turret::Turret::MoveToward",):
                    layer.gdObject.turret(self.p(1)).moveToward(layer.gdObject, self.n(2), self.n(3), self.n(4))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Turret::Turret::SetAimingAngleToward",):
                    layer.gdObject.turret(self.p(1)).aimToward(layer, self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Turret::Turret::SetAimingAngle",):
                    layer.gdObject.turret(self.p(1)).aim(layer, self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PutAroundObject",):
                    if True:
                        centers: ArrayList[GDGameLayer] = ArrayList()
                        self.collect(self.p(1), centers)
                        if java_predicate(centers, "isEmpty"):
                            raise JAVA_SWITCH_BREAK
                        pivot: GDObject = self.sourceLayer(centers).gdObject
                        radius: float = self.n(2)
                        bearing: float = math.radians(self.n(3))
                        layer.setPosition((_jw if (_jw := int(java_round(pivot.CenterX() + radius * math.cos(bearing))) - java_idiv(layer.gdObject.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := int(java_round(pivot.CenterY() + radius * math.sin(bearing))) - java_idiv(layer.gdObject.height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
                        layer.updateGDObject(0)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("PutAroundPosition",):
                    if True:
                        radius: float = self.n(3)
                        bearing: float = math.radians(self.n(4))
                        layer.setPosition((_jw if (_jw := (_jw if (_jw := java_round(self.n(1) + radius * math.cos(bearing))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.width, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := (_jw if (_jw := java_round(self.n(2) + radius * math.sin(bearing))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - java_idiv(layer.gdObject.height, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
                        layer.updateGDObject(0)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("MagneticEffect::MagneticEffect::StopAttraction",):
                    self.state.attracted.remove(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MagneticEffect::MagneticEffect::Attraction",):
                    magnets: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), magnets)
                    if java_predicate(magnets, "isEmpty"):
                        raise JAVA_SWITCH_BREAK
                    magnet: GDGameLayer = self.sourceLayer(magnets)
                    magneticX: float = magnet.gdObject.CenterX() - layer.gdObject.CenterX()
                    magneticY: float = magnet.gdObject.CenterY() - layer.gdObject.CenterY()
                    separation: float = math.hypot(magneticX, magneticY)
                    if separation < self.n(3):
                        self.state.attracted.put(layer, True)
                    if self.state.attracted.containsKey(layer):
                        if separation == 0.0 or GDInstruction.intersects(layer, magnet):
                            self.state.eventForces.stop(layer)
                        else:
                            speed: float = self.n(4)
                            if Double.isFinite(speed):
                                self.state.eventForces.impulse(layer, math.degrees(math.atan2(magneticY, magneticX)), speed, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                        if not (java_equals("yes", self.p(5))) and not ((str(self.p(5)).lower() == "true")) and separation >= self.n(3):
                            self.state.attracted.remove(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("RectangleMovement::RectangleMovement::ToogleClockwise",):
                    layer.rectanglePath.toggle()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("RectangleMovement::RectangleMovement::TeleportToCorner",):
                    layer.rectanglePath.corner(self.s(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"):
                    layer.rectanglePath.set(java_substring(self.type_, self.type_.rfind(':') + 1), self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CurvedMovement::SpeedPathMovement::SetPath",):
                    self.state.curves.assign(layer, self.s(2), java_equals("yes", self.p(4)) or java_equals("true", self.p(4)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CurvedMovement::SpeedPathMovement::SetPositionOnPath",):
                    self.state.curves.position(layer, self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CurvedMovement::SpeedPathMovement::AccelarateAt",):
                    self.state.curves.accelerate(layer, self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TourneVers", "AddForceTowardObject", "AddForceVers"):
                    destinations: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(1), destinations)
                    if java_predicate(destinations, "isEmpty"):
                        raise JAVA_SWITCH_BREAK
                    target: GDObject = destinations.get(0).gdObject
                    heading: float = math.degrees(math.atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX()))
                    if java_equals("TourneVers", self.type_):
                        if target.CenterX() != layer.gdObject.CenterX() or target.CenterY() != layer.gdObject.CenterY():
                            layer.gdObject.setAngle(((int(java_round(heading)) + 32768) % 65536 - 32768), layer)
                        raise JAVA_SWITCH_BREAK
                    if self.n(3) == 0.0:
                        self.state.eventForces.impulse(layer, heading, self.n(2), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    elif java_equals(self.type_, "AddForceTowardObject") and java_equals("1", self.p(3)):
                        self.state.eventForces.add(layer, heading, self.n(2))
                    else:
                        (getattr(layer, "AddForceUsingPolarCoordinates_j3_1", layer.AddForceUsingPolarCoordinates) if type(layer).__name__ == "GDGameLayer" else layer.AddForceUsingPolarCoordinates)(heading, self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AddForceAL",):
                    if (self.accumulatedForce or self.createdOrbitTarget or (".Value(" in self.p(2))) and self.n(3) != 0.0:
                        self.state.eventForces.add(layer, self.n(1), self.n(2))
                    elif self.n(3) == 0.0 and not (("LinearVelocityAngle(" in self.p(1))):
                        self.state.eventForces.impulse(layer, self.n(1), self.n(2), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    else:
                        layer.AddForceUsingPolarCoordinates((layer.linearVelocityAngle() if ("LinearVelocityAngle(" in self.p(1)) else self.n(1)), self.n(2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AddForceXY",):
                    forceX: float = self.n(1)
                    forceY: float = self.n(2)
                    if java_equals("1", self.p(3)):
                        self.state.eventForces.setVelocity(layer, forceX, forceY)
                    else:
                        self.state.eventForces.impulseXY(layer, forceX, forceY, self.util.globalsGameTickTimeDelayHelper.timeDelta, self.state.frameIndex())
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Delete",):
                    if self.unlinkOnDelete:
                        GDInstruction.unlinkAll(layer)
                    self.state.forgetStroke(layer)
                    self.state.flock.remove(layer)
                    layer.setDestroyed(True)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PauseObjectTimer", "UnPauseObjectTimer"):
                    self.state.pauseObjectTimer(layer, self.s(1), java_equals("PauseObjectTimer", self.type_))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("RemoveObjectTimer",):
                    self.state.removeObjectTimer(layer, self.s(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ResetObjectTimer",):
                    self.state.resetObjectTimer(layer, self.s(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DrawPathfinding::DrawPathfinding::DrawPathfinding",):
                    layer.pathOverlay = self.state.paths
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PathfindingBehavior::MaxSpeed",):
                    self.state.paths.setSpeedLimit(layer, self.adjusted(self.state.paths.limit(layer), 2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CharacterMovement::ChooseAnimationDirection",):
                    walking: bool = self.state.topDown.moving(layer)
                    navigating: bool = self.state.enabled(layer, self.p(2)) and self.state.navigation.distanceSquared(layer) > 9
                    self.state.enableBehavior(layer, self.p(4), walking)
                    self.state.enableBehavior(layer, self.p(5), navigating)
                    if not (walking) and not (navigating) and layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle")):
                        layer.resetAnimation()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("NavMeshPathfinding::MoveTo",):
                    if self.state.enabled(layer, self.p(1)):
                        self.state.navigation.destination(layer, (_jw if (_jw := java_round(self.n(2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_round(self.n(3))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PathfindingBehavior::SetDestination",):
                    self.state.paths.destination(layer, java_d2i(self.n(3)), java_d2i(self.n(4)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("MultitouchJoystick::MultitouchJoystick::ActivateJoystick",):
                    if not (java_predicate(self.creationBindings, "isEmpty")):
                        self.state.activateJoystick(layer, self.creationBindings.get(0))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("RotateTowardAngle",):
                    fromAngle: float = layer.gdObject.Angle()
                    angleDistance: float = math.IEEEremainder(self.n(1) - fromAngle, 360)
                    turnLimit: float = (180 if self.n(2) == 0.0 else abs(self.n(2)) * self.util.TimeDelta())
                    layer.gdObject.setAngle(((int(java_round(fromAngle + java_fmax(-turnLimit, java_fmin(turnLimit, angleDistance)))) + 32768) % 65536 - 32768), layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TiledUnitsBar::TiledUnitsBar::SetValue",):
                    layer.setUnits(self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TiledSpriteObject::XOffset",):
                    layer.textureOffsetX = self.adjusted(layer.textureOffsetX, 1)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TiledSpriteObject::YOffset",):
                    layer.textureOffsetY = self.adjusted(layer.textureOffsetY, 1)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SeparateFromObjects",):
                    barriers: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(1), barriers)
                    for barrier in barriers:
                        if barrier is not layer and not (java_predicate(barrier, "isDestroyed")):
                            if self.state.navigation.containsObstacle(barrier):
                                self.state.topDown.useNavigationCollision(layer)
                            else:
                                self.state.topDown.separate(layer, barrier)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("AddForceTowardPosition",):
                    aimX: float = self.n(1) - layer.gdObject.CenterX()
                    aimY: float = self.n(2) - layer.gdObject.CenterY()
                    if aimX != 0.0 or aimY != 0.0:
                        targetHeading: float = math.degrees(math.atan2(aimY, aimX))
                        if java_equals("1", self.p(4)):
                            self.state.eventForces.add(layer, targetHeading, self.n(3))
                        else:
                            self.state.eventForces.impulse(layer, targetHeading, self.n(3), self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TourneVersPos", "RotateTowardPosition"):
                    dx: float = self.n(1) - layer.gdObject.X() - float(layer.gdObject.width) * 0.5
                    dy: float = self.n(2) - layer.gdObject.Y() - float(layer.gdObject.height) * 0.5
                    if dx != 0.0 or dy != 0.0:
                        destination: float = math.degrees(math.atan2(dy, dx))
                        speed: float = abs(self.n(3))
                        limit: float = (180 if speed == 0.0 else speed * self.util.TimeDelta())
                        rotation: float = math.IEEEremainder(destination - layer.gdObject.Angle(), 360)
                        angle: float = layer.gdObject.Angle() + java_fmax(-limit, java_fmin(limit, rotation))
                        layer.gdObject.setAngle(((int(java_round(angle)) + 32768) % 65536 - 32768), layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked",):
                    setting: str = (self.p(2) if len(self.parameters) > 2 and not (java_predicate(self.p(2), "isEmpty")) else self.p(1))
                    self.state.setSwitch(layer, ("yes".lower() == str(setting).lower()) or (str(setting).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DraggablePhysics::DraggablePhysics::SetMouseButton",):
                    self.state.physics().dragButton(layer, self.s(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DraggablePhysics::DraggablePhysics::ReleaseDrag",):
                    self.state.physics().release(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping"):
                    self.state.physics().dragSetting(layer, java_substring(self.type_, self.type_.rfind("::") + 2), self.n(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("FaceForward::FaceForward::SetRotationSpeed",):
                    self.variables.set(layer.gdObject, "__behavior." + (_js if (_js := self.p(1)) is not None else "null") + ".RotationSpeed", self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteSlider::PanelSpriteSlider::SetValue",):
                    self.state.panelControls.set(layer, self.n(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PanelSpriteSlider::PanelSpriteSlider::Activate",):
                    self.state.enableBehavior(layer, "PanelSpriteSlider", java_equals("yes", self.p(1)) or java_equals("oui", self.p(1)) or (str(self.p(1)).lower() == "true"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Checkbox::Checkbox::SetChecked",):
                    layer.control().setChecked(self.copySetting(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DraggableSliderControl::DraggableSliderControl::SetValue",):
                    inputValue: float = java_fmin(self.n(2), self.state.sliderMaximum.getOrDefault(layer, 1.7976931348623157e308))
                    self.state.sliderValues.put(layer, inputValue)
                    if self.state.hasViewControl(layer):
                        layer.control().setValue(inputValue)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("DraggableSliderControl::DraggableSliderControl::SetValueMax",):
                    if True:
                        maximum: float = self.n(2)
                        self.state.sliderMaximum.put(layer, maximum)
                        self.state.sliderValues.put(layer, java_fmin(maximum, self.state.sliderValues.getOrDefault(layer, 0.0)))
                        if self.state.hasViewControl(layer):
                            layer.control().setMaximum(maximum)
                        raise JAVA_SWITCH_BREAK
            elif switch_value in ("BitmapText::SetTint",):
                    layer.bitmapText.setTint(GDInstruction.tintColor(self.s(1)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("BitmapText::BitmapTextObject::SetText",):
                    layer.bitmapText.setText(java_str(((layer.bitmapText.text() if java_equals("+", self.p(1)) else ""))) + (_js if (_js := self.s(2)) is not None else "null"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("BehaviorRemapper::RemapForPlatformer::SetCustom",):
                    self.state.platforms.mapControls(layer, self.p(2), self.p(3), self.p(4), self.p(5), self.p(6))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize"):
                    self.recolor(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor"):
                    layer.recolorizer = GDRecolorizer.EMPTY
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeColor",):
                    tint: int = (((0xff000000 - 0x100000000) | self.util.Random(0xffffff)) if ("RandomColor::" in self.p(1)) else GDInstruction.tintColor(self.s(1)))
                    setattr(layer.gdObject, "basicColor", self.util.createTint(tint))
                    layer.setBasicColor(layer.gdObject.basicColor)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight"):
                    changeWidth: bool = self.type_.endswith("::SetWidth")
                    dimension: int = max(0, (_jw if (_jw := java_round(self.adjusted(float((layer.gdObject.width if changeWidth else layer.gdObject.height)), 2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    layer.gdObject.updateSize((dimension if changeWidth else layer.gdObject.width), (layer.gdObject.height if changeWidth else dimension))
                    layer.updateSize()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("TiledSpriteObject::Width",):
                    layer.gdObject.updateSize(max(0, (_jw if (_jw := java_round(self.adjusted(float(layer.gdObject.width), 1))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), layer.gdObject.height)
                    layer.updateSize()
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity"):
                    operatorIndex: int = (2 if java_equals(self.type_, "OpacityCapability::OpacityBehavior::SetValue") else 1)
                    value: float = self.n((_jw if (_jw := operatorIndex + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    opacity: float = 0.0
                    switch_value = self.p(operatorIndex)
                    try:
                        if switch_value in ("+",):
                                opacity = layer.gdObject.opacity + value
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("-",):
                                opacity = layer.gdObject.opacity - value
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("*",):
                                opacity = layer.gdObject.opacity * value
                                raise JAVA_SWITCH_BREAK
                        elif switch_value in ("/",):
                                opacity = (layer.gdObject.opacity if value == 0.0 else (layer.gdObject.opacity / value if value else java_fdiv(layer.gdObject.opacity, value)))
                                raise JAVA_SWITCH_BREAK
                        else:
                                opacity = value
                    except JavaSwitchBreak:
                        pass
                    setattr(layer.gdObject, "opacity", float(max(0, min(255, opacity))))
                    layer.updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ScalableCapability::ScalableBehavior::SetValue",):
                    scale: float = self.adjusted(layer.gdObject.scaleX, 2)
                    layer.gdObject.scaleX = scale
                    layer.gdObject.scaleY = scale
                    layer.setScalable()
                    layer.updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Rotate",):
                    self.state.eventForces.rotate(layer, self.n(1) * self.util.TimeDelta())
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ChangeDirection", "SetAngle"):
                    delta: float = self.n(2)
                    previous: int = layer.gdObject.Angle()
                    layer.gdObject.setAngle(((java_d2i(((float(previous) + delta if java_equals("+", self.p(1)) else (float(previous) - delta if java_equals("-", self.p(1)) else delta)))) + 32768) % 65536 - 32768), layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Arreter", "ClearForces"):
                    self.state.eventForces.stop(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetStringObjectVariable",):
                    prefix: str = (str(self.variables.get(layer.gdObject, self.p(1))) if java_equals("+", self.p(2)) and self.variables.has(layer.gdObject, self.p(1)) else "")
                    self.variables.set(layer.gdObject, self.p(1), (prefix if prefix is not None else "null") + (_js if (_js := self.s(3)) is not None else "null"))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"):
                    if self.selection.size() == 1 or self.state.dropped(layer):
                        milliseconds: float = self.n(2) * float(((1000 if self.type_.endswith("DraggingS") else 1)))
                        self.state.cancelDrag(layer, java_round(milliseconds), self.s(3))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Sticker::Sticker::Unstick",):
                    self.state.unstick(layer)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Sticker::Sticker::Stick",):
                    bases: ArrayList[GDGameLayer] = ArrayList()
                    self.collect(self.p(2), bases)
                    if not (java_predicate(bases, "isEmpty")):
                        base: GDGameLayer = self.sourceLayer(bases)
                        if len(self.instanceFilters) > 0 and bases.size() > 1:
                            for candidate in bases:
                                if GDInstruction.intersects(layer, candidate):
                                    base = candidate
                                    break
                        self.state.stick(layer, base)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetObjectVariableAsBoolean", "SetBooleanObjectVariable"):
                    if ("Toggle".lower() == str(self.p(2)).lower()):
                        self.toggle(layer.gdObject, self.p(1))
                    else:
                        self.variables.set(layer.gdObject, self.p(1), (str(self.p(2)).lower() == "true") or java_equals("yes", self.p(2)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ToggleObjectVariableAsBoolean",):
                    self.toggle(layer.gdObject, self.p(1))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PushStringToObjectVariable",):
                    self.variables.pushString(layer.gdObject, self.p(1), self.s(2))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("ObjectVariableRemoveAt",):
                    self.variables.resize(layer.gdObject, self.p(1), java_d2i(self.n(2)), 0, False)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("PushNumberToObjectVariable",):
                    self.variables.resize(layer.gdObject, self.p(1), 0, self.n(2), True)
                    raise JAVA_SWITCH_BREAK
            else:
                    effect: str = self.s(1)
                    if not (layer.gdObject.hasEffect(effect)):
                        return
                    effects: HashMap[str, str] = self.state.effects(layer)
                    if java_equals(self.type_, "EnableEffect"):
                        effects.put(effect, java_str(java_equals("yes", self.p(2)) or java_equals("oui", self.p(2))))
                    else:
                        effects.put((effect if effect is not None else "null") + "/" + (_js if (_js := self.s(2)) is not None else "null"), (java_double_str(self.n(3)) if java_equals(self.type_, "SetEffectDoubleParameter") else self.s(3)))
                    self.applyEffectColor(layer, effect, effects)
        except JavaSwitchBreak:
            pass
    

    @staticmethod
    def tintColor(color: str) -> int:
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        if len(color) == 7 and color.startswith("#"):
            return (0xff000000 - 0x100000000) | java_parse_int(java_substring(color, 1), 16)
        first: int = color.find(';')
        last: int = color.rfind(';')
        if first < 1 or last <= first:
            raise ValueError(color)
        return BasicColorUtil.getInstance().getARGB(255, java_parse_int(java_trim(java_substring(color, 0, first)), 10), java_parse_int(java_trim(java_substring(color, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)), 10), java_parse_int(java_trim(java_substring(color, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), 10))
    

    def applyEffectColor(self, layer: GDGameLayer, effect: str, effects: HashMap[str, str]) -> None:
        from java.util.HashMap import HashMap
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        color: str = effects.getOrDefault((effect if effect is not None else "null") + "/color", "")
        if java_equals("false", effects.get(effect)):
            if java_equals(effect, effects.get("/activeColor")) and self.state.originalColors.containsKey(layer):
                setattr(layer.gdObject, "basicColor", self.state.originalColors.remove(layer))
                layer.setBasicColor(layer.gdObject.basicColor)
                effects.remove("/activeColor")
            return
        if java_predicate(color, "isEmpty"):
            return
        argb: int = 0
        try:
            argb = GDInstruction.tintColor(color)
        except ValueError as invalidColor:
            return
        if not (self.state.originalColors.containsKey(layer)):
            self.state.originalColors.put(layer, layer.gdObject.basicColor)
        effects.put("/activeColor", effect)
        setattr(layer.gdObject, "basicColor", SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb))
        layer.setBasicColor(layer.gdObject.basicColor)
    

    @staticmethod
    def clamp(offset: int, min: int, max: int, size: int) -> int:
        if (_jw if (_jw := max - min) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size:
            return (_jw if (_jw := min + java_idiv(((_jw if (_jw := max - min - size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return __import__("builtins").max(min, __import__("builtins").min(offset, (_jw if (_jw := max - size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    

    def expressionProperty(self, anyType: GDObject, name: str) -> float:
        from org.allbinary.game.layout.GDObject import GDObject
        if java_equals("ClampCamera", self.type_) or java_equals("SetCameraCenterX", self.type_) or java_equals("SetCameraCenterY", self.type_):
            if java_equals("X", name):
                return anyType.X() + self.state.cameraLeft(anyType.gdLayerName) - self.state.projectedOrigin(anyType.gdLayerName, True)
            if java_equals("Y", name):
                return anyType.Y() + self.state.cameraTop(anyType.gdLayerName) - self.state.projectedOrigin(anyType.gdLayerName, False)
        return java_super_call(super(), "expressionProperty", anyType, name)
    

    def pickedViewLayer(self) -> GDGameLayer:
        for layer in self.context:
            if layer is not None and self.selection.contains(layer):
                return layer
        return self.selection.get(0)
    

    # throws Exception
    def clampCamera(self) -> None:
        name: str = self.s(5)
        width: int = self.util.SceneWindowWidth()
        height: int = self.util.SceneWindowHeight()
        zoom: float = self.state.cameraZoom(name)
        visibleWidth: int = max(1, (_jw if (_jw := java_round((float(width) / zoom if zoom else java_fdiv(float(width), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        visibleHeight: int = max(1, (_jw if (_jw := java_round((float(height) / zoom if zoom else java_fdiv(float(height), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        dx: int = java_idiv(((_jw if (_jw := width - visibleWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        dy: int = java_idiv(((_jw if (_jw := height - visibleHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        left: int = (_jw if (_jw := java_d2i(self.n(1)) - dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := java_d2i(self.n(2)) - dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        right: int = (_jw if (_jw := java_d2i(self.n(3)) - dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        bottom: int = (_jw if (_jw := java_d2i(self.n(4)) - dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        self.setCameraOrigin(name, GDInstruction.clamp(self.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(self.state.cameraTop(name), top, bottom, visibleHeight))
    

    # throws Exception
    def moveCamera(self, horizontal: bool) -> bool:
        name: str = self.s(3)
        left: int = self.state.cameraLeft(name)
        top: int = self.state.cameraTop(name)
        halfSize: int = java_divide(((self.util.SceneWindowWidth() if horizontal else self.util.SceneWindowHeight())), 2)
        center: int = (_jw if (_jw := ((left if horizontal else top)) + halfSize) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        operand: float = self.n(2)
        next: int = 0
        switch_value = self.p(1)
        try:
            if switch_value in ("+",):
                    next = java_d2i((float(center) + operand))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("-",):
                    next = java_d2i((float(center) - operand))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("*",):
                    next = java_d2i((float(center) * operand))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("/",):
                    if operand == 0.0:
                        return False
                    next = java_d2i(((float(center) / operand if operand else java_fdiv(float(center), operand))))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("=", ""):
                    next = java_d2i(operand)
                    raise JAVA_SWITCH_BREAK
            else:
                    raise ValueError("Camera operator " + (_js if (_js := self.p(1)) is not None else "null"))
        except JavaSwitchBreak:
            pass
        if self.roomView:
            self.state.centerWorldView(name, ((_jw if (_jw := next - halfSize) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else left), (top if horizontal else (_jw if (_jw := next - halfSize) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        else:
            self.setCameraOrigin(name, ((_jw if (_jw := next - halfSize) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else left), (top if horizontal else (_jw if (_jw := next - halfSize) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        return True
    

    # throws Exception
    def setCameraOrigin(self, name: str, nextX: int, nextY: int) -> None:
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        if java_predicate(self.state, "hasPhysics") or java_predicate(self.state.platforms, "hasBodies"):
            self.state.centerWorldView(name, nextX, nextY)
            return
        deltaX: int = self.state.cameraLeft(name) - nextX
        deltaY: int = self.state.cameraTop(name) - nextY
        if deltaX == 0 and deltaY == 0:
            return
        manager: AllBinaryGameLayerManager = self.state.layerManager
        if manager is not None:
            for i in range(0, manager.getSize()):
                if isinstance(manager.getLayerAt(i), GDGameLayer):
                    layer: GDGameLayer = manager.getLayerAt(i)
                    if java_equals(name, layer.gdObject.gdLayerName):
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP())
                        layer.updateGDObject(self.util.globalsGameTickTimeDelayHelper.timeDelta)
        self.state.cameraX.put(name, nextX)
        self.state.cameraY.put(name, nextY)
    

    @staticmethod
    def hit(x: float, y: float, dx: float, dy: float, left: float, top: float, right: float, bottom: float, far: bool) -> float:
        enter: float = 0.0
        exit: float = 1.0
        if dx == 0.0:
            if x < left or x > right:
                return float("nan")
        else:
            enter = java_fmax(enter, ((((left if dx > 0.0 else right)) - x) / dx if dx else java_fdiv((((left if dx > 0.0 else right)) - x), dx)))
            exit = java_fmin(exit, ((((right if dx > 0.0 else left)) - x) / dx if dx else java_fdiv((((right if dx > 0.0 else left)) - x), dx)))
        if dy == 0.0:
            if y < top or y > bottom:
                return float("nan")
        else:
            enter = java_fmax(enter, ((((top if dy > 0.0 else bottom)) - y) / dy if dy else java_fdiv((((top if dy > 0.0 else bottom)) - y), dy)))
            exit = java_fmin(exit, ((((bottom if dy > 0.0 else top)) - y) / dy if dy else java_fdiv((((bottom if dy > 0.0 else top)) - y), dy)))
        return (float("nan") if enter > exit else (exit if far else enter))
    

    @staticmethod
    def boxHit(state: GDInstructionState, distance: float, left: float, top: float, right: float, bottom: float, z: float, depth: float) -> float:
        dx: float = state.rayDX * distance
        dy: float = state.rayDY * distance
        entry: float = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, False)
        exit: float = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, True)
        dz: float = state.rayDZ * distance
        if dz == 0.0:
            if state.rayZ < z or state.rayZ > z + depth:
                return float("nan")
        else:
            entry = java_fmax(entry, ((((z if dz > 0.0 else z + depth)) - state.rayZ) / dz if dz else java_fdiv((((z if dz > 0.0 else z + depth)) - state.rayZ), dz)))
            exit = java_fmin(exit, ((((z + depth if dz > 0.0 else z)) - state.rayZ) / dz if dz else java_fdiv((((z + depth if dz > 0.0 else z)) - state.rayZ), dz)))
        return (entry * distance if entry <= exit else float("nan"))
    

    # throws Exception
    def castViewRay(self, picked: list[GDGameLayer]) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        if not (self.state.hasViewRay):
            raise RuntimeError("Camera view ray unavailable")
        range: float = self.n(2)
        if not (range > 0.0):
            return False
        self.collect(self.p(1), self.selection)
        best: int = -1
        nearest: float = float("inf")
        for index in range(0, self.selection.size()):
            layer: GDGameLayer = self.selection.get(index)
            if java_predicate(layer, "isDestroyed"):
                continue
            anyType: GDObject = layer.gdObject
            if not (self.variables.has(anyType, "ProjectionDepth")):
                continue
            z: float = float((self.variables.get(anyType, "ProjectionZ")))
            depth: float = float((self.variables.get(anyType, "ProjectionDepth")))
            hit: float = GDInstruction.boxHit(self.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth)
            if hit < nearest:
                nearest = hit
                best = index
        if best < 0:
            return False
        self.state.intersectionX = self.state.rayX + nearest * self.state.rayDX
        self.state.intersectionY = self.state.rayY + nearest * self.state.rayDY
        self.pick(picked, self.selection.get(best))
        return True
    

    def withRayMask(self, name: str, animation: int, polygons: list[list[float]]) -> GDInstruction:
        masks: list[RayMask] = [None] * (((((len(self.rayMasks) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.rayMasks, 0, masks, 0, len(self.rayMasks))
        masks.__setitem__(len(self.rayMasks), GDInstruction.RayMask(name, animation, polygons))
        self.rayMasks = masks
        return self
    

    @staticmethod
    def hitPolygon(points: list[float], x: float, y: float, dx: float, dy: float, far: bool) -> float:
        best: float = float("nan")
        for i in range(0, len(points), 2):
            next: int = java_irem(((_jw if (_jw := i + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), len(points))
            edgeX: float = points[next] - points[i]
            edgeY: float = points[next + 1] - points[i + 1]
            cross: float = dx * edgeY - dy * edgeX
            if abs(cross) < 1e-10:
                continue
            px: float = points[i] - x
            py: float = points[i + 1] - y
            t: float = ((px * edgeY - py * edgeX) / cross if cross else java_fdiv((px * edgeY - py * edgeX), cross))
            u: float = ((px * dy - py * dx) / cross if cross else java_fdiv((px * dy - py * dx), cross))
            if u < 0.0 or u > 1.0 or t < 0.0 or t > 1.0:
                continue
            if math.isnan(best) or ((t > best if far else t < best)):
                best = t
        return best
    

    def spriteHit(self, anyType: GDObject, x: float, y: float, dx: float, dy: float, far: bool) -> float:
        from org.allbinary.game.layout.GDObject import GDObject
        for mask in self.rayMasks:
            if not (java_equals(mask.name, anyType.name)) or mask.animation != anyType.animation:
                continue
            if anyType.scaleX == 0.0 or anyType.scaleY == 0.0:
                return float("nan")
            originX: float = (anyType.X2() if anyType.scaleX < 0.0 else anyType.X())
            originY: float = (anyType.Y2() if anyType.scaleY < 0.0 else anyType.Y())
            best: float = float("nan")
            for polygon in mask.polygons:
                t: float = GDInstruction.hitPolygon(polygon, java_fdiv((x - originX), anyType.scaleX), java_fdiv((y - originY), anyType.scaleY), java_fdiv(dx, anyType.scaleX), java_fdiv(dy, anyType.scaleY), far)
                if math.isnan(best) or ((t > best if far else t < best)):
                    best = t
            return best
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far)
    

    # throws Exception
    def raycast(self, picked: list[GDGameLayer]) -> bool:
        from org.allbinary.game.layout.GDObject import GDObject
        x: float = self.n(1)
        y: float = self.n(2)
        polar: bool = java_equals(self.type_, "Raycast")
        first: float = self.n(3)
        second: float = self.n(4)
        dx: float = (math.cos(math.radians(first)) * second if polar else first - x)
        dy: float = (math.sin(math.radians(first)) * second if polar else second - y)
        far: bool = self.inverted
        best: float = float((-1 if far else 2))
        found: int = -1
        for i in range(0, self.selection.size()):
            anyType: GDObject = self.selection.get(i).gdObject
            radians: float = math.radians((anyType.Angle() if polar else 0))
            cos: float = math.cos(radians)
            sin: float = math.sin(radians)
            ox: float = x + self.originX * abs(anyType.scaleX) - anyType.CenterX()
            oy: float = y + self.originY * abs(anyType.scaleY) - anyType.CenterY()
            fraction: float = self.spriteHit(anyType, anyType.CenterX() + ox * cos + oy * sin, anyType.CenterY() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far)
            if (fraction >= best if far else fraction <= best):
                best = fraction
                found = i
        if found < 0:
            return False
        self.variables.set(self.scene, self.p(5), x + best * dx)
        self.variables.set(self.scene, self.p(6), y + best * dy)
        if self.resultNode >= 0:
            hits: GDInstanceSelection = self.state.picks(self.resultNode)
            for target in self.selection:
                hits.consider(target)
            hits.include(self.selection.get(found))
        self.pick(picked, self.selection.get(found))
        return True
# from java.lang.reflect.Array import Array
# from java.lang.reflect.Field import Field
# from java.lang.reflect.Modifier import Modifier
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from java.util.HashMap import HashMap
# from java.util.IdentityHashMap import IdentityHashMap
# from java.util.Map import Map
# from java.util.ArrayList import ArrayList
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDMarchingField import GDMarchingField
# from org.allbinary.game.layer.GDRectanglePath import GDRectanglePath
# from org.allbinary.game.layer.GDStrokeSurface import GDStrokeSurface
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.game.layer.GDRenderView import GDRenderView
# from org.allbinary.game.layer.GDChatBubble import GDChatBubble
# from org.allbinary.game.layer.GDRichText import GDRichText
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDScreenshot import GDScreenshot
# from org.allbinary.game.layout.GDPointer import GDPointer
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
# from org.allbinary.input.motion.button.TouchScreenTypesFactory import TouchScreenTypesFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject


def _GDInstruction_NO_ORBIT() -> object:
    from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
    return GDInstructionState.Orbit()

lazy_static(GDInstruction, "NO_ORBIT", _GDInstruction_NO_ORBIT)

def _GDInstruction_NO_SAVE_BINDINGS() -> object:
    from org.allbinary.game.canvas.GDSceneSave import GDSceneSave
    return GDSceneSave.Definition()

lazy_static(GDInstruction, "NO_SAVE_BINDINGS", _GDInstruction_NO_SAVE_BINDINGS)

