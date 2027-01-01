// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/json/me/JSONArray.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionVariables.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';

// Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave {
    static const String DEFAULT = "default";
    late HashMap settings;
    int saveFrame = 0;
    int loadFrame = 0;
    int lastSave = 0;
    int lastLoad = 0;
    bool saved = false;
    bool loaded = false;

    // Java field initializers run after the base constructor
    void initFieldsGDSceneSave() {
    this.settings = HashMap();
    this.saveFrame = -1;
    this.loadFrame = -1;
    this.lastSave = -1;
    this.lastLoad = -1;
    this.saved = false;
    this.loaded = false;
    }

    GDSceneSave() {
        this.initFieldsGDSceneSave();
    }
    

    void clear() {
        this.saveFrame = -1;
        this.loadFrame = -1;
        this.lastSave = -1;
        this.lastLoad = -1;
        this.settings.clear();
    }
    

    void configure(dynamic name, bool standard, dynamic profiles) {
        this.settings.put(name, Profiles(standard, profiles));
    }
    

    bool completed(bool save, bool success, int frame) {
        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    }
    

    double elapsed(bool save, int now) {
        final int then = (save ? this.lastSave : this.lastLoad);
        return (then < 0 ? (-1).toDouble() : ((now - then)).toDouble() * 0.001);
    }
    

    bool allowed(String variable, dynamic profile) {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable).allows(profile);
        }
        return profile.isEmpty || (GDSceneSave.DEFAULT == profile);
    }
    

    void variables(GDInstructionVariables vars, dynamic scope, ArrayList names, dynamic profile, JSONObject data, bool save) {
        for (String name in jiterate<String>(names)) {
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                final dynamic value = vars.get(scope, name);
                if ((value is num) || (value is String) || (value is bool)) {
                    data.put$2$S_O(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name));
            }
        }
    }
    

    static JSONArray capture(GDExtensionObjectList factory) {
        final JSONArray records = JSONArray();
        for (int i = 0; i < factory.instances.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(factory.instances.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.gdObject;
            final JSONObject row = JSONObject();
            row.put("x", anyType.X());
            row.put("y", anyType.Y());
            row.put("angle", anyType.Angle_Method());
            row.put("animation", anyType.animation);
            row.put("z", anyType.zOrder);
            row.put("layer", anyType.gdLayerName);
            row.put("visible", layer.isVisible());
            records.put(row);
        }
        return records;
    }
    

    static void restore(GDInstructionState state, GDExtensionObjectList factory, JSONArray records) {
        for (int i = jint(factory.instances.size() - 1); i >= records.length(); i = jint(i - 1)) {
            (jJavaCast<GDGameLayer>(factory.instances.get(i))).setDestroyed(true);
        }
        for (int i = 0; i < records.length(); i++) {
            final JSONObject row = records.getJSONObject(i);
            final int x = row.getInt("x");
            final int y = row.getInt("y");
            final String layerName = row.getString("layer");
            final GDGameLayer layer = (i < factory.instances.size() ? jJavaCast<GDGameLayer>(factory.instances.get(i)) : factory.create(state, x, y, layerName));
            final GDObject anyType = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt("z");
            layer.setPosition(x, y, anyType.zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation();
            }
            anyType.setAngle(jshort(row.getInt("angle")), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean("visible"));
        }
    }
    

    bool run(GDInstructionState state, GDSceneGlobals scene, GDGlobals globals, Definition definition, dynamic slot, dynamic profile, bool save, AbeClientInformationInterface client) {
        final String name = "GDState_" + JString.replace(JString.replace(slot, 47, 95), 92, 95);
        try {
            late JSONObject data;
            if (save) {
                data = JSONObject();
                data.put("globals", JSONObject());
                data.put("scene", JSONObject());
                data.put("sprites", JSONObject());
            } else {
                data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value");
            }
            this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save);
            this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save);
            final JSONObject sprites = data.getJSONObject("sprites");
            for (String type in jiterate<String>(definition.types.keySet())) {
                if (!definition.profiles.get(type).allows(profile)) {
                    continue;
                }
                final GDExtensionObjectList factory = definition.types.get(type);
                if (save) {
                    sprites.put(type, GDSceneSave.capture(factory));
                } else if (sprites.has(type)) {
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type));
                }
            }
            if (save) {
                state.storeValue(name, JSONObject(), "snapshot", data, client);
                this.lastSave = state.sceneTime();
                this.saved = true;
            } else {
                this.lastLoad = state.sceneTime();
                this.loaded = true;
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic failure = jcaught;
            if (save) {
                this.saved = false;
            } else {
                this.loaded = false;
            }
            }
        }
        if (save) {
            this.saveFrame = state.frameIndex();
        } else {
            this.loadFrame = state.frameIndex();
        }
        return (save ? this.saved : this.loaded);
    }
}

class Profiles {
    bool standard = false;
    late List<String?> names;

    // Java field initializers run after the base constructor
    void initFieldsProfiles() {
        
        
    }
        

        Profiles(bool standard, dynamic names) {
            this.initFieldsProfiles();
            this.standard = standard;
            this.names = JString.split(names, ",");
        }
        

        bool allows(dynamic profile) {
            for (String candidate in jiterate<String>(JString.split(profile, ","))) {
                final String value = candidate.trim();
                if ((value.isEmpty || (GDSceneSave.DEFAULT == value)) && this.standard) {
                    return true;
                }
                if (value.isEmpty) {
                    continue;
                }
                for (String name in jiterate<String>(this.names)) {
                    if ((value == name.trim())) {
                        return true;
                    }
                }
            }
            return false;
        }
}

class Definition {
    late HashMap profiles;
    late HashMap types;
    late ArrayList globals;
    late ArrayList locals;

    // Java field initializers run after the base constructor
    void initFieldsDefinition() {
        this.profiles = HashMap();
        this.types = HashMap();
        this.globals = ArrayList();
        this.locals = ArrayList();
    }

    Definition() {
        this.initFieldsDefinition();
    }
        

        void variable(String name, bool global) {
            if (global) {
                this.globals.add(name);
            } else {
                this.locals.add(name);
            }
        }
        

        void anyType(String name, GDExtensionObjectList factory, bool standard, String profiles) {
            this.profiles.put(name, Profiles(standard, profiles));
            this.types.put(name, factory);
        }
}

