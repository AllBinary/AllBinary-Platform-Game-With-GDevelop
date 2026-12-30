// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Per-emitter history in update frames, independent of render frequency. 
@global export class GDShadowClones extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDShadowClones";
    }
    owner: GDGameLayer | null = null;
    clones: JArrayList | null = null;
    history: JArrayList | null = null;
    head: i32 = 0;

    jfields_GDShadowClones(): void {
    
    this.clones = new JArrayList().jinit_JArrayList_0();
    this.history = new JArrayList().jinit_JArrayList_0();
    this.head = 0;
    }
    

    jinit_GDShadowClones_1(owner: GDGameLayer | null): GDShadowClones {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDShadowClones();
        this.owner = owner;
        return this;
    }
    

    trim(count: i32): void {
        if (JThrowable.pending !== null) return;
        while ((this.clones!.size() > count) && JThrowable.pending === null) {
            let clone: GDGameLayer | null = changetype<GDGameLayer | null>(this.clones!.remove1(this.clones!.size() - 1)); if (JThrowable.pending !== null) return;
            this.owner!.linkedGDGameLayerList!.remove(clone); if (JThrowable.pending !== null) return;
            clone!.linkedGDGameLayerList!.remove(this.owner); if (JThrowable.pending !== null) return;
            if (!clone!.isDestroyed()) { if (JThrowable.pending !== null) return;
                clone!.setDestroyed(true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    expired(): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.owner!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        this.trim(0); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static scale(value: f32, end: f64, ratio: f64, copyScale: bool, copyFlip: bool): f32 {
        if (JThrowable.pending !== null) return 0.0;
        let magnitude: f64 = (end != 1.0 ? JMath.abs(value) * (1.0 - ratio) + end * ratio : (copyScale ? JMath.abs(value) : 1)); if (JThrowable.pending !== null) return 0.0;
        return (<f32>(((copyFlip && value < (<f32>0.0) ? -magnitude : magnitude))));
    }
    

    animate(state: GDInstructionState | null, factory: GDExtensionObjectList | null, count: i32, gap: i32, start: f64, end: f64, targetScale: f64, scaleX: bool, scaleY: bool, angle: bool, animation: bool, frame: bool, horizontal: bool, vertical: bool): void {
        if (JThrowable.pending !== null) return;
        if (count < 0 || gap < 0 || (<i64>(count)) * JMath.max(gap, 1) >= JInteger.MAX_VALUE) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid shadow history size")); return; }
        } if (JThrowable.pending !== null) return;
        let source: GDObject | null = this.owner!.gdObject;
        let size: i32 = count * gap + 1;
        if (this.history!.size() != size) { if (JThrowable.pending !== null) return;
            this.history!.clear(); if (JThrowable.pending !== null) return;
            this.head = 0;
            for (let i: i32 = 0; i < size; i++) {
                let initial: Pose | null = new Pose().jinit_Pose_0(); if (JThrowable.pending !== null) return;
                initial!.read(this.owner); if (JThrowable.pending !== null) return;
                this.history!.add1(initial); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        jnp(this.history!.get(this.head)).read(this.owner); if (JThrowable.pending !== null) return;
        this.trim(count); if (JThrowable.pending !== null) return;
        let lastOpacity: f64 = JMath.max(end, (start - end) / (<f64>((count + 1)))); if (JThrowable.pending !== null) return;
        let lastScale: f64 = JMath.max(targetScale, 1.0 / (<f64>((count + 1)))); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < count; i++) {
            let pose: Pose | null = changetype<Pose | null>(this.history!.get(jirem(<i32>((this.head + size - (i + 1) * gap)), <i32>(size)))); if (JThrowable.pending !== null) return;
            if (this.clones!.size() == i || jnp(this.clones!.get(i)).isDestroyed()) { if (JThrowable.pending !== null) return;
                let next: GDGameLayer | null = factory!.create(state, pose!.x, pose!.y, source!.gdLayerName); if (JThrowable.pending !== null) return;
                if (this.clones!.size() == i) { if (JThrowable.pending !== null) return;
                    this.clones!.add1(next); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    this.owner!.linkedGDGameLayerList!.remove(this.clones!.set2(i, next)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.owner!.linkedGDGameLayerList!.add(next); if (JThrowable.pending !== null) return;
                next!.linkedGDGameLayerList!.add(this.owner); if (JThrowable.pending !== null) return;
                next!.gdObject!.zOrder = source!.zOrder - 1;
                next!.moveDXYZ(0, 0, next!.gdObject!.zOrder - next!.getZP()); if (JThrowable.pending !== null) return;
                state!.updateDepth(next); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let clone: GDGameLayer | null = changetype<GDGameLayer | null>(this.clones!.get(i)); if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = clone!.gdObject;
            let ratio: f64 = ((<f64>(i)) + 1.0) / (<f64>(count)); if (JThrowable.pending !== null) return;
            clone!.setPosition(pose!.x, pose!.y, anyType!.zOrder); if (JThrowable.pending !== null) return;
            anyType!.opacity = (<f32>(((<f64>(source!.opacity)) * (start * (1.0 - ratio) + lastOpacity * ratio))));
            { const jo = anyType; const jt = GDShadowClones.scale(pose!.scaleX, lastScale, ratio, scaleX, horizontal); if (JThrowable.pending !== null) return; jo!.scaleX = jt; }; if (JThrowable.pending !== null) return;
            { const jo = anyType; const jt = GDShadowClones.scale(pose!.scaleY, lastScale, ratio, scaleY, vertical); if (JThrowable.pending !== null) return; jo!.scaleY = jt; }; if (JThrowable.pending !== null) return;
            if (angle) {
                anyType!.setAngle_2(pose!.angle, clone); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (animation && anyType!.setAnimationByIndex(pose!.animation)) { if (JThrowable.pending !== null) return;
                clone!.resetAnimation(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (frame) {
                clone!.pauseAnimation(); if (JThrowable.pending !== null) return;
                clone!.changeFrame(pose!.frame); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            clone!.updateGDObject(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = jirem(<i32>((this.head + 1)), <i32>(size)); if (JThrowable.pending !== null) return; this.head = jt; }; if (JThrowable.pending !== null) return;
    }
}

@global export class Pose extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Pose";
    }
    x: i32 = 0;
    y: i32 = 0;
    angle: i16 = 0;
    scaleX: f32 = 0.0;
    scaleY: f32 = 0.0;
    animation: i32 = 0;
    frame: i32 = 0;

    jfields_Pose(): void {
        this.x = 0;
        this.y = 0;
        this.angle = 0;
        this.scaleX = 0.0;
        this.scaleY = 0.0;
        this.animation = 0;
        this.frame = 0;
    }

    jinit_Pose_0(): Pose {
        super.jinit_JObject_0();
        this.jfields_Pose();
        return this;
    }
        

        read(owner: GDGameLayer | null): void {
            if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = owner!.gdObject;
            { const jt = anyType!.X(); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
            { const jt = anyType!.Y(); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
            { const jt = anyType!.Angle_0(); if (JThrowable.pending !== null) return; this.angle = jt; }; if (JThrowable.pending !== null) return;
            this.scaleX = anyType!.scaleX;
            this.scaleY = anyType!.scaleY;
            this.animation = anyType!.animation;
            { const jt = jnp(owner!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return; this.frame = jt; }; if (JThrowable.pending !== null) return;
        }
}

