/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// import java.util.Date
// import org.allbinary.game.canvas.GDSceneGlobals
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonSeps
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.TimeDelayHelper

@global export class GDUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GDUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDUtil.jclinitDone = true;
        GDUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDUtil | null = null;
    static get instance(): GDUtil | null {
        GDUtil.jclinit();
        return GDUtil.jv_instance;
    }
    static set instance(value: GDUtil | null) {
        GDUtil.jclinit();
        GDUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDUtil.jv_instance = new GDUtil().jinit_GDUtil_0();
    }
    commonSeps: CommonSeps | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    randomFactory: MyRandomFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    globalsGameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    adaptResolution: bool = false;
    resizeMode: string | null = null;
    resolutionWidth: i32 = 0;
    resolutionHeight: i32 = 0;
    currentSceneName: string | null = null;
    fStringMaker: StringMaker | null = null;

    jfields_GDUtil(): void {
    this.commonSeps = CommonSeps.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.globalsGameTickTimeDelayHelper = new GameTickTimeDelayHelper().jinit_GameTickTimeDelayHelper_1(JSystem.currentTimeMillis());
    this.adaptResolution = false;
    this.resizeMode = "";
    this.resolutionWidth = 0;
    this.resolutionHeight = 0;
    this.currentSceneName = "";
    this.fStringMaker = new StringMaker().jinit_StringMaker_0();
    }

    jinit_GDUtil_0(): GDUtil {
        super.jinit_JObject_0();
        this.jfields_GDUtil();
        return this;
    }
    

    static getInstance(): GDUtil | null {
        return GDUtil.instance;
    }
    

    TimeDelta(): f64 {
        return f64(this.globalsGameTickTimeDelayHelper!.timeDelta) * .001;
    }
    

    setAdaptResolution(enabled: bool, projectWidth: i32, projectHeight: i32): void {
        if (JThrowable.pending !== null) return;
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.adaptResolution = enabled;
    }
    

    setResizeMode(mode: string | null): void {
        if (JThrowable.pending !== null) return;
        this.resizeMode = mode;
    }
    

    mouseInsideCanvas(): bool {
        if (JThrowable.pending !== null) return false;
        let x: i32 = this.MouseX_0(); if (JThrowable.pending !== null) return false;
        let y: i32 = this.MouseY_0(); if (JThrowable.pending !== null) return false;
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton!.getLastHeight();
    }
    

    setResolution(width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }
    

    resetResolution(): void {
        if (JThrowable.pending !== null) return;
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }
    

    ScreenWidth(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.gameTickDisplayInfoSingleton!.getLastWidth();
    }
    

    setCurrentSceneName(name: string | null): void {
        if (JThrowable.pending !== null) return;
        this.currentSceneName = name;
    }
    

    CurrentSceneName(): string | null {
        return this.currentSceneName;
    }
    

    SceneWindowWidth(): i32 {
        if (JThrowable.pending !== null) return 0;
        let physical: i32 = this.gameTickDisplayInfoSingleton!.getLastWidth(); if (JThrowable.pending !== null) return 0;
        let other: i32 = this.gameTickDisplayInfoSingleton!.getLastHeight(); if (JThrowable.pending !== null) return 0;
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (JString.equals1("adaptWidth", this.resizeMode) || (JString.equals1("scaleOuter", this.resizeMode) && (<i64>(physical)) * (<i64>(this.resolutionHeight)) > (<i64>(other)) * (<i64>(this.resolutionWidth))))) { if (JThrowable.pending !== null) return 0;
            return (<i32>((jldiv(<i64>((<i64>(this.resolutionHeight)) * (<i64>(physical))), <i64>((<i64>(other)))))));
        } if (JThrowable.pending !== null) return 0;
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }
    

    getWindowHeightScale(designHeight: i32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        let height: i32 = this.gameTickDisplayInfoSingleton!.getLastHeight(); if (JThrowable.pending !== null) return 0.0;
        return (height > 0 ? ((<f32>(height))) / (<f32>(designHeight)) : (<f32>1.0));
    }
    

    SceneWindowHeight(): i32 {
        if (JThrowable.pending !== null) return 0;
        let physical: i32 = this.gameTickDisplayInfoSingleton!.getLastHeight(); if (JThrowable.pending !== null) return 0;
        let other: i32 = this.gameTickDisplayInfoSingleton!.getLastWidth(); if (JThrowable.pending !== null) return 0;
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (JString.equals1("adaptHeight", this.resizeMode) || (JString.equals1("scaleOuter", this.resizeMode) && (<i64>(physical)) * (<i64>(this.resolutionWidth)) > (<i64>(other)) * (<i64>(this.resolutionHeight))))) { if (JThrowable.pending !== null) return 0;
            return (<i32>((jldiv(<i64>((<i64>(this.resolutionWidth)) * (<i64>(physical))), <i64>((<i64>(other)))))));
        } if (JThrowable.pending !== null) return 0;
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }
    

    createTint(argb: i32): BasicColor | null {
        if (JThrowable.pending !== null) return null;
        return jnp(BasicColorFactory.getInstance()).createInstanceA(argb & (<i32><u32>0xff000000), argb & 0xffffff);
    }
    

    RandomInRange(a: i32, b: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.min(a, b) + this.Random_1_int(JMath.abs(b - a));
    }
    

    CameraBorderLeft_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2("", 0) - this.SceneWindowWidth() / 2;
    }
    

    CameraBorderLeft_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderLeft_2(layer, 0);
    }
    

    CameraBorderTop_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderTop_2(layer, 0);
    }
    

    CameraBorderBottom_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderBottom_2(layer, 0);
    }
    

    CameraZoom(layer: string | null, camera: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (GDSceneGlobals.hasCurrent() ? jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraZoom(layer) : 1.0);
    }
    

    CameraBorderLeft_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2(layer, camera) - this.SceneWindowWidth() / 2;
    }
    

    CameraBorderTop_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraY(layer, camera) - this.SceneWindowHeight() / 2;
    }
    

    CameraBorderRight_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderLeft_2(layer, camera) + this.SceneWindowWidth();
    }
    

    CameraBorderBottom_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderTop_2(layer, camera) + this.SceneWindowHeight();
    }
    

    CameraBorderTop_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraY("", 0) - this.SceneWindowHeight() / 2;
    }
    

    CameraBorderRight_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderLeft_0() + this.SceneWindowWidth();
    }
    

    CameraBorderRight_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let width: i32 = this.SceneWindowWidth(); if (JThrowable.pending !== null) return 0;
        return this.CameraX_2(layer, 0) - width / 2 + width;
    }
    

    CameraBorderBottom_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraBorderTop_0() + this.SceneWindowHeight();
    }
    

    CursorX_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.MouseX_0() + this.CameraBorderLeft_0();
    }
    

    CursorY_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.MouseY_0() + this.CameraBorderTop_0();
    }
    

    CursorX_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.MouseX_0() + this.CameraBorderLeft_2(layer, camera);
    }
    

    CursorY_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.MouseY_0() + this.CameraBorderTop_2(layer, camera);
    }
    

    Random_1_int(range: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.randomFactory!.getAbsoluteNextInt(range + 1);
    }
    

    DistanceBetweenPositions(x: f64, y: f64, otherX: f64, otherY: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let dx: f64 = otherX - x;
        let dy: f64 = otherY - y;
        return JMath.sqrt(dx * dx + dy * dy);
    }
    

    lerp(start: i32, end: i32, fraction: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round((<f64>(start)) + ((<f64>(end)) - (<f64>(start))) * fraction)));
    }
    

    RandomWithStep_3_doubledoubledouble(min_: f64, max_: f64, step: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (max_ <= min_ || step <= 0.0) {
            return min_;
        }
        let intervals: f64 = (max_ - min_) / step; if (JThrowable.pending !== null) return 0.0;
        let choices: f64 = JMath.floor(intervals + JMath.ulp(intervals)) + 1.0; if (JThrowable.pending !== null) return 0.0;
        return JMath.min(max_, min_ + JMath.floor(JMath.random() * choices) * step);
    }
    

    RandomWithStep_3_intintint(min_: i32, max_: i32, step: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (max_ <= min_) {
            return min_;
        }
        let stride: i64 = JMath.max(1, step); if (JThrowable.pending !== null) return 0;
        let choices: i64 = jldiv(<i64>(((<i64>(max_)) - (<i64>(min_)))), <i64>(stride)) + (<i64>1); if (JThrowable.pending !== null) return 0;
        if (choices <= (<i64>(JInteger.MAX_VALUE))) {
            return (<i32>((min_ + this.Random_1_int((<i32>(choices)) - 1) * stride)));
        } if (JThrowable.pending !== null) return 0;
        return (<i32>(((<i64>(min_)) + JMath.toLong((JMath.random() * (<f64>(choices)))) * stride)));
    }
    

    RandomFloat(range: f64): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (range <= 0.0) {
            return (<f32>0.0);
        }
        return this.Random_1_double(range);
    }
    

    Random_1_double(range: f64): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return ((<f32>(this.randomFactory!.getAbsoluteNextInt(JMath.toInt((range * 1000.0)))))) / (<f32>1000.0);
    }
    

    RandomFloatInRange_2_doubledouble(min_: f64, max_: f64): f32 {
        if (JThrowable.pending !== null) return 0.0;
        let next: f64 = (max_ - min_);
        let nextF: f32 = (<f32>(next)) * (<f32>1000.0);
        let nextI: i32 = JMath.roundf(nextF); if (JThrowable.pending !== null) return 0.0;
        let random: i32 = this.randomFactory!.getAbsoluteNextInt(nextI); if (JThrowable.pending !== null) return 0.0;
        let randomF: f32 = (<f32>(random));
        let result: f32 = (<f32>(min_)) + (randomF / (<f32>1000.0)); if (JThrowable.pending !== null) return 0.0;
        return result;
    }
    

    RandomFloatInRange_2_floatfloat(min_: f32, max_: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        let nextF: f32 = (max_ - min_) * (<f32>1000.0);
        let nextI: i32 = JMath.roundf(nextF); if (JThrowable.pending !== null) return 0.0;
        let random: i32 = this.randomFactory!.getAbsoluteNextInt(nextI); if (JThrowable.pending !== null) return 0.0;
        let randomF: f32 = (<f32>(random));
        let result: f32 = min_ + (randomF / (<f32>1000.0)); if (JThrowable.pending !== null) return 0.0;
        return result;
    }
    

    Variable_1_int(value: i32): i32 {
        return value;
    }
    

    Variable_1_float(value: f32): f32 {
        return value;
    }
    

    Variable_1_double(value: f64): f64 {
        return value;
    }
    

    Variable_1_String(value: string | null): string | null {
        return value;
    }
    

    VariableString_1_String(string: string | null): string | null {
        return string;
    }
    

    VariableString_1_Object(anyType: Object | null): string | null {
        if (JThrowable.pending !== null) return null;
        return JObject.jtoString(anyType);
    }
    

    VariableString_1_int(value: i32): i32 {
        return value;
    }
    

    VariableChildCount_1_StringA(array: StaticArray<string | null> | null): i32 {
        return array!.length;
    }
    

    VariableChildCount_1_intA(array: StaticArray<i32> | null): i32 {
        return array!.length;
    }
    

    GlobalVariable_1_String(value: string | null): string | null {
        return value;
    }
    

    GlobalVariable_1_float(value: f32): f32 {
        return value;
    }
    

    GlobalVariable_1_long(value: i64): i64 {
        return value;
    }
    

    GlobalVariable_1_int(value: i32): i32 {
        return value;
    }
    

    GlobalVariableString_1_int(value: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return JInteger.toString1(value);
    }
    

    GlobalVariableString_1_long(value: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(value);
    }
    

    GlobalVariableString_1_String(value: string | null): string | null {
        return value;
    }
    

    GlobalVariableChildCount_1_StringA(array: StaticArray<string | null> | null): i32 {
        return array!.length;
    }
    

    GlobalVariableChildCount_1_intA(array: StaticArray<i32> | null): i32 {
        return array!.length;
    }
    

    GlobalVariableChildCount_1_longA(array: StaticArray<i64> | null): i32 {
        return array!.length;
    }
    

    GlobalVarToJSON_1_String(value: string | null): string | null {
        return value;
    }
    

    GlobalVarToJSON_1_int(value: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return JInteger.toString1(value);
    }
    

    GlobalVarToJSON_1_long(value: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(value);
    }
    

    ToJSONType(value: GDStructure | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return value!.getJSONType();
    }
    

    ToJSON_1_GDStructure(value: GDStructure | null): string | null {
        if (JThrowable.pending !== null) return null;
        return value!.toJSONAsString();
    }
    

    ToJSON_1_String(value: string | null): string | null {
        return value;
    }
    

    ToJSON_1_int(value: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return JInteger.toString1(value);
    }
    

    ToJSON_1_long(value: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(value);
    }
    

    SceneInstancesCount(size: i32): i32 {
        return size;
    }
    

    MouseX_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.gameGlobalsFactory!.point!.getX();
    }
    

    MouseY_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.gameGlobalsFactory!.point!.getY();
    }
    

    MouseX_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let zoom: f64 = (GDSceneGlobals.hasCurrent() ? jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraZoom(layer) : 1.0); if (JThrowable.pending !== null) return 0;
        let offset: i32 = this.MouseX_0() - this.SceneWindowWidth() / 2; if (JThrowable.pending !== null) return 0;
        return this.CameraX_2(layer, camera) + (<i32>(JMath.round((<f64>(offset)) / zoom)));
    }
    

    MouseY_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let zoom: f64 = (GDSceneGlobals.hasCurrent() ? jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraZoom(layer) : 1.0); if (JThrowable.pending !== null) return 0;
        let offset: i32 = this.MouseY_0() - this.SceneWindowHeight() / 2; if (JThrowable.pending !== null) return 0;
        return this.CameraY(layer, camera) + (<i32>(JMath.round((<f64>(offset)) / zoom)));
    }
    

    CameraCenterX_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2("", 0);
    }
    

    CameraCenterY_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraY("", 0);
    }
    

    CameraCenterX_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2(layer, 0);
    }
    

    CameraCenterY_1(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraY(layer, 0);
    }
    

    CameraCenterX_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2(layer, camera);
    }
    

    CameraCenterY_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraY(layer, camera);
    }
    

    CameraX_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraX_2("", 0);
    }
    

    CameraX_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return ((GDSceneGlobals.hasCurrent() ? jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraLeft(layer) : 0)) + this.SceneWindowWidth() / 2;
    }
    

    CameraY(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return ((GDSceneGlobals.hasCurrent() ? jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraTop(layer) : 0)) + this.SceneWindowHeight() / 2;
    }
    

    CameraWidth_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraWidth_2("", 0);
    }
    

    CameraHeight_0(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.CameraHeight_2("", 0);
    }
    

    CameraWidth_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.SceneWindowWidth();
    }
    

    CameraHeight_2(layer: string | null, camera: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.SceneWindowHeight();
    }
    

    TimerElapsedTime(timeDelayHelper: TimeDelayHelper | null): i64 {
        if (JThrowable.pending !== null) return 0;
        return timeDelayHelper!.getElapsed(this.globalsGameTickTimeDelayHelper!.lastStartTime) / 1000;
    }
    

    GetArgumentAsNumber(value: i32): i32 {
        return value;
    }
    

    trunc(value: f64): i32 {
        return JMath.toInt(value);
    }
    

    floor_1_int(value: i32): i32 {
        return value;
    }
    

    floor_1_long(value: i64): f32 {
        return (<f32>(value));
    }
    

    floor_1_float(value: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f32>(JMath.floor((<f64>(value)))));
    }
    

    floor_1_double(value: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.toInt(JMath.floor(value));
    }
    

    mod_2_doubledouble(value: f64, mod: f64): f32 {
        return (<f32>((value % mod)));
    }
    

    mod_2_intint(value: i32, mod: i32): i32 {
        return jirem(<i32>(value), <i32>(mod));
    }
    

    XFromAngleAndDistance(degrees: f64, distance: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return distance * JMath.cos(JMath.toRadians(degrees));
    }
    

    YFromAngleAndDistance(degrees: f64, distance: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return distance * JMath.sin(JMath.toRadians(degrees));
    }
    

    AngleDifference(first: f64, second: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.IEEEremainder(first - second, 360.0);
    }
    

    AngleBetweenPositions(x1: f64, y1: f64, x2: f64, y2: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.toDegrees(JMath.atan2(y2 - y1, x2 - x1));
    }
    

    clamp(value: i32, minimum: i32, maximum: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.min(maximum, JMath.max(minimum, value));
    }
    

    round_1_int(value: i32): i32 {
        return value;
    }
    

    round_1_long(value: i64): i64 {
        return value;
    }
    

    round_1_double(value: f64): i64 {
        if (JThrowable.pending !== null) return 0;
        return JMath.round(value);
    }
    

    round_1_float(value: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f32>(JMath.roundf(value)));
    }
    

    abs_1_int(value: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.abs(value);
    }
    

    abs_1_double(value: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.abs(value);
    }
    

    abs_1_float(value: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.abs(value);
    }
    

    log2(value: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.log((<f64>(value)));
    }
    

    sqrt(value: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.sqrt(value);
    }
    

    sin(angle: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.sin(angle);
    }
    

    cos(angle: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.cos(angle);
    }
    

    min_2_doubledouble(first: f64, second: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.min(first, second);
    }
    

    max_2_doubledouble(first: f64, second: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return JMath.max(first, second);
    }
    

    min_2_intint(min_: i32, max_: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.min(min_, max_);
    }
    

    max_2_intint(min_: i32, max_: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(min_, max_);
    }
    

    ceil(value: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.toInt(JMath.ceil(value));
    }
    

    ToRad(angdeg: f64): f64 {
        return angdeg;
    }
    

    Time(field: string | null): i64 {
        if (JThrowable.pending !== null) return 0;
        let now: JDate | null = new JDate().jinit_JDate_0(); if (JThrowable.pending !== null) return 0;
        switch (field) {
            case "timestamp":
                return now!.getTime();
            case "hour":
                return now!.getHours();
            case "min":
                return now!.getMinutes();
            case "sec":
                return now!.getSeconds();
            case "mday":
                return now!.getDate();
            case "mon":
                return now!.getMonth();
            case "year":
                return now!.getYear();
            case "wday":
                return now!.getDay();
            case "yday":
                return (now!.getTime() - new JDate().jinit_JDate_3(now!.getYear(), 0, 0)!.getTime()) / (<i64>86400000);
            default:
                return (<i64>0);
        } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    TimeFromStart(): i64 {
        if (JThrowable.pending !== null) return 0;
        return this.globalsGameTickTimeDelayHelper!.getTimeFromStart() / 100;
    }
    

    NewLine(): string | null {
        return this.commonSeps!.NEW_LINE;
    }
    

    LastTouchId(): i32 {
        return 0;
    }
    

    LastEndedTouchId(): i32 {
        return 0;
    }
    

    StartedTouchCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.startedTouches();
    }
    

    StartedTouchId(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.startedId(index);
    }
    

    TouchX_1(touchId: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.touchCoordinate(touchId, true);
    }
    

    TouchY_1(touchId: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.touchCoordinate(touchId, false);
    }
    

    TouchX_3(touchId: i32, name: string | null, unknown: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.TouchX_1(touchId) + jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraLeft(name);
    }
    

    TouchY_3(touchId: i32, name: string | null, unknown: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.TouchY_1(touchId) + jnp<GDSceneGlobals | null>(GDSceneGlobals.current()).instructions!.cameraTop(name);
    }
    

    ToNumber(string: string | null): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return JFloat.parseFloat(string);
    }
    

    StrLength(string: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return JString.length0(string);
    }
    

    StrFind(string: string | null, key: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return JString.indexOf1(string, key);
    }
    

    StrReplaceAll(string: string | null, find: string | null, replace: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        return JString.replace2(string, find, replace);
    }
    

    SubStr(string: string | null, startIndex: i32, endIndex: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return JString.substring2(string, startIndex, endIndex);
    }
    

    ToString_1_String(value: string | null): string | null {
        return value;
    }
    

    ToString_1_int(value: i32): string | null {
        if (JThrowable.pending !== null) return null;
        if (this.abs_1_int(value) > 499) { if (JThrowable.pending !== null) return null;
            return JInteger.toString1(value);
        } else { if (JThrowable.pending !== null) return null;
            return this.smallIntegerSingletonFactory!.getString(value);
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    ToString_1_long(value: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(value);
    }
    

    LargeNumberToString_1_long(value: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(value);
    }
    

    LargeNumberToString_1_float(value: f32): string | null {
        if (JThrowable.pending !== null) return null;
        return JLong.toString1(JMath.toLong(value));
    }
    

    ToString_1_float(value: f32): string | null {
        if (JThrowable.pending !== null) return null;
        this.fStringMaker!.delete_(0, this.fStringMaker!.length()); if (JThrowable.pending !== null) return null;
        return JObject.jtoString(this.fStringMaker!.appendfloat(value));
    }
    

    ToNotString(value: i32): i32 {
        return value;
    }
}

