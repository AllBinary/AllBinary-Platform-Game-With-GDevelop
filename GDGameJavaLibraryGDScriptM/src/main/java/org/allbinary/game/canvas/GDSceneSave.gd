# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDSceneSave
extends JObject

const jinterfaces_GDSceneSave = " "
const jclassname_GDSceneSave = "org.allbinary.game.canvas.GDSceneSave"
var settings_pGDSceneSave = null
var saveFrame_pGDSceneSave = J.jint(-1)
var loadFrame_pGDSceneSave = J.jint(-1)
var lastSave_pGDSceneSave = J.jint(-1)
var lastLoad_pGDSceneSave = J.jint(-1)
var saved_pGDSceneSave = false
var loaded_pGDSceneSave = false
static var DEFAULT = "default"
static func jget_DEFAULT():
    return DEFAULT
static func jset_DEFAULT(value):
    DEFAULT = value
    return value

func jfields_GDSceneSave():
    self.settings_pGDSceneSave = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDSceneSave_0():
    super.jinit_JObject_0()
    self.jfields_GDSceneSave()
    return self

func clear_0():
    self.saveFrame_pGDSceneSave = J.jint(-1)
    self.loadFrame_pGDSceneSave = J.jint(-1)
    self.lastSave_pGDSceneSave = J.jint(-1)
    self.lastLoad_pGDSceneSave = J.jint(-1)
    self.settings_pGDSceneSave.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func configure_3(name, standard, profiles):
    var jcN121427 = Profiles.new().jinit_Profiles_2(standard, profiles)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.settings_pGDSceneSave.put_2(name, jcN121427)
    if jexc_pending[0] and JThrowable.pending != null: return

func completed_3(save, success, frame):
    return (((self.saveFrame_pGDSceneSave == frame) and (self.saved_pGDSceneSave == success)) if save else ((self.loadFrame_pGDSceneSave == frame) and (self.loaded_pGDSceneSave == success)))

func elapsed_2(save, now):
    var then = (self.lastSave_pGDSceneSave if save else self.lastLoad_pGDSceneSave)
    return (float(J.jint(-1)) if (then < 0) else (float(((now - then))) * 0.001))

func allowed_2(variable, profile):
    if self.settings_pGDSceneSave.containsKey_1(variable):
        var jcN121996 = self.settings_pGDSceneSave.get_1(variable)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jcN121996.allows_1(profile)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN122049 = J.s_isEmpty_0(profile)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN122049 or J.s_equals_1(GDSceneSave.DEFAULT, profile))

func variables_6(vars, scope, names, profile, data, save):
    for name in J.jiterable(names):
        if ((not allowed_2(name, profile))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if save:
            var value = vars.get_2(scope, name)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((J.jinstanceof(value, "Number") or (value is String)) or J.jinstanceof(value, "Boolean")):
                data.put_2_String_Object(name, value)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif data.has_1(name):
            var jcN122318 = data.get_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return
            vars.set_3(scope, name, jcN122318)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func capture_1(factory):
    var records = JSONArray.new().jinit_JSONArray_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < factory.instances.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = factory.instances.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if layer.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var anyType = layer.gdObject
            var row = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN123064 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_int("x", jcN123064)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN123107 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_int("y", jcN123107)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN123153 = anyType.Angle_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_int("angle", J.jd2i(jcN123153))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_int("animation", anyType.animation)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_int("z", anyType.zOrder)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_Object("layer", anyType.gdLayerName)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN123330 = layer.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            row.put_2_String_boolean("visible", jcN123330)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            records.put_1_BasicArrayList(row)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return records

static func restore_3(state, factory, records):
    if true:
        var i = (((int(factory.instances.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((i >= records.length_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN123570 = factory.instances.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            (jcN123570).setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < records.length_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var row = records.getJSONObject_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = row.getInt_1("x")
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = row.getInt_1("y")
            if jexc_pending[0] and JThrowable.pending != null: return
            var layerName = row.getString_1("layer")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN123992 = factory.instances.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var layer = (factory.instances.get_1(i) if (i < jcN123992) else factory.create_4(state, x, y, layerName))
            if jexc_pending[0] and JThrowable.pending != null: return
            var anyType = layer.gdObject
            anyType.gdLayerName = layerName
            var jcN124238 = row.getInt_1("z")
            if jexc_pending[0] and JThrowable.pending != null: return
            anyType.zOrder = jcN124238
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3(x, y, anyType.zOrder)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124365 = row.getInt_1("animation")
            if jexc_pending[0] and JThrowable.pending != null: return
            if (anyType.setAnimationByIndex_1(jcN124365)) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124441 = row.getInt_1("angle")
            if jexc_pending[0] and JThrowable.pending != null: return
            anyType.setAngle_2(J.jshort(jcN124441), layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            if state.hasPhysics_0():
                var jcN124514 = state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN124514.restorePlacement_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN124566 = row.getBoolean_1("visible")
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setVisible_1(jcN124566)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func run_8(state, scene, globals, definition, slot, profile, save, client):
    var jcN124814 = J.s_replace_2(slot, 47, 95)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var name = (J.jstrs("GDState_") + J.jstrs(J.s_replace_2(jcN124814, 92, 95)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    while true:
        var data = null
        if save:
            var jcN125036 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            data = jcN125036
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN125074 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            data.put_2_String_BasicArrayList("globals", jcN125074)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN125113 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            data.put_2_String_BasicArrayList("scene", jcN125113)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN125152 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            data.put_2_String_BasicArrayList("sprites", jcN125152)
            if jexc_pending[0] and JThrowable.pending != null: break
        else:
            var jcN124957 = state.load_3(name, client, false)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN124950 = jcN124957.getJSONObject_1("snapshot")
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN124943 = jcN124950.getJSONObject_1("value")
            if jexc_pending[0] and JThrowable.pending != null: break
            data = jcN124943
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var jrN125185 = state.variables
        var jrN125209 = definition.globals_pDefinition
        var jcN125233 = data.getJSONObject_1("globals")
        if jexc_pending[0] and JThrowable.pending != null: break
        variables_6(jrN125185, globals, jrN125209, profile, jcN125233, save)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jrN125282 = state.variables
        var jrN125306 = definition.locals_pDefinition
        var jcN125330 = data.getJSONObject_1("scene")
        if jexc_pending[0] and JThrowable.pending != null: break
        variables_6(jrN125282, scene, jrN125306, profile, jcN125330, save)
        if jexc_pending[0] and JThrowable.pending != null: break
        var sprites = data.getJSONObject_1("sprites")
        if jexc_pending[0] and JThrowable.pending != null: break
        for type in J.jiterable(definition.types_pDefinition.keySet_0()):
            var jcN125443 = definition.profiles_pDefinition.get_1(type)
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((not jcN125443.allows_1(profile))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            var factory = definition.types_pDefinition.get_1(type)
            if jexc_pending[0] and JThrowable.pending != null: break
            if save:
                var jcN125719 = GDSceneSave.capture_1(factory)
                if jexc_pending[0] and JThrowable.pending != null: break
                sprites.put_2_String_BasicArrayList(type, jcN125719)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif sprites.has_1(type):
                var jcN125653 = sprites.getJSONArray_1(type)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSceneSave.restore_3(state, factory, jcN125653)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if save:
            var jcN125920 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            state.storeValue_5(name, jcN125920, "snapshot", data, client)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN125973 = state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            self.lastSave_pGDSceneSave = jcN125973
            if jexc_pending[0] and JThrowable.pending != null: break
            self.saved_pGDSceneSave = true
        else:
            var jcN125843 = state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            self.lastLoad_pGDSceneSave = jcN125843
            if jexc_pending[0] and JThrowable.pending != null: break
            self.loaded_pGDSceneSave = true
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var failure = JThrowable.take()
        if save:
            self.saved_pGDSceneSave = false
        else:
            self.loaded_pGDSceneSave = false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if save:
        var jcN126210 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.saveFrame_pGDSceneSave = jcN126210
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        var jcN126167 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.loadFrame_pGDSceneSave = jcN126167
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.saved_pGDSceneSave if save else self.loaded_pGDSceneSave)
class Profiles extends JObject:
    const jinterfaces_Profiles = " "
    const jclassname_Profiles = "org.allbinary.game.canvas.Profiles"
    var standard_pProfiles = false
    var names_pProfiles = null
    
    func jfields_Profiles():
        return self
    
    func jinit_Profiles_2(standard, names):
        super.jinit_JObject_0()
        self.jfields_Profiles()
        self.standard_pProfiles = standard
        var jcN119812 = J.s_split_1(names, ",")
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.names_pProfiles = jcN119812
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func allows_1(profile):
        for candidate in J.jiterable(J.s_split_1(profile, ",")):
            var value = J.s_trim_0(candidate)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN119971 = J.s_isEmpty_0(value)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((((jcN119971 or J.s_equals_1(GDSceneSave.jget_DEFAULT(), value))) and self.standard_pProfiles)) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.s_isEmpty_0(value):
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            for name in J.jiterable(self.names_pProfiles):
                var jcN120110 = J.s_trim_0(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (J.s_equals_1(value, jcN120110)) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
class Definition extends JObject:
    const jinterfaces_Definition = " "
    const jclassname_Definition = "org.allbinary.game.canvas.Definition"
    var profiles_pDefinition = null
    var types_pDefinition = null
    var globals_pDefinition = null
    var locals_pDefinition = null
    
    func jfields_Definition():
        self.profiles_pDefinition = HashMap.new().jinit_HashMap_0()
        self.types_pDefinition = HashMap.new().jinit_HashMap_0()
        self.globals_pDefinition = ArrayList.new().jinit_ArrayList_0()
        self.locals_pDefinition = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Definition_0():
        super.jinit_JObject_0()
        self.jfields_Definition()
        return self
    
    func variable_2(name, global):
        if global:
            self.globals_pDefinition.add_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.locals_pDefinition.add_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func anyType_4(name, factory, standard, profiles):
        var jcN120767 = Profiles.new().jinit_Profiles_2(standard, profiles)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.profiles_pDefinition.put_2(name, jcN120767)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.types_pDefinition.put_2(name, factory)
        if jexc_pending[0] and JThrowable.pending != null: return

