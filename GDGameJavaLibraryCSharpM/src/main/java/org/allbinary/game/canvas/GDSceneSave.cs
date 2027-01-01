// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
using JSONArray = org.json.me.JSONArray;
using JSONObject = org.json.me.JSONObject;

namespace org.allbinary.game.canvas;

// Local save slots for primitive scene variables and sprite placements. 
public class GDSceneSave
{
    private const string DEFAULT = "default";
    public class Profiles
    {
        internal readonly bool standard;
        internal readonly string[] names;
        public Profiles(bool standard, string names)
        {
            this.standard = standard;
            this.names = names.split(",");
        }

        public virtual bool allows(string profile)
        {
            foreach (string candidate in profile.split(",")) {
                string value = candidate.trim();
                if (((value.Length == 0) || GDSceneSave.DEFAULT.Equals(value)) && this.standard) {
                    return true;
                }
                if ((value.Length == 0)) {
                    continue;
                }
                foreach (string name in this.names) {
                    if (value.Equals(name.trim())) {
                        return true;
                    }
                }
            }
            return false;
        }

    }
    public class Definition
    {
        internal readonly HashMap<string, Profiles> profiles = new HashMap<string, Profiles>();
        internal readonly HashMap<string, GDExtensionObjectList> types = new HashMap<string, GDExtensionObjectList>();
        internal readonly ArrayList<string> globals = new ArrayList<string>();
        internal readonly ArrayList<string> locals = new ArrayList<string>();
        public virtual void variable(string name, bool global)
        {
            if (global) {
                this.globals.add(name);
            } else {
                this.locals.add(name);
            }
        }

        public virtual void anyType(string name, GDExtensionObjectList factory, bool standard, string profiles)
        {
            this.profiles.put(name, new Profiles(standard, profiles));
            this.types.put(name, factory);
        }

    }
    private readonly HashMap<string, Profiles> settings = new HashMap<string, Profiles>();
    private long saveFrame = unchecked(((long) (-1)));
    private long loadFrame = unchecked(((long) (-1)));
    private long lastSave = unchecked(((long) (-1)));
    private long lastLoad = unchecked(((long) (-1)));
    private bool saved = false;
    private bool loaded = false;
    public virtual void clear()
    {
        this.saveFrame = unchecked(((long) (-1)));
        this.loadFrame = unchecked(((long) (-1)));
        this.lastSave = unchecked(((long) (-1)));
        this.lastLoad = unchecked(((long) (-1)));
        this.settings.clear();
    }

    public virtual void configure(string name, bool standard, string profiles)
    {
        this.settings.put(name, new Profiles(standard, profiles));
    }

    public virtual bool completed(bool save, bool success, long frame)
    {
        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    }

    public virtual double elapsed(bool save, long now)
    {
        long then = (save ? this.lastSave : this.lastLoad);
        return (then < 0L ? -1 : ((double) (now - then)) * 0.001);
    }

    private bool allowed(string variable, string profile)
    {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable).allows(profile);
        }
        return (profile.Length == 0) || GDSceneSave.DEFAULT.Equals(profile);
    }

    // throws Exception
    private void variables(GDInstructionVariables vars, object scope, ArrayList<string> names, string profile, JSONObject data, bool save)
    {
        foreach (string name in names) {
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                object value = vars.get(scope, name);
                if (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal || value is string || value is bool) {
                    data.put(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name));
            }
        }
    }

    // throws Exception
    private static JSONArray capture(GDExtensionObjectList factory)
    {
        JSONArray records = new JSONArray();
        for (int i = 0; i < factory.instances.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) factory.instances.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            JSONObject row = new JSONObject();
            row.put("x", anyType.X());
            row.put("y", anyType.Y());
            row.put("angle", ((int) anyType.Angle()));
            row.put("animation", anyType.animation);
            row.put("z", anyType.zOrder);
            row.put("layer", anyType.gdLayerName);
            row.put("visible", layer.isVisible());
            records.put(row);
        }
        return records;
    }

    // throws Exception
    private static void restore(GDInstructionState state, GDExtensionObjectList factory, JSONArray records)
    {
        for (int i_swtLocal0 = factory.instances.size() - 1; i_swtLocal0 >= records.length(); i_swtLocal0--) {
            (((GDGameLayer) factory.instances.get(i_swtLocal0))).setDestroyed(true);
        }
        for (int i_swtLocal1 = 0; i_swtLocal1 < records.length(); i_swtLocal1++) {
            JSONObject row = records.getJSONObject(i_swtLocal1);
            int x = row.getInt("x");
            int y = row.getInt("y");
            string layerName = row.getString("layer");
            GDGameLayer layer = (i_swtLocal1 < factory.instances.size() ? ((GDGameLayer) factory.instances.get(i_swtLocal1)) : factory.create(state, x, y, layerName));
            GDObject anyType = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt("z");
            layer.setPosition(x, y, anyType.zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                layer.resetAnimation();
            }
            anyType.setAngle(((short) row.getInt("angle")), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean("visible"));
        }
    }

    public virtual bool run(GDInstructionState state, GDSceneGlobals scene, GDGlobals globals, Definition definition, string slot, string profile, bool save, AbeClientInformationInterface client)
    {
        string name = "GDState_" + slot.Replace('/', '_').Replace('\\', '_');
        try {
            JSONObject data = null;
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
            foreach (string type in definition.types.keySet()) {
                if (!definition.profiles.get(type).allows(profile)) {
                    continue;
                }
                GDExtensionObjectList factory = definition.types.get(type);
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
        } catch (Exception failure) when (failure.isException()) {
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

}

