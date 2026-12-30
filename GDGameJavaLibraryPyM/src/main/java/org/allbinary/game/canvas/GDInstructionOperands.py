# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.Number import Number
from java.lang.JavaBoxes import Character
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.StringBuffer import StringBuilder


# Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands:
    RANKS_PER_SUIT: int = 13
    SUITS: int = 4
    GRID_NEIGHBORS: str = "__Minesweeper.Neighbors"
    NO_FILTERS: list[int] = [0] * (0)
    class PositionFilter:

        def _init_fields(self) -> None:
            if "target" not in vars(self): self.target: str = None
            if "horizontal" not in vars(self): self.horizontal: bool = False
            if "op" not in vars(self): self.op: str = None
            if "threshold" not in vars(self): self.threshold: str = None
            if "inverted" not in vars(self): self.inverted: bool = False
        

        def __init__(self, target: str, horizontal: bool, op: str, threshold: str, inverted: bool) -> None:
            __class__._init_fields(self)
            self.target = target
            self.horizontal = horizontal
            self.op = op
            self.threshold = threshold
            self.inverted = inverted

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.HashMap import HashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDUtil import GDUtil
        if "scene" not in vars(self): self.scene: GDSceneGlobals = None
        if "game" not in vars(self): self.game: GDGlobals = None
        if "state" not in vars(self): self.state: GDInstructionState = None
        if "variables" not in vars(self): self.variables: GDInstructionVariables = None
        self.util: GDUtil = GDUtil.getInstance()
        self.arguments: HashMap[str, object] = HashMap()
        self.selection: ArrayList[GDGameLayer] = ArrayList()
        self.other: ArrayList[GDGameLayer] = ArrayList()
        self.context: list[GDGameLayer] = [None] * (0)
        if "selected" not in vars(self): self.selected: int = 0
        self.nearestNode: int = -1
        self.instanceFilters: list[int] = GDInstructionOperands.NO_FILTERS
        if "pointerSource" not in vars(self): self.pointerSource: bool = False
        self.pointerSelection: str = ""
        self.countLayers: ArrayList[GDGameLayer] = ArrayList()
        self.positionFilters: ArrayList[PositionFilter] = ArrayList()
        if "pointOffsetX" not in vars(self): self.pointOffsetX: int = 0
        if "pointOffsetY" not in vars(self): self.pointOffsetY: int = 0
    

    @staticmethod
    def cardColor(id: float) -> str:
        return ("Red" if id <= float((_jw if (_jw := 2 * GDInstructionOperands.RANKS_PER_SUIT - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else "Black")
    

    # throws Exception
    def cardId(self, layer: GDGameLayer, behavior: str) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        path: str = "__behavior." + (behavior if behavior is not None else "null") + ".CardId"
        if not (self.variables.has(layer.gdObject, path)):
            return 0.0
        return self.numericVariable(layer.gdObject, path)
    

    # throws Exception
    def setCardId(self, layer: GDGameLayer, behavior: str, id: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.variables.set(layer.gdObject, "__behavior." + (behavior if behavior is not None else "null") + ".CardId", id)
    

    @staticmethod
    def cardNumber(id: float, member: str) -> float:
        if java_equals("Value", member):
            return java_frem(id, float(GDInstructionOperands.RANKS_PER_SUIT))
        if java_equals("SuiteId", member):
            return math.floor(java_fdiv(id, float(GDInstructionOperands.RANKS_PER_SUIT)))
        if java_equals("Id", member):
            return id
        raise ValueError("Unknown card property " + (member if member is not None else "null"))
    

    # throws Exception
    def checkCard(self, layer: GDGameLayer, type_: str, behavior: str, expression: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        id: float = self.cardId(layer, behavior)
        if type_.endswith("::CheckColor"):
            return java_equals(GDInstructionOperands.cardColor(id), self.text(expression))
        return GDInstructionOperands.cardNumber(id, java_substring(type_, type_.rfind("::Check") + 7)) == self.number(expression)
    

    def sourceLayer(self, candidates: ArrayList[GDGameLayer]) -> GDGameLayer:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.pointerSource:
            for candidate in candidates:
                if self.state.overPointer(candidate, self.util.MouseX(), self.util.MouseY()):
                    return candidate
        if self.nearestNode >= 0 and self.state.nearestByNode.containsKey(self.nearestNode):
            nearest: GDGameLayer = self.state.nearestByNode.get(self.nearestNode)
            if candidates.contains(nearest):
                return nearest
        if self.selected < self.selection.size() and candidates.contains(self.selection.get(self.selected)):
            return self.selection.get(self.selected)
        for candidate in self.context:
            if candidate is not None and candidates.contains(candidate):
                return candidate
        return candidates.get(0)
    

    def addPositionFilter(self, target: str, horizontal: bool, op: str, threshold: str, inverted: bool) -> None:
        self.positionFilters.add(GDInstructionOperands.PositionFilter(target, horizontal, op, threshold, inverted))
    

    # throws Exception
    def pickedCount(self, target: str, candidates: ArrayList[GDGameLayer]) -> int:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if java_predicate(self.positionFilters, "isEmpty"):
            return candidates.size()
        count: int = 0
        for candidate in candidates:
            picked: bool = True
            for filter in self.positionFilters:
                if java_equals(filter.target, target):
                    position: float = (candidate.gdObject.X() if filter.horizontal else candidate.gdObject.Y())
                    if filter.inverted == GDInstructionOperands.compare(position, filter.op, self.number(filter.threshold)):
                        picked = False
                        break
            if picked:
                count = count + 1 if count != 2147483647 else -2147483648
        return count
    

    # throws Exception
    def countInstances(self, target: str, picked: bool) -> int:
        if picked:
            self.collect(target, self.countLayers)
        else:
            self.collectScene(target, self.countLayers)
        return (self.pickedCount(target, self.countLayers) if picked else self.countLayers.size())
    

    def __init__(self, scene: GDSceneGlobals, game: GDGlobals) -> None:
        __class__._init_fields(self)
        self.scene = scene
        self.game = game
        self.state = scene.instructions
        self.variables = self.state.variables
    

    # throws Exception
    def collect(self, name: str, list_: ArrayList[GDGameLayer]) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.collectScene(name, list_)
        if not (java_predicate(self.pointerSelection, "isEmpty")) and java_equals(self.pointerSelection, name):
            for n in range((_jw if (_jw := list_.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                if not (self.state.overPointer(list_.get(n), self.util.MouseX(), self.util.MouseY())):
                    list_.remove(n)
        for node in self.instanceFilters:
            self.state.picks(node).restrict(list_)
    

    # throws Exception
    def copyGridFields(self, source: GDGameLayer, target: GDGameLayer, fields: list[list[str]]) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if source is None or target is None or java_predicate(source, "isDestroyed") or java_predicate(target, "isDestroyed"):
            return False
        for field in fields:
            if not (java_equals(source.gdObject.name, field[0])):
                continue
            path: str = field[1]
            value: object = (self.variables.get(source.gdObject, path) if self.variables.has(source.gdObject, path) else field[2])
            self.variables.set(target.gdObject, path, value)
        return True
    

    # throws Exception
    def collectScene(self, name: str, list_: ArrayList[GDGameLayer]) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        list_.clear()
        if self.state.releasedGroups.containsKey(name):
            picked: GDGameLayer = self.state.releasedGroups.get(name)
            if not (java_predicate(picked, "isDestroyed")):
                list_.add(picked)
            return
        self.variables.collect(self.scene, name, list_)
        if java_predicate(list_, "isEmpty"):
            self.variables.collect(self.game, name, list_)
    

    # throws Exception
    def owner(self, path: str) -> object:
        dot: int = path.find('.')
        bracket: int = path.find('[')
        end: int = (dot if bracket < 0 else (bracket if dot < 0 else min(dot, bracket)))
        root: str = (path if end < 0 else java_substring(path, 0, end))
        if not (self.variables.has(self.scene, root)) and self.variables.has(self.game, root):
            return self.game
        return self.scene
    

    @staticmethod
    def unquote(value: str) -> str:
        if len(value) >= 2 and value.startswith("\"") and value.endswith("\""):
            literal: str = java_substring(value, 1, (_jw if (_jw := len(value) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if literal.find('\\') < 0:
                return literal
            text: StringBuilder = StringBuilder()
            i = 0
            while i < len(literal):
                ch: str = literal[i]
                if ch == '\\' and (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < len(literal):
                    escaped: str = literal[(i := i + 1 if i < 1073741823 else (i + 1 if i != 2147483647 else -2147483648))]
                    if escaped != '\\' and escaped != '"':
                        text.append('\\')
                    text.append(escaped)
                else:
                    text.append(ch)
                i += 1
            return str(text)
        return value
    

    @staticmethod
    def compare(left: float, op: str, right: float) -> bool:
        switch_value = op
        if switch_value in ("=", "=="):
                return left == right
        elif switch_value in ("!=", "<>"):
                return left != right
        elif switch_value in ("<",):
                return left < right
        elif switch_value in ("<=",):
                return left <= right
        elif switch_value in (">",):
                return left > right
        elif switch_value in (">=",):
                return left >= right
        else:
                raise ValueError("Comparison " + (op if op is not None else "null"))
    

    def expressionProperty(self, anyType: GDObject, name: str) -> float:
        from org.allbinary.game.layout.GDObject import GDObject
        return GDInstructionOperands.property(anyType, name)
    

    @staticmethod
    def halfExtent(anyType: GDObject, horizontal: bool) -> float:
        from org.allbinary.game.layout.GDObject import GDObject
        width: float = float((anyType.width if horizontal else anyType.height))
        height: float = float((anyType.height if horizontal else anyType.width))
        angle: int = anyType.Angle() % 180
        if angle == 0:
            return width * 0.5
        if (angle if angle == -2147483648 else abs(angle)) == 90:
            return height * 0.5
        radians: float = math.radians(angle)
        return (abs(math.cos(radians)) * width + abs(math.sin(radians)) * height) * 0.5
    

    @staticmethod
    def edgeCoordinate(layer: GDGameLayer, side: str) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        horizontal: bool = java_equals("BoundingBoxLeft", side) or java_equals("BoundingBoxRight", side)
        return GDInstructionOperands.property(layer.gdObject, side) - ((layer.spriteOriginX() if horizontal else layer.spriteOriginY()))
    

    @staticmethod
    def movingCenter(layer: GDGameLayer, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        origin: int = (layer.spriteOriginX() if horizontal else layer.spriteOriginY())
        if origin == 0:
            return GDInstructionOperands.property(layer.gdObject, ("BoundingBoxCenterX" if horizontal else "BoundingBoxCenterY"))
        return ((layer.gdObject.X() + float(layer.gdObject.width) * 0.5 if horizontal else layer.gdObject.Y() + float(layer.gdObject.height) * 0.5)) - origin
    

    @staticmethod
    def distanceToClosestEdge(center: GDGameLayer, moving: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        x: float = GDInstructionOperands.movingCenter(moving, True)
        y: float = GDInstructionOperands.movingCenter(moving, False)
        left: float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        right: float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        top: float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        bottom: float = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if x >= left and x <= right and y >= top and y <= bottom:
            return java_fmin(java_fmin(x - left, right - x), java_fmin(y - top, bottom - y))
        return math.hypot(x - java_fmax(left, java_fmin(right, x)), y - java_fmax(top, java_fmin(bottom, y)))
    

    # throws Exception
    def rectangleObjects(self, name: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if isinstance(self.arguments.get(name), GDGameLayer):
            self.other.clear()
            self.other.add(self.arguments.get(name))
        else:
            self.collect(name, self.other)
    

    @staticmethod
    def property(anyType: GDObject, name: str) -> float:
        from org.allbinary.game.layout.GDObject import GDObject
        switch_value = name
        if switch_value in ("Opacity",):
                return anyType.opacity
        elif switch_value in ("CurrentTime",):
                return anyType.video.time()
        elif switch_value in ("Duration",):
                return anyType.video.duration()
        elif switch_value in ("Volume",):
                return anyType.video.volume()
        elif switch_value in ("PlaybackSpeed",):
                return 1.0
        elif switch_value in ("Width",):
                return float(anyType.width)
        elif switch_value in ("Height",):
                return float(anyType.height)
        elif switch_value in ("X",):
                return anyType.X()
        elif switch_value in ("Y",):
                return anyType.Y()
        elif switch_value in ("BoundingBoxLeft",):
                return anyType.X() + float(anyType.width) * 0.5 - GDInstructionOperands.halfExtent(anyType, True)
        elif switch_value in ("BoundingBoxTop",):
                return anyType.Y() + float(anyType.height) * 0.5 - GDInstructionOperands.halfExtent(anyType, False)
        elif switch_value in ("CenterX", "BoundingBoxCenterX"):
                return anyType.X() + float(anyType.width) * (0.5 - anyType.maskAnchorX)
        elif switch_value in ("CenterY", "BoundingBoxCenterY"):
                return anyType.Y() + float(anyType.height) * (0.5 - anyType.maskAnchorY)
        elif switch_value in ("BoundingBoxRight",):
                return anyType.X() + float(anyType.width) * 0.5 + GDInstructionOperands.halfExtent(anyType, True)
        elif switch_value in ("BoundingBoxBottom",):
                return anyType.Y() + float(anyType.height) * 0.5 + GDInstructionOperands.halfExtent(anyType, False)
        elif switch_value in ("Animation",):
                return float(anyType.animation)
        elif switch_value in ("AnimationSpeedScale",):
                return anyType.timeScale
        elif switch_value in ("SpineObject::Animation", "SpineObject::SpineObject::Animation"):
                return anyType.animationMixingDuration
        elif switch_value in ("ZOrder",):
                return float((_jw if (_jw := anyType.zOrder - anyType.placementDepthBase) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        elif switch_value in ("Direction",):
                return anyType.directionOrAngle()
        elif switch_value in ("ScaleX",):
                return anyType.scaleX
        elif switch_value in ("ScaleY",):
                return anyType.scaleY
        elif switch_value in ("Angle",):
                return anyType.Angle()
        else:
                raise ValueError("Object property " + (name if name is not None else "null"))
    

    @staticmethod
    def operator(expression: str, operators: str) -> int:
        depth: int = 0
        last: int = -1
        quoted: bool = False
        i = 0
        while i < len(expression):
            ch: str = expression[i]
            if quoted and ch == '\\':
                i = i + 1 if i != 2147483647 else -2147483648
                i += 1; continue
            if ch == '"':
                quoted = not (quoted)
            if quoted:
                i += 1; continue
            if ch == '(' or ch == '[':
                depth = depth + 1 if depth != 2147483647 else -2147483648
            if ch == ')' or ch == ']':
                depth = depth - 1 if depth != -2147483648 else 2147483647
            if depth < 0:
                raise ValueError("Unbalanced expression " + (expression if expression is not None else "null"))
            if depth == 0 and operators.find(ch) >= 0:
                previous: int = (_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while previous >= 0 and expression[previous].isspace():
                    previous = previous - 1 if previous != -2147483648 else 2147483647
                if previous < 0 or "+-*/(".find(expression[previous]) >= 0:
                    i += 1; continue
                if previous > 0 and "eE".find(expression[previous]) >= 0 and expression[(_jw if (_jw := previous - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].isdigit() and (ch == '+' or ch == '-'):
                    i += 1; continue
                last = i
            i += 1
        if depth != 0 or quoted:
            raise ValueError("Unbalanced expression " + (expression if expression is not None else "null"))
        return last
    

    @staticmethod
    def term(value: str) -> str:
        term: str = java_trim(value)
        if term.startswith("this.gdUtil."):
            return java_substring(term, len("this.gdUtil."))
        if term.startswith("gdUtil."):
            return java_substring(term, len("gdUtil."))
        return term
    

    @staticmethod
    def path(value: str) -> str:
        name: str = java_trim(value)
        if name.startswith("this.globals."):
            return java_substring(name, len("this.globals."))
        if name.startswith("this.gameGlobals."):
            return java_substring(name, len("this.gameGlobals."))
        if name.startswith("globals."):
            return java_substring(name, len("globals."))
        if name.startswith("gameGlobals."):
            return java_substring(name, len("gameGlobals."))
        if name.startswith("this."):
            return java_substring(name, len("this."))
        return name
    

    # throws Exception
    def scope(self, expression: str) -> object:
        if expression.startswith("this.gameGlobals.") or expression.startswith("gameGlobals."):
            return self.game
        if expression.startswith("this.") or expression.startswith("globals."):
            return self.scene
        return self.owner(expression)
    

    @staticmethod
    def stringValue(value: object) -> str:
        if isinstance(value, Number):
            number: Number = value
            if float(number) == float(int(number)):
                return str(int(number))
        return java_str(value)
    

    # throws Exception
    def variableText(self, owner: object, path: str) -> str:
        open: int = path.find('[')
        if open > 0 and path.endswith("]") and not (("][" in path)):
            base: str = java_substring(path, 0, open)
            if self.variables.has(owner, base):
                array: object = self.variables.get(owner, base)
                if java_predicate(type(array), "isArray"):
                    index: int = java_d2i(self.number(java_substring(path, (_jw if (_jw := open + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(path) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    if index < 0 or index >= Array.getLength(array):
                        return ""
                    return GDInstructionOperands.stringValue(Array.get(array, index))
        if not (self.variables.has(owner, path)):
            return ""
        return GDInstructionOperands.stringValue(self.variables.get(owner, path))
    

    @staticmethod
    def channel(hue: float, saturation: float, lightness: float, offset: int) -> int:
        k: float = java_frem((float(offset) + hue / 30.0), 12.0)
        amplitude: float = saturation * java_fmin(lightness, 1.0 - lightness)
        factor: float = java_fmax(-1, java_fmin(1, java_fmin(k - 3.0, 9.0 - k)))
        return (_jw if (_jw := java_round(255.0 * (lightness - amplitude * factor))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # throws Exception
    def rgbMean(self, arguments: str) -> str:
        from org.allbinary.game.layer.GDRichText import GDRichText
        last: int = GDInstructionOperands.operator(arguments, ",")
        first: int = GDInstructionOperands.operator(java_substring(arguments, 0, last), ",")
        low: int = GDRichText.rgb(self.text(java_substring(arguments, 0, first)))
        high: int = GDRichText.rgb(self.text(java_substring(arguments, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)))
        ratio: float = self.number(java_substring(arguments, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        color: StringBuilder = StringBuilder()
        for shift in range(16, 0 - 1, -8):
            if shift < 16:
                color.append(';')
            a: int = ((_jw if (_jw := ((low) % 0x100000000) >> ((shift) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
            b: int = ((_jw if (_jw := ((high) % 0x100000000) >> ((shift) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
            color.append(max(0, min(255, (_jw if (_jw := java_round(float(a) + ratio * float(((_jw if (_jw := b - a) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        return str(color)
    

    # throws Exception
    def hslToRgb(self, arguments: str) -> str:
        last: int = GDInstructionOperands.operator(arguments, ",")
        if last <= 0:
            raise ValueError("Expected HSL components")
        first: int = GDInstructionOperands.operator(java_substring(arguments, 0, last), ",")
        if first <= 0 or GDInstructionOperands.operator(java_substring(arguments, 0, first), ",") >= 0:
            raise ValueError("Expected three HSL components")
        hue: float = java_frem((java_frem(self.number(java_substring(arguments, 0, first)), 360.0) + 360.0), 360.0)
        saturation: float = java_fmax(0, java_fmin(100, self.number(java_substring(arguments, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)))) / 100.0
        lightness: float = java_fmax(0, java_fmin(100, self.number(java_substring(arguments, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) / 100.0
        return str(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + ";" + str(GDInstructionOperands.channel(hue, saturation, lightness, 8)) + ";" + str(GDInstructionOperands.channel(hue, saturation, lightness, 4))
    

    # throws Exception
    def cameraLayer(self, arguments: str) -> str:
        comma: int = GDInstructionOperands.operator(arguments, ",")
        return self.text((arguments if comma < 0 else java_substring(arguments, 0, comma)))
    

    # throws Exception
    def structurePath(self, raw: str) -> str:
        path: str = GDInstructionOperands.path(raw)
        result: StringBuilder = StringBuilder()
        start: int = 0
        open: int = path.find('[')
        while open >= 0:
            end: int = java_index_of(path, ']', open)
            if end == -1:
                return path
            identifier: str = java_substring(path, (_jw if (_jw := open + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
            base: str = java_substring(path, 0, open)
            arrayOwner: object = self.owner(base)
            if start == 0 and self.variables.has(arrayOwner, base) and java_predicate(type(self.variables.get(arrayOwner, base)), "isArray"):
                result.append(base).append('.').append(java_d2i(self.number(identifier)))
            elif identifier.find('.') > 0 and not (identifier.startswith("\"")):
                result.append(path, start, open).append('.').append(self.text(identifier))
            elif self.arguments.containsKey(identifier):
                result.append(path, start, open).append('.').append(self.arguments.get(identifier))
            elif identifier.startswith("\"") or identifier.endswith(")"):
                result.append(path, start, open).append('.').append(self.text(identifier))
            else:
                result.append(path, start, open).append('.').append(identifier)
            start = (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            open = java_index_of(path, '[', start)
        return str(result.append(java_substring(path, start)))
    

    # throws Exception
    def objectText(self, name: str, field: str) -> str:
        from org.allbinary.game.layout.GDObject import GDObject
        self.collect(name, self.other)
        if java_predicate(self.other, "isEmpty"):
            return ""
        owner: GDObject = self.sourceLayer(self.other).gdObject
        return (self.variableText(owner, field) if self.variables.has(owner, field) else "")
    

    # throws Exception
    def choose(self, argument: str) -> str:
        choices: list[str] = self.text(argument).split(",", -1)
        return choices[(getattr(self.util, "Random_j1_1", self.util.Random) if type(self.util).__name__ == "GDUtil" else self.util.Random)((_jw if (_jw := len(choices) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))]
    

    @staticmethod
    def parseChoice(raw: str) -> float:
        value: str = java_trim(raw)
        index: int = (1 if value.startswith("+") or value.startswith("-") else 0)
        start: int = index
        while index < len(value) and value[index] >= '0' and value[index] <= '9':
            index = index + 1 if index != 2147483647 else -2147483648
        digits: int = (_jw if (_jw := index - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if index < len(value) and value[index] == '.':
            index = index + 1 if index != 2147483647 else -2147483648
            while index < len(value) and value[index] >= '0' and value[index] <= '9':
                index = index + 1 if index != 2147483647 else -2147483648
                digits = digits + 1 if digits != 2147483647 else -2147483648
        if digits == 0:
            return float("nan")
        if index < len(value) and (value[index] == 'E' or value[index] == 'e'):
            exp: int = ((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))
            if index < len(value) and (value[index] == '-' or value[index] == '+'):
                index = index + 1 if index != 2147483647 else -2147483648
            after: int = index
            while index < len(value) and value[index] >= '0' and value[index] <= '9':
                index = index + 1 if index != 2147483647 else -2147483648
            if index == after:
                index = exp
        return float(java_substring(value, 0, index))
    

    def digits(self, value: long, size: int) -> str:
        text: str = str(value)
        return ((_js if (_js := java_substring("000", 0, (_jw if (_jw := size - len(text)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) is not None else "null") + (text if text is not None else "null") if len(text) < size else text)
    

    # throws Exception
    def text(self, value: str) -> str:
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        from org.allbinary.game.canvas.GDCharacterSelector import GDCharacterSelector
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.game.canvas.GDDirectories import GDDirectories
        from org.allbinary.logic.io.file.FileSystem import FileSystem
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        expression: str = GDInstructionOperands.term(value)
        if java_predicate(expression, "isEmpty") or java_equals(expression, "EMPTY_STRING"):
            return ""
        plus: int = GDInstructionOperands.operator(expression, "+")
        if plus > 0:
            return (_js if (_js := self.text(java_substring(expression, 0, plus))) is not None else "null") + (_js if (_js := self.text(java_substring(expression, (_jw if (_jw := plus + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) is not None else "null")
        if expression.startswith("\""):
            return GDInstructionOperands.unquote(expression)
        if expression.endswith(".ClickedButtonId()"):
            objectName: str = GDInstructionOperands.path(java_substring(expression, 0, expression.find(".ClickedButtonId()")))
            return self.state.titleClicks.getOrDefault(objectName, "")
        open: int = expression.find('(')
        if open >= 0 and expression.endswith(")"):
            function: str = java_substring(expression, 0, open)
            arg: str = java_trim(java_substring(expression, (_jw if (_jw := open + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if function.startswith("DialogueTree::"):
                operation: str = GDInstructionOperands.term(java_substring(function, len("DialogueTree::")))
                if java_equals("Option", operation):
                    return self.state.dialogue.option(java_d2i(self.number(arg)))
                if java_equals("OptionsCount", operation):
                    return java_str(self.state.dialogue.optionCount())
                return self.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
            if function.endswith(".PickedChoice") or function.endswith(".FocusedChoice") or function.endswith(".Speaker") or function.endswith(".Portrait"):
                self.collect(java_substring(function, 0, function.find('.')), self.other)
                if not (java_predicate(self.other, "isEmpty")):
                    box: GDDialogueBox = self.sourceLayer(self.other).dialogueBox
                    if box is not GDDialogueBox.EMPTY:
                        if function.endswith(".PickedChoice"):
                            return box.picked(self.state.frameIndex())
                        if function.endswith(".FocusedChoice"):
                            return box.focusedChoice()
                        if function.endswith(".Speaker"):
                            return box.speaker()
                        return box.portrait()
            if function.endswith(".SelectedItem") or function.endswith(".LockedItemChoice") or function.endswith(".FocusedItem"):
                self.collect(java_substring(function, 0, function.find('.')), self.other)
                if java_predicate(self.other, "isEmpty"):
                    return ""
                owner: GDGameLayer = self.sourceLayer(self.other)
                if owner.characterSelector is not GDCharacterSelector.EMPTY:
                    if function.endswith(".LockedItemChoice"):
                        return owner.characterSelector.lockedChoice()
                    if function.endswith(".FocusedItem"):
                        return owner.characterSelector.focused()
                    return owner.characterSelector.selected()
                return self.variableText(owner.gdObject, "SelectedItemId")
            if function.endswith(".ItemIcon") or function.endswith(".EquippedItem") or function.endswith(".FailureReason"):
                self.collect(java_substring(function, 0, function.find('.')), self.other)
                if java_predicate(self.other, "isEmpty"):
                    return ""
                shop: GDShopDialog = self.other.get(0).shop
                if function.endswith(".FailureReason"):
                    return shop.failure()
                return (shop.image(self.text(arg)) if function.endswith(".ItemIcon") else shop.equipped(self.text(arg)))
            if java_equals(function, "SettingsDialog::ChoiceValue") or java_equals(function, "SettingsDialog::this.gdUtil.ChoiceValue"):
                return self.state.dialogs.label(self.text(arg))
            if (".Swipe::" in function) and function.endswith("Average4Direction"):
                return self.state.objectSwipe.average(False)
            if (".Swipe::" in function) and function.endswith("Average8Direction"):
                return self.state.objectSwipe.average(True)
            switch_value = function
            if switch_value in ("",):
                    return self.text(arg)
            elif switch_value in ("FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath"):
                    return GDDirectories.getInstance().desktopPath()
            elif switch_value in ("FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath"):
                    return GDDirectories.getInstance().documentsPath()
            elif switch_value in ("FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter"):
                    return java_str(FileSystem.PathDelimiter())
            elif switch_value in ("LastPressedKey",):
                    return self.state.lastPressedKey()
            elif switch_value in ("Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool"):
                    return self.state.selectedTool
            elif switch_value in ("NewLine",):
                    return "\n"
            elif switch_value in ("GetArgumentAsString",):
                    return GDInstructionOperands.stringValue(self.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
            elif switch_value in ("VariableString",):
                    return self.variableText(self.scope(arg), (self.structurePath(arg) if ("[" in arg) else GDInstructionOperands.path(arg)))
            elif switch_value in ("GlobalVariableString",):
                    globalTextPath: str = (self.structurePath(arg) if ("][" in arg) or ("." in arg) else GDInstructionOperands.path(arg))
                    if self.game.implicitStructureStrings.containsKey(globalTextPath):
                        return self.game.implicitStructureStrings.get(globalTextPath)
                    return self.variableText(self.game, globalTextPath)
            elif switch_value in ("Choose::RandomString", "Choose::this.gdUtil.RandomString"):
                    return self.choose(arg)
            elif switch_value in ("ArrayTools::Join", "ArrayTools::this.gdUtil.Join"):
                    comma: int = GDInstructionOperands.operator(arg, ",")
                    source: str = java_trim(java_substring(arg, 0, comma))
                    values: object = self.variables.get(self.scope(source), GDInstructionOperands.path(source))
                    if not ((type(values) is list)):
                        return ""
                    return String.join(self.text(java_substring(arg, (_jw if (_jw := comma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), values)
            elif switch_value in ("SubStr",):
                    end: int = GDInstructionOperands.operator(arg, ",")
                    split: int = GDInstructionOperands.operator(java_substring(arg, 0, end), ",")
                    original: str = self.text(java_substring(arg, 0, split))
                    begin: int = min(len(original), max(0, java_d2i(self.number(java_substring(arg, (_jw if (_jw := split + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)))))
                    length: int = max(0, java_d2i(self.number(java_substring(arg, (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
                    return java_substring(original, begin, (_jw if (_jw := begin + min(length, (_jw if (_jw := len(original) - begin) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif switch_value in ("VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus"):
                    return self.state.voiceRecognition.status()
            elif switch_value in ("VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError"):
                    return self.state.voiceRecognition.error()
            elif switch_value in ("VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText"):
                    return self.state.voiceRecognition.result()
            elif switch_value in ("Gamepads::this.gdUtil.GamepadType",):
                    return self.state.gamepadType(java_d2i(self.number(arg)))
            elif switch_value in ("Gamepads::this.gdUtil.LastButtonString",):
                    layoutComma: int = GDInstructionOperands.operator(arg, ",")
                    return self.state.lastGamepadButton(java_d2i(self.number(java_substring(arg, 0, layoutComma))), self.text(java_substring(arg, (_jw if (_jw := layoutComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("CommonUtils::this.gdUtil.ToLocaleString",):
                    return NumberFormat.getNumberInstance().format(self.number(arg))
            elif switch_value in ("TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime"):
                    if True:
                        seconds: int = max(0, java_round(self.number(arg)))
                        partial: str = (_js if (_js := self.digits(java_irem(java_ldiv(seconds, 60), 60), 2)) is not None else "null") + ":" + (_js if (_js := self.digits((seconds % 60 if seconds >= 0 else -(-seconds % 60)), 2)) is not None else "null")
                        return (partial if seconds < 3600 else (_js if (_js := self.digits(java_ldiv(seconds, 3600), 2)) is not None else "null") + ":" + (partial if partial is not None else "null"))
            elif switch_value in ("TimeFormatter::this.gdUtil.SecondsToHHMMSS000",):
                    millis: int = math.floorMod(java_d2l((self.number(arg) * 1000.0)), 86400000)
                    clock: str = (_js if (_js := self.digits(java_ldiv(millis, 3600000), 2)) is not None else "null") + ":" + (_js if (_js := self.digits(java_irem(java_ldiv(millis, 60000), 60), 2)) is not None else "null") + ":" + (_js if (_js := self.digits(java_irem(java_ldiv(millis, 1000), 60), 2)) is not None else "null") + "." + (_js if (_js := self.digits((millis % 1000 if millis >= 0 else -(-millis % 1000)), 3)) is not None else "null")
                    return (java_substring(clock, 3) if millis < 3600000 else clock)
            elif switch_value in ("PlayerAuthentication::this.gdUtil.Username",):
                    return ""
            elif switch_value in ("SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer"):
                    return self.state.swipe.layer
            elif switch_value in ("LargeNumberToString", "ToString"):
                    return GDInstructionOperands.stringValue(self.number(arg))
            elif switch_value in ("PlayingCard::Color", "PlayingCard::this.gdUtil.Color"):
                    return GDInstructionOperands.cardColor(self.number(arg))
            elif switch_value in ("ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb"):
                    return self.hslToRgb(arg)
            elif switch_value in ("ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean"):
                    return self.rgbMean(arg)
            else:
                    if function.endswith(".VariableString") and self.selected < self.selection.size():
                        anyType: GDObject = self.selection.get(self.selected).gdObject
                        if java_equals(function, (anyType.name if anyType.name is not None else "null") + ".VariableString"):
                            return self.variableText(anyType, GDInstructionOperands.path(arg))
                    if function.endswith(".AnimationName"):
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - len(".AnimationName")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        if java_predicate(self.other, "isEmpty"):
                            return ""
                        anyType: GDObject = self.sourceLayer(self.other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    if function.endswith(".ObjectName"):
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - len(".ObjectName")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        return ("" if java_predicate(self.other, "isEmpty") else self.other.get(0).gdObject.name)
                    if function.endswith(".String"):
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - len(".String")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        return ("" if java_predicate(self.other, "isEmpty") else self.other.get(0).Text())
                    if function.endswith("GDGameLayer.Text"):
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - len("GDGameLayer.Text")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        return ("" if java_predicate(self.other, "isEmpty") else self.sourceLayer(self.other).Text())
                    if function.endswith(".VariableString"):
                        return self.objectText(java_substring(function, 0, function.find('.')), arg)
                    if function.endswith(".Animation::Name") or function.endswith(".Animation::this.gdUtil.Name"):
                        self.collect(java_substring(function, 0, function.find('.')), self.other)
                        if java_predicate(self.other, "isEmpty"):
                            return ""
                        animated: GDObject = self.sourceLayer(self.other).gdObject
                        return animated.getAnimationFromIndex(animated.animation)
                    if function.endswith(".AnimationName"):
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - len(".AnimationName")) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        if java_predicate(self.other, "isEmpty"):
                            return ""
                        anyType: GDObject = self.sourceLayer(self.other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    if function.endswith(".ObjectName"):
                        if not (java_predicate(self.state.clickedObject, "isEmpty")):
                            return self.state.clickedObject
                        self.collect(java_substring(function, 0, (_jw if (_jw := len(function) - 11) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.other)
                        return ("" if java_predicate(self.other, "isEmpty") else self.other.get(0).gdObject.name)
                    if function.endswith(".Layer"):
                        name: str = java_substring(function, 0, (_jw if (_jw := len(function) - 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if isinstance(self.arguments.get(name), GDGameLayer):
                            return (self.arguments.get(name)).gdObject.gdLayerName
                        if self.selected < self.selection.size() and java_equals(name, self.selection.get(self.selected).gdObject.name):
                            return self.selection.get(self.selected).gdObject.gdLayerName
                        self.collect(name, self.other)
                        return ("" if java_predicate(self.other, "isEmpty") else self.other.get(0).gdObject.gdLayerName)
                    return GDInstructionOperands.stringValue(self.number(expression))
        if self.state.eventNumbers.containsKey(expression):
            return GDInstructionOperands.stringValue(self.state.eventNumbers.get(expression))
        if self.arguments.containsKey(expression):
            return GDInstructionOperands.stringValue(self.arguments.get(expression))
        name: str = GDInstructionOperands.path(expression)
        separator: int = expression.find('.')
        if separator > 0 and not (expression.startswith("this.")) and not (expression.startswith("globals.")) and not (expression.startswith("gameGlobals.")):
            self.collect(java_substring(expression, 0, separator), self.other)
            if not (java_predicate(self.other, "isEmpty")):
                data: GDObject = self.sourceLayer(self.other).gdObject
                property: str = java_substring(expression, (_jw if (_jw := separator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                arrayStart: int = property.find('[')
                if arrayStart > 0 and property.endswith("]") and self.variables.has(data, java_substring(property, 0, arrayStart)):
                    return self.variableText(data, property)
                if self.variables.has(data, property):
                    return self.variableText(data, property)
        bracket: int = name.find('[')
        if bracket > 0 and name.endswith("]") and self.variables.has(self.owner(name), java_substring(name, 0, bracket)):
            return self.variableText(self.owner(name), name)
        close: int = java_index_of(name, "].", (_jw if (_jw := bracket + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if bracket > 0 and close > bracket:
            index: int = java_d2i(self.number(java_substring(name, (_jw if (_jw := bracket + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), close)))
            field: str = (_js if (_js := java_substring(name, 0, (_jw if (_jw := bracket + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) is not None else "null") + str(index) + (_js if (_js := java_substring(name, close)) is not None else "null")
            if self.state.structureStrings.containsKey(field):
                return self.state.structureStrings.get(field)
            childPath: str = self.structurePath(field)
            childOwner: object = self.scope(expression)
            if self.variables.has(childOwner, childPath):
                return self.variableText(childOwner, childPath)
        scope: object = self.scope(expression)
        if self.variables.has(scope, name):
            return self.variableText(scope, name)
        field: int = expression.find('.')
        if field > 0 and Character.isJavaIdentifierStart(expression[0]):
            return self.objectText(java_substring(expression, 0, field), java_substring(expression, (field if field is not None else "null") + str(1)))
        return expression
    

    # throws Exception
    def numericVariable(self, scope: object, path: str) -> float:
        if scope is self.scene and self.state.sliderNumbers.containsKey(path):
            return self.state.sliderNumbers.get(path)
        if not (self.variables.has(scope, path)):
            return 0.0
        value: object = self.variables.get(scope, path)
        if isinstance(value, Number):
            return float((value))
        if isinstance(value, bool):
            return float((1 if java_equals(True, value) else 0))
        literal: str = java_trim(str(value))
        if java_predicate(literal, "isEmpty"):
            return 0.0
        return float(literal)
    

    # throws Exception
    def behaviorValue(self, layer: GDGameLayer, function: str, argument: str) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        method: str = function.replace("::this.gdUtil.", "::")
        if (".PlayingCard::" in method):
            return GDInstructionOperands.cardNumber(self.cardId(layer, "PlayingCard"), java_substring(method, method.rfind("::") + 2))
        if method.endswith("::AimingAngle"):
            return layer.gdObject.turret(java_substring(method, method.find('.') + 1, method.find("::"))).angle()
        if method.endswith(".PathPainter::IntersectionX") or method.endswith(".PathPainter::IntersectionY"):
            if self.state.fieldPaths.containsKey(layer):
                path: GDFieldPath = self.state.fieldPaths.get(layer)
                return (path.hitX if method.endswith("IntersectionX") else path.hitY)
            field: str = "__behavior.PathPainter.MarchingSquare" + (_js if (_js := java_substring(method, method.find("::") + 2)) is not None else "null")
            if self.variables.has(layer.gdObject, field):
                return self.numericVariable(layer.gdObject, field)
        raise ValueError("Unknown behavior expression " + (function if function is not None else "null"))
    

    # throws Exception
    def groupCenter(self, group: str, horizontal: bool) -> float:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        layers: ArrayList[GDGameLayer] = ArrayList()
        self.collect(java_trim(group), layers)
        min: float = float("inf")
        max: float = float("-inf")
        for layer in layers:
            if java_predicate(layer, "isDestroyed"):
                continue
            min = __import__("builtins").min(min, GDInstructionOperands.property(layer.gdObject, ("BoundingBoxLeft" if horizontal else "BoundingBoxTop")))
            max = __import__("builtins").max(max, GDInstructionOperands.property(layer.gdObject, ("BoundingBoxRight" if horizontal else "BoundingBoxBottom")))
        return ((min + max) * 0.5 if min <= max else 0)
    

    # throws Exception
    def betweenPositions(self, coordinates: str, distance: bool) -> float:
        third: int = GDInstructionOperands.operator(coordinates, ",")
        second: int = GDInstructionOperands.operator(java_substring(coordinates, 0, third), ",")
        first: int = GDInstructionOperands.operator(java_substring(coordinates, 0, second), ",")
        x1: float = self.number(java_substring(coordinates, 0, first))
        y1: float = self.number(java_substring(coordinates, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), second))
        x2: float = self.number(java_substring(coordinates, (_jw if (_jw := second + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), third))
        y2: float = self.number(java_substring(coordinates, (_jw if (_jw := third + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if distance:
            return math.hypot(x2 - x1, y2 - y1)
        return math.degrees(math.atan2(y2 - y1, x2 - x1))
    

    # throws Exception
    def number(self, value: str) -> float:
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.canvas.GDRecolorizer import GDRecolorizer
        from org.allbinary.game.canvas.GDInstruction import GDInstruction
        from org.allbinary.game.canvas.GDLinkedGrid import GDLinkedGrid
        from org.allbinary.game.canvas.GDDialogueBox import GDDialogueBox
        from org.allbinary.game.canvas.GDWeaponHud import GDWeaponHud
        from org.allbinary.game.canvas.GDUpgradePicker import GDUpgradePicker
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
        from org.allbinary.game.layout.GDObject import GDObject
        expression: str = GDInstructionOperands.term(value)
        if java_predicate(expression, "isEmpty"):
            return 0.0
        if java_equals(expression, "gameTickTimeDelayHelper.startTime") or java_equals(expression, "this.gameTickTimeDelayHelper.startTime"):
            return float(self.util.globalsGameTickTimeDelayHelper.startTime)
        try:
            return float(expression)
        except ValueError as notLiteral:
            pass
        split: int = GDInstructionOperands.operator(expression, "+-")
        if split < 0:
            split = GDInstructionOperands.operator(expression, "*/")
        if split > 0:
            left: float = self.number(java_substring(expression, 0, split))
            right: float = self.number(java_substring(expression, (_jw if (_jw := split + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            switch_value = expression[split]
            if switch_value in ('+',):
                    return left + right
            elif switch_value in ('-',):
                    return left - right
            elif switch_value in ('*',):
                    return left * right
            else:
                    return (left / right if right else java_fdiv(left, right))
        if expression.startswith("-"):
            return -self.number(java_substring(expression, 1))
        open: int = expression.find('(')
        if open >= 0 and expression.endswith(")"):
            function: str = java_substring(expression, 0, open)
            arg: str = java_substring(expression, (_jw if (_jw := open + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if (".Swipe::" in function):
                return self.state.objectSwipe.measure(function)
            if function.startswith("SwipeGesture::"):
                return self.state.swipe.value(function, self.state.sceneTime())
            switch_value = function
            if switch_value in ("Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount"):
                    return self.state.gamepadCount()
            elif switch_value in ("SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce"):
                    if True:
                        separator: int = GDInstructionOperands.operator(arg, ",")
                        if separator < 0:
                            return 0.0
                        return self.state.touchStick(java_d2i(self.number(java_substring(arg, 0, separator))), self.text(java_substring(arg, (_jw if (_jw := separator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), function.endswith("StickAngle"))
            elif switch_value in ("Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce"):
                    if True:
                        stickComma: int = GDInstructionOperands.operator(arg, ",")
                        return self.state.stick(java_d2i(self.number(java_substring(arg, 0, stickComma))), self.text(java_substring(arg, (_jw if (_jw := stickComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), function.endswith("StickAngle"))
            elif switch_value in ("Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID"):
                    return self.state.lastButtonId(java_d2i(self.number(arg)))
            elif switch_value in ("Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue"):
                    if True:
                        lastComma: int = GDInstructionOperands.operator(arg, ",")
                        firstComma: int = GDInstructionOperands.operator(java_substring(arg, 0, lastComma), ",")
                        return self.state.axisValue(java_d2i(self.number(java_substring(arg, 0, firstComma))), self.text(java_substring(arg, (_jw if (_jw := firstComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), lastComma)), self.text(java_substring(arg, (_jw if (_jw := lastComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue"):
                    return self.state.dialogs.number(self.text(arg))
            elif switch_value in ("StrFind",):
                    if True:
                        separator: int = GDInstructionOperands.operator(arg, ",")
                        if separator < 0:
                            return float(-1)
                        searched: str = self.text(java_substring(arg, 0, separator))
                        return searched.find(self.text(java_substring(arg, (_jw if (_jw := separator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("StrLength",):
                    return float(len(self.text(arg)))
            elif switch_value in ("DistanceBetweenPositions",):
                    return self.betweenPositions(arg, True)
            elif switch_value in ("DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha"):
                    return self.state.orientationAlpha()
            elif switch_value in ("DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta"):
                    return self.state.orientationBeta()
            elif switch_value in ("DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma"):
                    return self.state.orientationGamma()
            elif switch_value in ("SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave"):
                    return self.state.saves.elapsed(True, self.state.sceneTime())
            elif switch_value in ("SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad"):
                    return self.state.saves.elapsed(False, self.state.sceneTime())
            elif switch_value in ("ToRad",):
                    return math.radians(self.number(arg))
            elif switch_value in ("ToDeg",):
                    return math.degrees(self.number(arg))
            elif switch_value in ("cos",):
                    return math.cos(self.number(arg))
            elif switch_value in ("sign",):
                    return math.signum(self.number(arg))
            elif switch_value in ("sin",):
                    return math.sin(self.number(arg))
            elif switch_value in ("atan2",):
                    axes: int = GDInstructionOperands.operator(arg, ",")
                    return math.atan2(self.number(java_substring(arg, 0, axes)), self.number(java_substring(arg, (_jw if (_jw := axes + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("AngleBetweenPositions",):
                    return self.betweenPositions(arg, False)
            elif switch_value in ("FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"):
                    if True:
                        self.collect(GDInstructionOperands.path(arg), self.other)
                        horizontal: bool = function.endswith("X")
                        min: int = 2147483647
                        max: int = -2147483648
                        for item in self.other:
                            if not (java_predicate(item, "isDestroyed")):
                                min = __import__("builtins").min(min, (item.getXP() if horizontal else item.getYP()))
                                max = __import__("builtins").max(max, (item.getX2() if horizontal else item.getY2()))
                        if max < min:
                            return ((self.state.cameraLeft("") + java_divide(self.util.SceneWindowWidth(), 2) if horizontal else self.state.cameraTop("") + java_divide(self.util.SceneWindowHeight(), 2)))
                        return (float(max) + float(min)) / 2.0
            elif switch_value in ("DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount"):
                    self.collect(GDInstructionOperands.path(arg), self.other)
                    return (0 if java_predicate(self.other, "isEmpty") else self.numericVariable(self.sourceLayer(self.other).gdObject, ("__DungeonGenerator.RoomID" if function.endswith("RoomID") else "__DungeonGenerator.Neighbors")))
            elif switch_value in ("MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount"):
                    self.collect(GDInstructionOperands.path(arg), self.other)
                    return (0 if java_predicate(self.other, "isEmpty") else self.numericVariable(self.sourceLayer(self.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS))
            elif switch_value in ("Count",):
                    return float(self.countInstances(GDInstructionOperands.path(arg), True))
            elif switch_value in ("", "Variable", "VariableNumber"):
                    if ("][" in arg) or ("]." in arg) or (".VariableString(" in arg) or ("[\"" in arg):
                        return self.numericVariable(self.scope(arg), self.structurePath(arg))
                    return self.number(arg)
            elif switch_value in ("GlobalVariable",):
                    return self.numericVariable(self.game, GDInstructionOperands.path(arg))
            elif switch_value in ("GetArgumentAsNumber",):
                    if True:
                        argument: str = java_trim(str(self.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)))
                        return (0.0 if java_predicate(argument, "isEmpty") else float(argument))
            elif switch_value in ("SceneWindowWidth", "CameraWidth"):
                    return self.util.SceneWindowWidth()
            elif switch_value in ("ScreenHeight", "SceneWindowHeight", "CameraHeight"):
                    return self.util.SceneWindowHeight()
            elif switch_value in ("MouseX", "CursorX"):
                    centerX: float = java_fdiv(self.util.SceneWindowWidth(), 2.0)
                    mouseLayerX: str = self.cameraLayer(arg)
                    return self.state.projectedOrigin(mouseLayerX, True) + centerX + java_divide((self.util.MouseX() - centerX), self.state.cameraZoom(mouseLayerX))
            elif switch_value in ("MouseY", "CursorY"):
                    centerY: float = java_fdiv(self.util.SceneWindowHeight(), 2.0)
                    mouseLayerY: str = self.cameraLayer(arg)
                    return self.state.projectedOrigin(mouseLayerY, False) + centerY + java_divide((self.util.MouseY() - centerY), self.state.cameraZoom(mouseLayerY))
            elif switch_value in ("min", "max"):
                    divider: int = GDInstructionOperands.operator(arg, ",")
                    lhs: float = self.number(java_substring(arg, 0, divider))
                    rhs: float = self.number(java_substring(arg, (_jw if (_jw := divider + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    return (__import__("builtins").min(lhs, rhs) if java_equals("min", function) else __import__("builtins").max(lhs, rhs))
            elif switch_value in ("lerp",):
                    weight: int = GDInstructionOperands.operator(arg, ",")
                    boundary: int = GDInstructionOperands.operator(java_substring(arg, 0, weight), ",")
                    from_: float = self.number(java_substring(arg, 0, boundary))
                    return from_ + (self.number(java_substring(arg, (_jw if (_jw := boundary + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), weight)) - from_) * self.number(java_substring(arg, (_jw if (_jw := weight + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            elif switch_value in ("clamp",):
                    last: int = GDInstructionOperands.operator(arg, ",")
                    first: int = GDInstructionOperands.operator(java_substring(arg, 0, last), ",")
                    return __import__("builtins").max(self.number(java_substring(arg, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)), __import__("builtins").min(self.number(java_substring(arg, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), self.number(java_substring(arg, 0, first))))
            elif switch_value in ("PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX"):
                    return self.state.pinchCenter(True, self.text(arg))
            elif switch_value in ("PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY"):
                    return self.state.pinchCenter(False, self.text(arg))
            elif switch_value in ("StartedTouchOrMouseCount", "StartedTouchCount"):
                    return self.state.startedTouches()
            elif switch_value in ("StartedTouchOrMouseId", "StartedTouchId"):
                    return self.state.startedId(java_d2i(self.number(arg)))
            elif switch_value in ("TouchX", "TouchY"):
                    idExpression: str = arg
                    touchSeparator: int = GDInstructionOperands.operator(idExpression, ",")
                    while touchSeparator >= 0:
                        idExpression = java_substring(idExpression, 0, touchSeparator)
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    touchId: int = java_d2i(self.number(idExpression))
                    return self.state.touchCoordinate(touchId, java_equals("TouchX", function))
            elif switch_value in ("ToNumber",):
                    try:
                        return float(self.text(arg))
                    except ValueError as invalid:
                        return 0.0
                    return math.sqrt(self.number(arg))
            elif switch_value in ("sqrt",):
                    return math.sqrt(self.number(arg))
            elif switch_value in ("mod",):
                    moduloComma: int = GDInstructionOperands.operator(arg, ",")
                    divisor: float = self.number(java_substring(arg, (_jw if (_jw := moduloComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    return (0 if divisor == 0.0 else java_frem(self.number(java_substring(arg, 0, moduloComma)), divisor))
            elif switch_value in ("pow",):
                    powerComma: int = GDInstructionOperands.operator(arg, ",")
                    return math.pow(self.number(java_substring(arg, 0, powerComma)), self.number(java_substring(arg, (_jw if (_jw := powerComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("floor",):
                    return math.floor(self.number(arg))
            elif switch_value in ("ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha"):
                    pixelComma: int = GDInstructionOperands.operator(arg, ",")
                    px: int = java_d2i(self.number(java_substring(arg, 0, pixelComma)))
                    py: int = java_d2i(self.number(java_substring(arg, (_jw if (_jw := pixelComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    return self.state.channel(function, px, py)
            elif switch_value in ("roundTo",):
                    roundSeparator: int = GDInstructionOperands.operator(arg, ",")
                    precision: float = math.pow(10, self.number(java_substring(arg, (_jw if (_jw := roundSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    return (math.floor(self.number(java_substring(arg, 0, roundSeparator)) * precision + 0.5) / precision if precision else java_fdiv(math.floor(self.number(java_substring(arg, 0, roundSeparator)) * precision + 0.5), precision))
            elif switch_value in ("round",):
                    return math.floor(self.number(arg) + 0.5)
            elif switch_value in ("ceil",):
                    return math.ceil(self.number(arg))
            elif switch_value in ("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"):
                    return self.groupCenter(arg, function.endswith("X"))
            elif switch_value in ("PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId"):
                    return GDInstructionOperands.cardNumber(self.number(arg), java_substring(function, function.rfind("::") + 2).replace("this.gdUtil.", ""))
            elif switch_value in ("PlayingCard::Count", "PlayingCard::this.gdUtil.Count"):
                    return float((_jw if (_jw := GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif switch_value in ("RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge"):
                    if True:
                        edgeSeparator: int = GDInstructionOperands.operator(arg, ",")
                        if edgeSeparator < 0:
                            return 0.0
                        self.rectangleObjects(java_trim(java_substring(arg, 0, edgeSeparator)))
                        if java_predicate(self.other, "isEmpty"):
                            return 0.0
                        center: GDGameLayer = self.sourceLayer(self.other)
                        self.rectangleObjects(java_trim(java_substring(arg, (_jw if (_jw := edgeSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if java_predicate(self.other, "isEmpty"):
                            return 0.0
                        return GDInstructionOperands.distanceToClosestEdge(center, self.sourceLayer(self.other))
            elif switch_value in ("PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue"):
                    return float((_jw if (_jw := GDInstructionOperands.RANKS_PER_SUIT - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif switch_value in ("CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY"):
                    return self.state.curves.endpoint(self.text(arg), function.endswith("X"))
            elif switch_value in ("XFromAngleAndDistance", "YFromAngleAndDistance"):
                    if True:
                        splitAt: int = GDInstructionOperands.operator(arg, ",")
                        if splitAt < 0:
                            raise ValueError("Expected angle and distance")
                        radians: float = math.radians(self.number(java_substring(arg, 0, splitAt)))
                        distance: float = self.number(java_substring(arg, (_jw if (_jw := splitAt + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        return distance * ((math.cos(radians) if function.startswith("X") else math.sin(radians)))
            elif switch_value in ("Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber"):
                    return GDInstructionOperands.parseChoice(self.choose(arg))
            elif switch_value in ("RandomWithStep",):
                    stepSeparator: int = GDInstructionOperands.operator(arg, ",")
                    limitSeparator: int = GDInstructionOperands.operator(java_substring(arg, 0, stepSeparator), ",")
                    return (getattr(self.util, "RandomWithStep_j3_2", self.util.RandomWithStep) if type(self.util).__name__ == "GDUtil" else self.util.RandomWithStep)(java_d2i(self.number(java_substring(arg, 0, limitSeparator))), java_d2i(self.number(java_substring(arg, (_jw if (_jw := limitSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), stepSeparator))), java_d2i(self.number(java_substring(arg, (_jw if (_jw := stepSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
            elif switch_value in ("Noise::Seed", "Noise::this.gdUtil.Seed"):
                    return self.state.noise.seed()
            elif switch_value in ("Noise::Simplex2", "Noise::this.gdUtil.Simplex2"):
                    if True:
                        noiseSeparator: int = GDInstructionOperands.operator(arg, ",")
                        return self.state.noise2d("", self.number(java_substring(arg, 0, noiseSeparator)), self.number(java_substring(arg, (_jw if (_jw := noiseSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("Noise::Noise2d", "Noise::this.gdUtil.Noise2d"):
                    if True:
                        noiseSecondComma: int = GDInstructionOperands.operator(arg, ",")
                        noiseFirstComma: int = GDInstructionOperands.operator(java_substring(arg, 0, noiseSecondComma), ",")
                        generator: str = self.text(java_substring(arg, 0, noiseFirstComma))
                        return self.state.noise2d(generator, self.number(java_substring(arg, (_jw if (_jw := noiseFirstComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), noiseSecondComma)), self.number(java_substring(arg, (_jw if (_jw := noiseSecondComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map"):
                    if True:
                        numbers: list[float] = [0.0] * (5)
                        end: int = len(arg)
                        for index in range(4, 0 - 1, -1):
                            start: int = GDInstructionOperands.operator(java_substring(arg, 0, end), ",")
                            numbers[index] = self.number(java_substring(arg, (_jw if (_jw := start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end))
                            end = start
                        if numbers[2] == numbers[1]:
                            return numbers[3]
                        return numbers[3] + java_fdiv((numbers[0] - numbers[1]) * (numbers[4] - numbers[3]), (numbers[2] - numbers[1]))
            elif switch_value in ("RandomFloat",):
                    return self.util.RandomFloat(self.number(arg))
            elif switch_value in ("RandomFloatInRange",):
                    floatComma: int = GDInstructionOperands.operator(arg, ",")
                    return (getattr(self.util, "RandomFloatInRange_j2_1", self.util.RandomFloatInRange) if type(self.util).__name__ == "GDUtil" else self.util.RandomFloatInRange)(self.number(java_substring(arg, 0, floatComma)), self.number(java_substring(arg, (_jw if (_jw := floatComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            elif switch_value in ("RandomInRange",):
                    comma: int = GDInstructionOperands.operator(arg, ",")
                    return self.util.RandomInRange(java_d2i(self.number(java_substring(arg, 0, comma))), java_d2i(self.number(java_substring(arg, (_jw if (_jw := comma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
            elif switch_value in ("Random",):
                    return (getattr(self.util, "Random_j1_1", self.util.Random) if type(self.util).__name__ == "GDUtil" else self.util.Random)(java_d2i(self.number(arg)))
            elif switch_value in ("DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount"):
                    return self.state.dialogue.optionCount()
            elif switch_value in ("AngleDifference",):
                    angleSeparator: int = GDInstructionOperands.operator(arg, ",")
                    return math.IEEEremainder(self.number(java_substring(arg, 0, angleSeparator)) - self.number(java_substring(arg, (_jw if (_jw := angleSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), 360.0)
            elif switch_value in ("exp",):
                    return math.exp(self.number(arg))
            elif switch_value in ("abs",):
                    return abs(self.number(arg))
            elif switch_value in ("MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY"):
                    self.state.relativePointer.hover(self.util.MouseX(), self.util.MouseY())
                    return (self.state.relativePointer.dx if function.endswith("MovementX") else self.state.relativePointer.dy)
            elif switch_value in ("MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor"):
                    return self.state.relativePointer.touchSpeed
            elif switch_value in ("MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY"):
                    return self.state.touchCoordinate(java_d2i(self.number(arg)), function.endswith("TouchX"))
            elif switch_value in ("WithThreeJS::this.gdUtil.CameraAngle",):
                    axis: str = self.text(arg)
                    if java_equals("X", axis):
                        return -math.IEEEremainder(self.state.cameraPitch, 360)
                    if java_equals("Y", axis):
                        return math.IEEEremainder(self.state.cameraYaw, 360)
                    raise NotImplementedError("Camera axis " + (axis if axis is not None else "null"))
            elif switch_value in ("TimerElapsedTime",):
                    return self.state.timerSeconds(self.text(arg))
            elif switch_value in ("Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX"):
                    return self.state.intersectionX
            elif switch_value in ("Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY"):
                    return self.state.intersectionY
            elif switch_value in ("ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue"):
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(self.text(arg))).hue * 360.0
            elif switch_value in ("ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation"):
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(self.text(arg))).saturation * 100.0
            elif switch_value in ("ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness"):
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(self.text(arg))).lightness * 100.0
            elif switch_value in ("LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum"):
                    self.collect(java_trim(arg), self.other)
                    if java_predicate(self.other, "isEmpty"):
                        return 0.0
                    return self.numericVariable(self.sourceLayer(self.other).gdObject, GDLinkedGrid.DISTANCE)
            elif switch_value in ("FPS::FPS", "FPS::PreciseFPS"):
                    return self.state.frameRate()
            elif switch_value in ("TimeDelta",):
                    return self.util.TimeDelta()
            elif switch_value in ("SoundChannelVolume", "MusicChannelVolume"):
                    if True:
                        volumeChannel: Channel = ((self.game.soundChannels if java_equals("SoundChannelVolume", function) else self.game.musicChannels)).get(java_d2i(self.number(arg)))
                        return (0 if volumeChannel is None else volumeChannel.volume + volumeChannel.volumeFraction)
            elif switch_value in ("MusicChannelPlayingOffset",):
                    music: Channel = self.game.musicChannels.get(java_d2i(self.number(arg)))
                    return (0 if music is None else java_fdiv(music.player.getMediaTime(), 1000000.0))
            elif switch_value in ("TimeFromStart",):
                    return self.state.sceneTime() * 0.001
            elif switch_value in ("TimeScale",):
                    return self.state.timeScale
            elif switch_value in ("LayerTimeScale",):
                    return self.state.layerTimeScale.getOrDefault(self.text(arg), 1.0)
            elif switch_value in ("Time",):
                    return self.util.Time(self.text(arg))
            elif switch_value in ("CameraZoom",):
                    return self.state.cameraZoom(self.cameraLayer(arg))
            elif switch_value in ("CameraX", "CameraCenterX"):
                    return self.state.cameraLeft(self.cameraLayer(arg)) + java_fdiv(self.util.SceneWindowWidth(), 2.0)
            elif switch_value in ("CameraY", "CameraCenterY"):
                    return self.state.cameraTop(self.cameraLayer(arg)) + java_fdiv(self.util.SceneWindowHeight(), 2.0)
            elif switch_value in ("CameraRotation", "VueRotation", "CameraAngle"):
                    return self.state.cameraAngles.getOrDefault(self.cameraLayer(arg), 0.0)
            elif switch_value in ("CameraBorderLeft",):
                    return self.state.cameraLeft(self.cameraLayer(arg))
            elif switch_value in ("CameraBorderTop",):
                    return self.state.cameraTop(self.cameraLayer(arg))
            elif switch_value in ("CameraBorderRight",):
                    return self.state.cameraLeft(self.cameraLayer(arg)) + self.util.SceneWindowWidth()
            elif switch_value in ("CameraBorderBottom",):
                    return self.state.cameraTop(self.cameraLayer(arg)) + self.util.SceneWindowHeight()
            elif switch_value in ("ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf"):
                    splitAt: int = GDInstructionOperands.operator(arg, ",")
                    if splitAt < 0:
                        return float(-1)
                    sourceName: str = GDInstructionOperands.path(java_trim(java_substring(arg, 0, splitAt)))
                    items: object = self.variables.get(self.scope(sourceName), sourceName)
                    if not (java_predicate(type(items), "isArray")):
                        return float(-1)
                    sought: float = self.number(java_substring(arg, (_jw if (_jw := splitAt + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    for at in range(0, Array.getLength(items)):
                        item: object = Array.get(items, at)
                        if isinstance(item, Number) and float((item)) == sought:
                            return float(at)
                    return float(-1)
            elif switch_value in ("Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity"):
                    separator: int = GDInstructionOperands.operator(arg, ",")
                    if separator < 0:
                        return 0.0
                    inventoryName: str = self.text(java_substring(arg, 0, separator))
                    itemName: str = self.text(java_substring(arg, (_jw if (_jw := separator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    if java_predicate(itemName, "isEmpty"):
                        return 0.0
                    return self.numericVariable(self.scene, "Inventories." + (inventoryName if inventoryName is not None else "null") + "." + (itemName if itemName is not None else "null") + java_str(((".Capacity" if function.endswith("ItemCapacity") else ".Count"))))
            elif switch_value in ("SceneInstancesCount",):
                    return float(self.countInstances(GDInstructionOperands.path(arg), False))
            elif switch_value in ("PickedInstancesCount",):
                    return float(self.countInstances(GDInstructionOperands.path(arg), True))
            elif switch_value in ("VariableChildCount",):
                    return self.variables.count(self.scope(arg), (self.structurePath(arg) if ("][" in arg) else GDInstructionOperands.path(arg)))
            elif switch_value in ("GlobalVariableChildCount",):
                    return self.variables.count(self.game, GDInstructionOperands.path(arg))
            else:
                    dot: int = function.find('.')
                    if dot > 0:
                        name: str = java_substring(function, 0, dot)
                        method: str = java_substring(function, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        layer: GDGameLayer = None
                        if self.selected < self.selection.size() and java_equals(name, self.selection.get(self.selected).gdObject.name):
                            layer = self.selection.get(self.selected)
                        else:
                            self.collect(name, self.other)
                            if java_predicate(self.other, "isEmpty"):
                                return 0.0
                            layer = self.sourceLayer(self.other)
                        behaviorSeparator: int = method.find("::")
                        if layer.dialogueBox is not GDDialogueBox.EMPTY:
                            if java_equals(method, "LineCount"):
                                return layer.dialogueBox.lineCount()
                            if java_equals(method, "CurrentLineIndex"):
                                return layer.dialogueBox.lineIndex()
                        if layer.weaponHud is not GDWeaponHud.EMPTY and java_equals(method, "ActiveSlot"):
                            return layer.weaponHud.selected()
                        if method.startswith("FireBullet::"):
                            stat: str = GDInstructionOperands.term(java_substring(method, len("FireBullet::")))
                            if java_equals(stat, "ReloadTimeLeft"):
                                return __import__("builtins").max(0, self.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - self.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            if java_equals(stat, "ShotsPerReload") or java_equals(stat, "ShotsBeforeNextReload") or java_equals(stat, "AmmoQuantity") or java_equals(stat, "ReloadDuration"):
                                return self.numericVariable(layer.gdObject, "__behavior.FireBullet." + (stat if stat is not None else "null"))
                        if layer.upgradePicker is not GDUpgradePicker.EMPTY:
                            if java_equals(method, "RerollCount") or java_equals(method, "this.gdUtil.RerollCount"):
                                return float(layer.upgradePicker.rerolls)
                            if java_equals(method, "CardCount") or java_equals(method, "this.gdUtil.CardCount"):
                                return layer.upgradePicker.count()
                        if method.startswith("PlayingCard::"):
                            return self.behaviorValue(layer, function, arg)
                        if behaviorSeparator > 0 and method.endswith("Id") and java_predicate(arg, "isEmpty"):
                            behavior: str = java_substring(method, 0, (_jw if (_jw := behaviorSeparator + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            property: str = GDInstructionOperands.term(java_substring(method, (_jw if (_jw := behaviorSeparator + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                            return self.numericVariable(layer.gdObject, (behavior if behavior is not None else "null") + (property if property is not None else "null"))
                        if java_equals(method, "TweenBehavior::Progress") or java_equals(method, "TweenBehavior::this.gdUtil.Progress"):
                            return self.state.tweens.progress(layer, self.text(arg), self.state.sceneTime())
                        if java_equals("JoystickAngle", method) or java_equals("JoystickForce", method) or java_equals("StickAngle", method):
                            return self.state.joystick(layer, not (java_equals("JoystickForce", method)))
                        if java_equals("StickForce", method) and isinstance(layer.gdObject, SoftJoystickInterface):
                            return self.state.joystick(layer, False)
                        if java_equals(method, "PlatformerObject::MaxSpeed") or java_equals(method, "PlatformerObject::this.gdUtil.MaxSpeed"):
                            return self.state.platforms.maximumSpeed(layer)
                        if method.startswith("PlatformerObject::"):
                            setting: str = java_substring(method, (_jw if (_jw := behaviorSeparator + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).replace("this.gdUtil.", "")
                            switch_value = setting
                            if switch_value in ("Gravity",):
                                    return self.state.platforms.gravity(layer)
                            elif switch_value in ("MaxFallingSpeed",):
                                    return self.state.platforms.maxFall(layer)
                            elif switch_value in ("JumpSustainTime",):
                                    return self.state.platforms.sustain(layer)
                            elif switch_value in ("JumpSpeed",):
                                    return self.state.platforms.jumpSpeed(layer)
                        if method.startswith("PlatformerEvaluator::"):
                            measurement: str = java_substring(method, (_jw if (_jw := behaviorSeparator + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).replace("this.gdUtil.", "")
                            jumpSeparator: int = GDInstructionOperands.operator(arg, ",")
                            if java_equals(measurement, "JumpPeakY") or java_equals(measurement, "JumpPeakTime"):
                                return self.state.platforms.evaluateJump(layer, measurement, 0, self.number(arg))
                            if jumpSeparator >= 0 and (java_equals(measurement, "JumpY") or java_equals(measurement, "JumpUpTime") or java_equals(measurement, "JumpDownTime")):
                                return self.state.platforms.evaluateJump(layer, measurement, self.number(java_substring(arg, 0, jumpSeparator)), self.number(java_substring(arg, (_jw if (_jw := jumpSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if method.endswith("::CurrentSpeed") or method.endswith("::this.gdUtil.CurrentSpeed"):
                            return self.state.platforms.horizontalSpeed(layer)
                        if method.startswith("Physics2::") or method.startswith("Physics2Behavior::"):
                            property: str = java_substring(method, method.find("::") + 2).replace("this.gdUtil.", "")
                            if java_equals(property, "TimeScale"):
                                return self.state.physics().timeScale()
                            if ("Joint" in property) and not (java_equals(property, "JointReactionForce")):
                                return self.state.physics().jointValue(property, java_d2i(self.number(arg)))
                            if java_equals(property, "Mass"):
                                return self.state.physics().mass(layer)
                            if java_equals(property, "MassCenterX"):
                                return self.state.physics().massCenter(layer, True)
                            if java_equals(property, "MassCenterY"):
                                return self.state.physics().massCenter(layer, False)
                            if java_equals(property, "LinearVelocityAngle"):
                                if not (self.state.physics().ready()):
                                    return 0.0
                                return math.degrees(math.atan2(self.state.physics().velocity(layer, False), self.state.physics().velocity(layer, True)))
                            if java_equals(property, "LinearVelocity") or java_equals(property, "LinearVelocityLength"):
                                if not (self.state.physics().ready()):
                                    return 0.0
                                return math.hypot(self.state.physics().velocity(layer, True), self.state.physics().velocity(layer, False))
                            if java_equals(property, "LinearVelocityX") or java_equals(property, "LinearVelocityY"):
                                if self.state.physics().ready():
                                    return self.state.physics().velocity(layer, property.endswith("X"))
                        if method.endswith("::JointReactionForce") or method.endswith("::this.gdUtil.JointReactionForce"):
                            return self.state.physics().reactionForce(java_d2i(self.number(arg)))
                        if method.startswith("RectangleMovement::"):
                            return layer.rectanglePath.value(java_substring(method, method.rfind(':') + 1).replace("this.gdUtil.", ""))
                        if method.startswith("SpeedPathMovement::") and method.endswith("MovementAngle"):
                            return self.state.curves.angle(layer)
                        if method.startswith("SpeedPathMovement::") and method.endswith("Speed"):
                            return self.state.curves.speed(layer)
                        if java_equals("TopDownMovement::Angle", method) or java_equals("TopDownMovement::this.gdUtil.Angle", method):
                            return self.state.topDown.angle(layer)
                        if java_equals(method, "Territory::Completion") or java_equals(method, "Territory::this.gdUtil.Completion"):
                            return layer.field.completion()
                        if method.startswith("MarchingSquaresBehavior::"):
                            fieldMethod: str = GDInstructionOperands.term(java_substring(method, method.find("::") + 2))
                            if java_equals("CellWidth", fieldMethod):
                                return layer.field.cellWidth()
                            if java_equals("CellHeight", fieldMethod):
                                return layer.field.cellHeight()
                            if java_equals("ContourThreshold", fieldMethod):
                                return layer.field.threshold()
                            if java_equals("DimensionX", fieldMethod):
                                return layer.field.columns()
                            if java_equals("DimensionY", fieldMethod):
                                return layer.field.rows()
                            if java_equals("AreaLeft", fieldMethod) or java_equals("AreaTop", fieldMethod):
                                return 0.0
                            if java_equals("AreaRight", fieldMethod):
                                return layer.field.width()
                            if java_equals("AreaBottom", fieldMethod):
                                return layer.field.height()
                            if java_equals("NormalX", fieldMethod) or java_equals("NormalY", fieldMethod) or java_equals("NormalZ", fieldMethod):
                                normalSeparator: int = GDInstructionOperands.operator(arg, ",")
                                return layer.field.normal(self.number(java_substring(arg, 0, normalSeparator)), self.number(java_substring(arg, (_jw if (_jw := normalSeparator + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), ord(fieldMethod[6]) - ord('X'))
                            if java_equals("FieldValue", fieldMethod):
                                pointComma: int = GDInstructionOperands.operator(arg, ",")
                                return layer.field.valueAt(self.number(java_substring(arg, 0, pointComma)), self.number(java_substring(arg, (_jw if (_jw := pointComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if ("::" in method) and not (method.startswith("DraggableSliderControl::")) and not (method.startswith("Physics2::this.gdUtil.LinearVelocity")):
                            return self.behaviorValue(layer, function, arg)
                        if java_equals(method, "Charges") or java_equals(method, "this.gdUtil.Charges"):
                            return layer.abilities.charges(self.text(arg))
                        if java_equals(method, "ForceLength"):
                            return self.state.eventForces.speed(layer)
                        if java_equals(method, "ForceX") or java_equals(method, "ForceY"):
                            return self.state.eventForces.component(layer, java_equals(method, "ForceX"), self.state.frameIndex())
                        if java_equals(method, "ForceAngle"):
                            return self.state.eventForces.angle(layer)
                        if java_equals(method, "ObjectTimerElapsedTime"):
                            return self.state.readObjectTimer(layer, self.text(arg))
                        if java_equals(method, "AngleToObject"):
                            self.collect(java_trim(arg), self.other)
                            if java_predicate(self.other, "isEmpty"):
                                return 0.0
                            center: GDObject = self.sourceLayer(self.other).gdObject
                            return math.degrees(math.atan2(center.CenterY() - layer.gdObject.CenterY(), center.CenterX() - layer.gdObject.CenterX()))
                        if java_equals(method, "AngleToPosition"):
                            angleSeparatorForPoint: int = GDInstructionOperands.operator(arg, ",")
                            return math.degrees(math.atan2(self.number(java_substring(arg, (_jw if (_jw := angleSeparatorForPoint + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) - layer.gdObject.CenterY(), self.number(java_substring(arg, 0, angleSeparatorForPoint)) - layer.gdObject.CenterX()))
                        if java_equals(method, "VariableChildCount"):
                            return self.variables.count(layer.gdObject, GDInstructionOperands.path(arg))
                        if java_equals(method, "Sprite"):
                            return layer.getIndexedAnimationInterface().getFrame()
                        if java_equals(method, "XOffset"):
                            return layer.textureOffsetX
                        if java_equals(method, "YOffset"):
                            return layer.textureOffsetY
                        if java_equals(method, "ClaimedReward"):
                            return self.numericVariable(layer.gdObject, "ClaimedAmount")
                        if java_equals(method, "ActiveSlot"):
                            return self.numericVariable(layer.gdObject, "ActiveSlotNum")
                        if java_equals(method, "Variable"):
                            return self.numericVariable(layer.gdObject, arg)
                        if java_equals("Physics2::this.gdUtil.LinearVelocityX", method):
                            return java_predicate(layer, "isMovingX")
                        if java_equals("Physics2::this.gdUtil.LinearVelocityY", method):
                            return java_predicate(layer, "isMovingY")
                        if java_equals("DistanceToPosition", method):
                            distanceComma: int = GDInstructionOperands.operator(arg, ",")
                            return math.hypot(self.number(java_substring(arg, 0, distanceComma)) - layer.gdObject.CenterX(), self.number(java_substring(arg, (_jw if (_jw := distanceComma + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) - layer.gdObject.CenterY())
                        if java_equals("Distance", method):
                            self.collect(arg, self.other)
                            if java_predicate(self.other, "isEmpty"):
                                return 0.0
                            target: GDObject = self.other.get(0).gdObject
                            return math.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY())
                        if java_equals("ChosenLevel", method):
                            return float(layer.selector.chosen)
                        if java_equals("ItemLevel", method):
                            return layer.shop.level(self.text(arg))
                        if java_equals("Money", method):
                            return layer.shop.money(self.text(arg))
                        if java_equals("Scale::Value", method) or java_equals("Scale::this.gdUtil.Value", method):
                            return layer.gdObject.scaleX
                        if java_equals("Value", method) or java_equals("this.gdUtil.Value", method):
                            return self.state.panelControls.get(layer)
                        if java_equals("DraggableSliderControl::this.gdUtil.Value", method) or java_equals("DraggableSliderControl::Value", method):
                            return self.state.sliderValues.getOrDefault(layer, 0.0)
                        if (java_equals("PointX", method) or java_equals("PointY", method)) and java_predicate(self.state, "hasPhysics") and self.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg))):
                            return self.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), java_equals("PointX", method))
                        if java_equals("PointX", method) or java_equals("PointY", method):
                            horizontal: bool = java_equals("PointX", method)
                            point: str = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if self.state.hasOffsetOrigin(layer.gdObject, point) and not (self.state.platforms.usesLayerBounds(layer)):
                                return self.state.spriteWorldPoint(layer.gdObject, point, horizontal)
                            coordinate: int = self.state.pointOffset(layer, point, (0 if horizontal else 1), (self.pointOffsetX if horizontal else self.pointOffsetY))
                            scale: float = (layer.gdObject.scaleX if horizontal else layer.gdObject.scaleY)
                            offset: int = java_round(abs(scale) * float(coordinate), 32)
                            dimension: int = (layer.gdObject.width if horizontal else layer.gdObject.height)
                            return ((layer.getXP() if horizontal else layer.getYP())) + (((_jw if (_jw := dimension - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if scale < 0.0 else offset))
                        return self.expressionProperty(layer.gdObject, method)
            raise ValueError("Unsupported numeric expression " + (expression if expression is not None else "null"))
        if self.arguments.containsKey(expression):
            return float(str(self.arguments.get(expression)))
        if self.state.eventNumbers.containsKey(expression):
            return self.state.eventNumbers.get(expression)
        arrayStart: int = expression.find('[')
        arrayEnd: int = java_index_of(expression, "].", (_jw if (_jw := arrayStart + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if arrayStart > 0 and arrayEnd > arrayStart and not (java_predicate(self.state.structureStrings, "isEmpty")):
            arrayName: str = GDInstructionOperands.path(java_substring(expression, 0, arrayStart))
            item: int = java_d2i(self.number(java_substring(expression, (_jw if (_jw := arrayStart + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), arrayEnd)))
            key: str = (arrayName if arrayName is not None else "null") + '[' + java_str(item) + (_js if (_js := java_substring(expression, arrayEnd)) is not None else "null")
            if self.state.structureStrings.containsKey(key):
                valueText: str = self.state.structureStrings.get(key)
                return (0 if java_predicate(valueText, "isEmpty") else float(valueText))
        dot: int = expression.find('.')
        if dot > 0 and not (expression.startswith("this.")):
            self.collect(java_substring(expression, 0, dot), self.other)
            if not (java_predicate(self.other, "isEmpty")):
                owner: GDObject = self.sourceLayer(self.other).gdObject
                path: str = java_substring(expression, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                bracket: int = path.find('[')
                if bracket > 0 and path.endswith("]"):
                    fieldName: str = java_substring(path, 0, bracket)
                    if not (self.variables.has(owner, fieldName)):
                        return 0.0
                    array: object = self.variables.get(owner, fieldName)
                    index: int = java_d2i(self.number(java_substring(path, (_jw if (_jw := bracket + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(path) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    if not (java_predicate(type(array), "isArray")) or index < 0 or index >= Array.getLength(array):
                        return 0.0
                    return float(str(Array.get(array, index)))
                return self.numericVariable(owner, path)
        bracketStart: int = expression.find('[')
        if bracketStart > 0 and expression.endswith("]"):
            container: str = java_substring(expression, 0, bracketStart)
            parent: object = self.scope(container)
            field: str = GDInstructionOperands.path(container)
            if not (self.variables.has(parent, field)):
                return 0.0
            values: object = self.variables.get(parent, field)
            if not (java_predicate(type(values), "isArray")) and ("." in java_substring(expression, bracketStart)):
                return self.numericVariable(parent, self.structurePath(expression))
            nested: int = java_index_of(expression, "][", (_jw if (_jw := bracketStart + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if nested > 0 and (type(values) is list):
                row: int = java_d2i(self.number(java_substring(expression, (_jw if (_jw := bracketStart + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nested)))
                col: int = java_d2i(self.number(java_substring(expression, (_jw if (_jw := nested + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                rows: list[list[str]] = values
                if row < 0 or row >= len(rows) or col < 0 or col >= len(rows[row]):
                    return 0.0
                return float(rows[row][col])
            index: int = java_d2i(self.number(java_substring(expression, (_jw if (_jw := bracketStart + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            if not (java_predicate(type(values), "isArray")) or index < 0 or index >= Array.getLength(values):
                return 0.0
            entry: object = Array.get(values, index)
            if entry is None:
                return 0.0
            if isinstance(entry, Number):
                return float((entry))
            return float(str(entry))
        return self.numericVariable(self.scope(expression), GDInstructionOperands.path(expression))
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from java.lang.reflect.Array import Array
# from java.text.NumberFormat import NumberFormat
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRichText import GDRichText
# from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDUtil import GDUtil


