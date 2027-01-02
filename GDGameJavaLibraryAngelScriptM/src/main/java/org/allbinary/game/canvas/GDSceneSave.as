// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local save slots for primitive scene variables and sprite placements. 
class GDSceneSave : JObjectBase
{
    HashMap@ settings_GDSceneSave;
    int64 saveFrame_GDSceneSave;
    int64 loadFrame_GDSceneSave;
    int64 lastSave_GDSceneSave;
    int64 lastLoad_GDSceneSave;
    bool saved_GDSceneSave;
    bool loaded_GDSceneSave;

    // Java field initializers run after the super constructor
    void jfields_GDSceneSave()
    {
    @this.settings_GDSceneSave = HashMap().jinit_HashMap();
    this.saveFrame_GDSceneSave = int64(-1);
    this.loadFrame_GDSceneSave = int64(-1);
    this.lastSave_GDSceneSave = int64(-1);
    this.lastLoad_GDSceneSave = int64(-1);
    
    
    }

    GDSceneSave@ jinit_GDSceneSave()
    {
        this.jfields_GDSceneSave();
        return this;
    }
    

    void clear()
    {
        this.saveFrame_GDSceneSave = int64(-1);
        this.loadFrame_GDSceneSave = int64(-1);
        this.lastSave_GDSceneSave = int64(-1);
        this.lastLoad_GDSceneSave = int64(-1);
        this.settings_GDSceneSave.clear();
    }
    

    void configure(string name, bool standard, string profiles)
    {
        this.settings_GDSceneSave.put(jbox(name), GDSceneSave_Profiles().jinit_GDSceneSave_Profiles(standard, profiles));
    }
    

    bool completed(bool save, bool success, int64 frame)
    {
        return (save ? this.saveFrame_GDSceneSave == frame && this.saved_GDSceneSave == success : this.loadFrame_GDSceneSave == frame && this.loaded_GDSceneSave == success);
    }
    

    double elapsed(bool save, int64 now)
    {
        int64 then = (save ? this.lastSave_GDSceneSave : this.lastLoad_GDSceneSave);
        return (then < 0 ? -1 : double((now - then)) * (4611686018427388.0 / 1125899906842624.0 / 4096.0));
    }
    

    bool allowed(string variable, string profile)
    {
        if (this.settings_GDSceneSave.containsKey(jbox(variable))) {
            return (cast<GDSceneSave_Profiles>(this.settings_GDSceneSave.get(jbox(variable)))).allows(profile);
        }
        return profile.isEmpty() || (GDSceneSave::DEFAULT == profile);
    }
    

    void variables(GDInstructionVariables@ vars, JObject@ scope, ArrayList@ names, string profile, JSONObject@ data, bool save)
    {
        { Iterator@ jeach2 = names.iterator(); while (jeach2.hasNext()) {
            string name = jstringOf(jeach2.next());
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                JObject@ value = vars.get(scope, name);
                if ((cast<Number>(value) !is null) || (cast<JString>(value) !is null) || (cast<JBoolean>(value) !is null)) {
                    data.put(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name));
            }
        } }
    }
    

    bool run(GDInstructionState@ state, GDSceneGlobals@ scene, GDGlobals@ globals, GDSceneSave_Definition@ definition, string slot, string profile, bool save, AbeClientInformationInterface@ client)
    {
        string name = "GDState_" + String::replace(String::replace(slot, uint16('/'), uint16('_')), uint16('\\'), uint16('_'));
        try {
            JSONObject@ data;
            if (save) {
                @data = JSONObject().jinit_JSONObject();
                data.put("globals", JSONObject().jinit_JSONObject());
                data.put("scene", JSONObject().jinit_JSONObject());
                data.put("sprites", JSONObject().jinit_JSONObject());
            } else {
                @data = state.load(name, client, false).getJSONObject("snapshot").getJSONObject("value");
            }
            this.variables(state.variables, globals, definition.globals_Definition, profile, data.getJSONObject("globals"), save);
            auto jo1 = definition.locals_Definition; this.variables(state.variables, scene, jo1, profile, data.getJSONObject("scene"), save);
            JSONObject@ sprites = data.getJSONObject("sprites");
            { Iterator@ jeach3 = definition.types_Definition.keySet().iterator(); while (jeach3.hasNext()) {
                string type = jstringOf(jeach3.next());
                if (!(cast<GDSceneSave_Profiles>(definition.profiles_Definition.get(jbox(type)))).allows(profile)) {
                    continue;
                }
                GDExtensionObjectList@ factory = cast<GDExtensionObjectList>(definition.types_Definition.get(jbox(type)));
                if (save) {
                    sprites.put(type, GDSceneSave::capture(factory));
                } else if (sprites.has(type)) {
                    GDSceneSave::restore(state, factory, sprites.getJSONArray(type));
                }
            } }
            if (save) {
                state.storeValue(name, JSONObject().jinit_JSONObject(), "snapshot", data, client);
                this.lastSave_GDSceneSave = state.sceneTime();
                this.saved_GDSceneSave = true;
            } else {
                this.lastLoad_GDSceneSave = state.sceneTime();
                this.loaded_GDSceneSave = true;
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ failure = cast<Exception>(jex0);
            if (save) {
                this.saved_GDSceneSave = false;
            } else {
                this.loaded_GDSceneSave = false;
            }
            }
            else { jthrow(jex0); }
        }
        if (save) {
            this.saveFrame_GDSceneSave = state.frameIndex();
        } else {
            this.loadFrame_GDSceneSave = state.frameIndex();
        }
        return (save ? this.saved_GDSceneSave : this.loaded_GDSceneSave);
    }
}

namespace GDSceneSave
{
    const string DEFAULT = "default";
    

    JSONArray@ capture(GDExtensionObjectList@ factory)
    {
        JSONArray@ records = JSONArray().jinit_JSONArray();
        for (int i = 0; i < factory.instances.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(factory.instances.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject@ anyType = layer.gdObject;
            JSONObject@ row = JSONObject().jinit_JSONObject();
            row.put("x", anyType.X());
            row.put("y", anyType.Y());
            row.put("angle", int(anyType.Angle()));
            row.put("animation", anyType.animation);
            row.put("z", anyType.zOrder);
            row.put("layer", jbox(anyType.gdLayerName));
            row.put("visible", layer.isVisible());
            records.put(row);
        }
        return records;
    }
    

    void restore(GDInstructionState@ state, GDExtensionObjectList@ factory, JSONArray@ records)
    {
        for (int i = factory.instances.size() - 1; i >= records.length(); i--) {
            (cast<GDGameLayer>(factory.instances.get(i))).setDestroyed(true);
        }
        for (int i = 0; i < records.length(); i++) {
            JSONObject@ row = records.getJSONObject(i);
            int x = row.getInt("x");
            int y = row.getInt("y");
            string layerName = row.getString("layer");
            GDGameLayer@ layer = (i < factory.instances.size() ? cast<GDGameLayer>(factory.instances.get(i)) : factory.create(state, x, y, layerName));
            GDObject@ anyType = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt("z");
            layer.setPosition(x, y, anyType.zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation();
            }
            anyType.setAngle(int16(row.getInt("angle")), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean("visible"));
        }
    }
}

class GDSceneSave_Profiles : JObjectBase
{
    bool standard_Profiles;
    string[]@ names_Profiles;
        

        GDSceneSave_Profiles@ jinit_GDSceneSave_Profiles(bool standard, string names)
        {
            this.standard_Profiles = standard;
            @this.names_Profiles = String::split(names, ",");
            return this;
        }
        

        bool allows(string profile)
        {
            { auto@ jeach0 = String::split(profile, ","); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
                string candidate = jeach0[jindex0];
                string value = String::trim(candidate);
                if ((value.isEmpty() || (GDSceneSave::DEFAULT == value)) && this.standard_Profiles) {
                    return true;
                }
                if (value.isEmpty()) {
                    continue;
                }
                { auto@ jeach1 = this.names_Profiles; for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
                    string name = jeach1[jindex1];
                    if ((value == String::trim(name))) {
                        return true;
                    }
                } }
            } }
            return false;
        }
}

class GDSceneSave_Definition : JObjectBase
{
    HashMap@ profiles_Definition;
    HashMap@ types_Definition;
    ArrayList@ globals_Definition;
    ArrayList@ locals_Definition;

    // Java field initializers run after the super constructor
    void jfields_GDSceneSave_Definition()
    {
        @this.profiles_Definition = HashMap().jinit_HashMap();
        @this.types_Definition = HashMap().jinit_HashMap();
        @this.globals_Definition = ArrayList().jinit_ArrayList();
        @this.locals_Definition = ArrayList().jinit_ArrayList();
    }

    GDSceneSave_Definition@ jinit_GDSceneSave_Definition()
    {
        this.jfields_GDSceneSave_Definition();
        return this;
    }
        

        void variable(string name, bool global)
        {
            if (global) {
                this.globals_Definition.add(jbox(name));
            } else {
                this.locals_Definition.add(jbox(name));
            }
        }
        

        void anyType(string name, GDExtensionObjectList@ factory, bool standard, string profiles)
        {
            this.profiles_Definition.put(jbox(name), GDSceneSave_Profiles().jinit_GDSceneSave_Profiles(standard, profiles));
            this.types_Definition.put(jbox(name), factory);
        }
}

