# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int


# Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave:
    DEFAULT: str = "default"
    class Profiles:

        def _init_fields(self) -> None:
            if "standard" not in vars(self): self.standard: bool = False
            if "names" not in vars(self): self.names: list[str] = None
        

        def __init__(self, standard: bool, names: str) -> None:
            __class__._init_fields(self)
            self.standard = standard
            self.names = java_split(names, ",")
        

        def allows(self, profile: str) -> bool:
            for candidate in java_split(profile, ","):
                value: str = java_trim(candidate)
                if (java_predicate(value, "isEmpty") or java_equals(GDSceneSave.DEFAULT, value)) and self.standard:
                    return True
                if java_predicate(value, "isEmpty"):
                    continue
                for name in self.names:
                    if java_equals(value, java_trim(name)):
                        return True
            return False
    class Definition:

        def _init_fields(self) -> None:
            from java.util.ArrayList import ArrayList
            from java.util.HashMap import HashMap
            self.profiles: HashMap[str, Profiles] = HashMap()
            self.types: HashMap[str, GDExtensionObjectList] = HashMap()
            self.globals: ArrayList[str] = ArrayList()
            self.locals: ArrayList[str] = ArrayList()

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def variable(self, name: str, global_: bool) -> None:
            if global_:
                self.globals.add(name)
            else:
                self.locals.add(name)
        

        def anyType(self, name: str, factory: GDExtensionObjectList, standard: bool, profiles: str) -> None:
            self.profiles.put(name, GDSceneSave.Profiles(standard, profiles))
            self.types.put(name, factory)

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        self.settings: HashMap[str, Profiles] = HashMap()
        self.saveFrame: int = -1
        self.loadFrame: int = -1
        self.lastSave: int = -1
        self.lastLoad: int = -1
        if "saved" not in vars(self): self.saved: bool = False
        if "loaded" not in vars(self): self.loaded: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def clear(self) -> None:
        self.saveFrame = -1
        self.loadFrame = -1
        self.lastSave = -1
        self.lastLoad = -1
        self.settings.clear()
    

    def configure(self, name: str, standard: bool, profiles: str) -> None:
        self.settings.put(name, GDSceneSave.Profiles(standard, profiles))
    

    def completed(self, save: bool, success: bool, frame: long) -> bool:
        return (self.saveFrame == frame and self.saved == success if save else self.loadFrame == frame and self.loaded == success)
    

    def elapsed(self, save: bool, now: long) -> float:
        then: int = (self.lastSave if save else self.lastLoad)
        return (-1 if then < 0 else float(((_jw if (_jw := now - then) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))) * 0.001)
    

    def allowed(self, variable: str, profile: str) -> bool:
        if self.settings.containsKey(variable):
            return self.settings.get(variable).allows(profile)
        return java_predicate(profile, "isEmpty") or java_equals(GDSceneSave.DEFAULT, profile)
    

    # throws Exception
    def variables(self, vars: GDInstructionVariables, scope: object, names: ArrayList[str], profile: str, data: JSONObject, save: bool) -> None:
        from java.util.ArrayList import ArrayList
        from org.json.me.JSONObject import JSONObject
        for name in names:
            if not (self.allowed(name, profile)):
                continue
            if save:
                value: object = vars.get(scope, name)
                if isinstance(value, Number) or isinstance(value, str) or isinstance(value, bool):
                    (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)(name, value)
            elif data.has(name):
                vars.set(scope, name, data.get(name))
    

    # throws Exception
    @staticmethod
    def capture(factory: GDExtensionObjectList) -> JSONArray:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.json.me.JSONArray import JSONArray
        from org.json.me.JSONObject import JSONObject
        records: JSONArray = JSONArray()
        i = 0
        while i < factory.instances.size():
            layer: GDGameLayer = factory.instances.get(i)
            if java_predicate(layer, "isDestroyed"):
                i += 1; continue
            anyType: GDObject = layer.gdObject
            row: JSONObject = JSONObject()
            row.put("x", anyType.X())
            row.put("y", anyType.Y())
            (getattr(row, "put_j2_4", row.put) if type(row).__name__ == "JSONObject" else row.put)("angle", int(anyType.Angle()))
            (getattr(row, "put_j2_4", row.put) if type(row).__name__ == "JSONObject" else row.put)("animation", anyType.animation)
            (getattr(row, "put_j2_4", row.put) if type(row).__name__ == "JSONObject" else row.put)("z", anyType.zOrder)
            (getattr(row, "put_j2_7", row.put) if type(row).__name__ == "JSONObject" else row.put)("layer", anyType.gdLayerName)
            row.put("visible", java_predicate(layer, "isVisible"))
            (getattr(records, "put_j1_6", records.put) if type(records).__name__ == "JSONArray" else records.put)(row)
            i += 1
        return records
    

    # throws Exception
    @staticmethod
    def restore(state: GDInstructionState, factory: GDExtensionObjectList, records: JSONArray) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.json.me.JSONArray import JSONArray
        from org.json.me.JSONObject import JSONObject
        for i in range((_jw if (_jw := factory.instances.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), records.length() - 1, -1):
            (factory.instances.get(i)).setDestroyed(True)
        for i in range(0, records.length()):
            row: JSONObject = records.getJSONObject(i)
            x: int = row.getInt("x")
            y: int = row.getInt("y")
            layerName: str = row.getString("layer")
            layer: GDGameLayer = (factory.instances.get(i) if i < factory.instances.size() else factory.create(state, x, y, layerName))
            anyType: GDObject = layer.gdObject
            anyType.gdLayerName = layerName
            anyType.zOrder = row.getInt("z")
            layer.setPosition(x, y, anyType.zOrder)
            layer.updateGDObject(0)
            if anyType.setAnimationByIndex(row.getInt("animation")):
                layer.resetAnimation()
            anyType.setAngle(((int(row.getInt("angle")) + 32768) % 65536 - 32768), layer)
            if java_predicate(state, "hasPhysics"):
                state.physics().restorePlacement(layer)
            layer.setVisible(row.getBoolean("visible"))
    

    def run(self, state: GDInstructionState, scene: GDSceneGlobals, globals: GDGlobals, definition: Definition, slot: str, profile: str, save: bool, client: AbeClientInformationInterface) -> bool:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.json.me.JSONObject import JSONObject
        name: str = "GDState_" + (_js if (_js := slot.replace('/', '_').replace('\\', '_')) is not None else "null")
        try:
            data: JSONObject = None
            if save:
                data = JSONObject()
                (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)("globals", JSONObject())
                (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)("scene", JSONObject())
                (getattr(data, "put_j2_7", data.put) if type(data).__name__ == "JSONObject" else data.put)("sprites", JSONObject())
            else:
                data = state.load(name, client, False).getJSONObject("snapshot").getJSONObject("value")
            self.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save)
            self.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save)
            sprites: JSONObject = data.getJSONObject("sprites")
            for type_ in definition.types.keySet():
                if not (definition.profiles.get(type_).allows(profile)):
                    continue
                factory: GDExtensionObjectList = definition.types.get(type_)
                if save:
                    (getattr(sprites, "put_j2_7", sprites.put) if type(sprites).__name__ == "JSONObject" else sprites.put)(type_, GDSceneSave.capture(factory))
                elif sprites.has(type_):
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type_))
            if save:
                state.storeValue(name, JSONObject(), "snapshot", data, client)
                self.lastSave = state.sceneTime()
                self.saved = True
            else:
                self.lastLoad = state.sceneTime()
                self.loaded = True
        except Exception as failure:
            if save:
                self.saved = False
            else:
                self.loaded = False
        if save:
            self.saveFrame = state.frameIndex()
        else:
            self.loadFrame = state.frameIndex()
        return (self.saved if save else self.loaded)
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject


