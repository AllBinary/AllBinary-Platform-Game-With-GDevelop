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
package org.allbinary.game.layout;

import jre.util.Date;
import org.allbinary.game.canvas.GDSceneGlobals;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.TimeDelayHelper;
using StringTools;
using jre.lang.JavaStringMethods;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDUtil;
    private static function get_instance() : GDUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDUtil
    #else
    private static final instance : GDUtil = new GDUtil()
    #end
    ;
    public static function getInstance() : GDUtil {
        return GDUtil.instance;
    }

    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final randomFactory : MyRandomFactory = MyRandomFactory.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    public final globalsGameTickTimeDelayHelper : GameTickTimeDelayHelper = new GameTickTimeDelayHelper(haxe.Int64.fromFloat(Date.now().getTime()));
    public function TimeDelta() : Float {
        return jre.lang.JavaNumber.toFloat(this.globalsGameTickTimeDelayHelper.timeDelta) *.001;
    }

    private var adaptResolution : Bool = false;
    private var resizeMode : String = "";
    public function setAdaptResolution(enabled : Bool, projectWidth : Int, projectHeight : Int) : Void {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }

    public function setResizeMode(mode : String) : Void {
        this.resizeMode = mode;
    }

    public function mouseInsideCanvas() : Bool {
        final x : Int = this.MouseX();
        final y : Int = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }

    private var resolutionWidth : Int = 0;
    private var resolutionHeight : Int = 0;
    public function setResolution(width : Int, height : Int) : Void {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }

    public function resetResolution() : Void {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }

    public function ScreenWidth() : Int {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    private var currentSceneName : String = "";
    public function setCurrentSceneName(name : String) : Void {
        this.currentSceneName = name;
    }

    public function CurrentSceneName() : String {
        return this.currentSceneName;
    }

    public function SceneWindowWidth() : Int {
        final physical : Int = this.gameTickDisplayInfoSingleton.getLastWidth();
        final other : Int = this.gameTickDisplayInfoSingleton.getLastHeight();
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" == this.resizeMode) || (("scaleOuter" == this.resizeMode) && haxe.Int64.ofInt(physical) * haxe.Int64.ofInt(this.resolutionHeight) > haxe.Int64.ofInt(other) * haxe.Int64.ofInt(this.resolutionWidth)))) {
            return ((jre.lang.JavaMath.ldiv(haxe.Int64.ofInt(this.resolutionHeight) * haxe.Int64.ofInt(physical), haxe.Int64.ofInt(other)))).low;
        }
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }

    public function getWindowHeightScale(designHeight : Int) : Float {
        final height : Int = this.gameTickDisplayInfoSingleton.getLastHeight();
        return (height > 0 ? (height) / designHeight : 1.0);
    }

    public function SceneWindowHeight() : Int {
        final physical : Int = this.gameTickDisplayInfoSingleton.getLastHeight();
        final other : Int = this.gameTickDisplayInfoSingleton.getLastWidth();
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" == this.resizeMode) || (("scaleOuter" == this.resizeMode) && haxe.Int64.ofInt(physical) * haxe.Int64.ofInt(this.resolutionWidth) > haxe.Int64.ofInt(other) * haxe.Int64.ofInt(this.resolutionHeight)))) {
            return ((jre.lang.JavaMath.ldiv(haxe.Int64.ofInt(this.resolutionWidth) * haxe.Int64.ofInt(physical), haxe.Int64.ofInt(other)))).low;
        }
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }

    public function createTint(argb : Int) : BasicColor {
        return BasicColorFactory.getInstance().createInstanceA(argb & 0xff000000, argb & 0xffffff);
    }

    public function RandomInRange(a : Int, b : Int) : Int {
        return jre.lang.JavaNumber.toInt(jre.lang.JavaMath.imin(a, b) + this.Random(jre.lang.JavaMath.iabs(b - a)));
    }

    public function CameraBorderLeft(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraBorderLeft_();
        }
        if (args.length == 1) {
            return this.CameraBorderLeft_String(args[0]);
        }
        if (args.length == 2) {
            return this.CameraBorderLeft_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraBorderLeft");
    }

    public function CameraBorderLeft_() : Int {
        return jre.lang.JavaNumber.toInt(this.CameraX_String_int("", 0) - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowWidth() / 2)));
    }

    public function CameraBorderLeft_String(layer : String) : Int {
        return this.CameraBorderLeft_String_int(layer, 0);
    }

    public function CameraBorderTop(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.CameraBorderTop_String(args[0]);
        }
        if (args.length == 2) {
            return this.CameraBorderTop_String_int(args[0], args[1]);
        }
        if (args.length == 0) {
            return this.CameraBorderTop_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraBorderTop");
    }

    public function CameraBorderTop_String(layer : String) : Int {
        return this.CameraBorderTop_String_int(layer, 0);
    }

    public function CameraBorderBottom(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.CameraBorderBottom_String(args[0]);
        }
        if (args.length == 2) {
            return this.CameraBorderBottom_String_int(args[0], args[1]);
        }
        if (args.length == 0) {
            return this.CameraBorderBottom_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraBorderBottom");
    }

    public function CameraBorderBottom_String(layer : String) : Int {
        return this.CameraBorderBottom_String_int(layer, 0);
    }

    public function CameraZoom(layer : String, camera : Int) : Float {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
    }

    public function CameraBorderLeft_String_int(layer : String, camera : Int) : Int {
        return jre.lang.JavaNumber.toInt(this.CameraX_String_int(layer, camera) - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowWidth() / 2)));
    }

    public function CameraBorderTop_String_int(layer : String, camera : Int) : Int {
        return jre.lang.JavaNumber.toInt(this.CameraY(layer, camera) - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowHeight() / 2)));
    }

    public function CameraBorderRight(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.CameraBorderRight_String_int(args[0], args[1]);
        }
        if (args.length == 0) {
            return this.CameraBorderRight_();
        }
        if (args.length == 1) {
            return this.CameraBorderRight_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraBorderRight");
    }

    public function CameraBorderRight_String_int(layer : String, camera : Int) : Int {
        return this.CameraBorderLeft_String_int(layer, camera) + this.SceneWindowWidth();
    }

    public function CameraBorderBottom_String_int(layer : String, camera : Int) : Int {
        return this.CameraBorderTop_String_int(layer, camera) + this.SceneWindowHeight();
    }

    public function CameraBorderTop_() : Int {
        return jre.lang.JavaNumber.toInt(this.CameraY("", 0) - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowHeight() / 2)));
    }

    public function CameraBorderRight_() : Int {
        return this.CameraBorderLeft() + this.SceneWindowWidth();
    }

    public function CameraBorderRight_String(layer : String) : Int {
        final width : Int = this.SceneWindowWidth();
        return jre.lang.JavaNumber.toInt(this.CameraX_String_int(layer, 0) - Std.int(width / 2)) + width;
    }

    public function CameraBorderBottom_() : Int {
        return this.CameraBorderTop() + this.SceneWindowHeight();
    }

    public function CursorX(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CursorX_();
        }
        if (args.length == 2) {
            return this.CursorX_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CursorX");
    }

    public function CursorX_() : Int {
        return this.MouseX() + this.CameraBorderLeft();
    }

    public function CursorY(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CursorY_();
        }
        if (args.length == 2) {
            return this.CursorY_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CursorY");
    }

    public function CursorY_() : Int {
        return this.MouseY() + this.CameraBorderTop();
    }

    public function CursorX_String_int(layer : String, camera : Int) : Int {
        return this.MouseX() + this.CameraBorderLeft_String_int(layer, camera);
    }

    public function CursorY_String_int(layer : String, camera : Int) : Int {
        return this.MouseY() + this.CameraBorderTop_String_int(layer, camera);
    }

    public function Random(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.Random_int(args[0]);
        }
        if (args.length == 1) {
            return this.Random_double(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: Random");
    }

    public function Random_int(range : Int) : Int {
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }

    public function DistanceBetweenPositions(x : Float, y : Float, otherX : Float, otherY : Float) : Float {
        final dx : Float = otherX - x;
        final dy : Float = otherY - y;
        return Math.sqrt(dx * dx + dy * dy);
    }

    public function lerp(start : Int, end : Int, fraction : Float) : Int {
        return (jre.lang.JavaMath.roundD(start + (end - start) * fraction)).low;
    }

    public function RandomWithStep(...args : Dynamic) : Dynamic {
        if (args.length == 3 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float) && Std.isOfType(args[2], Float)) {
            return this.RandomWithStep_double_double_double(args[0], args[1], args[2]);
        }
        if (args.length == 3) {
            return this.RandomWithStep_int_int_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: RandomWithStep");
    }

    public function RandomWithStep_double_double_double(min : Float, max : Float, step : Float) : Float {
        if (max <= min || step <= 0.0) {
            return min;
        }
        final intervals : Float = (max - min) / step;
        final choices : Float = Math.ffloor(intervals + jre.lang.JavaMath.ulp(intervals)
            ) + 1.0;
        return jre.lang.JavaMath.dmin(max, min + Math.ffloor(Math.random() * choices) * step);
    }

    public function RandomWithStep_int_int_int(min : Int, max : Int, step : Int) : Int {
        if (max <= min) {
            return min;
        }
        final stride : haxe.Int64 = jre.lang.JavaMath.imax(1, step);
        final choices : haxe.Int64 = jre.lang.JavaMath.ldiv((haxe.Int64.ofInt(max) - haxe.Int64.ofInt(min)), stride) + 1;
        if (choices <= Integer.MAX_VALUE) {
            return jre.lang.JavaNumber.toInt((min + this.Random_int((choices).low - 1) * stride));
        }
        return ((haxe.Int64.ofInt(min) + jre.lang.JavaMath.d2l((Math.random()* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(choices)))) * stride)).low;
    }

    public function RandomFloat(range : Float) : Float {
        if (range <= 0.0) {
            return 0.0;
        }
        return jre.lang.JavaNumber.toFloat(this.Random_double(range));
    }

    public function Random_double(range : Float) : Float {
        return (jre.lang.JavaNumber.toFloat(this.randomFactory.getAbsoluteNextInt(jre.lang.JavaMath.d2i((range * 1000.0))))) / 1000.0;
    }

    public function RandomFloatInRange(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float)) {
            return this.RandomFloatInRange_double_double(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.RandomFloatInRange_float_float(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: RandomFloatInRange");
    }

    public function RandomFloatInRange_double_double(min : Float, max : Float) : Float {
        final next : Float = (max - min);
        final nextF : Float = next * 1000.0;
        final nextI : Int = jre.lang.JavaMath.roundF(nextF);
        final random : Int = this.randomFactory.getAbsoluteNextInt(nextI);
        final randomF : Float = random;
        final result : Float = min + (randomF / 1000.0);
        return result;
    }

    public function RandomFloatInRange_float_float(min : Float, max : Float) : Float {
        final nextF : Float = (max - min) * 1000.0;
        final nextI : Int = jre.lang.JavaMath.roundF(nextF);
        final random : Int = this.randomFactory.getAbsoluteNextInt(nextI);
        final randomF : Float = random;
        final result : Float = min + (randomF / 1000.0);
        return result;
    }

    public function Variable(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.Variable_int(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.Variable_float(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.Variable_double(args[0]);
        }
        if (args.length == 1) {
            return this.Variable_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: Variable");
    }

    public function Variable_int(value : Int) : Int {
        return value;
    }

    public function Variable_float(value : Float) : Float {
        return value;
    }

    public function Variable_double(value : Float) : Float {
        return value;
    }

    public function Variable_String(value : String) : String {
        return value;
    }

    public function VariableString(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.VariableString_String(args[0]);
        }
        if (args.length == 1) {
            return this.VariableString_Any(args[0]);
        }
        if (args.length == 1) {
            return this.VariableString_int(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: VariableString");
    }

    public function VariableString_String(string : String) : String {
        return string;
    }

    public function VariableString_Any(anyType : Any) : String {
        return Std.string(anyType);
    }

    public function VariableString_int(value : Int) : Int {
        return value;
    }

    public function VariableChildCount(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.VariableChildCount_StringArray(args[0]);
        }
        if (args.length == 1) {
            return this.VariableChildCount_intArray(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: VariableChildCount");
    }

    public function VariableChildCount_StringArray(array : haxe.ds.Vector<String>) : Int {
        return array.length;
    }

    public function VariableChildCount_intArray(array : haxe.ds.Vector<Int>) : Int {
        return array.length;
    }

    public function GlobalVariable(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.GlobalVariable_String(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.GlobalVariable_float(args[0]);
        }
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.GlobalVariable_long(args[0]);
        }
        if (args.length == 1) {
            return this.GlobalVariable_int(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: GlobalVariable");
    }

    public function GlobalVariable_String(value : String) : String {
        return value;
    }

    public function GlobalVariable_float(value : Float) : Float {
        return value;
    }

    public function GlobalVariable_long(value : haxe.Int64) : haxe.Int64 {
        return value;
    }

    public function GlobalVariable_int(value : Int) : Int {
        return value;
    }

    public function GlobalVariableString(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.GlobalVariableString_int(args[0]);
        }
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.GlobalVariableString_long(args[0]);
        }
        if (args.length == 1) {
            return this.GlobalVariableString_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: GlobalVariableString");
    }

    public function GlobalVariableString_int(value : Int) : String {
        return Std.string(value);
    }

    public function GlobalVariableString_long(value : haxe.Int64) : String {
        return Std.string(value);
    }

    public function GlobalVariableString_String(value : String) : String {
        return value;
    }

    public function GlobalVariableChildCount(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.GlobalVariableChildCount_StringArray(args[0]);
        }
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.GlobalVariableChildCount_intArray(args[0]);
        }
        if (args.length == 1) {
            return this.GlobalVariableChildCount_longArray(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: GlobalVariableChildCount");
    }

    public function GlobalVariableChildCount_StringArray(array : haxe.ds.Vector<String>) : Int {
        return array.length;
    }

    public function GlobalVariableChildCount_intArray(array : haxe.ds.Vector<Int>) : Int {
        return array.length;
    }

    public function GlobalVariableChildCount_longArray(array : haxe.ds.Vector<haxe.Int64>) : Int {
        return array.length;
    }

    public function GlobalVarToJSON(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.GlobalVarToJSON_String(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.GlobalVarToJSON_int(args[0]);
        }
        if (args.length == 1) {
            return this.GlobalVarToJSON_long(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: GlobalVarToJSON");
    }

    public function GlobalVarToJSON_String(value : String) : String {
        return value;
    }

    public function GlobalVarToJSON_int(value : Int) : String {
        return Std.string(value);
    }

    public function GlobalVarToJSON_long(value : haxe.Int64) : String {
        return Std.string(value);
    }

    public function ToJSONType(value : GDStructure) : Int {
        return value.getJSONType();
    }

    public function ToJSON(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], GDStructure))) {
            return this.ToJSON_GDStructure(args[0]);
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.ToJSON_String(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.ToJSON_int(args[0]);
        }
        if (args.length == 1) {
            return this.ToJSON_long(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: ToJSON");
    }

    public function ToJSON_GDStructure(value : GDStructure) : String {
        return value.toJSONAsString();
    }

    public function ToJSON_String(value : String) : String {
        return value;
    }

    public function ToJSON_int(value : Int) : String {
        return Std.string(value);
    }

    public function ToJSON_long(value : haxe.Int64) : String {
        return Std.string(value);
    }

    public function SceneInstancesCount(size : Int) : Int {
        return size;
    }

    public function MouseX(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.MouseX_();
        }
        if (args.length == 2) {
            return this.MouseX_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: MouseX");
    }

    public function MouseX_() : Int {
        return this.gameGlobalsFactory.point.getX();
    }

    public function MouseY(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.MouseY_();
        }
        if (args.length == 2) {
            return this.MouseY_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: MouseY");
    }

    public function MouseY_() : Int {
        return this.gameGlobalsFactory.point.getY();
    }

    public function MouseX_String_int(layer : String, camera : Int) : Int {
        final zoom : Float = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        final offset : Int = jre.lang.JavaNumber.toInt(this.MouseX() - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowWidth() / 2)));
        return this.CameraX_String_int(layer, camera) + (jre.lang.JavaMath.roundD(offset / zoom)).low;
    }

    public function MouseY_String_int(layer : String, camera : Int) : Int {
        final zoom : Float = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        final offset : Int = jre.lang.JavaNumber.toInt(this.MouseY() - jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowHeight() / 2)));
        return this.CameraY(layer, camera) + (jre.lang.JavaMath.roundD(offset / zoom)).low;
    }

    public function CameraCenterX(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraCenterX_();
        }
        if (args.length == 1) {
            return this.CameraCenterX_String(args[0]);
        }
        if (args.length == 2) {
            return this.CameraCenterX_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraCenterX");
    }

    public function CameraCenterX_() : Int {
        return this.CameraX_String_int("", 0);
    }

    public function CameraCenterY(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraCenterY_();
        }
        if (args.length == 1) {
            return this.CameraCenterY_String(args[0]);
        }
        if (args.length == 2) {
            return this.CameraCenterY_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraCenterY");
    }

    public function CameraCenterY_() : Int {
        return this.CameraY("", 0);
    }

    public function CameraCenterX_String(layer : String) : Int {
        return this.CameraX_String_int(layer, 0);
    }

    public function CameraCenterY_String(layer : String) : Int {
        return this.CameraY(layer, 0);
    }

    public function CameraCenterX_String_int(layer : String, camera : Int) : Int {
        return this.CameraX_String_int(layer, camera);
    }

    public function CameraCenterY_String_int(layer : String, camera : Int) : Int {
        return this.CameraY(layer, camera);
    }

    public function CameraX(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraX_();
        }
        if (args.length == 2) {
            return this.CameraX_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraX");
    }

    public function CameraX_() : Int {
        return this.CameraX_String_int("", 0);
    }

    public function CameraX_String_int(layer : String, camera : Int) : Int {
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowWidth() / 2));
    }

    public function CameraY(layer : String, camera : Int) : Int {
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + jre.lang.JavaNumber.toInt(Std.int(this.SceneWindowHeight() / 2));
    }

    public function CameraWidth(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraWidth_();
        }
        if (args.length == 2) {
            return this.CameraWidth_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraWidth");
    }

    public function CameraWidth_() : Int {
        return this.CameraWidth_String_int("", 0);
    }

    public function CameraHeight(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.CameraHeight_();
        }
        if (args.length == 2) {
            return this.CameraHeight_String_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: CameraHeight");
    }

    public function CameraHeight_() : Int {
        return this.CameraHeight_String_int("", 0);
    }

    public function CameraWidth_String_int(layer : String, camera : Int) : Int {
        return this.SceneWindowWidth();
    }

    public function CameraHeight_String_int(layer : String, camera : Int) : Int {
        return this.SceneWindowHeight();
    }

    public function TimerElapsedTime(timeDelayHelper : TimeDelayHelper) : haxe.Int64 {
        return jre.lang.JavaNumber.divide(timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime), 1000);
    }

    public function GetArgumentAsNumber(value : Int) : Int {
        return value;
    }

    public function trunc(value : Float) : Int {
        return jre.lang.JavaMath.d2i(value);
    }

    public function floor(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.floor_int(args[0]);
        }
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.floor_long(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.floor_float(args[0]);
        }
        if (args.length == 1) {
            return this.floor_double(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: floor");
    }

    public function floor_int(value : Int) : Int {
        return value;
    }

    public function floor_long(value : haxe.Int64) : Float {
        return jre.lang.JavaNumber.toFloat(value);
    }

    public function floor_float(value : Float) : Float {
        return Math.ffloor(jre.lang.JavaNumber.f2d(value));
    }

    public function floor_double(value : Float) : Int {
        return jre.lang.JavaMath.d2i(Math.ffloor(value));
    }

    public function mod(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float)) {
            return this.mod_double_double(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.mod_int_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: mod");
    }

    public function mod_double_double(value : Float, mod : Float) : Float {
        return (value % mod);
    }

    public function mod_int_int(value : Int, mod : Int) : Int {
        return jre.lang.JavaMath.irem(value, mod);
    }

    public function XFromAngleAndDistance(degrees : Float, distance : Float) : Float {
        return distance * Math.cos(((degrees) * Math.PI / 180));
    }

    public function YFromAngleAndDistance(degrees : Float, distance : Float) : Float {
        return distance * Math.sin(((degrees) * Math.PI / 180));
    }

    public function AngleDifference(first : Float, second : Float) : Float {
        return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(first - second, 360.0)
            );
    }

    public function AngleBetweenPositions(x1 : Float, y1 : Float, x2 : Float, y2 : Float) : Float {
        return ((Math.atan2(y2 - y1, x2 - x1)) * 180 / Math.PI);
    }

    public function clamp(value : Int, minimum : Int, maximum : Int) : Int {
        return jre.lang.JavaMath.min(maximum, jre.lang.JavaMath.imax(minimum, value));
    }

    public function round(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.round_int(args[0]);
        }
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.round_long(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.round_double(args[0]);
        }
        if (args.length == 1) {
            return this.round_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: round");
    }

    public function round_int(value : Int) : Int {
        return value;
    }

    public function round_long(value : haxe.Int64) : haxe.Int64 {
        return value;
    }

    public function round_double(value : Float) : haxe.Int64 {
        return jre.lang.JavaMath.roundD(value);
    }

    public function round_float(value : Float) : Float {
        return jre.lang.JavaMath.roundF(value);
    }

    public function abs(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.abs_int(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.abs_double(args[0]);
        }
        if (args.length == 1) {
            return this.abs_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: abs");
    }

    public function abs_int(value : Int) : Int {
        return jre.lang.JavaMath.iabs(value);
    }

    public function abs_double(value : Float) : Float {
        return jre.lang.JavaMath.dabs(value);
    }

    public function abs_float(value : Float) : Float {
        return jre.lang.JavaMath.dabs(value);
    }

    public function log2(value : Int) : Float {
        return Math.log(value);
    }

    public function sqrt(value : Float) : Float {
        return Math.sqrt(value);
    }

    public function sin(angle : Float) : Float {
        return Math.sin(angle);
    }

    public function cos(angle : Float) : Float {
        return Math.cos(angle);
    }

    public function min(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float)) {
            return this.min_double_double(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.min_int_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: min");
    }

    public function min_double_double(first : Float, second : Float) : Float {
        return jre.lang.JavaMath.dmin(first, second);
    }

    public function max(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && Std.isOfType(args[1], Float)) {
            return this.max_double_double(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.max_int_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: max");
    }

    public function max_double_double(first : Float, second : Float) : Float {
        return jre.lang.JavaMath.dmax(first, second);
    }

    public function min_int_int(min : Int, max : Int) : Int {
        return jre.lang.JavaMath.imin(min, max);
    }

    public function max_int_int(min : Int, max : Int) : Int {
        return jre.lang.JavaMath.imax(min, max);
    }

    public function ceil(value : Float) : Int {
        return jre.lang.JavaMath.d2i(Math.fceil(value));
    }

    public function ToRad(angdeg : Float) : Float {
        return angdeg;
    }

    public function Time(field : String) : haxe.Int64 {
        final now : Date = new Date();
        switch (field) {
            case switchValue if (switchValue == "timestamp"):
                return now.getTime();
            case switchValue if (switchValue == "hour"):
                return now.getHours();
            case switchValue if (switchValue == "min"):
                return now.getMinutes();
            case switchValue if (switchValue == "sec"):
                return now.getSeconds();
            case switchValue if (switchValue == "mday"):
                return now.getDate();
            case switchValue if (switchValue == "mon"):
                return now.getMonth();
            case switchValue if (switchValue == "year"):
                return now.getYear();
            case switchValue if (switchValue == "wday"):
                return now.getDay();
            case switchValue if (switchValue == "yday"):
                return (now.getTime() - new Date(now.getYear(), 0, 0).getTime()) / haxe.Int64.ofInt(86400000);
            default:
                return 0;
        }
    }

    public function TimeFromStart() : haxe.Int64 {
        return jre.lang.JavaNumber.divide(this.globalsGameTickTimeDelayHelper.getTimeFromStart(), 100);
    }

    public function NewLine() : String {
        return this.commonSeps.NEW_LINE;
    }

    public function LastTouchId() : Int {
        return 0;
    }

    public function LastEndedTouchId() : Int {
        return 0;
    }

    public function StartedTouchCount() : Int {
        return GDSceneGlobals.current().instructions.startedTouches();
    }

    public function StartedTouchId(index : Int) : Int {
        return GDSceneGlobals.current().instructions.startedId(index);
    }

    public function TouchX(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.TouchX_int(args[0]);
        }
        if (args.length == 3) {
            return this.TouchX_int_String_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: TouchX");
    }

    public function TouchX_int(touchId : Int) : Int {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true);
    }

    public function TouchY(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.TouchY_int(args[0]);
        }
        if (args.length == 3) {
            return this.TouchY_int_String_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: TouchY");
    }

    public function TouchY_int(touchId : Int) : Int {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false);
    }

    public function TouchX_int_String_int(touchId : Int, name : String, unknown : Int) : Int {
        return jre.lang.JavaNumber.toInt(this.TouchX_int(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name));
    }

    public function TouchY_int_String_int(touchId : Int, name : String, unknown : Int) : Int {
        return jre.lang.JavaNumber.toInt(this.TouchY_int(touchId) + GDSceneGlobals.current().instructions.cameraTop(name));
    }

    public function ToNumber(string : String) : Float {
        return jre.lang.JavaNumber.toFloat(Std.parseFloat(string));
    }

    public function StrLength(string : String) : Int {
        return string.length;
    }

    public function StrFind(string : String, key : String) : Int {
        return string.indexOf(key);
    }

    public function StrReplaceAll(string : String, find : String, replace : String) : String {
        return StringTools.replace(string, jre.lang.JavaString.text(find), jre.lang.JavaString.text(replace));
    }

    public function SubStr(string : String, startIndex : Int, endIndex : Int) : String {
        return string.substring(startIndex, endIndex);
    }

    public function ToString(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.ToString_String(args[0]);
        }
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.ToString_int(args[0]);
        }
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.ToString_long(args[0]);
        }
        if (args.length == 1) {
            return this.ToString_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: ToString");
    }

    public function ToString_String(value : String) : String {
        return value;
    }

    public function ToString_int(value : Int) : String {
        if (this.abs_int(value) > 499) {
            return Std.string(value);
        } else {
            return this.smallIntegerSingletonFactory.getString(value);
        }
    }

    public function ToString_long(value : haxe.Int64) : String {
        return Std.string(value);
    }

    public function LargeNumberToString(...args : Dynamic) : Dynamic {
        if (args.length == 1 && jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.LargeNumberToString_long(args[0]);
        }
        if (args.length == 1) {
            return this.LargeNumberToString_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: LargeNumberToString");
    }

    public function LargeNumberToString_long(value : haxe.Int64) : String {
        return Std.string(value);
    }

    public function LargeNumberToString_float(value : Float) : String {
        return Std.string(jre.lang.JavaMath.d2l(value));
    }

    private final fStringMaker : StringMaker = new StringMaker();
    public function ToString_float(value : Float) : String {
        this.fStringMaker.delete(0, this.fStringMaker.length());
        return Std.string(this.fStringMaker.appendfloat(value));
    }

    public function ToNotString(value : Int) : Int {
        return value;
    }

    public function new() {
    }
}

