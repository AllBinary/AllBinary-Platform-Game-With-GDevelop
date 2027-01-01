// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.lang.reflect.Array
// import java.util.ArrayList
// import java.util.Arrays
// import java.util.HashMap
// import java.util.Map
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRichText
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.util.BasicArrayList

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
@global export class GDExtensionExpression extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDExtensionExpression";
    }
    game: GDGlobals | null = null;
    registry: Object | null = null;
    names: StaticArray<string | null> | null = null;
    result: Object | null = null;

    jfields_GDExtensionExpression(): void {
    
    
    
    this.result = 0;
    }
    

    jinit_GDExtensionExpression_4(id: i32, game: GDGlobals | null, registry: Object | null, names: StaticArray<string | null> | null): GDExtensionExpression {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDNode_1(id);
        this.jfields_GDExtensionExpression();
        this.game = game;
        this.names = names;
        this.registry = registry;
        return this;
    }
    

    processExtensionParams(objects: StaticArray<Object | null> | null, ints: StaticArray<i32> | null, longs: StaticArray<i64> | null, floats: StaticArray<f32> | null): bool {
        if (JThrowable.pending !== null) return false;
        let frame: Frame | null = new Frame().jinit_Frame_3(GDSceneGlobals.current(), this.game, this.registry); if (JThrowable.pending !== null) return false;
        if (objects != null && objects!.length > 0 && (JArrays.get(objects, 0) instanceof JHashMap)) { if (JThrowable.pending !== null) return false;
            const jiterable_1 = jnp((changetype<JHashMap | null>(JArrays.get(objects, 0)))).entrySet(); if (JThrowable.pending !== null) return false;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let entry: Entry | null = changetype<Entry | null>(jiterator_1.next());
                if ((entry!.getValue() instanceof GDGameLayer)) { if (JThrowable.pending !== null) return false;
                    frame!.bind(JString.valueOf1(entry!.getKey()), entry!.getValue()); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        for (let i: i32 = 1; i < this.names!.length; i++) {
            if (objects != null && i < objects!.length && JArrays.get(objects, i) != null) { if (JThrowable.pending !== null) return false;
                frame!.bind(JArrays.get(this.names, i), JArrays.get(objects, i)); if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (ints != null && i < ints!.length) {
                frame!.bind(JArrays.get(this.names, i), jbox(JArrays.get(ints, i))); if (JThrowable.pending !== null) return false;
            } } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        do {
            if (objects != null && JArrays.len(objects) > 0 && (JArrays.getn(objects, 0) != null /* Java instanceof an array type */)) { if (JThrowable.pending !== null) break;
                const jiterable_2 = changetype<StaticArray<StaticArray<string | null> | null> | null>(JArrays.getn(objects, 0)); if (JThrowable.pending !== null) break;
                for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
                    let entry: StaticArray<string | null> | null = jiterable_2![jindex_2];
                    jnn(frame).defaultValue(JArrays.getn(entry, 0), JArrays.getn(entry, 1), JArrays.getn(entry, 2)); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.evaluate(frame); if (JThrowable.pending !== null) break;
            { const jt = (jnn(frame).hasReturn ? jnn(frame).returned : JDouble.valueOf1(jnn(frame).result)); if (JThrowable.pending !== null) break; this.result = jt; }; if (JThrowable.pending !== null) break;
            return true;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let problem: JException | null = changetype<JException | null>(JThrowable.take());
            { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(problem)); return false; }
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    applyTo(caller: GDInstruction | null, layer: GDGameLayer | null, defaults: StaticArray<StaticArray<string | null> | null> | null): void {
        if (JThrowable.pending !== null) return;
        let args: StaticArray<Object | null> | null = new StaticArray<Object | null>(this.names!.length);
        JArrays.put(args, 0, defaults); if (JThrowable.pending !== null) return;
        JArrays.put(args, 1, layer); if (JThrowable.pending !== null) return;
        JArrays.put(args, 2, caller!.p(1)); if (JThrowable.pending !== null) return;
        for (let i: i32 = 3; i < args!.length; i++) {
            let argument: string | null = caller!.p(i - 1); if (JThrowable.pending !== null) return;
            if (this.numericParameter(i)) { if (JThrowable.pending !== null) return;
                JArrays.put(args, i, JDouble.valueOf1(caller!.n(i - 1))); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                JArrays.put(args, i, argument); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return;
    }
    

    processBehavior(scene: GDSceneGlobals | null, params: StaticArray<string | null> | null, types: StaticArray<string | null> | null, index: i32, picks: StaticArray<GDGameLayer | null> | null, factories: StaticArray<GDExtensionObjectList | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let frame: Frame | null = new Frame().jinit_Frame_3(scene, this.game, this.registry); if (JThrowable.pending !== null) return false;
        let layers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        frame!.context = picks;
        frame!.collect(JArrays.get(params, 0), layers); if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return false;
            if (index >= 0 && i != index) {
                continue;
            }
            if (picks!.length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let args: StaticArray<Object | null> | null = new StaticArray<Object | null>(this.names!.length);
            JArrays.put(args, 1, layer); if (JThrowable.pending !== null) return false;
            for (let p: i32 = 1; p < types!.length && p < params!.length; p++) {
                if ((JString.equals1("objectListOrEmptyIfJustDeclared", JArrays.get(types, p)) || JString.equals1("objectList", JArrays.get(types, p))) && factories!.length > 0) { if (JThrowable.pending !== null) return false;
                    JArrays.put(args, p + 1, JArrays.get(factories, 0)); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false; if (JString.equals1("expression", JArrays.get(types, p))) { if (JThrowable.pending !== null) return false;
                    JArrays.put(args, p + 1, JDouble.valueOf1(frame!.number(JArrays.get(params, p)))); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    JArrays.put(args, p + 1, frame!.text(JArrays.get(params, p))); if (JThrowable.pending !== null) return false;
                } } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (args!.length == types!.length + 2 && JString.equals1("Value", JArrays.get(this.names, this.names!.length - 1)) && params!.length > types!.length) { if (JThrowable.pending !== null) return false;
                let valueIndex: i32 = (JString.equals1("=", JArrays.get(params, types!.length - 1)) ? types!.length : types!.length + 1); if (JThrowable.pending !== null) return false;
                if (valueIndex < params!.length) {
                    JArrays.put(args, args!.length - 1, frame!.number(JArrays.get(params, valueIndex))); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            this.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static contains(picks: StaticArray<GDGameLayer | null> | null, layer: GDGameLayer | null): bool {
        const jiterable_3 = picks;
        for (let jindex_3: i32 = 0; jindex_3 < jiterable_3!.length; jindex_3++) {
            let picked: GDGameLayer | null = jiterable_3![jindex_3];
            if (picked == layer) {
                return true;
            }
        }
        return false;
    }
    

    static hasSelection(picks: StaticArray<GDGameLayer | null> | null, layers: JArrayList | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_4 = picks;
        for (let jindex_4: i32 = 0; jindex_4 < jiterable_4!.length; jindex_4++) {
            let picked: GDGameLayer | null = jiterable_4![jindex_4];
            if (layers!.contains(picked)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    initializeBehavior(layers: BasicArrayList | null, behavior: string | null, defaults: StaticArray<StaticArray<string | null> | null> | null): void {
        if (JThrowable.pending !== null) return;
        let variables: GDInstructionVariables | null = jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.variables; if (JThrowable.pending !== null) return;
        let initialized: string | null = jstr(jstr("__behavior.") + jstr(behavior)) + jstr(".__initialized");
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (variables!.has(layer!.gdObject, initialized)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let parameters: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>([defaults, layer, behavior]);
            this.processExtensionParams(parameters, new StaticArray<i32>(3), new StaticArray<i64>(3), new StaticArray<f32>(3)); if (JThrowable.pending !== null) return;
            variables!.set(layer!.gdObject, initialized, jbox(true)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    stepBehavior(layers: BasicArrayList | null, behavior: string | null, defaults: StaticArray<StaticArray<string | null> | null> | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (!jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.enabled(layer, behavior)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let parameters: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>([defaults, layer, behavior]);
            this.processExtensionParams(parameters, new StaticArray<i32>(3), new StaticArray<i64>(3), new StaticArray<f32>(3)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    operatorGetter(): string | null {
        return "";
    }
    

    numericParameter(position: i32): bool {
        return false;
    }
    

    evaluate(frame: Frame | null): void {
        if (JThrowable.pending !== null) return;
        { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1("Missing expression body")); return; }
    }
    

    getReturnValue(): Object | null {
        return this.result;
    }
}

@global export class Frame extends GDInstructionOperands {

    jclassName(): string {
        return "org.allbinary.game.canvas.Frame";
    }
    groups: JHashMap | null = null;
    factories: JHashMap | null = null;
    iterationCount: i32 = 0;
    result: f64 = 0.0;
    returned: Object | null = null;
    hasReturn: bool = false;
    receiverDeleted: bool = false;
    registry: Object | null = null;
    extension: string | null = null;
    behaviorType: string | null = null;
    opacity: i32 = 0;
    outlineOpacity: i32 = 0;
    outlineWidth: i32 = 0;
    fillColor: string | null = null;
    outlineColor: string | null = null;

    jfields_Frame(): void {
        this.groups = new JHashMap().jinit_JHashMap_0();
        this.factories = new JHashMap().jinit_JHashMap_0();
        this.iterationCount = 0;
        this.result = 0.0;
        this.returned = 0;
        this.hasReturn = false;
        this.receiverDeleted = false;
        
        this.extension = "";
        this.behaviorType = "";
        this.opacity = 255;
        this.outlineOpacity = 255;
        this.outlineWidth = 0;
        this.fillColor = "255;255;255";
        this.outlineColor = "0;0;0";
    }
        

        canContinue(): bool {
            if (JThrowable.pending !== null) return false;
            if (++this.iterationCount > 1000000) {
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1("Extension loop did not finish")); return false; }
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        repetitions(expression: string | null): i32 {
            if (JThrowable.pending !== null) return 0;
            return JMath.max(0, JMath.toInt(this.number(expression)));
        }
        

        indexedPath(path: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let start: i32 = JString.indexOf1(path, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
            if (start < 0) {
                return path;
            }
            let result: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_1(JString.substring2(path, 0, start)); if (JThrowable.pending !== null) return null;
            while (start >= 0) {
                let end: i32 = JString.indexOf2(path, (<u16>0x5D), start + 1); if (JThrowable.pending !== null) return null;
                if (end < 0) {
                    { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(path)); return null; }
                } if (JThrowable.pending !== null) return null;
                let key: string | null = JString.substring2(path, start + 1, end); if (JThrowable.pending !== null) return null;
                if (JString.contains1(key, "GetArgumentAsString(")) { if (JThrowable.pending !== null) return null;
                    jnp(result!.append1((<u16>0x2E))).append(this.text(key)); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null; if ((this.arguments_!.get(key) instanceof String)) { if (JThrowable.pending !== null) return null;
                    jnp(result!.append1((<u16>0x2E))).append(this.arguments_!.get(key)); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null;
                    jnp(result!.append1((<u16>0x2E))).append(JMath.toInt(this.number(key))); if (JThrowable.pending !== null) return null;
                } } if (JThrowable.pending !== null) return null;
                { const jt = JString.indexOf2(path, (<u16>0x5B), end + 1); if (JThrowable.pending !== null) return null; start = jt; }; if (JThrowable.pending !== null) return null;
                result!.append3(path, end + 1, (start < 0 ? JString.length0(path) : start)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return JObject.jtoString(result);
        }
        

        jinit_Frame_3(scene: GDSceneGlobals | null, game: GDGlobals | null, registry: Object | null): Frame {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDInstructionOperands_2(scene, game);
            this.jfields_Frame();
            this.registry = registry;
            return this;
        }
        

        bind(name: string | null, value: Object | null): void {
            if (JThrowable.pending !== null) return;
            let layers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
            if ((value instanceof GDExtensionObjectList)) {
                let factory: GDExtensionObjectList | null = changetype<GDExtensionObjectList | null>(value);
                this.factories!.put(name, factory); if (JThrowable.pending !== null) return;
                this.bind(name, factory!.instances); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if ((value instanceof BasicArrayList)) {
                let group: BasicArrayList | null = changetype<BasicArrayList | null>(value);
                for (let i: i32 = 0; (i < group!.size()) && JThrowable.pending === null; i++) {
                    layers!.add1(changetype<GDGameLayer | null>(group!.get(i))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if ((value != null /* Java instanceof an array type */)) {
                const jiterable_5 = changetype<StaticArray<GDGameLayer | null> | null>(value);
                for (let jindex_5: i32 = 0; jindex_5 < jiterable_5!.length; jindex_5++) {
                    let layer: GDGameLayer | null = jiterable_5![jindex_5];
                    if (layer != null) {
                        layers!.add1(layer); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if ((value instanceof GDGameLayer)) {
                layers!.add1(changetype<GDGameLayer | null>(value)); if (JThrowable.pending !== null) return;
            } else {
                this.arguments_!.put(name, value); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            this.groups!.put(name, layers); if (JThrowable.pending !== null) return;
            if (!layers!.isEmpty()) { if (JThrowable.pending !== null) return;
                this.select(name, layers!.get(0)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        layers(name: string | null): JArrayList | null {
            if (JThrowable.pending !== null) return null;
            if (!this.groups!.containsKey(name)) { if (JThrowable.pending !== null) return null;
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("No object argument ") + jstr(name))); return null; }
            } if (JThrowable.pending !== null) return null;
            return this.groups!.get(name);
        }
        

        snapshot(name: string | null): JArrayList | null {
            if (JThrowable.pending !== null) return null;
            return new JArrayList().jinit_JArrayList_1(this.layers(name));
        }
        

        select(name: string | null, layer: GDGameLayer | null): void {
            if (JThrowable.pending !== null) return;
            this.arguments_!.put(name, layer); if (JThrowable.pending !== null) return;
        }
        

        collect(name: string | null, list: JArrayList | null): void {
            if (JThrowable.pending !== null) return;
            if (this.groups!.containsKey(name)) { if (JThrowable.pending !== null) return;
                list!.clear(); if (JThrowable.pending !== null) return;
                if ((this.arguments_!.get(name) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return;
                    list!.add1(changetype<GDGameLayer | null>(this.arguments_!.get(name))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                super.collect(name, list); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        countInstances(name: string | null, picked: bool): i32 {
            if (JThrowable.pending !== null) return 0;
            if (this.groups!.containsKey(name)) { if (JThrowable.pending !== null) return 0;
                return jnp(this.groups!.get(name)).size();
            } if (JThrowable.pending !== null) return 0;
            return super.countInstances(name, picked);
        }
        

        childKeys(source: string | null): JArrayList | null {
            if (JThrowable.pending !== null) return null;
            let keys: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
            let container: Object | null = this.variables!.get(this.scene, source); if (JThrowable.pending !== null) return null;
            if ((container instanceof JMap)) {
                const jiterable_6 = (changetype<JMap | null>(container))!.keySet(); if (JThrowable.pending !== null) return null;
                const jiterator_6 = jiterable_6!.iterator()!;
                while (jiterator_6.hasNext()) {
                    let key: Object | null = changetype<Object | null>(jiterator_6.next());
                    keys!.add1(JString.valueOf1(key)); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } else if (jnp(JObject.jclassOf(container)).isArray()) { if (JThrowable.pending !== null) return null;
                for (let i: i32 = 0; (i < Array.getLength(container)) && JThrowable.pending === null; i++) {
                    keys!.add1(JInteger.toString1(i)); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return keys;
        }
        

        bindChild(source: string | null, key: string | null, keyName: string | null, valueName: string | null): void {
            if (JThrowable.pending !== null) return;
            let container: Object | null = this.variables!.get(this.scene, source); if (JThrowable.pending !== null) return;
            let child: Object | null = ((container instanceof JMap) ? (changetype<JMap | null>(container))!.get(key) : Array.get(container, JInteger.parseInt1(key))); if (JThrowable.pending !== null) return;
            if (!JString.isEmpty0(keyName)) { if (JThrowable.pending !== null) return;
                this.arguments_!.put(keyName, key); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!JString.isEmpty0(valueName)) { if (JThrowable.pending !== null) return;
                this.arguments_!.put(valueName, child); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        animateClones(): void {
            if (JThrowable.pending !== null) return;
            let source: GDGameLayer | null = this.target("Object"); if (JThrowable.pending !== null) return;
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let shadows: GDShadowClones | null = this.state!.shadows!.get(source); if (JThrowable.pending !== null) return;
            if (shadows == null) {
                { const jt = new GDShadowClones().jinit_GDShadowClones_1(source); if (JThrowable.pending !== null) return; shadows = jt; }; if (JThrowable.pending !== null) return;
                this.state!.shadows!.put(source, shadows); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            shadows!.animate(this.state, this.factories!.get("Clone"), JMath.toInt(this.number("ClonesCount")), JMath.toInt(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), JObject.jequals(true, this.behaviorField("MatchScaleX")), JObject.jequals(true, this.behaviorField("MatchScaleY")), JObject.jequals(true, this.behaviorField("MatchAngle")), JObject.jequals(true, this.behaviorField("MatchAnimation")), JObject.jequals(true, this.behaviorField("MatchAnimationFrame")), JObject.jequals(true, this.behaviorField("MatchHorizontalFlip")), JObject.jequals(true, this.behaviorField("MatchVerticalFlip"))); if (JThrowable.pending !== null) return;
        }
        

        snapPointyGrid(): void {
            if (JThrowable.pending !== null) return;
            let width: f64 = this.number("CellWidth"); if (JThrowable.pending !== null) return;
            let height: f64 = this.number("CellHeight"); if (JThrowable.pending !== null) return;
            if (width <= 0.0 || height <= 0.0) {
                return;
            }
            let offsetX: f64 = this.number("OffsetX"); if (JThrowable.pending !== null) return;
            let offsetY: f64 = this.number("OffsetY"); if (JThrowable.pending !== null) return;
            const jiterable_7 = this.layers("Object"); if (JThrowable.pending !== null) return;
            const jiterator_7 = jiterable_7!.iterator()!;
            while (jiterator_7.hasNext()) {
                let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_7.next());
                let z: f64 = ((<f64>((<f64>(layer!.gdObject!.Y())))) - offsetY) * 4.0 / (3.0 * height); if (JThrowable.pending !== null) return;
                let x: f64 = ((<f64>((<f64>(layer!.gdObject!.X())))) - offsetX) / width - 0.5 * z; if (JThrowable.pending !== null) return;
                let y: f64 = -x - z;
                let column: f64 = JMath.floor(x + 0.5); if (JThrowable.pending !== null) return;
                let row: f64 = JMath.floor(z + 0.5); if (JThrowable.pending !== null) return;
                let diagonal: f64 = JMath.floor(y + 0.5); if (JThrowable.pending !== null) return;
                let dx: f64 = JMath.abs(column - x); if (JThrowable.pending !== null) return;
                let dy: f64 = JMath.abs(diagonal - y); if (JThrowable.pending !== null) return;
                let dz: f64 = JMath.abs(row - z); if (JThrowable.pending !== null) return;
                if (dx > dy && dx > dz) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                let px: i32 = (<i32>(JMath.round((column + row * 0.5) * width + offsetX))); if (JThrowable.pending !== null) return;
                let py: i32 = (<i32>(JMath.round(row * 0.75 * height + offsetY))); if (JThrowable.pending !== null) return;
                layer!.setPosition(px, py, layer!.getZP()); if (JThrowable.pending !== null) return;
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        setNoiseFrequency(): void {
            if (JThrowable.pending !== null) return;
            let name: string | null = jstr(jstr(this.extension) + jstr("/")) + jstr(this.arguments_!.get("Name")); if (JThrowable.pending !== null) return;
            this.state!.noiseFrequencies!.put(name, JDouble.parseDouble(JString.valueOf1(this.arguments_!.get("Frequency")))); if (JThrowable.pending !== null) return;
        }
        

        readNoiseFrequency(): void {
            if (JThrowable.pending !== null) return;
            let name: string | null = jstr(jstr(this.extension) + jstr("/")) + jstr(this.arguments_!.get("Name")); if (JThrowable.pending !== null) return;
            { const jt = this.state!.noiseFrequencies!.getOrDefault(name, 0.0); if (JThrowable.pending !== null) return; this.result = jt; }; if (JThrowable.pending !== null) return;
        }
        

        assign_3(path: string | null, op: string | null, source: string | null): void {
            if (JThrowable.pending !== null) return;
            this.assign_4(this.scene, this.indexedPath(path), op, source); if (JThrowable.pending !== null) return;
        }
        

        assign_4(owner: Object | null, path: string | null, op: string | null, source: string | null): void {
            if (JThrowable.pending !== null) return;
            let right: f64 = this.number(source); if (JThrowable.pending !== null) return;
            if (JString.equals1("=", op)) { if (JThrowable.pending !== null) return;
                this.variables!.set(owner, path, jbox(right)); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let left: f64 = (this.variables!.has(owner, path) ? jnp((changetype<JNumber | null>(this.variables!.get(owner, path)))).doubleValue() : 0); if (JThrowable.pending !== null) return;
            switch (op) {
                case "+":
                    this.variables!.set(owner, path, jbox(left + right)); if (JThrowable.pending !== null) return;
                    break;
                case "-":
                    this.variables!.set(owner, path, jbox(left - right)); if (JThrowable.pending !== null) return;
                    break;
                case "*":
                    this.variables!.set(owner, path, jbox(left * right)); if (JThrowable.pending !== null) return;
                    break;
                case "/":
                    this.variables!.set(owner, path, jbox(left / right)); if (JThrowable.pending !== null) return;
                    break;
                default:
                    { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Assignment ") + jstr(op))); return; }
            } if (JThrowable.pending !== null) return;
        }
        

        firstStep(event: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let layer: GDGameLayer | null = this.target("Object"); if (JThrowable.pending !== null) return false;
            let key: string | null = this.propertyPath(JString.valueOf1(this.arguments_!.get("Behavior")), jstr("firstStep") + jstr(event)); if (JThrowable.pending !== null) return false;
            if (this.variables!.has(layer!.gdObject, key)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            this.variables!.set(layer!.gdObject, key, true); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        timerSeconds(params: StaticArray<string | null> | null): f64 {
            if (JThrowable.pending !== null) return 0.0;
            return this.state!.objectSeconds(this.target(JArrays.get(params, 0)), this.text(JArrays.get(params, 1)));
        }
        

        dispatch(type: string | null, parameters: StaticArray<string | null> | null): Object | null {
            if (JThrowable.pending !== null) return null;
            let function_: GDNode | null = this.game!.extensionNode(jstr(JString.replace2(type, "::", "__")) + jstr("GDNode"), this.registry); if (JThrowable.pending !== null) return null;
            let callerSlot: bool = (function_ instanceof GDExtensionExpression) && JString.indexOf1(type, "::") == JString.lastIndexOf1(type, "::") && parameters!.length > (changetype<GDExtensionExpression | null>(function_))!.names!.length && (this.arguments_!.get(JArrays.get(parameters, 0)) instanceof GDGameLayer); if (JThrowable.pending !== null) return null;
            let start: i32 = (parameters!.length > 0 && (JString.isEmpty0(jsnp(JArrays.get(parameters, 0))) || callerSlot) ? 1 : 0); if (JThrowable.pending !== null) return null;
            let args: StaticArray<Object | null> | null = new StaticArray<Object | null>(parameters!.length + 1);
            for (let i: i32 = start; i < parameters!.length; i++) {
                let token: string | null = JArrays.get(parameters, i); if (JThrowable.pending !== null) return null;
                let dot: i32 = JString.indexOf1(token, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
                if (this.factories!.containsKey(token)) { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.factories!.get(token)); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null; if (dot > 0 && (this.arguments_!.get(JString.substring2(token, 0, dot)) instanceof JMap)) { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.variables!.get(this.arguments_!.get(JString.substring2(token, 0, dot)), JString.substring1(token, dot + 1))); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null; if (this.arguments_!.containsKey(token)) { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.arguments_!.get(token)); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null; if ((function_ instanceof GDExtensionExpression) && (changetype<GDExtensionExpression | null>(function_))!.numericParameter(i - start + 1) && !JString.isEmpty0(token)) { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.number(token)); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null; if (JString.contains1(token, "::")) { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.property_1(JString.replace2(token, "::this.gdUtil.", "::"))); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null;
                    JArrays.put(args, i - start + 1, this.text(token)); if (JThrowable.pending !== null) return null;
                } } } } } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if ((function_ instanceof GDExtensionExpression)) {
                let action: GDExtensionExpression | null = changetype<GDExtensionExpression | null>(function_);
                let getterName: string | null = action!.operatorGetter(); if (JThrowable.pending !== null) return null;
                if (!JString.isEmpty0(getterName) && args!.length > 2 && parameters!.length >= start + 2) { if (JThrowable.pending !== null) return null;
                    let operator_: string | null = JArrays.get(parameters, start); if (JThrowable.pending !== null) return null;
                    let operand: f64 = this.number(JArrays.get(parameters, start + 1)); if (JThrowable.pending !== null) return null;
                    let target: i32 = action!.names!.length - 1;
                    JSystem.arraycopy(args, 3, args, 1, target - 1); if (JThrowable.pending !== null) return null;
                    let value: f64 = operand;
                    if (!JString.equals1("=", operator_)) { if (JThrowable.pending !== null) return null;
                        let getter: GDNode | null = this.game!.extensionNode(getterName, this.registry); if (JThrowable.pending !== null) return null;
                        getter!.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return null;
                        let previous: f64 = jnp((changetype<JNumber | null>(getter!.getReturnValue()))).doubleValue(); if (JThrowable.pending !== null) return null;
                        switch (operator_) {
                            case "+":
                                value = previous + operand;
                                break;
                            case "-":
                                value = previous - operand;
                                break;
                            case "*":
                                value = previous * operand;
                                break;
                            case "/":
                                { const jt = previous / operand; if (JThrowable.pending !== null) return null; value = jt; }; if (JThrowable.pending !== null) return null;
                                break;
                            default:
                                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unsupported operator ") + jstr(operator_))); return null; }
                        } if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                    JArrays.put(args, target, value); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            function_!.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return null;
            return function_!.getReturnValue();
        }
        

        condition(type: string | null, inverted: bool, parameters: StaticArray<string | null> | null): bool {
            if (JThrowable.pending !== null) return false;
            if (this.receiverDeleted) {
                return false;
            }
            if (JString.startsWith1(type, "PlayingCard::PlayingCard::Check")) { if (JThrowable.pending !== null) return false;
                return inverted != this.checkCard(this.target(JArrays.get(parameters, 0)), type, JString.valueOf1(this.arguments_!.getOrDefault(JArrays.get(parameters, 1), JArrays.get(parameters, 1))), JArrays.get(parameters, 2));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("GlobalVolume", type)) { if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare(this.game!.masterVolume(), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type) || JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type)) { if (JThrowable.pending !== null) return false;
                return inverted != this.state!.justSwitched(this.target(JArrays.get(parameters, 0)), JString.endsWith1(type, "BeenChecked"));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type)) { if (JThrowable.pending !== null) return false;
                let button: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return false;
                return inverted != (button!.isVisible() && this.state!.hovered(button, this.util!.MouseX_0(), this.util!.MouseY_0()));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("ObjectTimer", type)) { if (JThrowable.pending !== null) return false;
                return inverted != (this.timerSeconds(parameters) > this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("CompareObjectTimer", type)) { if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), JArrays.get(parameters, 2), this.number(JArrays.get(parameters, 3)));
            } if (JThrowable.pending !== null) return false;
            switch (type) {
                case "VarGlobal":
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(JArrays.get(parameters, 0))), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "NumberVariable":
                case "BuiltinCommonInstructions::CompareNumbers":
                    return inverted != GDInstructionOperands.compare(this.number(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "BehaviorActivated":
                    return inverted != this.state!.enabled(this.target(JArrays.get(parameters, 0)), JString.valueOf1(this.arguments_!.getOrDefault(JArrays.get(parameters, 1), JArrays.get(parameters, 1))));
                case "Speed":
                case "Vitesse":
                    return inverted != GDInstructionOperands.compare(this.state!.eventForces!.speed(this.target(JArrays.get(parameters, 0))), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "MouseButtonPressed":
                    return inverted != this.state!.pointerDown_0();
                case "IsCursorOnObject":
                    return inverted != this.state!.hovered(this.target(JArrays.get(parameters, 0)), this.util!.MouseX_0(), this.util!.MouseY_0());
                case "CompareObjectText":
                case "TextObject::String":
                    return inverted != GDInstructionOperands.compare(JString.compareTo1(jsnp(jnp(this.target(JArrays.get(parameters, 0))).Text()), this.text(JArrays.get(parameters, 2))), JArrays.get(parameters, 1), 0);
                case "VarObjet":
                    let layer: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return false;
                    let path: string | null = this.indexedPath(JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return false;
                    let current: Object | null = (this.variables!.has(layer!.gdObject, path) ? this.variables!.get(layer!.gdObject, path) : 0); if (JThrowable.pending !== null) return false;
                    let numericText: string | null = JString.trim0(jsnp(JString.valueOf1(current))); if (JThrowable.pending !== null) return false;
                    let number: f64 = (JString.isEmpty0(numericText) ? 0 : JDouble.parseDouble(numericText)); if (JThrowable.pending !== null) return false;
                    return inverted != GDInstructionOperands.compare(number, JArrays.get(parameters, 2), this.number(JArrays.get(parameters, 3)));
                case "VariableChildExists2":
                    if (this.arguments_!.containsKey(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return false;
                        return inverted != this.variables!.has(this.arguments_!.get(JArrays.get(parameters, 0)), this.text(JArrays.get(parameters, 1)));
                    } if (JThrowable.pending !== null) return false;
                    break;
                case "BooleanVariable":
                    if (JString.contains1(jsnp(JArrays.get(parameters, 0)), "[")) { if (JThrowable.pending !== null) return false;
                        return inverted != (JObject.jequals(true, this.variables!.get(this.scene, this.indexedPath(JArrays.get(parameters, 0)))) == this.truth(JArrays.get(parameters, 1)));
                    } if (JThrowable.pending !== null) return false;
                    if (this.arguments_!.containsKey(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return false;
                        return inverted != (this.truth(JString.valueOf1(this.arguments_!.get(JArrays.get(parameters, 0)))) == this.truth(JArrays.get(parameters, 1)));
                    } if (JThrowable.pending !== null) return false;
                    if (this.hasBehaviorField(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return false;
                        return inverted != (JObject.jequals(true, this.behaviorField(JArrays.get(parameters, 0))) == this.truth(JArrays.get(parameters, 1)));
                    } if (JThrowable.pending !== null) return false;
                    break;
                case "StringVariable":
                    if (this.arguments_!.containsKey(JArrays.get(parameters, 0)) || this.hasBehaviorField(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return false;
                        let source: Object | null = (this.arguments_!.containsKey(JArrays.get(parameters, 0)) ? this.arguments_!.get(JArrays.get(parameters, 0)) : this.behaviorField(JArrays.get(parameters, 0))); if (JThrowable.pending !== null) return false;
                        return inverted != GDInstructionOperands.compare(JString.compareTo1(jsnp(JString.valueOf1(source)), this.text(JArrays.get(parameters, 2))), JArrays.get(parameters, 1), 0);
                    } if (JThrowable.pending !== null) return false;
                    break;
                case "CompareArgumentAsString":
                    let argument: string | null = JString.valueOf1(this.arguments_!.getOrDefault(this.text(JArrays.get(parameters, 0)), "")); if (JThrowable.pending !== null) return false;
                    return inverted != GDInstructionOperands.compare(JString.compareTo1(argument, this.text(JArrays.get(parameters, 2))), JArrays.get(parameters, 1), 0);
                case "TiledSpriteObject::Opacity":
                    return inverted != GDInstructionOperands.compare(jnp(this.target(JArrays.get(parameters, 0))).gdObject!.opacity, JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "SceneVariableAsBoolean":
                    return inverted != (JObject.jequals(true, this.variables!.get(this.scene, JArrays.get(parameters, 0))) == this.truth(JArrays.get(parameters, 1)));
                case "DepartScene":
                    return inverted != this.state!.sceneStarted;
                case "KeyFromTextPressed":
                    return inverted != this.state!.held(this.text(JArrays.get(parameters, 1)));
                case "KeyFromTextReleased":
                    return inverted != this.state!.justReleased(this.text(JArrays.get(parameters, 1)));
                case "CollisionNP":
                    return inverted != this.collides(JArrays.get(parameters, 0), JArrays.get(parameters, 1));
                case "FlippableCapability::FlippableBehavior::FlippedY":
                case "FlippedY":
                    return inverted != (jnp(this.target(JArrays.get(parameters, 0))).gdObject!.scaleY < 0);
                case "FlippableCapability::FlippableBehavior::FlippedX":
                case "FlippedX":
                    return inverted != (jnp(this.target(JArrays.get(parameters, 0))).gdObject!.scaleX < 0);
                case "Distance":
                    let dx: f64 = this.number(jstr(JArrays.get(parameters, 0)) + jstr(".CenterX()")) - this.number(jstr(JArrays.get(parameters, 1)) + jstr(".CenterX()")); if (JThrowable.pending !== null) return false;
                    let dy: f64 = this.number(jstr(JArrays.get(parameters, 0)) + jstr(".CenterY()")) - this.number(jstr(JArrays.get(parameters, 1)) + jstr(".CenterY()")); if (JThrowable.pending !== null) return false;
                    return inverted != (JMath.hypot(dx, dy) <= this.number(JArrays.get(parameters, 2)));
                case "ObjectVariableAsBoolean":
                    let flag: Object | null = this.variables!.get(jnp(this.target(JArrays.get(parameters, 0))).gdObject, JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return false;
                    return inverted != (JObject.jequals(true, flag) == this.truth(JArrays.get(parameters, 2)));
                case "PosX":
                case "PosY":
                    let position: f64 = this.number(jstr(jstr(jstr(JArrays.get(parameters, 0)) + jstr(".")) + jstr(JString.substring1(type, 3))) + jstr("()")); if (JThrowable.pending !== null) return false;
                    return inverted != GDInstructionOperands.compare(position, JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "BoundingBoxCenterX":
                case "BoundingBoxLeft":
                case "BoundingBoxRight":
                case "BoundingBoxCenterY":
                case "BoundingBoxTop":
                case "BoundingBoxBottom":
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(jnp(this.target(JArrays.get(parameters, 0))).gdObject, type), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "PickedInstancesCount":
                    return inverted != GDInstructionOperands.compare(jnp(this.layers(JArrays.get(parameters, 0))).size(), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                    return inverted != this.scene!.instructions!.platforms!.moving(this.target(JArrays.get(parameters, 0)));
                case "PlatformBehavior::CanJump":
                    return inverted != this.state!.platforms!.canJump(this.target(JArrays.get(parameters, 0)));
                case "PlatformBehavior::IsJumping":
                    return inverted != this.state!.platforms!.jumping(this.target(JArrays.get(parameters, 0)));
                case "GetArgumentAsBoolean":
                    return inverted != this.truth(JString.valueOf1(this.arguments_!.get(GDInstructionOperands.unquote(JArrays.get(parameters, 0)))));
                default:
                    break;
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(type, "LayerVisible")) { if (JThrowable.pending !== null) return false;
                let layer: GDGameLayer | null = this.target("Object"); if (JThrowable.pending !== null) return false;
                return inverted != (layer!.isVisible() && JString.equals1(layer!.gdObject!.gdLayerName, this.text(JArrays.get(parameters, 1))));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(type, "Visible")) { if (JThrowable.pending !== null) return false;
                return inverted != jnp(this.target(JArrays.get(parameters, 0))).isVisible();
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(type, "SourisX") || JString.equals1(type, "SourisY")) { if (JThrowable.pending !== null) return false;
                let layer: string | null = this.text(JArrays.get(parameters, 3)); if (JThrowable.pending !== null) return false;
                let coordinate: f64 = (<f64>((JString.equals1(type, "SourisX") ? this.util!.MouseX_0() + this.state!.cameraLeft(layer) : this.util!.MouseY_0() + this.state!.cameraTop(layer)))); if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare(coordinate, JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(type, "SourisBouton")) { if (JThrowable.pending !== null) return false;
                return inverted != this.state!.touchStarted;
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(type, "Egal")) { if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare(this.number(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            let property: i32 = JString.lastIndexOf1(type, "::Property"); if (JThrowable.pending !== null) return false;
            if (property > 0) {
                let name: string | null = this.propertyPath(JString.valueOf1(this.arguments_!.get(JArrays.get(parameters, 1))), JString.substring1(type, property + 10)); if (JThrowable.pending !== null) return false;
                let value: Object | null = this.variables!.get(jnp(this.target(JArrays.get(parameters, 0))).gdObject, name); if (JThrowable.pending !== null) return false;
                if (parameters!.length == 2) {
                    return inverted != JObject.jequals(true, value);
                } if (JThrowable.pending !== null) return false;
                if ((value instanceof String)) {
                    return inverted != GDInstructionOperands.compare(JString.compareTo1((changetype<string | null>(value)), this.text(JArrays.get(parameters, 3))), JArrays.get(parameters, 2), 0);
                } if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare((changetype<JNumber | null>(value))!.doubleValue(), JArrays.get(parameters, 2), this.number(JArrays.get(parameters, 3)));
            } if (JThrowable.pending !== null) return false;
            if (JString.startsWith1(type, jstr(this.extension) + jstr("::"))) { if (JThrowable.pending !== null) return false;
                return inverted != JObject.jequals(true, this.dispatch(type, parameters));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("VarScene", type)) { if (JThrowable.pending !== null) return false;
                if (JString.endsWith1(jsnp(JArrays.get(parameters, 0)), "]")) { if (JThrowable.pending !== null) return false;
                    return inverted != GDInstructionOperands.compare(this.number(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
                } if (JThrowable.pending !== null) return false;
                let path: string | null = this.indexedPath(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return false;
                let left: Object | null = (this.variables!.has(this.scene, path) ? this.variables!.get(this.scene, path) : 0); if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare((changetype<JNumber | null>(left))!.doubleValue(), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1("Angle", type)) { if (JThrowable.pending !== null) return false;
                let layer: GDGameLayer | null = changetype<GDGameLayer | null>(this.arguments_!.get(JArrays.get(parameters, 0))); if (JThrowable.pending !== null) return false;
                return inverted != GDInstructionOperands.compare(layer!.gdObject!.Angle_0(), JArrays.get(parameters, 1), this.number(JArrays.get(parameters, 2)));
            } if (JThrowable.pending !== null) return false;
            let instruction: GDInstruction | null = new GDInstruction().jinit_GDInstruction_6(this.scene, this.game, new StaticArray<BasicArrayList | null>(0), type, inverted, parameters); if (JThrowable.pending !== null) return false;
            instruction!.arguments_!.putAll(this.arguments_); if (JThrowable.pending !== null) return false;
            return instruction!.execute_0();
        }
        

        truth(value: string | null): bool {
            if (JThrowable.pending !== null) return false;
            return JString.equalsIgnoreCase1("true", value) || JString.equalsIgnoreCase1("yes", value) || JString.equals1("1", value);
        }
        

        overlap(a: GDGameLayer | null, b: GDGameLayer | null): bool {
            if (JThrowable.pending !== null) return false;
            return a != b && a!.gdObject!.X() < b!.gdObject!.X2() && a!.gdObject!.X2() > b!.gdObject!.X() && a!.gdObject!.Y() < b!.gdObject!.Y2() && a!.gdObject!.Y2() > b!.gdObject!.Y();
        }
        

        collides(first: string | null, second: string | null): bool {
            if (JThrowable.pending !== null) return false;
            if (!this.arguments_!.containsKey(first)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            let a: GDGameLayer | null = this.target(first); if (JThrowable.pending !== null) return false;
            const jiterable_8 = this.layers(second); if (JThrowable.pending !== null) return false;
            const jiterator_8 = jiterable_8!.iterator()!;
            while (jiterator_8.hasNext()) {
                let b: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_8.next());
                if (this.overlap(a, b)) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        separate(a: GDGameLayer | null, b: GDGameLayer | null): void {
            if (JThrowable.pending !== null) return;
            if (!this.overlap(a, b)) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let left: i32 = b!.gdObject!.X() - a!.gdObject!.X2(); if (JThrowable.pending !== null) return;
            let right: i32 = b!.gdObject!.X2() - a!.gdObject!.X(); if (JThrowable.pending !== null) return;
            let top: i32 = b!.gdObject!.Y() - a!.gdObject!.Y2(); if (JThrowable.pending !== null) return;
            let bottom: i32 = b!.gdObject!.Y2() - a!.gdObject!.Y(); if (JThrowable.pending !== null) return;
            let dx: i32 = (JMath.abs(left) < JMath.abs(right) ? left : right); if (JThrowable.pending !== null) return;
            let dy: i32 = (JMath.abs(top) < JMath.abs(bottom) ? top : bottom); if (JThrowable.pending !== null) return;
            let horizontal: bool = JMath.abs(dx) < JMath.abs(dy); if (JThrowable.pending !== null) return;
            a!.setPosition(a!.gdObject!.X() + ((horizontal ? dx : 0)), a!.gdObject!.Y() + ((horizontal ? 0 : dy)), a!.getZP()); if (JThrowable.pending !== null) return;
            a!.updateGDObject(0); if (JThrowable.pending !== null) return;
        }
        

        target(name: string | null): GDGameLayer | null {
            if (JThrowable.pending !== null) return null;
            let value: Object | null = this.arguments_!.get(name); if (JThrowable.pending !== null) return null;
            if (!((value instanceof GDGameLayer))) {
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Missing object ") + jstr(name))); return null; }
            } if (JThrowable.pending !== null) return null;
            return changetype<GDGameLayer | null>(value);
        }
        

        propertyPath(behavior: string | null, property: string | null): string | null {
            return jstr(jstr(jstr("__behavior.") + jstr(behavior)) + jstr(".")) + jstr(property);
        }
        

        defaultValue(key: string | null, type: string | null, value: string | null): void {
            if (JThrowable.pending !== null) return;
            let path: string | null = this.propertyPath(JString.valueOf1(this.arguments_!.get("Behavior")), key); if (JThrowable.pending !== null) return;
            let owner: GDGameLayer | null = this.target("Object"); if (JThrowable.pending !== null) return;
            if (!this.variables!.has(owner!.gdObject, path)) { if (JThrowable.pending !== null) return;
                let initial: Object | null = null;
                if (JString.equals1(type, "Number")) { if (JThrowable.pending !== null) return;
                    { const jt = (JString.isEmpty0(value) ? 0.0 : JDouble.parseDouble(JString.replace2(value, (<u16>0x2C), (<u16>0x2E)))); if (JThrowable.pending !== null) return; initial = jt; }; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(type, "Boolean")) { if (JThrowable.pending !== null) return;
                    { const jt = JBoolean.valueOf1(value); if (JThrowable.pending !== null) return; initial = jt; }; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    initial = value;
                } } if (JThrowable.pending !== null) return;
                this.variables!.set(owner!.gdObject, path, initial); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        fieldPath(key: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            return this.propertyPath(JString.valueOf1(this.arguments_!.get("Behavior")), key);
        }
        

        hasBehaviorField(key: string | null): bool {
            if (JThrowable.pending !== null) return false;
            return this.arguments_!.containsKey("Behavior") && (this.arguments_!.get("Object") instanceof GDGameLayer) && this.variables!.has(jnp(this.target("Object")).gdObject, this.fieldPath(key));
        }
        

        behaviorField(key: string | null): Object | null {
            if (JThrowable.pending !== null) return null;
            return this.variables!.get(jnp(this.target("Object")).gdObject, this.fieldPath(key));
        }
        

        text(value: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let expression: string | null = JString.trim0(value); if (JThrowable.pending !== null) return null;
            if (!this.arguments_!.containsKey(expression) && this.hasBehaviorField(expression)) { if (JThrowable.pending !== null) return null;
                let field: Object | null = this.behaviorField(expression); if (JThrowable.pending !== null) return null;
                if ((field instanceof String)) {
                    return changetype<string | null>(field);
                }
            } if (JThrowable.pending !== null) return null;
            let dot: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
            let separator: i32 = JString.indexOf1(expression, "::"); if (JThrowable.pending !== null) return null;
            if (dot > 0 && separator > dot && JString.endsWith1(expression, "()") && JString.indexOf1(expression, (<u16>0x28)) == JString.length0(expression) - 2 && (this.arguments_!.get(JString.substring2(expression, 0, dot)) instanceof GDGameLayer) && JString.indexOf1(expression, (<u16>0x20)) < 0 && JString.indexOf1(expression, (<u16>0x2B)) < 0) { if (JThrowable.pending !== null) return null;
                return JString.valueOf1(this.property_1(JString.replace2(expression, "::this.gdUtil.", "::")));
            } if (JThrowable.pending !== null) return null;
            return super.text(value);
        }
        

        property_1(expression: string | null): Object | null {
            if (JThrowable.pending !== null) return null;
            let dot: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
            let marker: i32 = JString.indexOf1(expression, "::"); if (JThrowable.pending !== null) return null;
            let name: string | null = JString.substring2(expression, dot + 1, marker); if (JThrowable.pending !== null) return null;
            let behavior: string | null = JString.valueOf1(this.arguments_!.getOrDefault(name, name)); if (JThrowable.pending !== null) return null;
            let owner: GDGameLayer | null = this.target(JString.substring2(expression, 0, dot)); if (JThrowable.pending !== null) return null;
            let member: string | null = JString.substring2(expression, marker + 2, JString.length0(expression) - 2); if (JThrowable.pending !== null) return null;
            if (JString.equals1("PlayingCard", behavior) || (JString.equals1("Behavior", name) && JString.equals1("PlayingCard", this.behaviorType))) { if (JThrowable.pending !== null) return null;
                if (JString.equals1("Value", member) || JString.equals1("SuiteId", member) || JString.equals1("Id", member)) { if (JThrowable.pending !== null) return null;
                    return jbox(GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member));
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if (JString.equals1(member, "MaxSpeed")) { if (JThrowable.pending !== null) return null;
                return jbox(this.state!.platforms!.maximumSpeed(owner));
            } if (JThrowable.pending !== null) return null;
            if (JString.startsWith1(member, "Property")) { if (JThrowable.pending !== null) return null;
                return this.variables!.get(owner!.gdObject, this.propertyPath(behavior, JString.substring1(member, 8)));
            } if (JThrowable.pending !== null) return null;
            let type: string | null = (JString.equals1("Behavior", name) && !JString.isEmpty0(this.behaviorType) ? this.behaviorType : behavior); if (JThrowable.pending !== null) return null;
            let node: GDNode | null = this.game!.extensionNode(jstr(jstr(jstr(jstr(jstr(this.extension) + jstr("__")) + jstr(type)) + jstr("__")) + jstr(member)) + jstr("GDNode"), this.registry); if (JThrowable.pending !== null) return null;
            node!.processExtensionParams(StaticArray.fromArray<Object | null>([this, owner, behavior]), new StaticArray<i32>(3), new StaticArray<i64>(3), new StaticArray<f32>(3)); if (JThrowable.pending !== null) return null;
            return node!.getReturnValue();
        }
        

        number(source: string | null): f64 {
            if (JThrowable.pending !== null) return 0.0;
            let expression: string | null = JString.replace2(jsnp(JString.replace2(jsnp(JString.trim0(source)), "::this.gdUtil.", "::")), "this.gdUtil.", ""); if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(expression, "PlayingCard::")) { if (JThrowable.pending !== null) return 0.0;
                return super.number(expression);
            } if (JThrowable.pending !== null) return 0.0;
            if (this.hasBehaviorField(expression) && (this.behaviorField(expression) instanceof JNumber)) { if (JThrowable.pending !== null) return 0.0;
                return jnp((changetype<JNumber | null>(this.behaviorField(expression)))).doubleValue();
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(expression, "Inventories[")) { if (JThrowable.pending !== null) return 0.0;
                return super.number(this.structurePath(expression));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(expression, "round(") && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(JMath.round(this.number(JString.substring2(expression, 6, JString.length0(expression) - 1)))));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(expression, "RandomFloatInRange(") && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return 0.0;
                let args: string | null = JString.substring2(expression, 19, JString.length0(expression) - 1); if (JThrowable.pending !== null) return 0.0;
                let split: i32 = GDInstructionOperands.operator(args, ","); if (JThrowable.pending !== null) return 0.0;
                return (<f64>(this.util!.RandomFloatInRange_2_doubledouble(this.number(JString.substring2(args, 0, split)), this.number(JString.substring1(args, split + 1)))));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(expression, "max(") && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return 0.0;
                let args: string | null = JString.substring2(expression, 4, JString.length0(expression) - 1); if (JThrowable.pending !== null) return 0.0;
                let split: i32 = GDInstructionOperands.operator(args, ","); if (JThrowable.pending !== null) return 0.0;
                return JMath.max(this.number(JString.substring2(args, 0, split)), this.number(JString.substring1(args, split + 1)));
            } if (JThrowable.pending !== null) return 0.0;
            let dot: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return 0.0;
            if (dot > 0 && JString.indexOf1(expression, "::") > dot && (this.arguments_!.get(JString.substring2(expression, 0, dot)) instanceof GDGameLayer) && JString.endsWith1(expression, "()") && JString.indexOf1(expression, (<u16>0x28)) == JString.length0(expression) - 2 && JString.indexOf1(expression, (<u16>0x2A)) < 0 && JString.indexOf1(expression, (<u16>0x2F)) < 0 && JString.indexOf1(expression, (<u16>0x2B)) < 0 && JString.indexOf1(expression, (<u16>0x2D)) < 0) { if (JThrowable.pending !== null) return 0.0;
                return jnp((changetype<JNumber | null>(this.property_1(expression)))).doubleValue();
            } if (JThrowable.pending !== null) return 0.0;
            return super.number(expression);
        }
        

        paintColor(drawing: GDPrimitiveDrawing | null, color: string | null, alpha: i32): void {
            if (JThrowable.pending !== null) return;
            let first: i32 = JString.indexOf1(color, (<u16>0x3B)); if (JThrowable.pending !== null) return;
            let last: i32 = JString.lastIndexOf1(color, (<u16>0x3B)); if (JThrowable.pending !== null) return;
            let rgb: i32 = JInteger.parseInt1(JString.substring2(color, 0, first)) * 65536 + JInteger.parseInt1(JString.substring2(color, first + 1, last)) * 256 + JInteger.parseInt1(JString.substring1(color, last + 1)); if (JThrowable.pending !== null) return;
            drawing!.addFillColor(jnp<BasicColorFactory | null>(BasicColorFactory.getInstance()).createInstanceA(alpha << 24, rgb)); if (JThrowable.pending !== null) return;
        }
        

        draw(kind: string | null, args: StaticArray<string | null> | null): void {
            if (JThrowable.pending !== null) return;
            let drawing: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(jnp(this.target(JArrays.get(args, 0))).primitiveDrawing); if (JThrowable.pending !== null) return;
            switch (kind) {
                case "FillOpacity":
                    { const jt = JMath.toInt(this.number(JArrays.get(args, 2))); if (JThrowable.pending !== null) return; this.opacity = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "OutlineOpacity":
                    { const jt = JMath.toInt(this.number(JArrays.get(args, 2))); if (JThrowable.pending !== null) return; this.outlineOpacity = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "OutlineSize":
                    { const jt = JMath.toInt(this.number(JArrays.get(args, 2))); if (JThrowable.pending !== null) return; this.outlineWidth = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "FillColor":
                    { const jt = this.color(JArrays.get(args, 1)); if (JThrowable.pending !== null) return; this.fillColor = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "OutlineColor":
                    { const jt = this.color(JArrays.get(args, 1)); if (JThrowable.pending !== null) return; this.outlineColor = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "Rectangle":
                    let x: i32 = JMath.toInt(this.number(JArrays.get(args, 1))); if (JThrowable.pending !== null) return;
                    let y: i32 = JMath.toInt(this.number(JArrays.get(args, 2))); if (JThrowable.pending !== null) return;
                    let right: i32 = JMath.toInt(this.number(JArrays.get(args, 3))); if (JThrowable.pending !== null) return;
                    let bottom: i32 = JMath.toInt(this.number(JArrays.get(args, 4))); if (JThrowable.pending !== null) return;
                    let border: i32 = this.outlineWidth;
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity); if (JThrowable.pending !== null) return;
                        drawing!.addFillRectangle(x, y, right, bottom); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    this.paintColor(drawing, this.fillColor, this.opacity); if (JThrowable.pending !== null) return;
                    drawing!.addFillRectangle(x + border, y + border, right - border, bottom - border); if (JThrowable.pending !== null) return;
                    return;
                case "Circle":
                    let cx: i32 = JMath.toInt(this.number(JArrays.get(args, 1))); if (JThrowable.pending !== null) return;
                    let cy: i32 = JMath.toInt(this.number(JArrays.get(args, 2))); if (JThrowable.pending !== null) return;
                    let radius: i32 = JMath.toInt(this.number(JArrays.get(args, 3))); if (JThrowable.pending !== null) return;
                    this.paintColor(drawing, this.fillColor, this.opacity); if (JThrowable.pending !== null) return;
                    for (let row: i32 = -radius; row <= radius; row++) {
                        let chord: i32 = JMath.toInt(JMath.sqrt((<f64>(radius)) * (<f64>(radius)) - (<f64>(row)) * (<f64>(row)))); if (JThrowable.pending !== null) return;
                        drawing!.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    return;
                default:
                    { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1(jstr("Primitive drawing ") + jstr(kind))); return; }
            } if (JThrowable.pending !== null) return;
        }
        

        color(arg: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            return (JString.contains1(arg, "::") ? JString.valueOf1(this.property_1(JString.replace2(arg, "::this.gdUtil.", "::"))) : this.text(arg));
        }
        

        action(type: string | null, inverted: bool, parameters: StaticArray<string | null> | null): void {
            if (JThrowable.pending !== null) return;
            if (this.receiverDeleted) {
                return;
            }
            switch (type) {
                case "PlayingCard::PlayingCard::SetCardId":
                    this.setCardId(this.target(JArrays.get(parameters, 0)), JString.valueOf1(this.arguments_!.getOrDefault(JArrays.get(parameters, 1), JArrays.get(parameters, 1))), this.number(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                    return;
                case "Tween::TweenBehavior::AddObjectWidthTween2":
                case "Tween::TweenBehavior::AddObjectHeightTween2":
                    this.state!.tweens!.startSize(this.target(JArrays.get(parameters, 0)), this.text(JArrays.get(parameters, 2)), JString.endsWith1(type, "WidthTween2"), this.number(JArrays.get(parameters, 3)), this.text(JArrays.get(parameters, 4)), this.state!.sceneTime(), JMath.toLong((1000.0 * this.number(JArrays.get(parameters, 5)))), this.truth(JArrays.get(parameters, 6))); if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::ChangeColor":
                    { const jo = jnp(this.target(JArrays.get(parameters, 0))).textStyle(); const jt = GDRichText.rgb(this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return; jnp(jo).color = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::ShowShadow":
                    { const jo = jnp(this.target(JArrays.get(parameters, 0))).textStyle(); const jt = JString.equals1("yes", JArrays.get(parameters, 1)) || JBoolean.parseBoolean(JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return; jnp(jo).shadow = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::SetOutline":
                    let outline: GDRichText | null = jnp(this.target(JArrays.get(parameters, 0))).textStyle(); if (JThrowable.pending !== null) return;
                    { const jo = outline; const jt = GDRichText.rgb(this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return; jo!.outline = jt; }; if (JThrowable.pending !== null) return;
                    { const jo = outline; const jt = JMath.toInt(this.number(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return; jo!.outlineWidth = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::SetShadow":
                    let shadow: GDRichText | null = jnp(this.target(JArrays.get(parameters, 0))).textStyle(); if (JThrowable.pending !== null) return;
                    { const jo = shadow; const jt = GDRichText.rgb(this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return; jo!.shadowColor = jt; }; if (JThrowable.pending !== null) return;
                    { const jo = shadow; const jt = JMath.toInt(this.number(JArrays.get(parameters, 3))); if (JThrowable.pending !== null) return; jo!.distance = jt; }; if (JThrowable.pending !== null) return;
                    { const jo = shadow; const jt = this.number(JArrays.get(parameters, 4)); if (JThrowable.pending !== null) return; jo!.direction = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::Text::SetFontSize":
                    { const jo = jnp(this.target(JArrays.get(parameters, 0))).textStyle(); const jt = JMath.max(1, JMath.toInt(this.number(JArrays.get(parameters, 2)))); if (JThrowable.pending !== null) return; jnp(jo).size = jt; }; if (JThrowable.pending !== null) return;
                    return;
                case "TextObject::String":
                    let label: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    let content: string | null = this.text(JArrays.get(parameters, 2)); if (JThrowable.pending !== null) return;
                    label!.setText_1_String((JString.equals1("+", JArrays.get(parameters, 1)) ? jstr(label!.Text()) + jstr(content) : content)); if (JThrowable.pending !== null) return;
                    return;
                case "TiledSpriteObject::Opacity":
                case "SetX":
                case "SetY":
                    let eventAction: string | null = (JString.equals1(type, "SetX") ? "MettreX" : (JString.equals1(type, "SetY") ? "MettreY" : (JString.equals1(type, "TiledSpriteObject::Opacity") ? "Opacity" : type))); if (JThrowable.pending !== null) return;
                    let actionArgs: StaticArray<string | null> | null = JArrays.copyOf(parameters, parameters!.length); if (JThrowable.pending !== null) return;
                    if (JString.equals1(type, "SetX") || JString.equals1(type, "SetY")) { if (JThrowable.pending !== null) return;
                        JArrays.put(actionArgs, 2, JDouble.toString1(this.number(JArrays.get(parameters, 2)))); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    let action: GDInstruction | null = new GDInstruction().jinit_GDInstruction_6(this.scene, this.game, new StaticArray<BasicArrayList | null>(0), eventAction, false, actionArgs); if (JThrowable.pending !== null) return;
                    action!.arguments_!.putAll(this.arguments_); if (JThrowable.pending !== null) return;
                    action!.execute_0(); if (JThrowable.pending !== null) return;
                    return;
                case "RotateTowardAngle":
                    let turning: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    let difference: f64 = JMath.IEEEremainder(this.number(JArrays.get(parameters, 1)) - (<f64>((<f64>(turning!.gdObject!.Angle_0())))), 360.0); if (JThrowable.pending !== null) return;
                    let speedLimit: f64 = JMath.abs(this.number(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                    let maxTurn: f64 = (speedLimit == 0.0 ? 180 : speedLimit * this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.rotate(turning, JMath.max(-maxTurn, JMath.min(maxTurn, difference))); if (JThrowable.pending !== null) return;
                    return;
                case "SetAngle":
                    let rotated: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    rotated!.gdObject!.setAngle_2((<i16>(JMath.round(this.number(JArrays.get(parameters, 2))))), rotated); if (JThrowable.pending !== null) return;
                    return;
                case "AddForceTowardPosition":
                case "RotateTowardPosition":
                    let aimed: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    let dx: f64 = this.number(JArrays.get(parameters, 1)) - (<f64>((<f64>(aimed!.gdObject!.CenterX())))); if (JThrowable.pending !== null) return;
                    let dy: f64 = this.number(JArrays.get(parameters, 2)) - (<f64>((<f64>(aimed!.gdObject!.CenterY())))); if (JThrowable.pending !== null) return;
                    if (dx == 0.0 && dy == 0.0) {
                        return;
                    }
                    let direction: f64 = JMath.toDegrees(JMath.atan2(dy, dx)); if (JThrowable.pending !== null) return;
                    if (JString.equals1("AddForceTowardPosition", type)) { if (JThrowable.pending !== null) return;
                        this.state!.eventForces!.add(aimed, direction, this.number(JArrays.get(parameters, 3))); if (JThrowable.pending !== null) return;
                    } else { if (JThrowable.pending !== null) return;
                        let current: f64 = (<f64>(aimed!.gdObject!.Angle_0())); if (JThrowable.pending !== null) return;
                        let speed: f64 = JMath.abs(this.number(JArrays.get(parameters, 3))); if (JThrowable.pending !== null) return;
                        let limit: f64 = (speed == 0.0 ? 180 : speed * this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                        let turn: f64 = JMath.IEEEremainder(direction - current, 360); if (JThrowable.pending !== null) return;
                        aimed!.gdObject!.setAngle_2((<i16>(JMath.round(current + JMath.max(-limit, JMath.min(limit, turn))))), aimed); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    return;
                case "AddForceAL":
                    this.state!.eventForces!.add(this.target(JArrays.get(parameters, 0)), this.number(JArrays.get(parameters, 1)), this.number(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                    return;
                case "ClearForces":
                case "Arreter":
                    this.state!.eventForces!.stop(this.target(JArrays.get(parameters, 0))); if (JThrowable.pending !== null) return;
                    return;
                case "SetNumberVariable":
                    if (this.hasBehaviorField(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return;
                        this.assign_4(jnp(this.target("Object")).gdObject, this.fieldPath(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), JArrays.get(parameters, 2)); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                    this.assign_3(JArrays.get(parameters, 0), JArrays.get(parameters, 1), JArrays.get(parameters, 2)); if (JThrowable.pending !== null) return;
                    return;
                case "SetBooleanVariable":
                    if (this.hasBehaviorField(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return;
                        this.variables!.set(jnp(this.target("Object")).gdObject, this.fieldPath(JArrays.get(parameters, 0)), jbox(this.truth(JArrays.get(parameters, 1)))); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                    break;
                case "SetStringVariable":
                    if (!this.hasBehaviorField(JArrays.get(parameters, 0)) && JString.equals1("=", JArrays.get(parameters, 1))) { if (JThrowable.pending !== null) return;
                        this.variables!.set(this.scene, this.indexedPath(JArrays.get(parameters, 0)), this.text(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                    if (this.hasBehaviorField(JArrays.get(parameters, 0))) { if (JThrowable.pending !== null) return;
                        let prefix: string | null = (JString.equals1("+", JArrays.get(parameters, 1)) ? JString.valueOf1(this.behaviorField(JArrays.get(parameters, 0))) : ""); if (JThrowable.pending !== null) return;
                        this.variables!.set(jnp(this.target("Object")).gdObject, this.fieldPath(JArrays.get(parameters, 0)), jbox(jstr(prefix) + jstr(this.text(JArrays.get(parameters, 2))))); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                    break;
                case "PlaySound":
                    this.game!.playExtensionSound_1(JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return;
                    return;
                case "SceneVariablePushNumber":
                case "SceneVariableRemoveAt":
                case "GlobalVariableRemoveAt":
                case "GlobalVariablePushString":
                case "PushStringToObjectVariable":
                case "CopyVariableToArgument":
                case "CopyVariableToArgument2":
                case "CopyArgumentToVariable":
                case "CopyArgumentToVariable2":
                case "SetZOrder":
                case "VariableRemoveChild":
                    let operation: string | null = (JString.equals1("CopyArgumentToVariable", type) ? "CopyArgumentToVariable2" : type); if (JThrowable.pending !== null) return;
                    let copyOut: bool = JString.equals1(type, "CopyVariableToArgument") || JString.equals1(type, "CopyVariableToArgument2"); if (JThrowable.pending !== null) return;
                    let operands: StaticArray<string | null> | null = (copyOut ? StaticArray.fromArray<string | null>([JArrays.get(parameters, 0), this.indexedPath(JArrays.get(parameters, 1))]) : parameters); if (JThrowable.pending !== null) return;
                    let instruction: GDInstruction | null = new GDInstruction().jinit_GDInstruction_6(this.scene, this.game, new StaticArray<BasicArrayList | null>(0), operation, false, operands); if (JThrowable.pending !== null) return;
                    instruction!.arguments_!.putAll(this.arguments_); if (JThrowable.pending !== null) return;
                    instruction!.execute_0(); if (JThrowable.pending !== null) return;
                    return;
                case "ResetTimer":
                    this.state!.resetTimer(this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    return;
                case "RemoveTimer":
                    this.state!.removeTimer(this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    return;
                case "ModVarGlobal":
                    this.assign_4(this.game, this.indexedPath(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), JArrays.get(parameters, 2)); if (JThrowable.pending !== null) return;
                    return;
                case "ModVarGlobalTxt":
                    {
                        let path: string | null = this.indexedPath(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                        let before: string | null = (JString.equals1("+", JArrays.get(parameters, 1)) && this.variables!.has(this.game, path) ? JObject.jtoString(this.variables!.get(this.game, path)) : ""); if (JThrowable.pending !== null) return;
                        this.variables!.set(this.game, path, jbox(jstr(before) + jstr(this.text(JArrays.get(parameters, 2))))); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                case "SetGlobalVariableAsBoolean":
                    this.variables!.set(this.game, this.indexedPath(JArrays.get(parameters, 0)), jbox(this.truth(JArrays.get(parameters, 1)))); if (JThrowable.pending !== null) return;
                    return;
                case "ResetObjectTimer":
                    this.state!.resetObjectTimer(this.target(JArrays.get(parameters, 0)), this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    return;
                case "RemoveObjectTimer":
                    this.state!.removeObjectTimer(this.target(JArrays.get(parameters, 0)), this.text(JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    return;
                case "SetReturnBoolean":
                    { const jt = this.truth(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return; this.returned = jt; }; if (JThrowable.pending !== null) return;
                    this.hasReturn = true;
                    return;
                case "SetReturnString":
                    { const jt = this.text(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return; this.returned = jt; }; if (JThrowable.pending !== null) return;
                    this.hasReturn = true;
                    return;
                case "EnableEffect":
                case "SetEffectStringParameter":
                    let effect: GDInstruction | null = new GDInstruction().jinit_GDInstruction_6(this.scene, this.game, new StaticArray<BasicArrayList | null>(0), type, false, parameters); if (JThrowable.pending !== null) return;
                    effect!.arguments_!.putAll(this.arguments_); if (JThrowable.pending !== null) return;
                    effect!.execute_0(); if (JThrowable.pending !== null) return;
                    return;
                case "SetSceneVariableAsBoolean":
                    this.variables!.set(this.scene, this.indexedPath(JArrays.get(parameters, 0)), jbox(this.truth(JArrays.get(parameters, 1)))); if (JThrowable.pending !== null) return;
                    return;
                case "Create":
                    let name: string | null = JArrays.get(parameters, 1); if (JThrowable.pending !== null) return;
                    if (!this.factories!.containsKey(name)) { if (JThrowable.pending !== null) return;
                        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("No creation binding for ") + jstr(name))); return; }
                    } if (JThrowable.pending !== null) return;
                    let created: GDGameLayer | null = jnp(this.factories!.get(name)).create(this.state, JMath.toInt(this.number(JArrays.get(parameters, 2))), JMath.toInt(this.number(JArrays.get(parameters, 3))), this.text(JArrays.get(parameters, 4))); if (JThrowable.pending !== null) return;
                    jnp(this.layers(name)).add1(created); if (JThrowable.pending !== null) return;
                    this.select(name, created); if (JThrowable.pending !== null) return;
                    return;
                case "ChangeWidth":
                case "ChangeHeight":
                    let target: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    let size: i32 = JMath.toInt(this.number(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                    if (!JString.equals1("=", JArrays.get(parameters, 1))) { if (JThrowable.pending !== null) return;
                        { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1(jstr(jstr(type) + jstr(" ")) + jstr(JArrays.get(parameters, 1)))); return; }
                    } if (JThrowable.pending !== null) return;
                    target!.gdObject!.updateSize((JString.equals1(type, "ChangeWidth") ? size : target!.gdObject!.width), (JString.equals1(type, "ChangeHeight") ? size : target!.gdObject!.height)); if (JThrowable.pending !== null) return;
                    target!.updateSize(); if (JThrowable.pending !== null) return;
                    return;
                case "Delete":
                    const jiterable_9 = this.layers(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    const jiterator_9 = jiterable_9!.iterator()!;
                    while (jiterator_9.hasNext()) {
                        let anyType: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_9.next());
                        if (!anyType!.isDestroyed()) { if (JThrowable.pending !== null) return;
                            anyType!.setDestroyed(true); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    jnp(this.layers(JArrays.get(parameters, 0))).clear(); if (JThrowable.pending !== null) return;
                    if (JString.equals1("Object", JArrays.get(parameters, 0)) && this.arguments_!.containsKey("Behavior")) { if (JThrowable.pending !== null) return;
                        this.receiverDeleted = true;
                    } if (JThrowable.pending !== null) return;
                    this.arguments_!.remove(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    return;
                case "TopDownMovementBehavior::SimulateLeftKey":
                case "TopDownMovementBehavior::SimulateRightKey":
                case "TopDownMovementBehavior::SimulateUpKey":
                case "TopDownMovementBehavior::SimulateDownKey":
                    this.state!.topDown!.control(this.target(JArrays.get(parameters, 0)), JString.substring2(type, JString.indexOf1(type, "::Simulate") + 10, JString.length0(type) - 3)); if (JThrowable.pending !== null) return;
                    return;
                case "PlatformBehavior::SimulateRightKey":
                case "PlatformBehavior::SimulateLeftKey":
                    this.state!.platforms!.control(this.target(JArrays.get(parameters, 0)), (JString.endsWith1(type, "RightKey") ? "Right" : "Left")); if (JThrowable.pending !== null) return;
                    return;
                case "PlatformBehavior::MaxSpeed":
                    this.state!.platforms!.setMaximumSpeed(this.target(JArrays.get(parameters, 0)), this.number(JArrays.get(parameters, 3))); if (JThrowable.pending !== null) return;
                    return;
                case "PlatformBehavior::IgnoreDefaultControls":
                    this.state!.platforms!.ignoreControls(this.target(JArrays.get(parameters, 0)), this.truth(JArrays.get(parameters, 2))); if (JThrowable.pending !== null) return;
                    return;
                case "PlatformBehavior::ChangePlatformType":
                    this.state!.platforms!.jumpThrough(this.target(JArrays.get(parameters, 0)), JString.equals1("Jumpthru", this.text(JArrays.get(parameters, 2)))); if (JThrowable.pending !== null) return;
                    return;
                case "SetBooleanObjectVariable":
                case "SetObjectVariableAsBoolean":
                    this.variables!.set(jnp(this.target(JArrays.get(parameters, 0))).gdObject, JArrays.get(parameters, 1), jbox(this.truth(JArrays.get(parameters, 2)))); if (JThrowable.pending !== null) return;
                    return;
                case "SeparateFromObjects":
                    const jiterable_10 = this.layers(JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return;
                    const jiterator_10 = jiterable_10!.iterator()!;
                    while (jiterator_10.hasNext()) {
                        let other: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_10.next());
                        this.separate(this.target(JArrays.get(parameters, 0)), other); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    return;
                case "SetStringObjectVariable":
                    let ownerLayer: GDGameLayer | null = this.target(JArrays.get(parameters, 0)); if (JThrowable.pending !== null) return;
                    let fieldName: string | null = this.indexedPath(JArrays.get(parameters, 1)); if (JThrowable.pending !== null) return;
                    let prefix: string | null = (JString.equals1("+", JArrays.get(parameters, 2)) && this.variables!.has(ownerLayer!.gdObject, fieldName) ? JString.valueOf1(this.variables!.get(ownerLayer!.gdObject, fieldName)) : ""); if (JThrowable.pending !== null) return;
                    this.variables!.set(ownerLayer!.gdObject, fieldName, jbox(jstr(prefix) + jstr(this.text(JArrays.get(parameters, 3))))); if (JThrowable.pending !== null) return;
                    return;
                case "SetNumberObjectVariable":
                case "ModVarObjet":
                    this.assign_4(jnp(this.target(JArrays.get(parameters, 0))).gdObject, JArrays.get(parameters, 1), JArrays.get(parameters, 2), JArrays.get(parameters, 3)); if (JThrowable.pending !== null) return;
                    return;
                default:
                    break;
            } if (JThrowable.pending !== null) return;
            if (JString.startsWith1(type, "PrimitiveDrawing::")) { if (JThrowable.pending !== null) return;
                this.draw(JString.substring1(type, JString.length0("PrimitiveDrawing::")), parameters); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (JString.equals1(type, "Montre") || JString.equals1(type, "Cache") || JString.equals1(type, "Show") || JString.equals1(type, "Hide")) { if (JThrowable.pending !== null) return;
                jnp(this.target(JArrays.get(parameters, 0))).setVisible(JString.equals1(type, "Montre") || JString.equals1(type, "Show")); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let separator: i32 = JString.lastIndexOf1(type, "::"); if (JThrowable.pending !== null) return;
            if (separator > 0) {
                let member: string | null = JString.substring1(type, separator + 2); if (JThrowable.pending !== null) return;
                if (JString.startsWith1(member, "SetProperty") && parameters!.length == 3) { if (JThrowable.pending !== null) return;
                    let behavior: string | null = JString.valueOf1(this.arguments_!.getOrDefault(JArrays.get(parameters, 1), JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    let path: string | null = this.propertyPath(behavior, JString.substring1(member, JString.length0("SetProperty"))); if (JThrowable.pending !== null) return;
                    this.variables!.set(jnp(this.target(JArrays.get(parameters, 0))).gdObject, path, jbox(this.truth(JArrays.get(parameters, 2)))); if (JThrowable.pending !== null) return;
                    return;
                } if (JThrowable.pending !== null) return;
                if (JString.startsWith1(member, "SetProperty") && parameters!.length == 4) { if (JThrowable.pending !== null) return;
                    let behavior: string | null = JString.valueOf1(this.arguments_!.getOrDefault(JArrays.get(parameters, 1), JArrays.get(parameters, 1))); if (JThrowable.pending !== null) return;
                    let path: string | null = this.propertyPath(behavior, JString.substring1(member, JString.length0("SetProperty"))); if (JThrowable.pending !== null) return;
                    let owner: Object | null = jnp(this.target(JArrays.get(parameters, 0))).gdObject; if (JThrowable.pending !== null) return;
                    if ((this.variables!.get(owner, path) instanceof String)) { if (JThrowable.pending !== null) return;
                        this.variables!.set(owner, path, this.text(JArrays.get(parameters, 3))); if (JThrowable.pending !== null) return;
                    } else { if (JThrowable.pending !== null) return;
                        this.assign_4(owner, path, JArrays.get(parameters, 2), JArrays.get(parameters, 3)); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    return;
                } if (JThrowable.pending !== null) return;
                if (parameters!.length >= 4 && JString.equals1(jsnp(JArrays.get(parameters, 2)), "=")) { if (JThrowable.pending !== null) return;
                    let node: GDNode | null = this.game!.extensionNode(jstr(JString.replace2(type, "::", "__")) + jstr("GDNode"), this.registry); if (JThrowable.pending !== null) return;
                    let objects: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>([this, this.target(JArrays.get(parameters, 0)), JArrays.get(parameters, 1), JDouble.valueOf1(this.number(JArrays.get(parameters, 3)))]); if (JThrowable.pending !== null) return;
                    node!.processExtensionParams(objects, new StaticArray<i32>(4), new StaticArray<i64>(4), new StaticArray<f32>(4)); if (JThrowable.pending !== null) return;
                    return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (JString.startsWith1(type, jstr(this.extension) + jstr("::"))) { if (JThrowable.pending !== null) return;
                this.dispatch(type, parameters); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1(jstr("Extension action ") + jstr(type))); return; }
        }
        

        setResult(expression: string | null): void {
            if (JThrowable.pending !== null) return;
            { const jt = this.number(expression); if (JThrowable.pending !== null) return; this.result = jt; }; if (JThrowable.pending !== null) return;
        }
}

