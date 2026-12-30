// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local save slots for primitive scene variables and sprite placements. 
::GDSceneSave <- class(::JObject) {
    static jclassname = "GDSceneSave";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    settings = null;
    saveFrame = 0;
    loadFrame = 0;
    lastSave = 0;
    lastLoad = 0;
    saved = false;
    loaded = false;

    function initFields_GDSceneSave() {
        this.settings = ::HashMap().jinit_HashMap_0();
        this.saveFrame = ::jint(-1);
        this.loadFrame = ::jint(-1);
        this.lastSave = ::jint(-1);
        this.lastLoad = ::jint(-1);
        ;
        ;
    }

    function jinit_GDSceneSave_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSceneSave();
        return this;
    }
    function staticGet_DEFAULT() {
        if (!("GDSceneSave.DEFAULT" in ::jstatic)) {
            ::jstatic["GDSceneSave.DEFAULT"] <- null;
            ::jstatic["GDSceneSave.DEFAULT"] <- "default";
        }
        return ::jstatic["GDSceneSave.DEFAULT"];
    }
    function staticSet_DEFAULT(value) {
        ::jstatic["GDSceneSave.DEFAULT"] <- value;
        return value;
    };
    

    function clear_0() {
        this.saveFrame = ::jint(-1);
        this.loadFrame = ::jint(-1);
        this.lastSave = ::jint(-1);
        this.lastLoad = ::jint(-1);
        this.settings.clear_0();
    }
    

    function configure_3(name, standard, profiles) {
        this.settings.put_2(name, ::GDSceneSave_Profiles().jinit_GDSceneSave_Profiles_2(standard, profiles));
    }
    

    function completed_3(save, success, frame) {
        return (save ? ((this.saveFrame == frame) && (this.saved == success)) : ((this.loadFrame == frame) && (this.loaded == success)));
    }
    

    function elapsed_2(save, now) {
        local then = (save ? this.lastSave : this.lastLoad);
        return ((then < 0) ? ::jint(-1) : ((((now - then))).tofloat() * 0.001));
    }
    

    function allowed_2(variable, profile) {
        if (this.settings.containsKey_1(variable)) {
            return this.settings.get_1(variable).allows_1(profile);
        }
        return (::jcall(profile, "isEmpty_0") || ::jcall(::GDSceneSave.staticGet_DEFAULT(), "equals_1", profile));
    }
    

    function variables_6(vars, scope, names, profile, data, save) {
        foreach (name in ::jforeach(names)) {
            if (!this.allowed_2(name, profile)) {
                continue;
            }
            if (save) {
                local value = vars.get_2(scope, name);
                if (((::jinstanceof(value, "Number") || ::jinstanceof(value, "String")) || ::jinstanceof(value, "Boolean"))) {
                    data.put_2(name, value);
                }
            } else if (data.has_1(name)) {
                vars.set_3(scope, name, data.get_1(name));
            }
        }
    }
    

    function capture_1(factory) {
        local records = ::JSONArray().jinit_JSONArray_0();
        for (local i = 0; (i < factory.instances.size_0()); i++) {
            local layer = factory.instances.get_1(i);
            if (layer.isDestroyed_0()) {
                continue;
            }
            local anyType = layer.gdObject;
            local row = ::JSONObject().jinit_JSONObject_0();
            row.put_2("x", anyType.X_0());
            row.put_2("y", anyType.Y_0());
            row.put_2("angle", ::jint(anyType.Angle_0()));
            row.put_2("animation", anyType.animation);
            row.put_2("z", anyType.zOrder);
            row.put_2("layer", anyType.gdLayerName);
            row.put_2("visible", layer.isVisible_0());
            records.put_1(row);
        }
        return records;
    }
    

    function restore_3(state, factory, records) {
        for (local i = ::jint(factory.instances.size_0() - 1); (i >= ::jcall(records, "length_0")); i--) {
            (factory.instances.get_1(i)).setDestroyed_1(true);
        }
        for (local i = 0; (i < ::jcall(records, "length_0")); i++) {
            local row = records.getJSONObject_1(i);
            local x = row.getInt_1("x");
            local y = row.getInt_1("y");
            local layerName = row.getString_1("layer");
            local layer = ((i < factory.instances.size_0()) ? factory.instances.get_1(i) : factory.create_4(state, x, y, layerName));
            local anyType = layer.gdObject;
            anyType.gdLayerName = layerName;
            anyType.zOrder = row.getInt_1("z");
            layer.setPosition_3(x, y, anyType.zOrder);
            layer.updateGDObject_1(0);
            if (anyType.setAnimationByIndex_1(row.getInt_1("animation"))) {
                layer.resetAnimation_0();
            }
            anyType.setAngle_2(::jshort(row.getInt_1("angle")), layer);
            if (state.hasPhysics_0()) {
                state.physics_0().restorePlacement_1(layer);
            }
            layer.setVisible_1(row.getBoolean_1("visible"));
        }
    }
    

    function run_8(state, scene, globals, definition, slot, profile, save, client) {
        local name = ("GDState_" + ::jcall(::jcall(slot, "replace_2", '/', '_'), "replace_2", '\\', '_'));
        try {
            local data = null;
            if (save) {
                data = ::JSONObject().jinit_JSONObject_0();
                data.put_2("globals", ::JSONObject().jinit_JSONObject_0());
                data.put_2("scene", ::JSONObject().jinit_JSONObject_0());
                data.put_2("sprites", ::JSONObject().jinit_JSONObject_0());
            } else {
                data = state.load_3(name, client, false).getJSONObject_1("snapshot").getJSONObject_1("value");
            }
            this.variables_6(state.variables, globals, definition.globals, profile, data.getJSONObject_1("globals"), save);
            this.variables_6(state.variables, scene, definition.locals, profile, data.getJSONObject_1("scene"), save);
            local sprites = data.getJSONObject_1("sprites");
            foreach (type_ in ::jforeach(definition.types.keySet_0())) {
                if (!definition.profiles.get_1(type_).allows_1(profile)) {
                    continue;
                }
                local factory = definition.types.get_1(type_);
                if (save) {
                    sprites.put_2(type_, ::GDSceneSave.capture_1(factory));
                } else if (sprites.has_1(type_)) {
                    ::GDSceneSave.restore_3(state, factory, sprites.getJSONArray_1(type_));
                }
            }
            if (save) {
                state.storeValue_5(name, ::JSONObject().jinit_JSONObject_0(), "snapshot", data, client);
                this.lastSave = state.sceneTime_0();
                this.saved = true;
            } else {
                this.lastLoad = state.sceneTime_0();
                this.loaded = true;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local failure = jcaught0;
            if (save) {
                this.saved = false;
            } else {
                this.loaded = false;
            }
            } else {
                throw jcaught0;
            }
        }
        if (save) {
            this.saveFrame = state.frameIndex_0();
        } else {
            this.loadFrame = state.frameIndex_0();
        }
        return (save ? this.saved : this.loaded);
    }
}

::GDSceneSave_Profiles <- class(::JObject) {
    static jclassname = "GDSceneSave_Profiles";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    standard = false;
    names = null;

    function initFields_GDSceneSave_Profiles() {
            ;
            ;
    }
        

        function jinit_GDSceneSave_Profiles_2(standard, names) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSceneSave_Profiles();
            this.standard = standard;
            this.names = ::jcall(names, "split_1", ",");
            return this;
        }
        

        function allows_1(profile) {
            foreach (candidate in ::jforeach(::jcall(profile, "split_1", ","))) {
                local value = ::jcall(candidate, "trim_0");
                if ((((::jcall(value, "isEmpty_0") || ::jcall(::GDSceneSave.staticGet_DEFAULT(), "equals_1", value))) && this.standard)) {
                    return true;
                }
                if (::jcall(value, "isEmpty_0")) {
                    continue;
                }
                foreach (name in ::jforeach(this.names)) {
                    if (::jcall(value, "equals_1", ::jcall(name, "trim_0"))) {
                        return true;
                    }
                }
            }
            return false;
        }
}

::GDSceneSave_Definition <- class(::JObject) {
    static jclassname = "GDSceneSave_Definition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    profiles = null;
    types = null;
    globals = null;
    locals = null;

    function initFields_GDSceneSave_Definition() {
            this.profiles = ::HashMap().jinit_HashMap_0();
            this.types = ::HashMap().jinit_HashMap_0();
            this.globals = ::ArrayList().jinit_ArrayList_0();
            this.locals = ::ArrayList().jinit_ArrayList_0();
    }

    function jinit_GDSceneSave_Definition_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSceneSave_Definition();
        return this;
    }
        

        function variable_2(name, global_) {
            if (global_) {
                this.globals.add_1(name);
            } else {
                this.locals.add_1(name);
            }
        }
        

        function anyType_4(name, factory, standard, profiles) {
            this.profiles.put_2(name, ::GDSceneSave_Profiles().jinit_GDSceneSave_Profiles_2(standard, profiles));
            this.types.put_2(name, factory);
        }
}


