/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Local save slots for primitive scene variables and sprite placements. */
@groovy.transform.CompileStatic
public final class GDSceneSave {
    private static final String DEFAULT = 'default';

    private static final class Profiles {
        private final boolean standard;

        private final String[] names;

        Profiles(final boolean standard, final String names) {
            this.@standard = standard;
            this.@names = names.split(',');
        }

        @groovy.transform.PackageScope boolean allows(final String profile) {
            for (final String candidate : profile.split(',')) {
                final String value = candidate.trim();
                if ((value.isEmpty() || GDSceneSave.DEFAULT.equals(value)) && this.standard) {
                    return true;
                }
                if (value.isEmpty()) {
                    continue;
                }
                for (final String name : this.names) {
                    if (value.equals(name.trim())) {
                        return true;
                    }
                }
            }
            return false;
        }

    }

    public static final class Definition {
        private final HashMap<String, Profiles> profiles = new HashMap<>();

        private final HashMap<String, GDExtensionObjectList> types = new HashMap<>();

        private final ArrayList<String> globals = new ArrayList<>();

        private final ArrayList<String> locals = new ArrayList<>();

        @groovy.transform.PackageScope void variable(final String name, final boolean global) {
            if (global) {
                this.globals.add(name);
            } else {
                this.locals.add(name);
            }
        }

        @groovy.transform.PackageScope void anyType(final String name, final GDExtensionObjectList factory, final boolean standard, final String profiles) {
            this.profiles.put(name, new Profiles(standard, profiles));
            this.types.put(name, factory);
        }

    }

    private final HashMap<String, Profiles> settings = new HashMap<>();

    private long saveFrame = -1;

    private long loadFrame = -1;

    private long lastSave = -1;

    private long lastLoad = -1;

    private boolean saved;

    private boolean loaded;

    public void clear() {
        this.@saveFrame = -1;
        this.@loadFrame = -1;
        this.@lastSave = -1;
        this.@lastLoad = -1;
        this.settings.clear();
    }

    @groovy.transform.PackageScope void configure(final String name, final boolean standard, final String profiles) {
        this.settings.put(name, new Profiles(standard, profiles));
    }

    @groovy.transform.PackageScope boolean completed(final boolean save, final boolean success, final long frame) {
        return save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success;
    }

    @groovy.transform.PackageScope double elapsed(final boolean save, final long now) {
        final long then = save ? this.lastSave : this.lastLoad;
        return then < 0 ? -1 : (now - then) * 0.001d;
    }

    private boolean allowed(final String variable, final String profile) {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable).allows(profile);
        }
        return profile.isEmpty() || GDSceneSave.DEFAULT.equals(profile);
    }

    private void variables(final GDInstructionVariables vars, final Object scope, final ArrayList<String> names, final String profile, final JSONObject data, final boolean save) throws Exception {
        for (final String name : names) {
            if (!this.allowed(name, profile)) {
                continue;
            }
            if (save) {
                final Object value = vars.get(scope, name);
                if (value instanceof Number || value instanceof String || value instanceof Boolean) {
                    data.put(name, value);
                }
            } else if (data.has(name)) {
                vars.set(scope, name, data.get(name));
            }
        }
    }

    private static JSONArray capture(final GDExtensionObjectList factory) throws Exception {
        final JSONArray records = new JSONArray();
        for (int i = 0; i < factory.@instances.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) factory.@instances.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.@gdObject;
            final JSONObject row = new JSONObject();
            row.put('x', anyType.X());
            row.put('y', anyType.Y());
            row.put('angle', ((int) anyType.Angle()));
            row.put('animation', anyType.@animation);
            row.put('z', anyType.@zOrder);
            row.put('layer', anyType.@gdLayerName);
            row.put('visible', layer.isVisible());
            records.put(row);
        }
        return records;
    }

    private static void restore(final GDInstructionState state, final GDExtensionObjectList factory, final JSONArray records) throws Exception {
        for (int i = factory.@instances.size() - 1; i >= records.length(); i--) {
            (((GDGameLayer) factory.@instances.get(i))).setDestroyed(true);
        }
        for (int i = 0; i < records.length(); i++) {
            final JSONObject row = records.getJSONObject(i);
            final int x = row.getInt('x');
            final int y = row.getInt('y');
            final String layerName = row.getString('layer');
            final GDGameLayer layer = i < factory.@instances.size() ? ((GDGameLayer) factory.@instances.get(i)) : factory.create(state, x, y, layerName);
            final GDObject anyType = layer.@gdObject;
            anyType.@gdLayerName = layerName;
            anyType.@zOrder = row.getInt('z');
            layer.setPosition(x, y, anyType.@zOrder);
            layer.updateGDObject(0);
            if (anyType.setAnimationByIndex(row.getInt('animation'))) {
                layer.resetAnimation();
            }
            anyType.setAngle(((short) row.getInt('angle')), layer);
            if (state.hasPhysics()) {
                state.physics().restorePlacement(layer);
            }
            layer.setVisible(row.getBoolean('visible'));
        }
    }

    @groovy.transform.PackageScope boolean run(final GDInstructionState state, final GDSceneGlobals scene, final GDGlobals globals, final Definition definition, final String slot, final String profile, final boolean save, final AbeClientInformationInterface client) {
        final String name = 'GDState_' + slot.replace(('/' as char), ('_' as char)).replace(('\\' as char), ('_' as char));
        try {
            final JSONObject data;
            if (save) {
                data = new JSONObject();
                data.put('globals', new JSONObject());
                data.put('scene', new JSONObject());
                data.put('sprites', new JSONObject());
            } else {
                data = state.load(name, client, false).getJSONObject('snapshot').getJSONObject('value');
            }
            this.variables(state.@variables, globals, definition.@globals, profile, data.getJSONObject('globals'), save);
            this.variables(state.@variables, scene, definition.@locals, profile, data.getJSONObject('scene'), save);
            final JSONObject sprites = data.getJSONObject('sprites');
            for (final String type : definition.@types.keySet()) {
                if (!definition.@profiles.get(type).allows(profile)) {
                    continue;
                }
                final GDExtensionObjectList factory = definition.@types.get(type);
                if (save) {
                    sprites.put(type, GDSceneSave.capture(factory));
                } else if (sprites.has(type)) {
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type));
                }
            }
            if (save) {
                state.storeValue(name, new JSONObject(), 'snapshot', data, client);
                this.@lastSave = state.sceneTime();
                this.@saved = true;
            } else {
                this.@lastLoad = state.sceneTime();
                this.@loaded = true;
            }
        } catch (final Exception failure) {
            if (save) {
                this.@saved = false;
            } else {
                this.@loaded = false;
            }
        }
        if (save) {
            this.@saveFrame = state.frameIndex();
        } else {
            this.@loadFrame = state.frameIndex();
        }
        return save ? this.saved : this.loaded;
    }

}


