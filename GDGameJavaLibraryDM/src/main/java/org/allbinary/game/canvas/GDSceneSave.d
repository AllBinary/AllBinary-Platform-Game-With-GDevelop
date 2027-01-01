// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDSceneSave;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_json_me_JSONArray;
static import org_json_me_JSONObject;
static import org_allbinary_game_canvas_GDExtensionObjectList;
static import org_allbinary_game_canvas_GDInstructionVariables;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDGlobals;

//Local save slots for primitive scene variables and sprite placements.
final class GDSceneSave : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias JSONArray = org_json_me_JSONArray.JSONArray;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    alias GDInstructionVariables = org_allbinary_game_canvas_GDInstructionVariables.GDInstructionVariables;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDGlobals = org_allbinary_game_canvas_GDGlobals.GDGlobals;
    private HashMap settings; alias settings_jfield = settings;
    private long saveFrame = cast(long) (-1); alias saveFrame_jfield = saveFrame;
    private long loadFrame = cast(long) (-1); alias loadFrame_jfield = loadFrame;
    private long lastSave = cast(long) (-1); alias lastSave_jfield = lastSave;
    private long lastLoad = cast(long) (-1); alias lastLoad_jfield = lastLoad;
    private bool saved; alias saved_jfield = saved;
    private bool loaded; alias loaded_jfield = loaded;
    enum string DEFAULT = "default";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSceneSave()
{
    this.settings = new HashMap();
}

this()
{
    this.jfields_GDSceneSave();
}
    

    void clear()
    {
        this.saveFrame = cast(long) (-1);
        this.loadFrame = cast(long) (-1);
        this.lastSave = cast(long) (-1);
        this.lastLoad = cast(long) (-1);
        this.settings.clear();
    }
    

    void configure(string name, bool standard, string profiles)
    {
        this.settings.put(jbox(name), new GDSceneSave.Profiles(standard, profiles));
    }
    

    bool completed(bool save, bool success, long frame)
    {
        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    }
    

    double elapsed(bool save, long now)
    {
        long then = (save ? this.lastSave : this.lastLoad);
        return (then < 0L ? -1 : cast(double) ((now - then)) * 0.001);
    }
    

    private bool allowed(string variable, string profile)
    {
        if (this.settings.containsKey(jbox(variable))) {
            return (jcast!(GDSceneSave.Profiles)(this.settings.get(jbox(variable)))).allows(profile);
        }
        return jstring_isEmpty(profile) || jstring_equals(GDSceneSave.DEFAULT, profile);
    }
    

    private void variables(GDInstructionVariables vars, JObject scope_, ArrayList names, string profile, JSONObject data, bool save)
    {
        foreach (string name; jiterableOf!(string)(names)) {
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                JObject value = jboxAny(vars.get(scope_, name));
                if ((jcast!(Number)(value) !is null) || (jcast!(JString)(value) !is null) || (jcast!(Boolean)(value) !is null)) {
                    data.put(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope_, name, data.get(name));
            }
        }
    }
    

    static JSONArray capture(GDExtensionObjectList factory)
    {
        JSONArray records = new JSONArray();
        for (int i = 0; i < factory.instances.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(factory.instances.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            JSONObject row = new JSONObject();
            row.put("x", anyType.X());
            row.put("y", anyType.Y());
            row.put("angle", cast(int) (anyType.Angle()));
            row.put("animation", anyType.animation);
            row.put("z", anyType.zOrder);
            row.put("layer", jbox(anyType.gdLayerName));
            row.put("visible", layer.isVisible());
            records.put(row);
        }
        return records;
    }
    

    static void restore(GDInstructionState state, GDExtensionObjectList factory, JSONArray records)
    {
        for (int i = factory.instances.size() - 1; i >= records.length(); i--) {
            (jcast!(GDGameLayer)(factory.instances.get(i))).setDestroyed(true);
        }
        for (int i = 0; i < records.length(); i++) {
            JSONObject row = records.getJSONObject(i);
            int x = row.getInt("x");
            int y = row.getInt("y");
            string layerName = row.getString("layer");
            GDGameLayer layer = (i < factory.instances.size() ? jcast!(GDGameLayer)(factory.instances.get(i)) : factory.create(state, x, y, layerName));
            GDObject anyType = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt("z");
            layer.setPosition(x, y, anyType.zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation();
            }
            anyType.setAngle(cast(short) (row.getInt("angle")), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean("visible"));
        }
    }
    

    bool run(GDInstructionState state, GDSceneGlobals scene, GDGlobals globals, GDSceneSave.Definition definition, string slot, string profile, bool save, AbeClientInformationInterface client)
    {
        string name = "GDState_" ~ jstr(jstring_replace(jstring_replace(slot, cast(wchar) '/', cast(wchar) '_'), cast(wchar) '\\', cast(wchar) '_'));
        try { try {
            JSONObject data;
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
            JSONObject sprites = data.getJSONObject("sprites");
            foreach (string type; jiterableOf!(string)(definition.types.keySet())) {
                if (!(jcast!(GDSceneSave.Profiles)(definition.profiles.get(jbox(type)))).allows(profile)) {
                    continue;
                }
                GDExtensionObjectList factory = jcast!(GDExtensionObjectList)(definition.types.get(jbox(type)));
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
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException failure) {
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

    static final class Profiles : JObjectBase
    {
        private bool standard; alias standard_jfield = standard;
        private string[] names; alias names_jfield = names;
        

        this(bool standard, string names)
        {
            this.standard = standard;
            this.names = jstring_split(names, ",");
        }
        

        bool allows(string profile)
        {
            foreach (string candidate; jiterableOf!(string)(jstring_split(profile, ","))) {
                string value = jstring_trim(candidate);
                if ((jstring_isEmpty(value) || jstring_equals(GDSceneSave.DEFAULT, value)) && this.standard) {
                    return true;
                }
                if (jstring_isEmpty(value)) {
                    continue;
                }
                foreach (string name; this.names) {
                    if (jstring_equals(value, jstring_trim(name))) {
                        return true;
                    }
                }
            }
            return false;
        }
    }

    static final class Definition : JObjectBase
    {
        private HashMap profiles; alias profiles_jfield = profiles;
        private HashMap types; alias types_jfield = types;
        private ArrayList globals; alias globals_jfield = globals;
        private ArrayList locals; alias locals_jfield = locals;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Definition()
    {
        this.profiles = new HashMap();
        this.types = new HashMap();
        this.globals = new ArrayList();
        this.locals = new ArrayList();
    }

    this()
    {
        this.jfields_Definition();
    }
        

        void variable(string name, bool global)
        {
            if (global) {
                this.globals.add(jbox(name));
            } else {
                this.locals.add(jbox(name));
            }
        }
        

        void anyType(string name, GDExtensionObjectList factory, bool standard, string profiles)
        {
            this.profiles.put(jbox(name), new GDSceneSave.Profiles(standard, profiles));
            this.types.put(jbox(name), factory);
        }
    }
}

