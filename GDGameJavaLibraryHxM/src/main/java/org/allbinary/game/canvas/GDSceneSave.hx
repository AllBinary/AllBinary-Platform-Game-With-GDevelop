// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Local save slots for primitive scene variables and sprite placements. 
@:allow(org.allbinary.game.canvas) class GDSceneSave {
    private static final DEFAULT : String = "default";
    private final settings : HashMap<String, GDSceneSave_Profiles> = new HashMap();
    private var saveFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var loadFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var lastSave : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var lastLoad : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var saved : Bool = false;
    private var loaded : Bool = false;
    public function clear() : Void {
        this.saveFrame = haxe.Int64.ofInt(-1);
        this.loadFrame = haxe.Int64.ofInt(-1);
        this.lastSave = haxe.Int64.ofInt(-1);
        this.lastLoad = haxe.Int64.ofInt(-1);
        this.settings.clear();
    }

    public function configure(name : String, standard : Bool, profiles : String) : Void {
        this.settings.put(name, new GDSceneSave_Profiles(standard, profiles));
    }

    public function completed(save : Bool, success : Bool, frame : haxe.Int64) : Bool {
        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    }

    public function elapsed(save : Bool, now : haxe.Int64) : Float {
        final then : haxe.Int64 = (save ? this.lastSave : this.lastLoad);
        return (then < 0 ? -1 : jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat((now - then))) *0.001);
    }

    private function allowed(variable : String, profile : String) : Bool {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable).allows(profile);
        }
        return (profile.length == 0) || jre.lang.JavaObject.equals(GDSceneSave.DEFAULT, profile);
    }

    // throws Exception
    private function variables(vars : GDInstructionVariables, scope : Any, names : ArrayList<String>, profile : String, data : JSONObject, save : Bool) : Void {
        for (jforeachN68315 in jre.lang.JavaIterable.of(names)) {
            var name : String = jforeachN68315;
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                final value : Any = vars.get(scope, name);
                if (jre.lang.JavaObject.isNumber(value) || Std.isOfType(value, String) || Std.isOfType(value, Bool)) {
                    data.put(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name));
            }
        }
    }

    // throws Exception
    private static function capture(factory : GDExtensionObjectList) : JSONArray {
        final records : JSONArray = new JSONArray();
        for (i in 0...factory.instances.size()) {
            final layer : GDGameLayer = (cast factory.instances.get(i) : GDGameLayer);
            if (layer.isDestroyed()) {
                continue;
            }
            final anyType : GDObject = layer.gdObject;
            final row : JSONObject = new JSONObject();
            row.put("x", anyType.X());
            row.put("y", anyType.Y());
            row.put("angle", jre.lang.JavaNumber.toInt(anyType.Angle()));
            row.put("animation", anyType.animation);
            row.put("z", anyType.zOrder);
            row.put("layer", anyType.gdLayerName);
            row.put("visible", layer.isVisible());
            records.put(row);
        }
        return records;
    }

    // throws Exception
    private static function restore(state : GDInstructionState, factory : GDExtensionObjectList, records : JSONArray) : Void {
        {
            var i : Int = factory.instances.size() - 1;
            while (i >= records.length()) {
            ((cast factory.instances.get(i) : GDGameLayer)).setDestroyed(true);
                i--;
            }
        }
        for (i in 0...records.length()) {
            final row : JSONObject = records.getJSONObject(i);
            final x : Int = row.getInt("x");
            final y : Int = row.getInt("y");
            final layerName : String = row.getString("layer");
            final layer : GDGameLayer = (i < factory.instances.size() ? (cast factory.instances.get(i) : GDGameLayer) : factory.create(state, x, y, layerName));
            final anyType : GDObject = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt("z");
            layer.setPosition(x, y, anyType.zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation();
            }
            anyType.setAngle_short_GDGameLayer((((jre.lang.JavaNumber.toInt(row.getInt("angle"))) << 16) >> 16), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean("visible"));
        }
    }

    public function run(state : GDInstructionState, scene : GDSceneGlobals, globals : GDGlobals, definition : GDSceneSave_Definition, slot : String, profile : String, save : Bool, client : AbeClientInformationInterface) : Bool {
        final name : String = "GDState_" + StringTools.replace(StringTools.replace(slot, String.fromCharCode("/".code), String.fromCharCode("_".code))
            , String.fromCharCode("\\".code), String.fromCharCode("_".code))
            ;
        try {
            var data : JSONObject = null;
            if (save) {
                data = new JSONObject();
                data.put("globals", new JSONObject());
                data.put("scene", new JSONObject());
                data.put("sprites", new JSONObject());
            } else {
                data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value");
            }
            this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save);
            this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save);
            final sprites : JSONObject = data.getJSONObject("sprites");
            for (jforeachN71557 in jre.lang.JavaIterable.of(definition.types.keySet())) {
                var type : String = jforeachN71557;
                if (!definition.profiles.get(type).allows(profile)) {
                    continue;
                }
                final factory : GDExtensionObjectList = definition.types.get(type);
                if (save) {
                    sprites.put(type, GDSceneSave.capture(factory));
                } else if (sprites.has(type)) {
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type));
                }
            }
            if (save) {
                state.storeValue(name, new JSONObject(), "snapshot", data, client);
                this.lastSave = state.sceneTime();
                this.saved = true;
            } else {
                this.lastLoad = state.sceneTime();
                this.loaded = true;
            }
        } catch (failure : haxe.Exception) {
            if (save) {
                this.saved = false;
            } else {
                this.loaded = false;
            }
        }
        if (save) {
            this.saveFrame = state.frameIndex();
        } else {
            this.loadFrame = state.frameIndex();
        }
        return (save ? this.saved : this.loaded);
    }

    public function new() {
    }
}

