// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashSet
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Updates position relative to the layer's current position, including camera scrolling. 
@global export class GDPositionTweens extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPositionTweens";
    }
    lockObject: Object | null = null;
    active: JArrayList | null = null;
    sceneTransitions: JArrayList | null = null;
    cameraTransitions: JArrayList | null = null;
    completed: JWeakHashMap | null = null;

    jfields_GDPositionTweens(): void {
    this.lockObject = new JObject();
    this.active = new JArrayList().jinit_JArrayList_0();
    this.sceneTransitions = new JArrayList().jinit_JArrayList_0();
    this.cameraTransitions = new JArrayList().jinit_JArrayList_0();
    this.completed = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_GDPositionTweens_0(): GDPositionTweens {
        super.jinit_JObject_0();
        this.jfields_GDPositionTweens();
        return this;
    }
    

    static eased(t: f64, easing: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let progress: f64 = 0.0;
        if (JString.equals1("swingFrom", easing) || JString.equals1("easeInBack", easing)) { if (JThrowable.pending !== null) return 0.0;
            progress = t * t * (2.70158 * t - 1.70158);
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("swingTo", easing) || JString.equals1("easeOutBack", easing)) { if (JThrowable.pending !== null) return 0.0;
            let u: f64 = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("bouncePast", easing)) { if (JThrowable.pending !== null) return 0.0;
            let center: f64 = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625))); if (JThrowable.pending !== null) return 0.0;
            let distance: f64 = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeOutQuad", easing)) { if (JThrowable.pending !== null) return 0.0;
            progress = t * (2.0 - t);
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeInOutQuad", easing)) { if (JThrowable.pending !== null) return 0.0;
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeInOutCubic", easing)) { if (JThrowable.pending !== null) return 0.0;
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeInOutSine", easing)) { if (JThrowable.pending !== null) return 0.0;
            { const jt = (1.0 - JMath.cos(t * JMath.PI)) / 2.0; if (JThrowable.pending !== null) return 0.0; progress = jt; }; if (JThrowable.pending !== null) return 0.0;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeOutSine", easing)) { if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.sin(t * JMath.PI / 2.0); if (JThrowable.pending !== null) return 0.0; progress = jt; }; if (JThrowable.pending !== null) return 0.0;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeOutExpo", easing)) { if (JThrowable.pending !== null) return 0.0;
            { const jt = (t >= 1.0 ? 1 : 1.0 - JMath.pow(2, (<f64>(-10)) * t)); if (JThrowable.pending !== null) return 0.0; progress = jt; }; if (JThrowable.pending !== null) return 0.0;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeOutCubic", easing)) { if (JThrowable.pending !== null) return 0.0;
            let inverse: f64 = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeInCirc", easing)) { if (JThrowable.pending !== null) return 0.0;
            { const jt = 1.0 - JMath.sqrt(JMath.max(0, 1.0 - t * t)); if (JThrowable.pending !== null) return 0.0; progress = jt; }; if (JThrowable.pending !== null) return 0.0;
        } else { if (JThrowable.pending !== null) return 0.0; if (JString.equals1("easeInCubic", easing)) { if (JThrowable.pending !== null) return 0.0;
            progress = t * t * t;
        } else { if (JThrowable.pending !== null) return 0.0;
            progress = t;
        } } } } } } } } } } } } if (JThrowable.pending !== null) return 0.0;
        return progress;
    }
    

    startCamera(state: GDInstructionState | null, name: string | null, layer: string | null, x: f64, y: f64, easing: string | null, duration: i64): void {
        if (JThrowable.pending !== null) return;
        {
            for (let i: i32 = this.cameraTransitions!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
                let prior: CameraTransition | null = changetype<CameraTransition | null>(this.cameraTransitions!.get(i)); if (JThrowable.pending !== null) return;
                if (JString.equals1(prior!.name, name) || JObject.jequals(prior!.layer, layer)) { if (JThrowable.pending !== null) return;
                    this.cameraTransitions!.remove1(i); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let camera: CameraTransition | null = new CameraTransition().jinit_CameraTransition_7(state, name, layer, x, y, easing, duration); if (JThrowable.pending !== null) return;
            if (!camera!.update(camera!.start)) { if (JThrowable.pending !== null) return;
                this.cameraTransitions!.add1(camera); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
    

    startSceneVariable(scene: GDSceneGlobals | null, variables: GDInstructionVariables | null, name: string | null, path: string | null, target: f64, easing: string | null, start: i64, duration: i64): void {
        if (JThrowable.pending !== null) return;
        {
            for (let index: i32 = this.sceneTransitions!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                if (JString.equals1(jnp(this.sceneTransitions!.get(index)).name, name)) { if (JThrowable.pending !== null) return;
                    this.sceneTransitions!.remove1(index); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let transition: SceneTransition | null = new SceneTransition().jinit_SceneTransition_8(scene, variables, name, path, target, easing, start, duration); if (JThrowable.pending !== null) return;
            if (!transition!.update(start)) { if (JThrowable.pending !== null) return;
                this.sceneTransitions!.add1(transition); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
    

    startVariable(layer: GDGameLayer | null, name: string | null, path: string | null, variables: GDInstructionVariables | null, target: f64, easing: string | null, start: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        this.schedule(new VariableTransition().jinit_VariableTransition_9(layer, name, path, variables, target, easing, start, duration, destroy)); if (JThrowable.pending !== null) return;
    }
    

    stop(layer: GDGameLayer | null, name: string | null, finish: bool): void {
        if (JThrowable.pending !== null) return;
        {
            for (let index: i32 = this.active!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                let item: Transition | null = changetype<Transition | null>(this.active!.get(index)); if (JThrowable.pending !== null) return;
                if (item!.layer == layer && JString.equals1(item!.name, name)) { if (JThrowable.pending !== null) return;
                    this.active!.remove1(index); if (JThrowable.pending !== null) return;
                    if (finish && item!.update(item!.start + item!.duration)) { if (JThrowable.pending !== null) return;
                        this.complete(item); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        {
            this.active!.clear(); if (JThrowable.pending !== null) return;
            this.sceneTransitions!.clear(); if (JThrowable.pending !== null) return;
            this.cameraTransitions!.clear(); if (JThrowable.pending !== null) return;
            this.completed!.clear(); if (JThrowable.pending !== null) return;
        }
    }
    

    finished(layer: GDGameLayer | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        {
            return this.completed!.containsKey(layer!.gdObject) && jnp(this.completed!.get(layer!.gdObject)).contains(name);
        }
        return false;
    }
    

    complete(transition: Transition | null): void {
        if (JThrowable.pending !== null) return;
        if (transition!.layer!.gdObject != transition!.owner || transition!.layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            this.completed!.remove1(transition!.owner); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.completed!.containsKey(transition!.layer!.gdObject)) { if (JThrowable.pending !== null) return;
            this.completed!.put(transition!.layer!.gdObject, new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        jnp(this.completed!.get(transition!.layer!.gdObject)).add(transition!.name); if (JThrowable.pending !== null) return;
    }
    

    progress(layer: GDGameLayer | null, name: string | null, now: i64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        {
            const jiterable_1 = this.active;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let item: Transition | null = changetype<Transition | null>(jiterator_1.next());
                if (item!.layer == layer && item!.owner == layer!.gdObject && JString.equals1(item!.name, name)) { if (JThrowable.pending !== null) return 0.0;
                    return item!.progress(now);
                } if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            return (this.finished(layer, name) ? 1.0 : 0.0);
        }
        return 0.0;
    }
    

    playing(layer: GDGameLayer | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        {
            const jiterable_2 = this.active;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let item: Transition | null = changetype<Transition | null>(jiterator_2.next());
                if (item!.layer == layer && item!.owner == layer!.gdObject && JString.equals1(item!.name, name)) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        return false;
    }
    

    start(layer: GDGameLayer | null, name: string | null, horizontal: bool, target: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        this.schedule(new Transition().jinit_Transition_8(layer, name, horizontal, target, easing, now, duration, destroy)); if (JThrowable.pending !== null) return;
    }
    

    startSize(layer: GDGameLayer | null, name: string | null, width: bool, target: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        let item: Transition | null = new Transition().jinit_Transition_8(layer, name, width, target, easing, now, duration, destroy); if (JThrowable.pending !== null) return;
        item!.resizing = true;
        item!.initialSize = (width ? layer!.gdObject!.width : layer!.gdObject!.height);
        item!.distance = target - (<f64>(item!.initialSize));
        this.schedule(item); if (JThrowable.pending !== null) return;
    }
    

    startOpacity(layer: GDGameLayer | null, name: string | null, target: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        let transition: Transition | null = new Transition().jinit_Transition_8(layer, name, true, layer!.getXP(), easing, now, duration, destroy); if (JThrowable.pending !== null) return;
        transition!.alpha = true;
        transition!.initialOpacity = layer!.gdObject!.opacity;
        { const jo = transition; const jt = JMath.max(0, JMath.min(255, target)) - transition!.initialOpacity; if (JThrowable.pending !== null) return; jo!.distance = jt; }; if (JThrowable.pending !== null) return;
        this.schedule(transition); if (JThrowable.pending !== null) return;
    }
    

    startScale(layer: GDGameLayer | null, name: string | null, x: f64, y: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        let transition: Transition | null = new Transition().jinit_Transition_8(layer, name, true, layer!.getXP(), easing, now, duration, destroy); if (JThrowable.pending !== null) return;
        transition!.scaling = true;
        transition!.initialScaleX = layer!.gdObject!.scaleX;
        transition!.initialScaleY = layer!.gdObject!.scaleY;
        transition!.distance = x - transition!.initialScaleX;
        transition!.otherDistance = y - transition!.initialScaleY;
        layer!.setScalable(); if (JThrowable.pending !== null) return;
        this.schedule(transition); if (JThrowable.pending !== null) return;
    }
    

    startAngle(layer: GDGameLayer | null, name: string | null, target: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        let transition: Transition | null = new Transition().jinit_Transition_8(layer, name, true, layer!.getXP(), easing, now, duration, destroy); if (JThrowable.pending !== null) return;
        transition!.angular = true;
        { const jo = transition; const jt = layer!.gdObject!.Angle_0(); if (JThrowable.pending !== null) return; jo!.initialAngle = jt; }; if (JThrowable.pending !== null) return;
        transition!.distance = target - (<f64>(transition!.initialAngle));
        this.schedule(transition); if (JThrowable.pending !== null) return;
    }
    

    startPosition(layer: GDGameLayer | null, name: string | null, x: f64, y: f64, easing: string | null, now: i64, duration: i64, destroy: bool): void {
        if (JThrowable.pending !== null) return;
        let transition: Transition | null = new Transition().jinit_Transition_8(layer, name, true, x, easing, now, duration, destroy); if (JThrowable.pending !== null) return;
        { const jo = transition; const jt = y - layer!.getYP(); if (JThrowable.pending !== null) return; jo!.otherDistance = jt; }; if (JThrowable.pending !== null) return;
        this.schedule(transition); if (JThrowable.pending !== null) return;
    }
    

    schedule(next: Transition | null): void {
        if (JThrowable.pending !== null) return;
        {
            for (let index: i32 = this.active!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                let item: Transition | null = changetype<Transition | null>(this.active!.get(index)); if (JThrowable.pending !== null) return;
                if (item!.layer == next!.layer && JString.equals1(item!.name, next!.name)) { if (JThrowable.pending !== null) return;
                    this.active!.remove1(index); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.completed!.containsKey(next!.layer!.gdObject)) { if (JThrowable.pending !== null) return;
                jnp(this.completed!.get(next!.layer!.gdObject)).remove(next!.name); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (next!.update(next!.start)) { if (JThrowable.pending !== null) return;
                this.complete(next); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                this.active!.add1(next); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
    

    update(now: i64): void {
        if (JThrowable.pending !== null) return;
        {
            for (let index: i32 = this.cameraTransitions!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                if (jnp(this.cameraTransitions!.get(index)).update(now)) { if (JThrowable.pending !== null) return;
                    this.cameraTransitions!.remove1(index); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            for (let index: i32 = this.sceneTransitions!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                if (jnp(this.sceneTransitions!.get(index)).update(now)) { if (JThrowable.pending !== null) return;
                    this.sceneTransitions!.remove1(index); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            for (let index: i32 = this.active!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
                let transition: Transition | null = changetype<Transition | null>(this.active!.get(index)); if (JThrowable.pending !== null) return;
                if (transition!.update(now)) { if (JThrowable.pending !== null) return;
                    this.active!.remove1(index); if (JThrowable.pending !== null) return;
                    this.complete(transition); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
    }
}

@global export class CameraTransition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.CameraTransition";
    }
    state: GDInstructionState | null = null;
    name: string | null = null;
    layer: string | null = null;
    easing: string | null = null;
    fromX: i32 = 0;
    fromY: i32 = 0;
    toX: f64 = 0.0;
    toY: f64 = 0.0;
    start: i64 = 0;
    duration: i64 = 0;

    jfields_CameraTransition(): void {
        
        
        
        
        
        
        
        
        
        
    }
        

        jinit_CameraTransition_7(state: GDInstructionState | null, name: string | null, layer: string | null, x: f64, y: f64, easing: string | null, duration: i64): CameraTransition {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_CameraTransition();
            this.state = state;
            this.name = name;
            this.layer = layer;
            this.easing = easing;
            { const jt = state!.cameraLeft(layer); if (JThrowable.pending !== null) return this; this.fromX = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = state!.cameraTop(layer); if (JThrowable.pending !== null) return this; this.fromY = jt; }; if (JThrowable.pending !== null) return this;
            this.toX = x;
            this.toY = y;
            { const jt = state!.sceneTime(); if (JThrowable.pending !== null) return this; this.start = jt; }; if (JThrowable.pending !== null) return this;
            this.duration = duration;
            return this;
        }
        

        update(now: i64): bool {
            if (JThrowable.pending !== null) return false;
            let t: f64 = (this.duration <= (<i64>0) ? 1 : JMath.max(0, JMath.min(1, (<f64>((now - this.start))) / (<f64>(this.duration))))); if (JThrowable.pending !== null) return false;
            let progress: f64 = (t >= 1.0 ? 1 : GDPositionTweens.eased(t, this.easing)); if (JThrowable.pending !== null) return false;
            this.state!.centerWorldView(this.layer, (<i32>(JMath.round((<f64>(this.fromX)) + (this.toX - (<f64>(this.fromX))) * progress))), (<i32>(JMath.round((<f64>(this.fromY)) + (this.toY - (<f64>(this.fromY))) * progress)))); if (JThrowable.pending !== null) return false;
            return t >= 1.0;
        }
}

@global export class SceneTransition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.SceneTransition";
    }
    scene: GDSceneGlobals | null = null;
    variables: GDInstructionVariables | null = null;
    name: string | null = null;
    path: string | null = null;
    easing: string | null = null;
    initial: f64 = 0.0;
    target: f64 = 0.0;
    start: i64 = 0;
    duration: i64 = 0;

    jfields_SceneTransition(): void {
        
        
        
        
        
        
        
        
        
    }
        

        jinit_SceneTransition_8(scene: GDSceneGlobals | null, variables: GDInstructionVariables | null, name: string | null, path: string | null, target: f64, easing: string | null, start: i64, duration: i64): SceneTransition {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_SceneTransition();
            this.scene = scene;
            this.variables = variables;
            this.name = name;
            this.path = path;
            this.target = target;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            let value: Object | null = variables!.get(scene, path); if (JThrowable.pending !== null) return this;
            { const jt = ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.doubleValue() : 0); if (JThrowable.pending !== null) return this; this.initial = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        update(now: i64): bool {
            if (JThrowable.pending !== null) return false;
            let t: f64 = (this.duration <= (<i64>0) ? 1 : JMath.min(1, JMath.max(0, (<f64>((now - this.start))) / (<f64>(this.duration))))); if (JThrowable.pending !== null) return false;
            let value: f64 = (t >= 1.0 ? this.target : this.initial + (this.target - this.initial) * GDPositionTweens.eased(t, this.easing)); if (JThrowable.pending !== null) return false;
            this.variables!.set(this.scene, this.path, jbox(value)); if (JThrowable.pending !== null) return false;
            return t >= 1.0;
        }
}

@global export class Transition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Transition";
    }
    layer: GDGameLayer | null = null;
    owner: GDObject | null = null;
    name: string | null = null;
    horizontal: bool = false;
    distance: f64 = 0.0;
    angular: bool = false;
    resizing: bool = false;
    scaling: bool = false;
    initialScaleX: f32 = 0.0;
    initialScaleY: f32 = 0.0;
    initialSize: i32 = 0;
    alpha: bool = false;
    initialOpacity: f32 = 0.0;
    initialAngle: i32 = 0;
    easing: string | null = null;
    start: i64 = 0;
    duration: i64 = 0;
    destroy: bool = false;
    advanced: i32 = 0;
    otherDistance: f64 = 0.0;
    otherAdvanced: i32 = 0;

    jfields_Transition(): void {
        
        
        
        
        
        this.angular = false;
        this.resizing = false;
        this.scaling = false;
        this.initialScaleX = 0.0;
        this.initialScaleY = 0.0;
        this.initialSize = 0;
        this.alpha = false;
        this.initialOpacity = 0.0;
        this.initialAngle = 0;
        
        
        
        
        this.advanced = 0;
        this.otherDistance = 0.0;
        this.otherAdvanced = 0;
    }
        

        jinit_Transition_8(layer: GDGameLayer | null, name: string | null, horizontal: bool, target: f64, easing: string | null, start: i64, duration: i64, destroy: bool): Transition {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Transition();
            this.layer = layer;
            this.owner = layer!.gdObject;
            this.name = name;
            this.horizontal = horizontal;
            { const jt = target - ((horizontal ? layer!.getXP() : layer!.getYP())); if (JThrowable.pending !== null) return this; this.distance = jt; }; if (JThrowable.pending !== null) return this;
            this.easing = easing;
            this.start = start;
            this.duration = duration;
            this.destroy = destroy;
            return this;
        }
        

        progress(now: i64): f64 {
            if (JThrowable.pending !== null) return 0.0;
            return (this.duration <= (<i64>0) ? 1.0 : JMath.max(0, JMath.min(1, (<f64>((now - this.start))) / (<f64>(this.duration)))));
        }
        

        update(now: i64): bool {
            if (JThrowable.pending !== null) return false;
            if (this.layer!.gdObject != this.owner || JString.isDestroyed0(this.layer)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            let t: f64 = this.progress(now); if (JThrowable.pending !== null) return false;
            this.apply(GDPositionTweens.eased(t, this.easing)); if (JThrowable.pending !== null) return false;
            if (t >= 1.0 && this.destroy) {
                JString.setDestroyed1(this.layer, true); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return t >= 1.0;
        }
        

        apply(progress: f64): void {
            if (JThrowable.pending !== null) return;
            let amount: i32 = (<i32>(JMath.round(this.distance * progress))); if (JThrowable.pending !== null) return;
            let delta: i32 = amount - this.advanced;
            this.advanced = amount;
            let otherAmount: i32 = (<i32>(JMath.round(this.otherDistance * progress))); if (JThrowable.pending !== null) return;
            let otherDelta: i32 = otherAmount - this.otherAdvanced;
            this.otherAdvanced = otherAmount;
            if (this.scaling) {
                this.owner!.scaleX = (<f32>(((<f64>(this.initialScaleX)) + this.distance * progress)));
                this.owner!.scaleY = (<f32>(((<f64>(this.initialScaleY)) + this.otherDistance * progress)));
                JString.updateGDObject1(this.layer, 0); if (JThrowable.pending !== null) return;
            } else if (this.resizing) {
                let dimension: i32 = JMath.max(0, this.initialSize + amount); if (JThrowable.pending !== null) return;
                this.layer!.gdObject!.updateSize((this.horizontal ? dimension : this.layer!.gdObject!.width), (this.horizontal ? this.layer!.gdObject!.height : dimension)); if (JThrowable.pending !== null) return;
                JString.updateSize0(this.layer); if (JThrowable.pending !== null) return;
            } else if (this.alpha) {
                this.layer!.gdObject!.opacity = (<f32>(((<f64>(this.initialOpacity)) + this.distance * progress)));
                JString.updateGDObject1(this.layer, 0); if (JThrowable.pending !== null) return;
            } else if (this.angular) {
                if (delta != 0) {
                    this.layer!.gdObject!.setAngle_2((<i16>((this.initialAngle + amount))), this.layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if (delta != 0 || otherDelta != 0) {
                JString.setPosition3(this.layer, JString.getXP0(this.layer) + ((this.horizontal ? delta : otherDelta)), JString.getYP0(this.layer) + ((this.horizontal ? otherDelta : delta)), JString.getZP0(this.layer)); if (JThrowable.pending !== null) return;
                JString.updateGDObject1(this.layer, 0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

@global export class VariableTransition extends Transition {

    jclassName(): string {
        return "org.allbinary.game.canvas.VariableTransition";
    }
    variables: GDInstructionVariables | null = null;
    path: string | null = null;
    initial: f64 = 0.0;
    target: f64 = 0.0;

    jfields_VariableTransition(): void {
        
        
        
        
    }
        

        jinit_VariableTransition_9(layer: GDGameLayer | null, name: string | null, path: string | null, variables: GDInstructionVariables | null, target: f64, easing: string | null, start: i64, duration: i64, destroy: bool): VariableTransition {
            if (JThrowable.pending !== null) return this;
            super.jinit_Transition_8(layer, name, true, layer!.getXP(), easing, start, duration, destroy);
            this.jfields_VariableTransition(); if (JThrowable.pending !== null) return this;
            this.variables = variables;
            this.path = path;
            this.target = target;
            let value: Object | null = variables!.get(this.owner, path); if (JThrowable.pending !== null) return this;
            { const jt = ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.doubleValue() : 0.0); if (JThrowable.pending !== null) return this; this.initial = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        apply(progress: f64): void {
            if (JThrowable.pending !== null) return;
            this.variables!.set(this.owner, this.path, jbox((progress == 1.0 ? this.target : this.initial + (this.target - this.initial) * progress))); if (JThrowable.pending !== null) return;
        }
}

