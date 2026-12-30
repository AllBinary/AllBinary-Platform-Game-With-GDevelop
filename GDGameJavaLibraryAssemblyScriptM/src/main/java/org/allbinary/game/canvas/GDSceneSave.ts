// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.json.me.JSONArray
// import org.json.me.JSONObject

// Local save slots for primitive scene variables and sprite placements. 
@global export class GDSceneSave extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDSceneSave";
    }
    @lazy static readonly DEFAULT: string | null = "default";
    settings: JHashMap | null = null;
    saveFrame: i64 = 0;
    loadFrame: i64 = 0;
    lastSave: i64 = 0;
    lastLoad: i64 = 0;
    saved: bool = false;
    loaded: bool = false;

    jfields_GDSceneSave(): void {
    this.settings = new JHashMap().jinit_JHashMap_0();
    this.saveFrame = (<i64>(-1));
    this.loadFrame = (<i64>(-1));
    this.lastSave = (<i64>(-1));
    this.lastLoad = (<i64>(-1));
    this.saved = false;
    this.loaded = false;
    }

    jinit_GDSceneSave_0(): GDSceneSave {
        super.jinit_JObject_0();
        this.jfields_GDSceneSave();
        return this;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.saveFrame = (<i64>(-1));
        this.loadFrame = (<i64>(-1));
        this.lastSave = (<i64>(-1));
        this.lastLoad = (<i64>(-1));
        this.settings!.clear(); if (JThrowable.pending !== null) return;
    }
    

    configure(name: string | null, standard: bool, profiles: string | null): void {
        if (JThrowable.pending !== null) return;
        this.settings!.put(name, new Profiles().jinit_Profiles_2(standard, profiles)); if (JThrowable.pending !== null) return;
    }
    

    completed(save: bool, success: bool, frame: i64): bool {
        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    }
    

    elapsed(save: bool, now: i64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let then: i64 = (save ? this.lastSave : this.lastLoad);
        return (then < (<i64>0) ? -1 : (<f64>((now - then))) * 0.001);
    }
    

    allowed(variable: string | null, profile: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (this.settings!.containsKey(variable)) { if (JThrowable.pending !== null) return false;
            return jnp(this.settings!.get(variable)).allows(profile);
        } if (JThrowable.pending !== null) return false;
        return JString.isEmpty0(profile) || JString.equals1(GDSceneSave.DEFAULT, profile);
    }
    

    variables(vars: GDInstructionVariables | null, scope: Object | null, names: JArrayList | null, profile: string | null, data: JSONObject | null, save: bool): void {
        if (JThrowable.pending !== null) return;
        const jiterable_3 = names;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let name: string | null = changetype<string | null>(jiterator_3.next());
            if (!this.allowed(name, profile)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (save) {
                let value: Object | null = vars!.get(scope, name); if (JThrowable.pending !== null) return;
                if ((value instanceof JNumber) || (value instanceof String) || (value instanceof JBoolean)) {
                    data!.put(name, value); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if (data!.has(name)) { if (JThrowable.pending !== null) return;
                vars!.set(scope, name, jbox(data!.get(name))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static capture(factory: GDExtensionObjectList | null): JSONArray | null {
        if (JThrowable.pending !== null) return null;
        let records: JSONArray | null = new JSONArray().jinit_JSONArray_0(); if (JThrowable.pending !== null) return null;
        for (let i: i32 = 0; (i < factory!.instances!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(factory!.instances!.get(i)); if (JThrowable.pending !== null) return null;
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return null;
                continue;
            } if (JThrowable.pending !== null) return null;
            let anyType: GDObject | null = layer!.gdObject;
            let row: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
            row!.put("x", anyType!.X()); if (JThrowable.pending !== null) return null;
            row!.put("y", anyType!.Y()); if (JThrowable.pending !== null) return null;
            row!.put("angle", (<i32>(anyType!.Angle_0()))); if (JThrowable.pending !== null) return null;
            row!.put("animation", anyType!.animation); if (JThrowable.pending !== null) return null;
            row!.put("z", anyType!.zOrder); if (JThrowable.pending !== null) return null;
            row!.put("layer", anyType!.gdLayerName); if (JThrowable.pending !== null) return null;
            row!.put("visible", layer!.isVisible()); if (JThrowable.pending !== null) return null;
            records!.put(row); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return records;
    }
    

    static restore(state: GDInstructionState | null, factory: GDExtensionObjectList | null, records: JSONArray | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = factory!.instances!.size() - 1; (i >= records!.length()) && JThrowable.pending === null; i--) {
            jnp((changetype<GDGameLayer | null>(factory!.instances!.get(i)))).setDestroyed(true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < records!.length()) && JThrowable.pending === null; i++) {
            let row: JSONObject | null = records!.getJSONObject(i); if (JThrowable.pending !== null) return;
            let x: i32 = row!.getInt("x"); if (JThrowable.pending !== null) return;
            let y: i32 = row!.getInt("y"); if (JThrowable.pending !== null) return;
            let layerName: string | null = row!.getString("layer"); if (JThrowable.pending !== null) return;
            let layer: GDGameLayer | null = (i < factory!.instances!.size() ? changetype<GDGameLayer | null>(factory!.instances!.get(i)) : factory!.create(state, x, y, layerName)); if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = layer!.gdObject;
            anyType!.gdLayerName = layerName;
            { const jo = anyType; const jt = row!.getInt("z"); if (JThrowable.pending !== null) return; jo!.zOrder = jt; }; if (JThrowable.pending !== null) return;
            layer!.setPosition(x, y, anyType!.zOrder); if (JThrowable.pending !== null) return;
            layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
            if (anyType!.setAnimationByIndex(row!.getInt("animation"))) { if (JThrowable.pending !== null) return;
                layer!.resetAnimation(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            anyType!.setAngle_2((<i16>(row!.getInt("angle"))), layer); if (JThrowable.pending !== null) return;
            if (state!.hasPhysics()) { if (JThrowable.pending !== null) return;
                jnp<GDPhysicsWorld | null>(state!.physics()).restorePlacement(layer); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            layer!.setVisible(row!.getBoolean("visible")); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    run(state: GDInstructionState | null, scene: GDSceneGlobals | null, globals: GDGlobals | null, definition: Definition | null, slot: string | null, profile: string | null, save: bool, client: AbeClientInformationInterface | null): bool {
        if (JThrowable.pending !== null) return false;
        let name: string | null = jstr("GDState_") + jstr(JString.replace2(jsnp(JString.replace2(slot, (<u16>0x2F), (<u16>0x5F))), (<u16>0x5C), (<u16>0x5F))); if (JThrowable.pending !== null) return false;
        do {
            let data: JSONObject | null = null;
            if (save) {
                { const jt = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) break; data = jt; }; if (JThrowable.pending !== null) break;
                { const jarg1 = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) break; jnn(data).put("globals", jarg1); } if (JThrowable.pending !== null) break;
                { const jarg1 = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) break; jnn(data).put("scene", jarg1); } if (JThrowable.pending !== null) break;
                { const jarg1 = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) break; jnn(data).put("sprites", jarg1); } if (JThrowable.pending !== null) break;
            } else {
                { const jt = jnn(jnn(jnn(state).load(name, client, false)).getJSONObject("snapshot")).getJSONObject("value"); if (JThrowable.pending !== null) break; data = jt; }; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.variables(jnn(state).variables, globals, jnn(definition).globals, profile, jnn(data).getJSONObject("globals"), save); if (JThrowable.pending !== null) break;
            this.variables(jnn(state).variables, scene, jnn(definition).locals, profile, jnn(data).getJSONObject("scene"), save); if (JThrowable.pending !== null) break;
            let sprites: JSONObject | null = jnn(data).getJSONObject("sprites"); if (JThrowable.pending !== null) break;
            const jiterable_4 = jnn(jnn(definition).types).keySet(); if (JThrowable.pending !== null) break;
            const jiterator_4 = jiterable_4!.iterator()!;
            while (jiterator_4.hasNext()) {
                let type: string | null = changetype<string | null>(jiterator_4.next());
                if (!jnn(jnn(jnn(definition).profiles).get(type)).allows(profile)) { if (JThrowable.pending !== null) break;
                    continue;
                } if (JThrowable.pending !== null) break;
                let factory: GDExtensionObjectList | null = changetype<GDExtensionObjectList | null>(jnn(jnn(definition).types).get(type)); if (JThrowable.pending !== null) break;
                if (save) {
                    { const jarg1 = type; const jarg2 = GDSceneSave.capture(factory); if (JThrowable.pending !== null) break; jnn(sprites).put(jarg1, jarg2); } if (JThrowable.pending !== null) break;
                } else if (jnn(sprites).has(type)) { if (JThrowable.pending !== null) break;
                    GDSceneSave.restore(state, factory, jnn(sprites).getJSONArray(type)); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (save) {
                { const jarg1 = name; const jarg2 = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) break; jnn(state).storeValue(jarg1, jarg2, "snapshot", data, client); } if (JThrowable.pending !== null) break;
                { const jt = jnn(state).sceneTime(); if (JThrowable.pending !== null) break; this.lastSave = jt; }; if (JThrowable.pending !== null) break;
                this.saved = true;
            } else {
                { const jt = jnn(state).sceneTime(); if (JThrowable.pending !== null) break; this.lastLoad = jt; }; if (JThrowable.pending !== null) break;
                this.loaded = true;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let failure: JException | null = changetype<JException | null>(JThrowable.take());
            if (save) {
                this.saved = false;
            } else {
                this.loaded = false;
            }
        } if (JThrowable.pending !== null) return false;
        if (save) {
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return false; this.saveFrame = jt; }; if (JThrowable.pending !== null) return false;
        } else {
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return false; this.loadFrame = jt; }; if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return (save ? this.saved : this.loaded);
    }
}

@global export class Profiles extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Profiles";
    }
    standard: bool = false;
    names: StaticArray<string | null> | null = null;

    jfields_Profiles(): void {
        
        
    }
        

        jinit_Profiles_2(standard: bool, names: string | null): Profiles {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Profiles();
            this.standard = standard;
            { const jt = JString.split1(names, ","); if (JThrowable.pending !== null) return this; this.names = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        allows(profile: string | null): bool {
            if (JThrowable.pending !== null) return false;
            const jiterable_1 = JString.split1(profile, ","); if (JThrowable.pending !== null) return false;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let candidate: string | null = changetype<string | null>(jiterator_1.next());
                let value: string | null = JString.trim0(candidate); if (JThrowable.pending !== null) return false;
                if ((JString.isEmpty0(value) || JString.equals1(GDSceneSave.DEFAULT, value)) && this.standard) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                if (JString.isEmpty0(value)) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                const jiterable_2 = this.names;
                for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
                    let name: string | null = jiterable_2![jindex_2];
                    if (JString.equals1(value, JString.trim0(name))) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class Definition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Definition";
    }
    profiles: JHashMap | null = null;
    types: JHashMap | null = null;
    globals: JArrayList | null = null;
    locals: JArrayList | null = null;

    jfields_Definition(): void {
        this.profiles = new JHashMap().jinit_JHashMap_0();
        this.types = new JHashMap().jinit_JHashMap_0();
        this.globals = new JArrayList().jinit_JArrayList_0();
        this.locals = new JArrayList().jinit_JArrayList_0();
    }

    jinit_Definition_0(): Definition {
        super.jinit_JObject_0();
        this.jfields_Definition();
        return this;
    }
        

        variable(name: string | null, global_: bool): void {
            if (JThrowable.pending !== null) return;
            if (global_) {
                this.globals!.add1(name); if (JThrowable.pending !== null) return;
            } else {
                this.locals!.add1(name); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        anyType(name: string | null, factory: GDExtensionObjectList | null, standard: bool, profiles: string | null): void {
            if (JThrowable.pending !== null) return;
            this.profiles!.put(name, new Profiles().jinit_Profiles_2(standard, profiles)); if (JThrowable.pending !== null) return;
            this.types!.put(name, factory); if (JThrowable.pending !== null) return;
        }
}

