# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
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
from java.lang.StringBuffer import StringBuilder
from org.allbinary.game.layout.GDNode import GDNode
from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands


# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
@java_inherited_overloads
class GDExtensionExpression(GDNode):
    @java_inherited_overloads
    class Frame(GDInstructionOperands):
        def _java_defaults(self):
            vars(self).setdefault("groups", None)
            vars(self).setdefault("factories", None)
            vars(self).setdefault("iterationCount", 0)
            vars(self).setdefault("result", 0.0)
            vars(self).setdefault("returned", None)
            vars(self).setdefault("hasReturn", False)
            vars(self).setdefault("receiverDeleted", False)
            vars(self).setdefault("registry", None)
            vars(self).setdefault("extension", None)
            vars(self).setdefault("behaviorType", None)
            vars(self).setdefault("opacity", 0)
            vars(self).setdefault("outlineOpacity", 0)
            vars(self).setdefault("outlineWidth", 0)
            vars(self).setdefault("fillColor", None)
            vars(self).setdefault("outlineColor", None)

        def _init_fields(self) -> None:
            from java.util.HashMap import HashMap
            self.groups: HashMap[str, ArrayList[GDGameLayer]] = HashMap()
            self.factories: HashMap[str, GDExtensionObjectList] = HashMap()
            if "iterationCount" not in vars(self): self.iterationCount: int = 0
            if "result" not in vars(self): self.result: float = 0.0
            self.returned: object = 0
            if "hasReturn" not in vars(self): self.hasReturn: bool = False
            if "receiverDeleted" not in vars(self): self.receiverDeleted: bool = False
            if "registry" not in vars(self): self.registry: object = None
            self.extension: str = ""
            self.behaviorType: str = ""
            self.opacity: int = 255
            self.outlineOpacity: int = 255
            if "outlineWidth" not in vars(self): self.outlineWidth: int = 0
            self.fillColor: str = "255;255;255"
            self.outlineColor: str = "0;0;0"
        

        def canContinue(self) -> bool:
            if (setattr(self, "iterationCount", (_jv0 := self.iterationCount + 1 if self.iterationCount < 1073741823 else (self.iterationCount + 1 if self.iterationCount != 2147483647 else -2147483648))) or _jv0) > 1000000:
                raise RuntimeError("Extension loop did not finish")
            return True
        

        # throws Exception
        def repetitions(self, expression: str) -> int:
            return max(0, java_d2i(self.number(expression)))
        

        # throws Exception
        def indexedPath(self, path: str) -> str:
            start: int = path.find('[')
            if start < 0:
                return path
            result: StringBuilder = StringBuilder(java_substring(path, 0, start))
            while start >= 0:
                end: int = java_index_of(path, ']', (_jw if (_jw := start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if end < 0:
                    raise ValueError(path)
                key: str = java_substring(path, (_jw if (_jw := start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
                if ("GetArgumentAsString(" in key):
                    result.append('.').append(self.text(key))
                elif isinstance(self.arguments.get(key), str):
                    result.append('.').append(self.arguments.get(key))
                else:
                    result.append('.').append(java_d2i(self.number(key)))
                start = java_index_of(path, '[', (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                result.append(path, (_jw if (_jw := end + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (len(path) if start < 0 else start))
            return str(result)
        

        def __init__(self, scene: GDSceneGlobals, game: GDGlobals, registry: object) -> None:
            __class__._java_defaults(self)
            super().__init__(scene, game)
            __class__._init_fields(self)
            self.registry = registry
        

        def bind(self, name: str, value: object) -> None:
            from org.allbinary.game.canvas.GDExtensionObjectList import GDExtensionObjectList
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            layers: ArrayList[GDGameLayer] = ArrayList()
            if isinstance(value, GDExtensionObjectList):
                factory: GDExtensionObjectList = value
                self.factories.put(name, factory)
                self.bind(name, factory.instances)
                return
            if isinstance(value, BasicArrayList):
                group: BasicArrayList = value
                i = 0
                while i < group.size():
                    layers.add(group.get(i))
                    i += 1
            elif (type(value) is list):
                for layer in value:
                    if layer is not None:
                        layers.add(layer)
            elif isinstance(value, GDGameLayer):
                layers.add(value)
            else:
                self.arguments.put(name, value)
                return
            self.groups.put(name, layers)
            if not (java_predicate(layers, "isEmpty")):
                self.select(name, layers.get(0))
        

        def layers(self, name: str) -> ArrayList[GDGameLayer]:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            if not (self.groups.containsKey(name)):
                raise ValueError("No object argument " + (name if name is not None else "null"))
            return self.groups.get(name)
        

        def snapshot(self, name: str) -> ArrayList[GDGameLayer]:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            return ArrayList(self.layers(name))
        

        def select(self, name: str, layer: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            self.arguments.put(name, layer)
        

        # throws Exception
        def collect(self, name: str, list_: ArrayList[GDGameLayer]) -> None:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            if self.groups.containsKey(name):
                list_.clear()
                if isinstance(self.arguments.get(name), GDGameLayer):
                    list_.add(self.arguments.get(name))
            else:
                java_super_call(super(), "collect", name, list_)
        

        # throws Exception
        def countInstances(self, name: str, picked: bool) -> int:
            if self.groups.containsKey(name):
                return self.groups.get(name).size()
            return java_super_call(super(), "countInstances", name, picked)
        

        # throws Exception
        def childKeys(self, source: str) -> ArrayList[str]:
            from java.util.ArrayList import ArrayList
            from java.util.Map import Map
            keys: ArrayList[str] = ArrayList()
            container: object = self.variables.get(self.scene, source)
            if isinstance(container, Map):
                for key in (container).keySet():
                    keys.add(java_str(key))
            elif java_predicate(type(container), "isArray"):
                i = 0
                while i < Array.getLength(container):
                    keys.add(java_str(i))
                    i += 1
            return keys
        

        # throws Exception
        def bindChild(self, source: str, key: str, keyName: str, valueName: str) -> None:
            from java.util.Map import Map
            container: object = self.variables.get(self.scene, source)
            child: object = ((container).get(key) if isinstance(container, Map) else Array.get(container, java_parse_int(key, 10)))
            if not (java_predicate(keyName, "isEmpty")):
                self.arguments.put(keyName, key)
            if not (java_predicate(valueName, "isEmpty")):
                self.arguments.put(valueName, child)
        

        # throws Exception
        def animateClones(self) -> None:
            from org.allbinary.game.canvas.GDShadowClones import GDShadowClones
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            source: GDGameLayer = self.target("Object")
            if java_predicate(source, "isDestroyed"):
                return
            shadows: GDShadowClones = self.state.shadows.get(source)
            if shadows is None:
                shadows = GDShadowClones(source)
                self.state.shadows.put(source, shadows)
            shadows.animate(self.state, self.factories.get("Clone"), java_d2i(self.number("ClonesCount")), java_d2i(self.number("FramesGap")), self.number("OpacityStart"), self.number("OpacityEnd"), self.number("ScaleEnd"), java_equals(True, self.behaviorField("MatchScaleX")), java_equals(True, self.behaviorField("MatchScaleY")), java_equals(True, self.behaviorField("MatchAngle")), java_equals(True, self.behaviorField("MatchAnimation")), java_equals(True, self.behaviorField("MatchAnimationFrame")), java_equals(True, self.behaviorField("MatchHorizontalFlip")), java_equals(True, self.behaviorField("MatchVerticalFlip")))
        

        # throws Exception
        def snapPointyGrid(self) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            width: float = self.number("CellWidth")
            height: float = self.number("CellHeight")
            if width <= 0.0 or height <= 0.0:
                return
            offsetX: float = self.number("OffsetX")
            offsetY: float = self.number("OffsetY")
            for layer in self.layers("Object"):
                z: float = java_fdiv((layer.gdObject.Y() - offsetY) * 4, (3.0 * height))
                x: float = java_fdiv((layer.gdObject.X() - offsetX), width) - 0.5 * z
                y: float = -x - z
                column: float = math.floor(x + 0.5)
                row: float = math.floor(z + 0.5)
                diagonal: float = math.floor(y + 0.5)
                dx: float = abs(column - x)
                dy: float = abs(diagonal - y)
                dz: float = abs(row - z)
                if dx > dy and dx > dz:
                    column = -diagonal - row
                elif dy <= dz:
                    row = -column - diagonal
                px: int = (_jw if (_jw := java_round((column + row * 0.5) * width + offsetX)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                py: int = (_jw if (_jw := java_round(row * 0.75 * height + offsetY)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                layer.setPosition(px, py, layer.getZP())
                layer.updateGDObject(0)
        

        def setNoiseFrequency(self) -> None:
            name: str = (self.extension if self.extension is not None else "null") + "/" + java_str(self.arguments.get("Name"))
            self.state.noiseFrequencies.put(name, float(java_str(self.arguments.get("Frequency"))))
        

        def readNoiseFrequency(self) -> None:
            name: str = (self.extension if self.extension is not None else "null") + "/" + java_str(self.arguments.get("Name"))
            self.result = self.state.noiseFrequencies.getOrDefault(name, 0.0)
        

        # throws Exception
        def assign_j3(self, path: str, op: str, source: str) -> None:
            self.assign(self.scene, self.indexedPath(path), op, source)
        

        # throws Exception
        def assign_j4(self, owner: object, path: str, op: str, source: str) -> None:
            right: float = self.number(source)
            if java_equals("=", op):
                self.variables.set(owner, path, right)
                return
            left: float = (float((self.variables.get(owner, path))) if self.variables.has(owner, path) else 0)
            switch_value = op
            try:
                if switch_value in ("+",):
                        self.variables.set(owner, path, left + right)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("-",):
                        self.variables.set(owner, path, left - right)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("*",):
                        self.variables.set(owner, path, left * right)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("/",):
                        self.variables.set(owner, path, (left / right if right else java_fdiv(left, right)))
                        raise JAVA_SWITCH_BREAK
                else:
                        raise ValueError("Assignment " + (op if op is not None else "null"))
            except JavaSwitchBreak:
                pass

        def assign(self, *args):
            implementation = __class__.__dict__.get("assign_j" + str(len(args)))
            if implementation is not None: return implementation.__get__(self, __class__)(*args)
            return super().assign(*args)
        

        # throws Exception
        def firstStep(self, event: str) -> bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            layer: GDGameLayer = self.target("Object")
            key: str = self.propertyPath(java_str(self.arguments.get("Behavior")), "firstStep" + (event if event is not None else "null"))
            if self.variables.has(layer.gdObject, key):
                return False
            self.variables.set(layer.gdObject, key, True)
            return True
        

        # throws Exception
        def timerSeconds(self, params: list[str]) -> float:
            return self.state.objectSeconds(self.target(params[0]), self.text(params[1]))
        

        # throws Exception
        def dispatch(self, type_: str, parameters: list[str]) -> object:
            from java.util.Map import Map
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            function: GDNode = self.game.extensionNode((_js if (_js := type_.replace("::", "__")) is not None else "null") + "GDNode", self.registry)
            callerSlot: bool = isinstance(function, GDExtensionExpression) and type_.find("::") == type_.rfind("::") and len(parameters) > len((function).names) and isinstance(self.arguments.get(parameters[0]), GDGameLayer)
            start: int = (1 if len(parameters) > 0 and (java_predicate(parameters[0], "isEmpty") or callerSlot) else 0)
            args: list[object] = [None] * (((((len(parameters) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for i in range(start, len(parameters)):
                token: str = parameters[i]
                dot: int = token.find('.')
                if self.factories.containsKey(token):
                    args[i - start + 1] = self.factories.get(token)
                elif dot > 0 and isinstance(self.arguments.get(java_substring(token, 0, dot)), Map):
                    args[i - start + 1] = self.variables.get(self.arguments.get(java_substring(token, 0, dot)), java_substring(token, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                elif self.arguments.containsKey(token):
                    args[i - start + 1] = self.arguments.get(token)
                elif isinstance(function, GDExtensionExpression) and (function).numericParameter((_jw if (_jw := i - start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and not (java_predicate(token, "isEmpty")):
                    args[i - start + 1] = self.number(token)
                elif ("::" in token):
                    args[i - start + 1] = self.property(token.replace("::this.gdUtil.", "::"))
                else:
                    args[i - start + 1] = self.text(token)
            if isinstance(function, GDExtensionExpression):
                action: GDExtensionExpression = function
                getterName: str = action.operatorGetter()
                if not (java_predicate(getterName, "isEmpty")) and len(args) > 2 and len(parameters) >= (_jw if (_jw := start + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                    operator: str = parameters[start]
                    operand: float = self.number(parameters[start + 1])
                    target: int = (_jw if (_jw := len(action.names) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    __import__("java.lang.System", fromlist=["System"]).System.arraycopy(args, 3, args, 1, (_jw if (_jw := target - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    value: float = operand
                    if not (java_equals("=", operator)):
                        getter: GDNode = self.game.extensionNode(getterName, self.registry)
                        getter.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
                        previous: float = float((getter.getReturnValue()))
                        switch_value = operator
                        try:
                            if switch_value in ("+",):
                                    value = previous + operand
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("-",):
                                    value = previous - operand
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("*",):
                                    value = previous * operand
                                    raise JAVA_SWITCH_BREAK
                            elif switch_value in ("/",):
                                    value = (previous / operand if operand else java_fdiv(previous, operand))
                                    raise JAVA_SWITCH_BREAK
                            else:
                                    raise ValueError("Unsupported operator " + (operator if operator is not None else "null"))
                        except JavaSwitchBreak:
                            pass
                    args[target] = value
            function.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
            return function.getReturnValue()
        

        # throws Exception
        def condition(self, type_: str, inverted: bool, parameters: list[str]) -> bool:
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstruction import GDInstruction
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            if self.receiverDeleted:
                return False
            if type_.startswith("PlayingCard::PlayingCard::Check"):
                return inverted != self.checkCard(self.target(parameters[0]), type_, java_str(self.arguments.getOrDefault(parameters[1], parameters[1])), parameters[2])
            if java_equals("GlobalVolume", type_):
                return inverted != GDInstructionOperands.compare(self.game.masterVolume(), parameters[1], self.number(parameters[2]))
            if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type_) or java_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type_):
                return inverted != self.state.justSwitched(self.target(parameters[0]), type_.endswith("BeenChecked"))
            if java_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type_):
                button: GDGameLayer = self.target(parameters[0])
                return inverted != (java_predicate(button, "isVisible") and self.state.hovered(button, self.util.MouseX(), self.util.MouseY()))
            if java_equals("ObjectTimer", type_):
                return inverted != (self.timerSeconds(parameters) > self.number(parameters[2]))
            if java_equals("CompareObjectTimer", type_):
                return inverted != GDInstructionOperands.compare(self.timerSeconds(parameters), parameters[2], self.number(parameters[3]))
            switch_value = type_
            try:
                if switch_value in ("VarGlobal",):
                        return inverted != GDInstructionOperands.compare(self.numericVariable(self.game, self.indexedPath(parameters[0])), parameters[1], self.number(parameters[2]))
                elif switch_value in ("NumberVariable", "BuiltinCommonInstructions::CompareNumbers"):
                        return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
                elif switch_value in ("BehaviorActivated",):
                        return inverted != self.state.enabled(self.target(parameters[0]), java_str(self.arguments.getOrDefault(parameters[1], parameters[1])))
                elif switch_value in ("Speed", "Vitesse"):
                        return inverted != GDInstructionOperands.compare(self.state.eventForces.speed(self.target(parameters[0])), parameters[1], self.number(parameters[2]))
                elif switch_value in ("MouseButtonPressed",):
                        return inverted != self.state.pointerDown()
                elif switch_value in ("IsCursorOnObject",):
                        return inverted != self.state.hovered(self.target(parameters[0]), self.util.MouseX(), self.util.MouseY())
                elif switch_value in ("CompareObjectText", "TextObject::String"):
                        return inverted != GDInstructionOperands.compare(java_compare_to(self.target(parameters[0]).Text(), self.text(parameters[2])), parameters[1], 0.0)
                elif switch_value in ("VarObjet",):
                        layer: GDGameLayer = self.target(parameters[0])
                        path: str = self.indexedPath(parameters[1])
                        current: object = (self.variables.get(layer.gdObject, path) if self.variables.has(layer.gdObject, path) else 0)
                        numericText: str = java_string_call(java_str(current), "trim")
                        number: float = (0 if java_predicate(numericText, "isEmpty") else float(numericText))
                        return inverted != GDInstructionOperands.compare(number, parameters[2], self.number(parameters[3]))
                elif switch_value in ("VariableChildExists2",):
                        if self.arguments.containsKey(parameters[0]):
                            return inverted != self.variables.has(self.arguments.get(parameters[0]), self.text(parameters[1]))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("BooleanVariable",):
                        if ("[" in parameters[0]):
                            return inverted != (java_equals(True, self.variables.get(self.scene, self.indexedPath(parameters[0]))) == self.truth(parameters[1]))
                        if self.arguments.containsKey(parameters[0]):
                            return inverted != (self.truth(java_str(self.arguments.get(parameters[0]))) == self.truth(parameters[1]))
                        if self.hasBehaviorField(parameters[0]):
                            return inverted != (java_equals(True, self.behaviorField(parameters[0])) == self.truth(parameters[1]))
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("StringVariable",):
                        if self.arguments.containsKey(parameters[0]) or self.hasBehaviorField(parameters[0]):
                            source: object = (self.arguments.get(parameters[0]) if self.arguments.containsKey(parameters[0]) else self.behaviorField(parameters[0]))
                            return inverted != GDInstructionOperands.compare(java_compare_to(java_str(source), self.text(parameters[2])), parameters[1], 0.0)
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("CompareArgumentAsString",):
                        argument: str = java_str(self.arguments.getOrDefault(self.text(parameters[0]), ""))
                        return inverted != GDInstructionOperands.compare(java_compare_to(argument, self.text(parameters[2])), parameters[1], 0.0)
                elif switch_value in ("TiledSpriteObject::Opacity",):
                        return inverted != GDInstructionOperands.compare(self.target(parameters[0]).gdObject.opacity, parameters[1], self.number(parameters[2]))
                elif switch_value in ("SceneVariableAsBoolean",):
                        return inverted != (java_equals(True, self.variables.get(self.scene, parameters[0])) == self.truth(parameters[1]))
                elif switch_value in ("DepartScene",):
                        return inverted != self.state.sceneStarted
                elif switch_value in ("KeyFromTextPressed",):
                        return inverted != self.state.held(self.text(parameters[1]))
                elif switch_value in ("KeyFromTextReleased",):
                        return inverted != self.state.justReleased(self.text(parameters[1]))
                elif switch_value in ("CollisionNP",):
                        return inverted != self.collides(parameters[0], parameters[1])
                elif switch_value in ("FlippableCapability::FlippableBehavior::FlippedY", "FlippedY"):
                        return inverted != (self.target(parameters[0]).gdObject.scaleY < 0)
                elif switch_value in ("FlippableCapability::FlippableBehavior::FlippedX", "FlippedX"):
                        return inverted != (self.target(parameters[0]).gdObject.scaleX < 0)
                elif switch_value in ("Distance",):
                        dx: float = self.number((parameters[0] if parameters[0] is not None else "null") + ".CenterX()") - self.number((parameters[1] if parameters[1] is not None else "null") + ".CenterX()")
                        dy: float = self.number((parameters[0] if parameters[0] is not None else "null") + ".CenterY()") - self.number((parameters[1] if parameters[1] is not None else "null") + ".CenterY()")
                        return inverted != (math.hypot(dx, dy) <= self.number(parameters[2]))
                elif switch_value in ("ObjectVariableAsBoolean",):
                        flag: object = self.variables.get(self.target(parameters[0]).gdObject, parameters[1])
                        return inverted != (java_equals(True, flag) == self.truth(parameters[2]))
                elif switch_value in ("PosX", "PosY"):
                        position: float = self.number((parameters[0] if parameters[0] is not None else "null") + "." + (_js if (_js := java_substring(type_, 3)) is not None else "null") + "()")
                        return inverted != GDInstructionOperands.compare(position, parameters[1], self.number(parameters[2]))
                elif switch_value in ("BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom"):
                        return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(self.target(parameters[0]).gdObject, type_), parameters[1], self.number(parameters[2]))
                elif switch_value in ("PickedInstancesCount",):
                        return inverted != GDInstructionOperands.compare(float(self.layers(parameters[0]).size()), parameters[1], self.number(parameters[2]))
                elif switch_value in ("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle",):
                        return inverted != self.scene.instructions.platforms.moving(self.target(parameters[0]))
                elif switch_value in ("PlatformBehavior::CanJump",):
                        return inverted != self.state.platforms.canJump(self.target(parameters[0]))
                elif switch_value in ("PlatformBehavior::IsJumping",):
                        return inverted != self.state.platforms.jumping(self.target(parameters[0]))
                elif switch_value in ("GetArgumentAsBoolean",):
                        return inverted != self.truth(java_str(self.arguments.get(GDInstructionOperands.unquote(parameters[0]))))
                else:
                    pass
            except JavaSwitchBreak:
                pass
            if java_equals(type_, "LayerVisible"):
                layer: GDGameLayer = self.target("Object")
                return inverted != (java_predicate(layer, "isVisible") and java_equals(layer.gdObject.gdLayerName, self.text(parameters[1])))
            if java_equals(type_, "Visible"):
                return inverted != java_predicate(self.target(parameters[0]), "isVisible")
            if java_equals(type_, "SourisX") or java_equals(type_, "SourisY"):
                layer: str = self.text(parameters[3])
                coordinate: float = (self.util.MouseX() + self.state.cameraLeft(layer) if java_equals(type_, "SourisX") else self.util.MouseY() + self.state.cameraTop(layer))
                return inverted != GDInstructionOperands.compare(coordinate, parameters[1], self.number(parameters[2]))
            if java_equals(type_, "SourisBouton"):
                return inverted != self.state.touchStarted
            if java_equals(type_, "Egal"):
                return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
            property: int = type_.rfind("::Property")
            if property > 0:
                name: str = self.propertyPath(java_str(self.arguments.get(parameters[1])), java_substring(type_, (_jw if (_jw := property + 10) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                value: object = self.variables.get(self.target(parameters[0]).gdObject, name)
                if len(parameters) == 2:
                    return inverted != java_equals(True, value)
                if isinstance(value, str):
                    return inverted != GDInstructionOperands.compare(java_compare_to((value), self.text(parameters[3])), parameters[2], 0.0)
                return inverted != GDInstructionOperands.compare(float((value)), parameters[2], self.number(parameters[3]))
            if type_.startswith((self.extension if self.extension is not None else "null") + "::"):
                return inverted != java_equals(True, self.dispatch(type_, parameters))
            if java_equals("VarScene", type_):
                if parameters[0].endswith("]"):
                    return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
                path: str = self.indexedPath(parameters[0])
                left: object = (self.variables.get(self.scene, path) if self.variables.has(self.scene, path) else 0)
                return inverted != GDInstructionOperands.compare(float((left)), parameters[1], self.number(parameters[2]))
            if java_equals("Angle", type_):
                layer: GDGameLayer = self.arguments.get(parameters[0])
                return inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters[1], self.number(parameters[2]))
            instruction: GDInstruction = GDInstruction(self.scene, self.game, [None] * (0), type_, inverted, parameters)
            instruction.arguments.putAll(self.arguments)
            return instruction.execute()
        

        def truth(self, value: str) -> bool:
            return ("true".lower() == str(value).lower()) or ("yes".lower() == str(value).lower()) or java_equals("1", value)
        

        def overlap(self, a: GDGameLayer, b: GDGameLayer) -> bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            return a is not b and a.gdObject.X() < b.gdObject.X2() and a.gdObject.X2() > b.gdObject.X() and a.gdObject.Y() < b.gdObject.Y2() and a.gdObject.Y2() > b.gdObject.Y()
        

        def collides(self, first: str, second: str) -> bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            if not (self.arguments.containsKey(first)):
                return False
            a: GDGameLayer = self.target(first)
            for b in self.layers(second):
                if self.overlap(a, b):
                    return True
            return False
        

        def separate(self, a: GDGameLayer, b: GDGameLayer) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            if not (self.overlap(a, b)):
                return
            left: int = b.gdObject.X() - a.gdObject.X2()
            right: int = b.gdObject.X2() - a.gdObject.X()
            top: int = b.gdObject.Y() - a.gdObject.Y2()
            bottom: int = b.gdObject.Y2() - a.gdObject.Y()
            dx: int = (left if (left if left == -2147483648 else abs(left)) < (right if right == -2147483648 else abs(right)) else right)
            dy: int = (top if (top if top == -2147483648 else abs(top)) < (bottom if bottom == -2147483648 else abs(bottom)) else bottom)
            horizontal: bool = (dx if dx == -2147483648 else abs(dx)) < (dy if dy == -2147483648 else abs(dy))
            a.setPosition(a.gdObject.X() + ((dx if horizontal else 0)), a.gdObject.Y() + ((0 if horizontal else dy)), a.getZP())
            a.updateGDObject(0)
        

        def target(self, name: str) -> GDGameLayer:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            value: object = self.arguments.get(name)
            if not (isinstance(value, GDGameLayer)):
                raise ValueError("Missing object " + (name if name is not None else "null"))
            return value
        

        def propertyPath(self, behavior: str, property: str) -> str:
            return "__behavior." + (behavior if behavior is not None else "null") + "." + (property if property is not None else "null")
        

        # throws Exception
        def defaultValue(self, key: str, type_: str, value: str) -> None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            path: str = self.propertyPath(java_str(self.arguments.get("Behavior")), key)
            owner: GDGameLayer = self.target("Object")
            if not (self.variables.has(owner.gdObject, path)):
                initial: object = None
                if java_equals(type_, "Number"):
                    initial = (0.0 if java_predicate(value, "isEmpty") else float(value.replace(',', '.')))
                elif java_equals(type_, "Boolean"):
                    initial = (str(value).lower() == "true")
                else:
                    initial = value
                self.variables.set(owner.gdObject, path, initial)
        

        def fieldPath(self, key: str) -> str:
            return self.propertyPath(java_str(self.arguments.get("Behavior")), key)
        

        # throws Exception
        def hasBehaviorField(self, key: str) -> bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            return self.arguments.containsKey("Behavior") and isinstance(self.arguments.get("Object"), GDGameLayer) and self.variables.has(self.target("Object").gdObject, self.fieldPath(key))
        

        # throws Exception
        def behaviorField(self, key: str) -> object:
            return self.variables.get(self.target("Object").gdObject, self.fieldPath(key))
        

        # throws Exception
        def text(self, value: str) -> str:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            expression: str = java_trim(value)
            if not (self.arguments.containsKey(expression)) and self.hasBehaviorField(expression):
                field: object = self.behaviorField(expression)
                if isinstance(field, str):
                    return field
            dot: int = expression.find('.')
            separator: int = expression.find("::")
            if dot > 0 and separator > dot and expression.endswith("()") and expression.find('(') == (_jw if (_jw := len(expression) - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and isinstance(self.arguments.get(java_substring(expression, 0, dot)), GDGameLayer) and expression.find(' ') < 0 and expression.find('+') < 0:
                return java_str(self.property(expression.replace("::this.gdUtil.", "::")))
            return java_super_call(super(), "text", value)
        

        # throws Exception
        def property(self, expression: str) -> object:
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            dot: int = expression.find('.')
            marker: int = expression.find("::")
            name: str = java_substring(expression, (_jw if (_jw := dot + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), marker)
            behavior: str = java_str(self.arguments.getOrDefault(name, name))
            owner: GDGameLayer = self.target(java_substring(expression, 0, dot))
            member: str = java_substring(expression, (_jw if (_jw := marker + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := len(expression) - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if java_equals("PlayingCard", behavior) or (java_equals("Behavior", name) and java_equals("PlayingCard", self.behaviorType)):
                if java_equals("Value", member) or java_equals("SuiteId", member) or java_equals("Id", member):
                    return GDInstructionOperands.cardNumber(self.cardId(owner, behavior), member)
            if java_equals(member, "MaxSpeed"):
                return self.state.platforms.maximumSpeed(owner)
            if member.startswith("Property"):
                return self.variables.get(owner.gdObject, self.propertyPath(behavior, java_substring(member, 8)))
            type_: str = (self.behaviorType if java_equals("Behavior", name) and not (java_predicate(self.behaviorType, "isEmpty")) else behavior)
            node: GDNode = self.game.extensionNode((self.extension if self.extension is not None else "null") + "__" + (type_ if type_ is not None else "null") + "__" + (member if member is not None else "null") + "GDNode", self.registry)
            node.processExtensionParams([self, owner, behavior], [0] * (3), [0] * (3), [0.0] * (3))
            return node.getReturnValue()
        

        # throws Exception
        def number(self, source: str) -> float:
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            expression: str = java_trim(source).replace("::this.gdUtil.", "::").replace("this.gdUtil.", "")
            if expression.startswith("PlayingCard::"):
                return java_super_call(super(), "number", expression)
            if self.hasBehaviorField(expression) and isinstance(self.behaviorField(expression), Number):
                return float((self.behaviorField(expression)))
            if expression.startswith("Inventories["):
                return java_super_call(super(), "number", self.structurePath(expression))
            if expression.startswith("round(") and expression.endswith(")"):
                return float(java_round(self.number(java_substring(expression, 6, (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
            if expression.startswith("RandomFloatInRange(") and expression.endswith(")"):
                args: str = java_substring(expression, 19, (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                split: int = GDInstructionOperands.operator(args, ",")
                return self.util.RandomFloatInRange(self.number(java_substring(args, 0, split)), self.number(java_substring(args, (_jw if (_jw := split + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            if expression.startswith("max(") and expression.endswith(")"):
                args: str = java_substring(expression, 4, (_jw if (_jw := len(expression) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                split: int = GDInstructionOperands.operator(args, ",")
                return java_fmax(self.number(java_substring(args, 0, split)), self.number(java_substring(args, (_jw if (_jw := split + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            dot: int = expression.find('.')
            if dot > 0 and expression.find("::") > dot and isinstance(self.arguments.get(java_substring(expression, 0, dot)), GDGameLayer) and expression.endswith("()") and expression.find('(') == (_jw if (_jw := len(expression) - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and expression.find('*') < 0 and expression.find('/') < 0 and expression.find('+') < 0 and expression.find('-') < 0:
                return float((self.property(expression)))
            return java_super_call(super(), "number", expression)
        

        def paintColor(self, drawing: GDPrimitiveDrawing, color: str, alpha: int) -> None:
            from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
            from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
            first: int = color.find(';')
            last: int = color.rfind(';')
            rgb: int = (_jw if (_jw := java_parse_int(java_substring(color, 0, first), 10) * 65536 + java_parse_int(java_substring(color, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last), 10) * 256 + java_parse_int(java_substring(color, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 10)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000), rgb))
        

        # throws Exception
        def draw(self, kind: str, args: list[str]) -> None:
            from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
            drawing: GDPrimitiveDrawing = self.target(args[0]).primitiveDrawing
            switch_value = kind
            if switch_value in ("FillOpacity",):
                    self.opacity = java_d2i(self.number(args[2]))
                    return
            elif switch_value in ("OutlineOpacity",):
                    self.outlineOpacity = java_d2i(self.number(args[2]))
                    return
            elif switch_value in ("OutlineSize",):
                    self.outlineWidth = java_d2i(self.number(args[2]))
                    return
            elif switch_value in ("FillColor",):
                    self.fillColor = self.color(args[1])
                    return
            elif switch_value in ("OutlineColor",):
                    self.outlineColor = self.color(args[1])
                    return
            elif switch_value in ("Rectangle",):
                    x: int = java_d2i(self.number(args[1]))
                    y: int = java_d2i(self.number(args[2]))
                    right: int = java_d2i(self.number(args[3]))
                    bottom: int = java_d2i(self.number(args[4]))
                    border: int = self.outlineWidth
                    if border > 0:
                        self.paintColor(drawing, self.outlineColor, self.outlineOpacity)
                        drawing.addFillRectangle(x, y, right, bottom)
                    self.paintColor(drawing, self.fillColor, self.opacity)
                    drawing.addFillRectangle((_jw if (_jw := x + border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := right - border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bottom - border) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    return
            elif switch_value in ("Circle",):
                    cx: int = java_d2i(self.number(args[1]))
                    cy: int = java_d2i(self.number(args[2]))
                    radius: int = java_d2i(self.number(args[3]))
                    self.paintColor(drawing, self.fillColor, self.opacity)
                    for row in range((_jw if (_jw := -radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), radius + 1):
                        chord: int = java_d2i(math.sqrt(float(radius) * float(radius) - float(row) * float(row)))
                        drawing.addFillRectangle((_jw if (_jw := cx - chord) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := cy + row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := cx + chord + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := cy + row + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    return
            else:
                    raise NotImplementedError("Primitive drawing " + (kind if kind is not None else "null"))
        

        # throws Exception
        def color(self, arg: str) -> str:
            return (java_str(self.property(arg.replace("::this.gdUtil.", "::"))) if ("::" in arg) else self.text(arg))
        

        # throws Exception
        def action(self, type_: str, inverted: bool, parameters: list[str]) -> None:
            from org.allbinary.game.canvas.GDInstruction import GDInstruction
            from org.allbinary.game.canvas.GDInstruction import GDInstruction
            from org.allbinary.game.canvas.GDInstruction import GDInstruction
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.game.layer.GDRichText import GDRichText
            from org.allbinary.util.BasicArrayList import BasicArrayList
            if self.receiverDeleted:
                return
            switch_value = type_
            try:
                if switch_value in ("PlayingCard::PlayingCard::SetCardId",):
                        self.setCardId(self.target(parameters[0]), java_str(self.arguments.getOrDefault(parameters[1], parameters[1])), self.number(parameters[2]))
                        return
                elif switch_value in ("Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2"):
                        self.state.tweens.startSize(self.target(parameters[0]), self.text(parameters[2]), type_.endswith("WidthTween2"), self.number(parameters[3]), self.text(parameters[4]), self.state.sceneTime(), java_d2l((1000.0 * self.number(parameters[5]))), self.truth(parameters[6]))
                        return
                elif switch_value in ("TextObject::ChangeColor",):
                        setattr((_jt0 := self.target(parameters[0]).textStyle()), "color", GDRichText.rgb(self.text(parameters[1])))
                        return
                elif switch_value in ("TextObject::ShowShadow",):
                        setattr((_jt0 := self.target(parameters[0]).textStyle()), "shadow", java_equals("yes", parameters[1]) or (str(parameters[1]).lower() == "true"))
                        return
                elif switch_value in ("TextObject::SetOutline",):
                        outline: GDRichText = self.target(parameters[0]).textStyle()
                        outline.outline = GDRichText.rgb(self.text(parameters[1]))
                        outline.outlineWidth = java_d2i(self.number(parameters[2]))
                        return
                elif switch_value in ("TextObject::SetShadow",):
                        shadow: GDRichText = self.target(parameters[0]).textStyle()
                        shadow.shadowColor = GDRichText.rgb(self.text(parameters[1]))
                        shadow.distance = java_d2i(self.number(parameters[3]))
                        shadow.direction = self.number(parameters[4])
                        return
                elif switch_value in ("TextObject::Text::SetFontSize",):
                        setattr((_jt0 := self.target(parameters[0]).textStyle()), "size", max(1, java_d2i(self.number(parameters[2]))))
                        return
                elif switch_value in ("TextObject::String",):
                        label: GDGameLayer = self.target(parameters[0])
                        content: str = self.text(parameters[2])
                        label.setText(((_js if (_js := label.Text()) is not None else "null") + (content if content is not None else "null") if java_equals("+", parameters[1]) else content))
                        return
                elif switch_value in ("TiledSpriteObject::Opacity", "SetX", "SetY"):
                        eventAction: str = ("MettreX" if java_equals(type_, "SetX") else ("MettreY" if java_equals(type_, "SetY") else ("Opacity" if java_equals(type_, "TiledSpriteObject::Opacity") else type_)))
                        actionArgs: list[str] = Arrays.copyOf(parameters, len(parameters))
                        if java_equals(type_, "SetX") or java_equals(type_, "SetY"):
                            actionArgs[2] = java_double_str(self.number(parameters[2]))
                        action: GDInstruction = GDInstruction(self.scene, self.game, [None] * (0), eventAction, False, actionArgs)
                        action.arguments.putAll(self.arguments)
                        action.execute()
                        return
                elif switch_value in ("RotateTowardAngle",):
                        turning: GDGameLayer = self.target(parameters[0])
                        difference: float = math.IEEEremainder(self.number(parameters[1]) - turning.gdObject.Angle(), 360.0)
                        speedLimit: float = abs(self.number(parameters[2]))
                        maxTurn: float = (180 if speedLimit == 0.0 else speedLimit * self.util.TimeDelta())
                        self.state.eventForces.rotate(turning, java_fmax(-maxTurn, java_fmin(maxTurn, difference)))
                        return
                elif switch_value in ("SetAngle",):
                        rotated: GDGameLayer = self.target(parameters[0])
                        rotated.gdObject.setAngle(((int(java_round(self.number(parameters[2]))) + 32768) % 65536 - 32768), rotated)
                        return
                elif switch_value in ("AddForceTowardPosition", "RotateTowardPosition"):
                        aimed: GDGameLayer = self.target(parameters[0])
                        dx: float = self.number(parameters[1]) - aimed.gdObject.CenterX()
                        dy: float = self.number(parameters[2]) - aimed.gdObject.CenterY()
                        if dx == 0.0 and dy == 0.0:
                            return
                        direction: float = math.degrees(math.atan2(dy, dx))
                        if java_equals("AddForceTowardPosition", type_):
                            self.state.eventForces.add(aimed, direction, self.number(parameters[3]))
                        else:
                            current: float = aimed.gdObject.Angle()
                            speed: float = abs(self.number(parameters[3]))
                            limit: float = (180 if speed == 0.0 else speed * self.util.TimeDelta())
                            turn: float = math.IEEEremainder(direction - current, 360)
                            aimed.gdObject.setAngle(((int(java_round(current + java_fmax(-limit, java_fmin(limit, turn)))) + 32768) % 65536 - 32768), aimed)
                        return
                elif switch_value in ("AddForceAL",):
                        self.state.eventForces.add(self.target(parameters[0]), self.number(parameters[1]), self.number(parameters[2]))
                        return
                elif switch_value in ("ClearForces", "Arreter"):
                        self.state.eventForces.stop(self.target(parameters[0]))
                        return
                elif switch_value in ("SetNumberVariable",):
                        if self.hasBehaviorField(parameters[0]):
                            self.assign(self.target("Object").gdObject, self.fieldPath(parameters[0]), parameters[1], parameters[2])
                            return
                        self.assign(parameters[0], parameters[1], parameters[2])
                        return
                elif switch_value in ("SetBooleanVariable",):
                        if self.hasBehaviorField(parameters[0]):
                            self.variables.set(self.target("Object").gdObject, self.fieldPath(parameters[0]), self.truth(parameters[1]))
                            return
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SetStringVariable",):
                        if not (self.hasBehaviorField(parameters[0])) and java_equals("=", parameters[1]):
                            self.variables.set(self.scene, self.indexedPath(parameters[0]), self.text(parameters[2]))
                            return
                        if self.hasBehaviorField(parameters[0]):
                            prefix: str = (java_str(self.behaviorField(parameters[0])) if java_equals("+", parameters[1]) else "")
                            self.variables.set(self.target("Object").gdObject, self.fieldPath(parameters[0]), (prefix if prefix is not None else "null") + java_str(self.text(parameters[2])))
                            return
                        raise JAVA_SWITCH_BREAK
                elif switch_value in ("SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "PlaySound"):
                        self.game.playExtensionSound(parameters[1])
                        return
                elif switch_value in ("SetZOrder", "VariableRemoveChild"):
                        operation: str = ("CopyArgumentToVariable2" if java_equals("CopyArgumentToVariable", type_) else type_)
                        copyOut: bool = java_equals(type_, "CopyVariableToArgument") or java_equals(type_, "CopyVariableToArgument2")
                        operands: list[str] = ([parameters[0], self.indexedPath(parameters[1])] if copyOut else parameters)
                        instruction: GDInstruction = GDInstruction(self.scene, self.game, [None] * (0), operation, False, operands)
                        instruction.arguments.putAll(self.arguments)
                        instruction.execute()
                        return
                elif switch_value in ("ResetTimer",):
                        self.state.resetTimer(self.text(parameters[1]))
                        return
                elif switch_value in ("RemoveTimer",):
                        self.state.removeTimer(self.text(parameters[1]))
                        return
                elif switch_value in ("ModVarGlobal",):
                        self.assign(self.game, self.indexedPath(parameters[0]), parameters[1], parameters[2])
                        return
                elif switch_value in ("ModVarGlobalTxt",):
                        if True:
                            path: str = self.indexedPath(parameters[0])
                            before: str = (str(self.variables.get(self.game, path)) if java_equals("+", parameters[1]) and self.variables.has(self.game, path) else "")
                            self.variables.set(self.game, path, (before if before is not None else "null") + java_str(self.text(parameters[2])))
                            return
                elif switch_value in ("SetGlobalVariableAsBoolean",):
                        self.variables.set(self.game, self.indexedPath(parameters[0]), self.truth(parameters[1]))
                        return
                elif switch_value in ("ResetObjectTimer",):
                        self.state.resetObjectTimer(self.target(parameters[0]), self.text(parameters[1]))
                        return
                elif switch_value in ("RemoveObjectTimer",):
                        self.state.removeObjectTimer(self.target(parameters[0]), self.text(parameters[1]))
                        return
                elif switch_value in ("SetReturnBoolean",):
                        self.returned = self.truth(parameters[0])
                        self.hasReturn = True
                        return
                elif switch_value in ("SetReturnString",):
                        self.returned = self.text(parameters[0])
                        self.hasReturn = True
                        return
                elif switch_value in ("EnableEffect", "SetEffectStringParameter"):
                        effect: GDInstruction = GDInstruction(self.scene, self.game, [None] * (0), type_, False, parameters)
                        effect.arguments.putAll(self.arguments)
                        effect.execute()
                        return
                elif switch_value in ("SetSceneVariableAsBoolean",):
                        self.variables.set(self.scene, self.indexedPath(parameters[0]), self.truth(parameters[1]))
                        return
                elif switch_value in ("Create",):
                        name: str = parameters[1]
                        if not (self.factories.containsKey(name)):
                            raise ValueError("No creation binding for " + (name if name is not None else "null"))
                        created: GDGameLayer = self.factories.get(name).create(self.state, java_d2i(self.number(parameters[2])), java_d2i(self.number(parameters[3])), self.text(parameters[4]))
                        self.layers(name).add(created)
                        self.select(name, created)
                        return
                elif switch_value in ("ChangeWidth", "ChangeHeight"):
                        target: GDGameLayer = self.target(parameters[0])
                        size: int = java_d2i(self.number(parameters[2]))
                        if not (java_equals("=", parameters[1])):
                            raise NotImplementedError((type_ if type_ is not None else "null") + " " + (parameters[1] if parameters[1] is not None else "null"))
                        target.gdObject.updateSize((size if java_equals(type_, "ChangeWidth") else target.gdObject.width), (size if java_equals(type_, "ChangeHeight") else target.gdObject.height))
                        target.updateSize()
                        return
                elif switch_value in ("Delete",):
                        for anyType in self.layers(parameters[0]):
                            if not (java_predicate(anyType, "isDestroyed")):
                                anyType.setDestroyed(True)
                        self.layers(parameters[0]).clear()
                        if java_equals("Object", parameters[0]) and self.arguments.containsKey("Behavior"):
                            self.receiverDeleted = True
                        self.arguments.remove(parameters[0])
                        return
                elif switch_value in ("TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey"):
                        self.state.topDown.control(self.target(parameters[0]), java_substring(type_, type_.find("::Simulate") + 10, (_jw if (_jw := len(type_) - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        return
                elif switch_value in ("PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey"):
                        self.state.platforms.control(self.target(parameters[0]), ("Right" if type_.endswith("RightKey") else "Left"))
                        return
                elif switch_value in ("PlatformBehavior::MaxSpeed",):
                        self.state.platforms.setMaximumSpeed(self.target(parameters[0]), self.number(parameters[3]))
                        return
                elif switch_value in ("PlatformBehavior::IgnoreDefaultControls",):
                        self.state.platforms.ignoreControls(self.target(parameters[0]), self.truth(parameters[2]))
                        return
                elif switch_value in ("PlatformBehavior::ChangePlatformType",):
                        self.state.platforms.jumpThrough(self.target(parameters[0]), java_equals("Jumpthru", self.text(parameters[2])))
                        return
                elif switch_value in ("SetBooleanObjectVariable", "SetObjectVariableAsBoolean"):
                        self.variables.set(self.target(parameters[0]).gdObject, parameters[1], self.truth(parameters[2]))
                        return
                elif switch_value in ("SeparateFromObjects",):
                        for other in self.layers(parameters[1]):
                            self.separate(self.target(parameters[0]), other)
                        return
                elif switch_value in ("SetStringObjectVariable",):
                        ownerLayer: GDGameLayer = self.target(parameters[0])
                        fieldName: str = self.indexedPath(parameters[1])
                        prefix: str = (java_str(self.variables.get(ownerLayer.gdObject, fieldName)) if java_equals("+", parameters[2]) and self.variables.has(ownerLayer.gdObject, fieldName) else "")
                        self.variables.set(ownerLayer.gdObject, fieldName, (prefix if prefix is not None else "null") + java_str(self.text(parameters[3])))
                        return
                elif switch_value in ("SetNumberObjectVariable", "ModVarObjet"):
                        self.assign(self.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3])
                        return
                else:
                    pass
            except JavaSwitchBreak:
                pass
            if type_.startswith("PrimitiveDrawing::"):
                self.draw(java_substring(type_, len("PrimitiveDrawing::")), parameters)
                return
            if java_equals(type_, "Montre") or java_equals(type_, "Cache") or java_equals(type_, "Show") or java_equals(type_, "Hide"):
                self.target(parameters[0]).setVisible(java_equals(type_, "Montre") or java_equals(type_, "Show"))
                return
            separator: int = type_.rfind("::")
            if separator > 0:
                member: str = java_substring(type_, (_jw if (_jw := separator + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if member.startswith("SetProperty") and len(parameters) == 3:
                    behavior: str = java_str(self.arguments.getOrDefault(parameters[1], parameters[1]))
                    path: str = self.propertyPath(behavior, java_substring(member, len("SetProperty")))
                    self.variables.set(self.target(parameters[0]).gdObject, path, self.truth(parameters[2]))
                    return
                if member.startswith("SetProperty") and len(parameters) == 4:
                    behavior: str = java_str(self.arguments.getOrDefault(parameters[1], parameters[1]))
                    path: str = self.propertyPath(behavior, java_substring(member, len("SetProperty")))
                    owner: object = self.target(parameters[0]).gdObject
                    if isinstance(self.variables.get(owner, path), str):
                        self.variables.set(owner, path, self.text(parameters[3]))
                    else:
                        self.assign(owner, path, parameters[2], parameters[3])
                    return
                if len(parameters) >= 4 and java_equals(parameters[2], "="):
                    node: GDNode = self.game.extensionNode((_js if (_js := type_.replace("::", "__")) is not None else "null") + "GDNode", self.registry)
                    objects: list[object] = [self, self.target(parameters[0]), parameters[1], float(self.number(parameters[3]))]
                    node.processExtensionParams(objects, [0] * (4), [0] * (4), [0.0] * (4))
                    return
            if type_.startswith((self.extension if self.extension is not None else "null") + "::"):
                self.dispatch(type_, parameters)
                return
            raise NotImplementedError("Extension action " + (type_ if type_ is not None else "null"))
        

        # throws Exception
        def setResult(self, expression: str) -> None:
            self.result = self.number(expression)
    def _java_defaults(self):
        vars(self).setdefault("game", None)
        vars(self).setdefault("registry", None)
        vars(self).setdefault("names", None)
        vars(self).setdefault("result", None)

    def _init_fields(self) -> None:
        if "game" not in vars(self): self.game: GDGlobals = None
        if "registry" not in vars(self): self.registry: object = None
        if "names" not in vars(self): self.names: list[str] = None
        self.result: object = 0
    

    def __init__(self, id: int, game: GDGlobals, registry: object, names: list[str]) -> None:
        __class__._java_defaults(self)
        super().__init__(id)
        __class__._init_fields(self)
        self.game = game
        self.names = names
        self.registry = registry
    

    def processExtensionParams(self, objects: list[object], ints: list[int], longs: list[int], floats: list[float]) -> bool:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        from java.util.HashMap import HashMap
        from java.util.Map import Map
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: Frame = GDExtensionExpression.Frame(GDSceneGlobals.current(), self.game, self.registry)
        if objects is not None and len(objects) > 0 and isinstance(objects[0], HashMap):
            for entry in (objects[0]).entrySet():
                if isinstance(entry.getValue(), GDGameLayer):
                    frame.bind(java_str(entry.getKey()), entry.getValue())
        for i in range(1, len(self.names)):
            if objects is not None and i < len(objects) and objects[i] is not None:
                frame.bind(self.names[i], objects[i])
            elif ints is not None and i < len(ints):
                frame.bind(self.names[i], ints[i])
        try:
            if objects is not None and len(objects) > 0 and (type(objects[0]) is list):
                for entry in objects[0]:
                    frame.defaultValue(entry[0], entry[1], entry[2])
            self.evaluate(frame)
            self.result = (frame.returned if frame.hasReturn else float(frame.result))
            return True
        except Exception as problem:
            raise RuntimeError(problem)
    

    # throws Exception
    def applyTo(self, caller: GDInstruction, layer: GDGameLayer, defaults: list[list[str]]) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        args: list[object] = [None] * (len(self.names))
        args[0] = defaults
        args[1] = layer
        args[2] = caller.p(1)
        for i in range(3, len(args)):
            argument: str = caller.p((_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.numericParameter(i):
                args[i] = float(caller.n((_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            else:
                args[i] = argument
        self.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
    

    # throws Exception
    def processBehavior(self, scene: GDSceneGlobals, params: list[str], types: list[str], index: int, picks: list[GDGameLayer], *factories: GDExtensionObjectList) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        frame: Frame = GDExtensionExpression.Frame(scene, self.game, self.registry)
        layers: ArrayList[GDGameLayer] = ArrayList()
        frame.context = picks
        frame.collect(params[0], layers)
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if index >= 0 and i != index:
                continue
            if len(picks) > 0 and not (GDExtensionExpression.contains(picks, layer)) and GDExtensionExpression.hasSelection(picks, layers):
                continue
            args: list[object] = [None] * (len(self.names))
            args[1] = layer
            p = 1
            while p < len(types) and p < len(params):
                if (java_equals("objectListOrEmptyIfJustDeclared", types[p]) or java_equals("objectList", types[p])) and len(factories) > 0:
                    args[p + 1] = factories[0]
                elif java_equals("expression", types[p]):
                    args[p + 1] = float(frame.number(params[p]))
                else:
                    args[p + 1] = frame.text(params[p])
                p += 1
            if len(args) == (_jw if (_jw := len(types) + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and java_equals("Value", self.names[len(self.names) - 1]) and len(params) > len(types):
                valueIndex: int = (len(types) if java_equals("=", params[len(types) - 1]) else (_jw if (_jw := len(types) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if valueIndex < len(params):
                    args.__setitem__(len(args) - 1, frame.number(params[valueIndex]))
            self.processExtensionParams(args, [0] * (len(args)), [0] * (len(args)), [0.0] * (len(args)))
        return True
    

    @staticmethod
    def contains(picks: list[GDGameLayer], layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for picked in picks:
            if picked is layer:
                return True
        return False
    

    @staticmethod
    def hasSelection(picks: list[GDGameLayer], layers: ArrayList[GDGameLayer]) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for picked in picks:
            if layers.contains(picked):
                return True
        return False
    

    # throws Exception
    def initializeBehavior(self, layers: BasicArrayList, behavior: str, defaults: list[list[str]]) -> None:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        variables: GDInstructionVariables = GDSceneGlobals.current().instructions.variables
        initialized: str = "__behavior." + (behavior if behavior is not None else "null") + ".__initialized"
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if variables.has(layer.gdObject, initialized):
                continue
            parameters: list[object] = [defaults, layer, behavior]
            self.processExtensionParams(parameters, [0] * (3), [0] * (3), [0.0] * (3))
            variables.set(layer.gdObject, initialized, True)
    

    def stepBehavior(self, layers: BasicArrayList, behavior: str, defaults: list[list[str]]) -> None:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if not (GDSceneGlobals.current().instructions.enabled(layer, behavior)):
                continue
            parameters: list[object] = [defaults, layer, behavior]
            self.processExtensionParams(parameters, [0] * (3), [0] * (3), [0.0] * (3))
    

    def operatorGetter(self) -> str:
        return ""
    

    def numericParameter(self, position: int) -> bool:
        return False
    

    # throws Exception
    def evaluate(self, frame: Frame) -> None:
        raise NotImplementedError("Missing expression body")
    

    def getReturnValue(self) -> object:
        return self.result
# from java.lang.reflect.Array import Array
# from java.util.ArrayList import ArrayList
# from java.util.Arrays import Arrays
# from java.util.HashMap import HashMap
# from java.util.Map import Map
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRichText import GDRichText
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList


