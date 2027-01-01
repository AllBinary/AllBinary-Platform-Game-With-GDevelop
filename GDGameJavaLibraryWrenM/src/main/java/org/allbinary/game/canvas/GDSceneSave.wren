// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneSave" }

    static DEFAULT { "default" }
  settings { _settings }
  settings=(value) { _settings = value }
  saveFrame { _saveFrame }
  saveFrame=(value) { _saveFrame = value }
  loadFrame { _loadFrame }
  loadFrame=(value) { _loadFrame = value }
  lastSave { _lastSave }
  lastSave=(value) { _lastSave = value }
  lastLoad { _lastLoad }
  lastLoad=(value) { _lastLoad = value }
  saved { _saved }
  saved=(value) { _saved = value }
  loaded { _loaded }
  loaded=(value) { _loaded = value }

  initZeroes_GDSceneSave() {
    _settings = null
    _saveFrame = 0
    _loadFrame = 0
    _lastSave = 0
    _lastLoad = 0
    _saved = false
    _loaded = false
  }
  initFields_GDSceneSave() {
        _settings = HashMap.new()
        _saveFrame = -1
        _loadFrame = -1
        _lastSave = -1
        _lastLoad = -1
        
        
  }

  construct new() {
    initZeroes_GDSceneSave()
    super()
    initFields_GDSceneSave()
  }
    

    clear() {
        _saveFrame = -1
        _loadFrame = -1
        _lastSave = -1
        _lastLoad = -1
        _settings.clear()
    }
    

    configure(name, standard, profiles) {
        _settings.put(name, GDSceneSave_Profiles.new(standard, profiles))
    }
    

    completed(save, success, frame) {
        return (save ? ((_saveFrame == frame) && (_saved == success)) : ((_loadFrame == frame) && (_loaded == success)))
    }
    

    elapsed(save, now) {
        var then = (save ? _lastSave : _lastLoad)
        return ((then < 0) ? -1 : ((JR.i64(now - then)) * 0.001))
    }
    

    allowed(variable, profile) {
        if (_settings.containsKey(variable)) {
            return _settings.get(variable).allows(profile)
        }
        return (profile.isEmpty || JR.objectEquals(GDSceneSave.DEFAULT, profile))
    }
    

    variables(vars, scope, names, profile, data, save) {
        for (name in JR.iterable(names)) {
            if (!this.allowed(name, profile)) {
                continue
            }
            if (save) {
                var value = vars.get(scope, name)
                if ((((value is Num) || (value is String)) || (value is Boolean))) {
                    data.put(name, value)
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name))
            }
        }
    }
    

    static capture(factory) {
        var records = JSONArray.new()
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < factory.instances.size()))) break
            var layer = factory.instances.get(i)
            if (layer.isDestroyed()) {
                continue
            }
            var anyType = layer.gdObject
            var row = JSONObject.new()
            row.put("x", anyType.X())
            row.put("y", anyType.Y())
            row.put("angle", JR.i32(anyType.Angle()))
            row.put("animation", anyType.animation)
            row.put("z", anyType.zOrder)
            row.put("layer", anyType.gdLayerName)
            row.put("visible", layer.isVisible())
            records.put(row)
            }
        }
        return records
    }
    

    static restore(state, factory, records) {
        if (true) {
            var i = JR.i32(factory.instances.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= JR.length(records)))) break
            (factory.instances.get(i)).setDestroyed(true)
            }
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(records)))) break
            var row = records.getJSONObject(i)
            var x = row.getInt("x")
            var y = row.getInt("y")
            var layerName = row.getString("layer")
            var layer = ((i < factory.instances.size()) ? factory.instances.get(i) : factory.create(state, x, y, layerName))
            var anyType = layer.gdObject
            anyType.gdLayerName = layerName
            anyType.zOrder = row.getInt("z")
            layer.setPosition(x, y, anyType.zOrder)
            layer.updateGDObject(0)
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation()
            }
            anyType.setAngle(JR.i16(row.getInt("angle")), layer)
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer)
            }
            layer.setVisible(row.getBoolean("visible"))
            }
        }
    }
    

    run(state, scene, globals, definition, slot, profile, save, client) {
        var name = "GDState_" + JR.str(JR.replace(JR.replace(slot, "/".bytes[0], "_".bytes[0]), "\\".bytes[0], "_".bytes[0]))
        var jerror0 = Fiber.new {
            var data = null
            if (save) {
                data = JSONObject.new()
                data.put("globals", JSONObject.new())
                data.put("scene", JSONObject.new())
                data.put("sprites", JSONObject.new())
            } else {
                data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value")
            }
            this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save)
            this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save)
            var sprites = data.getJSONObject("sprites")
            for (type in JR.iterable(definition.types.keySet())) {
                if (!definition.profiles.get(type).allows(profile)) {
                    continue
                }
                var factory = definition.types.get(type)
                if (save) {
                    sprites.put(type, GDSceneSave.capture(factory))
                } else if (sprites.has(type)) {
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type))
                }
            }
            if (save) {
                state.storeValue(name, JSONObject.new(), "snapshot", data, client)
                _lastSave = state.sceneTime()
                _saved = true
            } else {
                _lastLoad = state.sceneTime()
                _loaded = true
            }
        }.try()
        if (jerror0 != null) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "Exception")) {
                var failure = jcaught0
            if (save) {
                _saved = false
            } else {
                _loaded = false
            }
            } else {
                Fiber.abort(jcaught0)
            }
        }
        if (save) {
            _saveFrame = state.frameIndex()
        } else {
            _loadFrame = state.frameIndex()
        }
        return (save ? _saved : _loaded)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../org/json/me/JSONArray" for JSONArray
import "../../../../org/json/me/JSONObject" for JSONObject
import "../../../../java/lang/Boolean" for Boolean

class GDSceneSave_Profiles is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneSave_Profiles" }

  standard { _standard }
  standard=(value) { _standard = value }
  names { _names }
  names=(value) { _names = value }

  initZeroes_GDSceneSave_Profiles() {
    _standard = false
    _names = null
  }
  initFields_GDSceneSave_Profiles() {
            
            
  }
        
        construct new(standard, names) {
    initZeroes_GDSceneSave_Profiles()
        super()
        initFields_GDSceneSave_Profiles()
            _standard = standard
            _names = JR.split(names, ",")
        }
        

        allows(profile) {
            for (candidate in JR.iterable(JR.split(profile, ","))) {
                var value = candidate.trim()
                if ((((value.isEmpty || JR.objectEquals(GDSceneSave.DEFAULT, value))) && _standard)) {
                    return true
                }
                if (value.isEmpty) {
                    continue
                }
                for (name in JR.iterable(_names)) {
                    if (JR.objectEquals(value, name.trim())) {
                        return true
                    }
                }
            }
            return false
        }
}

class GDSceneSave_Definition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneSave_Definition" }

  profiles { _profiles }
  profiles=(value) { _profiles = value }
  types { _types }
  types=(value) { _types = value }
  globals { _globals }
  globals=(value) { _globals = value }
  locals { _locals }
  locals=(value) { _locals = value }

  initZeroes_GDSceneSave_Definition() {
    _profiles = null
    _types = null
    _globals = null
    _locals = null
  }
  initFields_GDSceneSave_Definition() {
            _profiles = HashMap.new()
            _types = HashMap.new()
            _globals = ArrayList.new()
            _locals = ArrayList.new()
  }

  construct new() {
    initZeroes_GDSceneSave_Definition()
    super()
    initFields_GDSceneSave_Definition()
  }
        

        variable(name, global) {
            if (global) {
                _globals.add(name)
            } else {
                _locals.add(name)
            }
        }
        

        anyType(name, factory, standard, profiles) {
            _profiles.put(name, GDSceneSave_Profiles.new(standard, profiles))
            _types.put(name, factory)
        }
}

