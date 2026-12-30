/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layout
// import javax.microedition.lcdui.Graphics
// import org.allbinary.AndroidUtil
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDWorldImage
// import org.allbinary.game.layer.behavior.GDBehavior
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.GraphicsStrings
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.math.NoDecimalTrigTable
// import org.allbinary.math.PositionStrings
// import org.allbinary.string.CommonLabels

@global export class GDObject extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDObject";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDObject.jclinitDone) return;
        const jsaved = JThrowable.take(); GDObject.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDObject.jclinitDone = true;
        GDObject.jclinit_NO_SHARED_FRAME(); if (JThrowable.pending !== null) return;
        GDObject.jclinit_NO_TURRETS(); if (JThrowable.pending !== null) return;
        GDObject.jclinit_NO_PARTS(); if (JThrowable.pending !== null) return;
        GDObject.jclinit_NO_ANIMATION_PARTS(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NO_SHARED_FRAME: StaticArray<GDWorldImage | null> | null = null;
    static get NO_SHARED_FRAME(): StaticArray<GDWorldImage | null> | null {
        GDObject.jclinit();
        return GDObject.jv_NO_SHARED_FRAME;
    }
    static set NO_SHARED_FRAME(value: StaticArray<GDWorldImage | null> | null) {
        GDObject.jclinit();
        GDObject.jv_NO_SHARED_FRAME = value;
    }
    static jclinit_NO_SHARED_FRAME(): void {
        GDObject.jv_NO_SHARED_FRAME = new StaticArray<GDWorldImage | null>(0);
    }
    @lazy static jv_NO_TURRETS: StaticArray<GDTurret | null> | null = null;
    static get NO_TURRETS(): StaticArray<GDTurret | null> | null {
        GDObject.jclinit();
        return GDObject.jv_NO_TURRETS;
    }
    static set NO_TURRETS(value: StaticArray<GDTurret | null> | null) {
        GDObject.jclinit();
        GDObject.jv_NO_TURRETS = value;
    }
    static jclinit_NO_TURRETS(): void {
        GDObject.jv_NO_TURRETS = new StaticArray<GDTurret | null>(0);
    }
    @lazy static jv_NO_PARTS: StaticArray<StaticArray<f64> | null> | null = null;
    static get NO_PARTS(): StaticArray<StaticArray<f64> | null> | null {
        GDObject.jclinit();
        return GDObject.jv_NO_PARTS;
    }
    static set NO_PARTS(value: StaticArray<StaticArray<f64> | null> | null) {
        GDObject.jclinit();
        GDObject.jv_NO_PARTS = value;
    }
    static jclinit_NO_PARTS(): void {
        GDObject.jv_NO_PARTS = new StaticArray<StaticArray<f64> | null>(0);
    }
    @lazy static jv_NO_ANIMATION_PARTS: StaticArray<StaticArray<StaticArray<f64> | null> | null> | null = null;
    static get NO_ANIMATION_PARTS(): StaticArray<StaticArray<StaticArray<f64> | null> | null> | null {
        GDObject.jclinit();
        return GDObject.jv_NO_ANIMATION_PARTS;
    }
    static set NO_ANIMATION_PARTS(value: StaticArray<StaticArray<StaticArray<f64> | null> | null> | null) {
        GDObject.jclinit();
        GDObject.jv_NO_ANIMATION_PARTS = value;
    }
    static jclinit_NO_ANIMATION_PARTS(): void {
        GDObject.jv_NO_ANIMATION_PARTS = new StaticArray<StaticArray<StaticArray<f64> | null> | null>(0);
    }
    logUtil: LogUtil | null = null;
    noDecimalTrigTable: NoDecimalTrigTable | null = null;
    initialVariables: GDInitialVariables | null = null;
    name: string | null = null;
    type: string | null = null;
    behaviorArray: StaticArray<GDBehavior | null> | null = null;
    isBehaviorEnabledArray: StaticArray<bool> | null = null;
    hasBehaviorArray: StaticArray<bool> | null = null;
    offsetBehavior: BaseOffsetBehavior | null = null;
    xP: i32 = 0;
    yP: i32 = 0;
    zOrder: i32 = 0;
    placementDepthBase: i32 = 0;
    gdLayerName: string | null = null;
    sharedFrame: StaticArray<GDWorldImage | null> | null = null;
    rotationP: f32 = 0.0;
    rotationZP: f32 = 0.0;
    angleP: i16 = 0;
    movement_angle: i32 = 0;
    scaleX: f32 = 0.0;
    scaleY: f32 = 0.0;
    initScaleX: f32 = 0.0;
    initScaleY: f32 = 0.0;
    customScale: f32 = 0.0;
    maskAnchorX: f64 = 0.0;
    maskAnchorY: f64 = 0.0;
    animation: i32 = 0;
    video: GDVideoTimeline | null = null;
    turrets: StaticArray<GDTurret | null> | null = null;
    timeScale: f32 = 0.0;
    animationMixingDuration: f32 = 0.0;
    opacity: f32 = 0.0;
    basicColor: BasicColor | null = null;
    widthAtInitialScale: i32 = 0;
    heightAtInitialScale: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    halfWidth: i32 = 0;
    halfHeight: i32 = 0;
    updateSinceSetAngle: bool = false;
    forceAngle: i32 = 0;
    remainderX: f64 = 0.0;
    remainderY: f64 = 0.0;
    centeredParts: StaticArray<StaticArray<f64> | null> | null = null;
    animationParts: StaticArray<StaticArray<StaticArray<f64> | null> | null> | null = null;
    orbitSurface: bool = false;
    boxOriginX: f64 = 0.0;
    boxOriginY: f64 = 0.0;
    centerAtOrigin: bool = false;
    offsetX: f32 = 0.0;
    offsetY: f32 = 0.0;

    jfields_GDObject(): void {
    this.logUtil = LogUtil.getInstance();
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    this.initialVariables = GDInitialVariables.getInstance();
    
    
    this.behaviorArray = new StaticArray<GDBehavior | null>(jnp<GDBehaviorUtil | null>(GDBehaviorUtil.getInstance()).MAX);
    this.isBehaviorEnabledArray = new StaticArray<bool>(10);
    this.hasBehaviorArray = new StaticArray<bool>(10);
    this.offsetBehavior = null;
    this.xP = 0;
    this.yP = 0;
    this.zOrder = 0;
    this.placementDepthBase = 0;
    this.gdLayerName = "";
    this.sharedFrame = GDObject.NO_SHARED_FRAME;
    this.rotationP = 0.0;
    this.rotationZP = 0.0;
    this.angleP = 0;
    this.movement_angle = 0;
    this.scaleX = (<f32>1.0);
    this.scaleY = (<f32>1.0);
    this.initScaleX = (<f32>1.0);
    this.initScaleY = (<f32>1.0);
    this.customScale = (<f32>1.0);
    this.maskAnchorX = 0.0;
    this.maskAnchorY = 0.0;
    this.animation = 0;
    this.video = GDVideoTimeline.EMPTY;
    this.turrets = GDObject.NO_TURRETS;
    this.timeScale = (<f32>1.0);
    this.animationMixingDuration = 0.0;
    this.opacity = (<f32>255.0);
    this.basicColor = jnp(BasicColorFactory.getInstance()).NULL_COLOR;
    this.widthAtInitialScale = 0;
    this.heightAtInitialScale = 0;
    this.width = 0;
    this.height = 0;
    this.halfWidth = 0;
    this.halfHeight = 0;
    this.updateSinceSetAngle = false;
    this.forceAngle = 0;
    this.remainderX = 0.0;
    this.remainderY = 0.0;
    this.centeredParts = GDObject.NO_PARTS;
    this.animationParts = GDObject.NO_ANIMATION_PARTS;
    this.orbitSurface = false;
    this.boxOriginX = 0.0;
    this.boxOriginY = 0.0;
    this.centerAtOrigin = false;
    this.offsetX = jnp<GDConfig | null>(GDConfig.getInstance()).getInverseScale();
    this.offsetY = (<f32>1.00);
    }
    

    configureTurret(name: string | null, minimum: f64, maximum: f64, speedMax: f64, acceleration: f64, deceleration: f64, rotate: bool): void {
        if (JThrowable.pending !== null) return;
        let configured: StaticArray<GDTurret | null> | null = new StaticArray<GDTurret | null>(this.turrets!.length + 1);
        JSystem.arraycopy(this.turrets, 0, configured, 0, this.turrets!.length); if (JThrowable.pending !== null) return;
        JArrays.put(configured, this.turrets!.length, new GDTurret().jinit_GDTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)); if (JThrowable.pending !== null) return;
        this.turrets = configured;
    }
    

    turret(name: string | null): GDTurret | null {
        if (JThrowable.pending !== null) return null;
        const jiterable_1 = this.turrets;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let turret: GDTurret | null = jiterable_1![jindex_1];
            if (JString.equals1(turret!.name, name)) { if (JThrowable.pending !== null) return null;
                return turret;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unknown turret ") + jstr(name))); return null; }
        return null;
    }
    

    configureClip(frames: i32, strip: i32, rate: f64, loop: bool, volume: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = new GDVideoTimeline().jinit_GDVideoTimeline_5(frames, strip, rate, loop, volume); if (JThrowable.pending !== null) return; this.video = jt; }; if (JThrowable.pending !== null) return;
    }
    

    jinit_GDObject_4(width: i32, height: i32, name: string | null, type: string | null): GDObject {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDObject();
        this.name = name;
        this.type = type;
        this.updateSize(width, height); if (JThrowable.pending !== null) return this;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return this;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return this;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return this;
            { const jt = BaseOffsetBehavior.getInstance(); if (JThrowable.pending !== null) return this; this.offsetBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = OffsetBehavior.getInstance(); if (JThrowable.pending !== null) return this; this.offsetBehavior = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
    

    set_4_Stringdoubledoubleint(unknown: string | null, x: f64, y: f64, zOrder: i32): void {
        if (JThrowable.pending !== null) return;
        this.set_4_Stringintintint(unknown, JMath.toInt(x), JMath.toInt(y), zOrder); if (JThrowable.pending !== null) return;
    }
    

    set_4_Stringintintint(unknown: string | null, x: i32, y: i32, zOrder: i32): void {
        if (JThrowable.pending !== null) return;
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    

    updateScale(scaleX: f32, scaleY: f32): void {
        if (JThrowable.pending !== null) return;
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(JMath.toInt(((<f32>(this.width)) * scaleX)), JMath.toInt(((<f32>(this.height)) * scaleY))); if (JThrowable.pending !== null) return;
    }
    

    updateSize(width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.width = width;
        this.height = height;
        this.halfWidth = width / 2; if (JThrowable.pending !== null) return;
        this.halfHeight = height / 2; if (JThrowable.pending !== null) return;
    }
    

    hasEffect(name: string | null): bool {
        return false;
    }
    

    usesMultipleDirections(): bool {
        return false;
    }
    

    Direction(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.directionOrAngle();
    }
    

    Animation(): i32 {
        return this.animation;
    }
    

    directionOrAngle(): i32 {
        if (JThrowable.pending !== null) return 0;
        let angle: i32 = (<i32>(this.Angle_0())); if (JThrowable.pending !== null) return 0;
        if (this.usesMultipleDirections()) { if (JThrowable.pending !== null) return 0;
            let normalized: i32 = ((angle % 360) + 360) % 360; if (JThrowable.pending !== null) return 0;
            return ((normalized + 22) / 45) % 8;
        } if (JThrowable.pending !== null) return 0;
        return angle;
    }
    

    ForceAngle(): i32 {
        return this.forceAngle;
    }
    

    animationFrameCount(): i32 {
        return 0;
    }
    

    setAnimationByIndex(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.setAnimation(this.getAnimationFromIndex(index));
    }
    

    getAnimationFromIndex(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return jnp(StringUtil.getInstance()).EMPTY_STRING;
    }
    

    getAnimation(animationName: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
    

    setAnimation(animationName: string | null): bool {
        return false;
    }
    

    Width(graphicsCanBeNull: Graphics | null): i32 {
        return this.width;
    }
    

    Height(graphicsCanBeNull: Graphics | null): i32 {
        return this.height;
    }
    

    addX(change: f64): void {
        if (JThrowable.pending !== null) return;
        this.remainderX += change;
        let delta: i32 = (<i32>(JMath.round(this.remainderX))); if (JThrowable.pending !== null) return;
        this.remainderX -= (<f64>(delta));
        this.xP += delta;
    }
    

    setX_1_double(x: f64): void {
        if (JThrowable.pending !== null) return;
        this.setX_1_int(JMath.toInt(x)); if (JThrowable.pending !== null) return;
    }
    

    setX_1_int(x: i32): void {
        if (JThrowable.pending !== null) return;
        this.xP = x;
    }
    

    addY(change: f64): void {
        if (JThrowable.pending !== null) return;
        this.remainderY += change;
        let delta: i32 = (<i32>(JMath.round(this.remainderY))); if (JThrowable.pending !== null) return;
        this.remainderY -= (<f64>(delta));
        this.yP += delta;
    }
    

    setY_1_double(y: f64): void {
        if (JThrowable.pending !== null) return;
        this.setY_1_int(JMath.toInt(y)); if (JThrowable.pending !== null) return;
    }
    

    setY_1_int(y: i32): void {
        if (JThrowable.pending !== null) return;
        this.yP = y;
    }
    

    X(): i32 {
        return this.xP;
    }
    

    Y(): i32 {
        return this.yP;
    }
    

    AngleToObject(other: GDObject | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.AngleToPosition(other!.CenterX(), other!.CenterY());
    }
    

    AngleToPosition(x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(JMath.toDegrees(JMath.atan2(y - this.CenterY(), x - this.CenterX())))));
    }
    

    BoundingBoxLeft(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.X();
    }
    

    BoundingBoxBottom(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.Y2();
    }
    

    BoundingBoxTop(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.Y();
    }
    

    XFromAngleAndDistance(degrees: f64, distance: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f64>((<f64>(this.CenterX())))) + distance * JMath.cos(JMath.toRadians(degrees));
    }
    

    YFromAngleAndDistance(degrees: f64, distance: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f64>((<f64>(this.CenterY())))) + distance * JMath.sin(JMath.toRadians(degrees));
    }
    

    BoundingBoxCenterX(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CenterX();
    }
    

    BoundingBoxCenterY(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CenterY();
    }
    

    BoundingBoxRight(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.X2();
    }
    

    ScaleX(): f32 {
        return this.scaleX;
    }
    

    ScaleY(): f32 {
        return this.scaleY;
    }
    

    collisionParts(): StaticArray<StaticArray<f64> | null> | null {
        return (this.animation >= 0 && this.animation < this.animationParts!.length ? JArrays.get(this.animationParts, this.animation) : this.centeredParts);
    }
    

    intersectsCenteredParts(box: GDObject | null): bool {
        if (JThrowable.pending !== null) return false;
        if (this.scaleX == (<f32>0.0) || this.scaleY == (<f32>0.0)) {
            return false;
        }
        let cx: f64 = (box!.X() + (<f64>(box!.width)) * 0.5 - box!.boxOriginX * JMath.abs(box!.scaleX) - this.X()) / this.scaleX; if (JThrowable.pending !== null) return false;
        let cy: f64 = (box!.Y() + (<f64>(box!.height)) * 0.5 - box!.boxOriginY * JMath.abs(box!.scaleY) - this.Y()) / this.scaleY; if (JThrowable.pending !== null) return false;
        let halfWidth: f64 = JMath.abs((<f64>(box!.width)) * 0.5 / this.scaleX); if (JThrowable.pending !== null) return false;
        let halfHeight: f64 = JMath.abs((<f64>(box!.height)) * 0.5 / this.scaleY); if (JThrowable.pending !== null) return false;
        const jiterable_2 = this.collisionParts(); if (JThrowable.pending !== null) return false;
        for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
            let vertices: StaticArray<f64> | null = jiterable_2![jindex_2];
            let separated: bool = false;
            for (let edge: i32 = -4; edge < vertices!.length; edge += 2) {
                let next: i32 = (edge + 2 == vertices!.length ? 0 : edge + 2);
                let nx: f64 = (edge < 0 ? ((edge == -4 ? 1 : 0)) : JArrays.get(vertices, next + 1) - JArrays.get(vertices, edge + 1)); if (JThrowable.pending !== null) return false;
                let ny: f64 = (edge < 0 ? ((edge == -2 ? 1 : 0)) : JArrays.get(vertices, edge) - JArrays.get(vertices, next)); if (JThrowable.pending !== null) return false;
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                let radius: f64 = halfWidth * JMath.abs(nx) + halfHeight * JMath.abs(ny); if (JThrowable.pending !== null) return false;
                let min_: f64 = JDouble.POSITIVE_INFINITY;
                let max_: f64 = JDouble.NEGATIVE_INFINITY;
                for (let point: i32 = 0; point < vertices!.length; point += 2) {
                    let distance: f64 = (JArrays.get(vertices, point) - cx) * nx + (JArrays.get(vertices, point + 1) - cy) * ny; if (JThrowable.pending !== null) return false;
                    { const jt = JMath.min(min_, distance); if (JThrowable.pending !== null) return false; min_ = jt; }; if (JThrowable.pending !== null) return false;
                    { const jt = JMath.max(max_, distance); if (JThrowable.pending !== null) return false; max_ = jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                if (min_ > radius || max_ < -radius) {
                    separated = true;
                    break;
                }
            } if (JThrowable.pending !== null) return false;
            if (!separated) {
                return true;
            }
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    rotateAboutOrigin(originX: f64, originY: f64): void {
        if (JThrowable.pending !== null) return;
        this.centerAtOrigin = true;
        let radians: f64 = JMath.toRadians(this.Angle_0()); if (JThrowable.pending !== null) return;
        let cosine: f64 = JMath.cos(radians); if (JThrowable.pending !== null) return;
        let sine: f64 = JMath.sin(radians); if (JThrowable.pending !== null) return;
        let x: f64 = (<f64>(this.width)) * 0.5 - originX;
        let y: f64 = (<f64>(this.height)) * 0.5 - originY;
        this.boxOriginX = (<f64>(this.width)) * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = (<f64>(this.height)) * 0.5 - (x * sine + y * cosine);
    }
    

    CenterX(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (this.centerAtOrigin ? this.X() : this.X() + this.width / 2 - JMath.toInt(((<f64>(this.width)) * this.maskAnchorX)));
    }
    

    CenterY(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (this.centerAtOrigin ? this.Y() : this.Y() + this.height / 2 - JMath.toInt(((<f64>(this.height)) * this.maskAnchorY)));
    }
    

    X2(): i32 {
        return this.xP + this.width;
    }
    

    Y2(): i32 {
        return this.yP + this.height;
    }
    

    PointX(point: GPoint | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let adjustedAngle: i32 = (<i32>(this.angleP));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        let x: i32 = (<i32>((this.noDecimalTrigTable!.cos(adjustedAngle) * (point!.getX() - this.halfWidth - (this.halfWidth / 2))))) / this.noDecimalTrigTable!.SCALE; if (JThrowable.pending !== null) return 0;
        return (<i32>(((<f32>(this.xP)) + ((<f32>(x)) * this.offsetX) + (<f32>(this.offsetBehavior!.PointX(this.halfWidth))))));
    }
    

    PointY(point: GPoint | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let adjustedAngle: i32 = (<i32>(this.angleP));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (point!.getX() > this.halfWidth) { if (JThrowable.pending !== null) return 0;
            let y: i32 = (<i32>((this.noDecimalTrigTable!.sin(adjustedAngle) * (point!.getY() - (this.halfHeight / 2))))) / this.noDecimalTrigTable!.SCALE; if (JThrowable.pending !== null) return 0;
            return (<i32>(((<f32>(this.yP)) + ((<f32>(y)) * this.offsetY) + (<f32>(this.offsetBehavior!.PointY(this.halfHeight))))));
        } else { if (JThrowable.pending !== null) return 0;
            let y: i32 = (<i32>((this.noDecimalTrigTable!.sin(adjustedAngle) * -(point!.getY() - (this.halfHeight / 2))))) / this.noDecimalTrigTable!.SCALE; if (JThrowable.pending !== null) return 0;
            return (<i32>(((<f32>(this.yP)) + ((<f32>(y)) * this.offsetY) + (<f32>(this.offsetBehavior!.PointY(this.halfHeight))))));
        } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    setAngle_1(angle: i16): void {
        if (JThrowable.pending !== null) return;
        this.angleP = angle;
    }
    

    setAngle_2(angle: i16, gameLayer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.updateSinceSetAngle = false;
        let adjustedAngle: i16 = angle;
        while ((<i32>(adjustedAngle)) > 359) {
            adjustedAngle = (<i16>((<i32>(adjustedAngle)) - 360));
        }
        while ((<i32>(adjustedAngle)) < 0) {
            adjustedAngle = (<i16>((<i32>(adjustedAngle)) + 360));
        }
        let change: i16 = (<i16>(((<i32>(adjustedAngle)) - this.angleP)));
        this.angleP = adjustedAngle;
        gameLayer!.setRotation(change); if (JThrowable.pending !== null) return;
    }
    

    Angle_1(gameLayer: GDGameLayer | null): i16 {
        return this.angleP;
    }
    

    Angle_0(): i16 {
        return this.angleP;
    }
    

    Variable_1_int(value: i32): i32 {
        return value;
    }
    

    Variable_1_float(value: f32): f32 {
        return value;
    }
    

    VariableChildCount_1_intA(array: StaticArray<i32> | null): i32 {
        return array!.length;
    }
    

    VariableChildCount_1_StringA(array: StaticArray<string | null> | null): i32 {
        return array!.length;
    }
    

    ObjectName(): string | null {
        return this.name;
    }
    

    reset(): void {
    }
    

    getBehavior(index: i32): GDBehavior | null {
        return changetype<GDBehavior | null>(JArrays.get(this.behaviorArray, index));
    }
    

    toShortString(): string | null {
        if (JThrowable.pending !== null) return null;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return null;
        let gdObjectStrings: GDObjectStrings | null = GDObjectStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let positionStrings: PositionStrings | null = PositionStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let commonLabels: CommonLabels | null = CommonLabels.getInstance(); if (JThrowable.pending !== null) return null;
        let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return null;
        return JObject.jtoString(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(stringBuilder!.append(gdObjectStrings!.GDOBJECT)).append(jnp(CommonSeps.getInstance()).COLON)).append(this.name)).append(commonSeps!.SPACE)).append(positionStrings!.X_LABEL)).appendint(this.xP)).append(positionStrings!.Y_LABEL)).appendint(this.yP)).append(commonLabels!.WIDTH_LABEL)).appendint(this.width)).append(commonLabels!.HEIGHT_LABEL)).appendint(this.height));
    }
    

    toString(): string | null {
        if (JThrowable.pending !== null) return null;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return null;
        let graphicsStrings: GraphicsStrings | null = GraphicsStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let positionStrings: PositionStrings | null = PositionStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let commonLabels: CommonLabels | null = CommonLabels.getInstance(); if (JThrowable.pending !== null) return null;
        let gdObjectStrings: GDObjectStrings | null = GDObjectStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return null;
        return JObject.jtoString(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(jnp(stringBuilder!.append(gdObjectStrings!.GDOBJECT)).append(jnp(CommonSeps.getInstance()).COLON)).append(this.name)).appendint(this.hashCode())).append(commonSeps!.SPACE)).append(positionStrings!.X_LABEL)).appendint(this.xP)).append(positionStrings!.Y_LABEL)).appendint(this.yP)).append(commonSeps!.SPACE)).append(positionStrings!.Z_LABEL)).appendint(this.zOrder)).append(commonSeps!.SPACE)).append(commonLabels!.WIDTH_LABEL)).appendint(this.width)).append(commonSeps!.SPACE)).append(commonLabels!.HEIGHT_LABEL)).appendint(this.height)).append(commonSeps!.SPACE)).append(commonLabels!.WIDTH_LABEL)).appendint(this.halfWidth)).append(commonSeps!.SPACE)).append(commonLabels!.HEIGHT_LABEL)).appendint(this.halfHeight)).append(commonSeps!.SPACE)).append(graphicsStrings!.ANIMATION)).appendint(this.animation)).append(commonSeps!.SPACE)).append(graphicsStrings!.ANGLE)).append(commonSeps!.COLON)).appendint((<i32>(this.angleP)))).append(commonSeps!.SPACE)).append(graphicsStrings!.MOVEMENT_ANGLE)).append(commonSeps!.COLON)).appendint(this.movement_angle)).append(commonSeps!.SPACE)).append(graphicsStrings!.ROTATION)).append(commonSeps!.COLON)).appendfloat(this.rotationP)).append(commonSeps!.SPACE)).append(graphicsStrings!.OPACITY)).append(commonSeps!.COLON)).appendfloat(this.opacity));
    }
}

