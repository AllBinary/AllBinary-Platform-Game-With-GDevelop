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
#allow-switch-statement

::GDUtil <- class(::JObject) {
    static jclassname = "GDUtil";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDUtil"];
    commonSeps = null;
    smallIntegerSingletonFactory = null;
    randomFactory = null;
    gameGlobalsFactory = null;
    gameTickDisplayInfoSingleton = null;
    globalsGameTickTimeDelayHelper = null;
    adaptResolution = false;
    resizeMode = null;
    resolutionWidth = 0;
    resolutionHeight = 0;
    currentSceneName = null;
    fStringMaker = null;

    function initFields_GDUtil() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.randomFactory = ::MyRandomFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.globalsGameTickTimeDelayHelper = ::GameTickTimeDelayHelper().jinit_GameTickTimeDelayHelper_1(::System.currentTimeMillis_0());
        ;
        this.resizeMode = "";
        ;
        ;
        this.currentSceneName = "";
        this.fStringMaker = ::StringMaker().jinit_StringMaker_0();
    }

    function jinit_GDUtil_0() {
        if (::GDUtil.jclinitstate[0] != 3) ::jclinit(::GDUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GDUtil.jclinitstate[0] != 3) {
            ::jclinit(::GDUtil);
            if (!("GDUtil.instance" in ::jstatic)) {
                ::jstatic["GDUtil.instance"] <- null;
                ::jstatic["GDUtil.instance"] <- ::GDUtil().jinit_GDUtil_0();
            }
        }
        return ::jstatic["GDUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GDUtil.jclinitstate[0] != 3) ::jclinit(::GDUtil);
        ::jstatic["GDUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDUtil.staticGet_instance();
    }
    

    function TimeDelta_0() {
        return ((this.globalsGameTickTimeDelayHelper.timeDelta).tofloat() * 0.001);
    }
    

    function setAdaptResolution_3(enabled, projectWidth, projectHeight) {
        if ((enabled && (this.resolutionWidth == 0))) {
            this.setResolution_2(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }
    

    function setResizeMode_1(mode) {
        this.resizeMode = mode;
    }
    

    function mouseInsideCanvas_0() {
        local x = this.MouseX_0();
        local y = this.MouseY_0();
        return ((((x >= 0) && (y >= 0)) && (x < this.ScreenWidth_0())) && (y < this.gameTickDisplayInfoSingleton.getLastHeight_0()));
    }
    

    function setResolution_2(width, height) {
        if (((width > 0) && (height > 0))) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }
    

    function resetResolution_0() {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }
    

    function ScreenWidth_0() {
        return this.gameTickDisplayInfoSingleton.getLastWidth_0();
    }
    

    function setCurrentSceneName_1(name) {
        this.currentSceneName = name;
    }
    

    function CurrentSceneName_0() {
        return this.currentSceneName;
    }
    

    function SceneWindowWidth_0() {
        local physical = this.gameTickDisplayInfoSingleton.getLastWidth_0();
        local other = this.gameTickDisplayInfoSingleton.getLastHeight_0();
        if (((((this.adaptResolution && (this.resolutionHeight > 0)) && (physical > 0)) && (other > 0)) && ((::jcall("adaptWidth", "equals_1", this.resizeMode) || ((::jcall("scaleOuter", "equals_1", this.resizeMode) && ((physical * this.resolutionHeight) > (other * this.resolutionWidth)))))))) {
            return ::jint((::jldiv((this.resolutionHeight * physical), other)));
        }
        return ((this.resolutionWidth > 0) ? this.resolutionWidth : physical);
    }
    

    function getWindowHeightScale_1(designHeight) {
        local height = this.gameTickDisplayInfoSingleton.getLastHeight_0();
        return ((height > 0) ? ::jtofloat(::jfdiv((::jtofloat(height)), (::jtofloat(designHeight)).tofloat())) : ::jtofloat(1.0));
    }
    

    function SceneWindowHeight_0() {
        local physical = this.gameTickDisplayInfoSingleton.getLastHeight_0();
        local other = this.gameTickDisplayInfoSingleton.getLastWidth_0();
        if (((((this.adaptResolution && (this.resolutionWidth > 0)) && (physical > 0)) && (other > 0)) && ((::jcall("adaptHeight", "equals_1", this.resizeMode) || ((::jcall("scaleOuter", "equals_1", this.resizeMode) && ((physical * this.resolutionWidth) > (other * this.resolutionHeight)))))))) {
            return ::jint((::jldiv((this.resolutionWidth * physical), other)));
        }
        return ((this.resolutionHeight > 0) ? this.resolutionHeight : physical);
    }
    

    function createTint_1(argb) {
        return ::BasicColorFactory.getInstance_0().createInstanceA_2((argb & ::jint(0xff000000)), (argb & 0xffffff));
    }
    

    function RandomInRange_2(a, b) {
        return (::Math.min_2(a, b) + this.Random_1(::Math.abs_1(::jint(b - a))));
    }
    

    function CameraBorderLeft_0() {
        return ::jint(this.CameraX_2("", 0) - (this.SceneWindowWidth_0() / 2));
    }
    

    function CameraBorderLeft_1(layer) {
        return this.CameraBorderLeft_2(layer, 0);
    }
    

    function CameraBorderTop_1(layer) {
        return this.CameraBorderTop_2(layer, 0);
    }
    

    function CameraBorderBottom_1(layer) {
        return this.CameraBorderBottom_2(layer, 0);
    }
    

    function CameraZoom_2(layer, camera) {
        return (::GDSceneGlobals.hasCurrent_0() ? ::GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) : 1.0);
    }
    

    function CameraBorderLeft_2(layer, camera) {
        return ::jint(this.CameraX_2(layer, camera) - (this.SceneWindowWidth_0() / 2));
    }
    

    function CameraBorderTop_2(layer, camera) {
        return ::jint(this.CameraY_2(layer, camera) - (this.SceneWindowHeight_0() / 2));
    }
    

    function CameraBorderRight_2(layer, camera) {
        return ::jint(this.CameraBorderLeft_2(layer, camera) + this.SceneWindowWidth_0());
    }
    

    function CameraBorderBottom_2(layer, camera) {
        return ::jint(this.CameraBorderTop_2(layer, camera) + this.SceneWindowHeight_0());
    }
    

    function CameraBorderTop_0() {
        return ::jint(this.CameraY_2("", 0) - (this.SceneWindowHeight_0() / 2));
    }
    

    function CameraBorderRight_0() {
        return ::jint(this.CameraBorderLeft_0() + this.SceneWindowWidth_0());
    }
    

    function CameraBorderRight_1(layer) {
        local width = this.SceneWindowWidth_0();
        return ::jint(::jint(this.CameraX_2(layer, 0) - (width / 2)) + width);
    }
    

    function CameraBorderBottom_0() {
        return ::jint(this.CameraBorderTop_0() + this.SceneWindowHeight_0());
    }
    

    function CursorX_0() {
        return ::jint(this.MouseX_0() + this.CameraBorderLeft_0());
    }
    

    function CursorY_0() {
        return ::jint(this.MouseY_0() + this.CameraBorderTop_0());
    }
    

    function CursorX_2(layer, camera) {
        return ::jint(this.MouseX_0() + this.CameraBorderLeft_2(layer, camera));
    }
    

    function CursorY_2(layer, camera) {
        return ::jint(this.MouseY_0() + this.CameraBorderTop_2(layer, camera));
    }
    

    // jquirrel overload: int
    function Random_1_jo1(range) {
        return this.randomFactory.getAbsoluteNextInt_1(::jint(range + 1));
    }
    

    function DistanceBetweenPositions_4(x, y, otherX, otherY) {
        local dx = (otherX - x);
        local dy = (otherY - y);
        return ::Math.sqrt_1(((dx * dx) + (dy * dy)));
    }
    

    function lerp_3(start, end, fraction) {
        return ::jint(::Math.round_1(((start).tofloat() + ((((end).tofloat() - (start).tofloat())) * fraction))));
    }
    

    // jquirrel overload: double double double
    function RandomWithStep_3_jo1(min, max, step) {
        if (((max <= min) || (step <= 0.0))) {
            return min;
        }
        local intervals = (step != 0 ? ((max - min)) / step : ::jfdiv(((max - min)), step));
        local choices = (::Math.floor_1((intervals + ::Math.ulp_1(intervals))) + 1.0);
        return ::Math.min_2(max, (min + (::Math.floor_1((::Math.random_0() * choices)) * step)));
    }
    

    // jquirrel overload: int int int
    function RandomWithStep_3_jo2(min, max, step) {
        if ((max <= min)) {
            return min;
        }
        local stride = ::Math.max_2(1, step);
        local choices = (::jldiv(((max - min)), stride) + 1);
        if ((choices <= ::Integer.staticGet_MAX_VALUE())) {
            return ::jint(((min + (this.Random_1(::jint(::jint(choices) - 1)) * stride))));
        }
        return ::jint(((min + (::jd2l(((::Math.random_0() * (choices).tofloat()))) * stride))));
    }

    // Quirrel: Java overloads of RandomWithStep_3 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function RandomWithStep_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "int int int")) return this.RandomWithStep_3_jo2(jarg0, jarg1, jarg2);
        if (::jquirreloverload([jarg0, jarg1, jarg2], "double double double")) return this.RandomWithStep_3_jo1(jarg0, jarg1, jarg2);
        return this.RandomWithStep_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function RandomFloat_1(range) {
        if ((range <= 0.0)) {
            return 0.0;
        }
        return this.Random_1(range);
    }
    

    // jquirrel overload: double
    function Random_1_jo2(range) {
        return ::jtofloat(((::jtofloat(this.randomFactory.getAbsoluteNextInt_1(::jd2i(((range * 1000.0)))))) / (1000.0).tofloat()));
    }

    // Quirrel: Java overloads of Random_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function Random_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.Random_1_jo1(jarg0);
        return this.Random_1_jo2(jarg0);
    }
    

    // jquirrel overload: double double
    function RandomFloatInRange_2_jo1(min, max) {
        local next = ((max - min));
        local nextF = ::jtofloat(::jtofloat(next) * 1000.0);
        local nextI = ::Math.round_1(nextF);
        local random = this.randomFactory.getAbsoluteNextInt_1(nextI);
        local randomF = ::jtofloat(random);
        local result = ::jtofloat(::jtofloat(min) + (::jtofloat((randomF / (1000.0).tofloat()))));
        return result;
    }
    

    // jquirrel overload: float float
    function RandomFloatInRange_2_jo2(min, max) {
        local nextF = ::jtofloat((::jtofloat(max - min)) * 1000.0);
        local nextI = ::Math.round_1(nextF);
        local random = this.randomFactory.getAbsoluteNextInt_1(nextI);
        local randomF = ::jtofloat(random);
        local result = ::jtofloat(min + (::jtofloat((randomF / (1000.0).tofloat()))));
        return result;
    }

    // Quirrel: Java overloads of RandomFloatInRange_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function RandomFloatInRange_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "double double")) return this.RandomFloatInRange_2_jo1(jarg0, jarg1);
        return this.RandomFloatInRange_2_jo2(jarg0, jarg1);
    }
    

    // jquirrel overload: int
    function Variable_1(value) {
        return value;
    }
    

    // jquirrel overload: float
    // Quirrel: Variable_1 (value) left out: Java overloads with the same arity and the same body as the Variable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: double
    // Quirrel: Variable_1 (value) left out: Java overloads with the same arity and the same body as the Variable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    // Quirrel: Variable_1 (value) left out: Java overloads with the same arity and the same body as the Variable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    function VariableString_1_jo1(string) {
        return string;
    }
    

    // jquirrel overload: Any
    function VariableString_1_jo2(anyType) {
        return ::jcall(anyType, "toString_0");
    }

    // Quirrel: Java overloads of VariableString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function VariableString_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.VariableString_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "Any")) return this.VariableString_1_jo2(jarg0);
        return this.VariableString_1_jo1(jarg0);
    }
    

    // jquirrel overload: int
    // Quirrel: VariableString_1 (value) left out: Java overloads with the same arity and the same body as the VariableString_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: []
    function VariableChildCount_1(array_) {
        return array_.len();
    }
    

    // jquirrel overload: []
    // Quirrel: VariableChildCount_1 (array_) left out: Java overloads with the same arity and the same body as the VariableChildCount_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    function GlobalVariable_1(value) {
        return value;
    }
    

    // jquirrel overload: float
    // Quirrel: GlobalVariable_1 (value) left out: Java overloads with the same arity and the same body as the GlobalVariable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: long
    // Quirrel: GlobalVariable_1 (value) left out: Java overloads with the same arity and the same body as the GlobalVariable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: int
    // Quirrel: GlobalVariable_1 (value) left out: Java overloads with the same arity and the same body as the GlobalVariable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: int
    function GlobalVariableString_1_jo1(value) {
        return ::Integer.toString_1(value);
    }
    

    // jquirrel overload: long
    function GlobalVariableString_1_jo2(value) {
        return ::Long.toString_1(value);
    }
    

    // jquirrel overload: String
    function GlobalVariableString_1_jo3(value) {
        return value;
    }

    // Quirrel: Java overloads of GlobalVariableString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function GlobalVariableString_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.GlobalVariableString_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "long")) return this.GlobalVariableString_1_jo2(jarg0);
        return this.GlobalVariableString_1_jo3(jarg0);
    }
    

    // jquirrel overload: []
    function GlobalVariableChildCount_1(array_) {
        return array_.len();
    }
    

    // jquirrel overload: []
    // Quirrel: GlobalVariableChildCount_1 (array_) left out: Java overloads with the same arity and the same body as the GlobalVariableChildCount_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: []
    // Quirrel: GlobalVariableChildCount_1 (array_) left out: Java overloads with the same arity and the same body as the GlobalVariableChildCount_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String
    function GlobalVarToJSON_1_jo1(value) {
        return value;
    }
    

    // jquirrel overload: int
    function GlobalVarToJSON_1_jo2(value) {
        return ::Integer.toString_1(value);
    }
    

    // jquirrel overload: long
    function GlobalVarToJSON_1_jo3(value) {
        return ::Long.toString_1(value);
    }

    // Quirrel: Java overloads of GlobalVarToJSON_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function GlobalVarToJSON_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.GlobalVarToJSON_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "int")) return this.GlobalVarToJSON_1_jo2(jarg0);
        return this.GlobalVarToJSON_1_jo3(jarg0);
    }
    

    function ToJSONType_1(value) {
        return value.getJSONType_0();
    }
    

    // jquirrel overload: GDStructure
    function ToJSON_1_jo1(value) {
        return value.toJSONAsString_0();
    }
    

    // jquirrel overload: String
    function ToJSON_1_jo2(value) {
        return value;
    }
    

    // jquirrel overload: int
    function ToJSON_1_jo3(value) {
        return ::Integer.toString_1(value);
    }
    

    // jquirrel overload: long
    function ToJSON_1_jo4(value) {
        return ::Long.toString_1(value);
    }

    // Quirrel: Java overloads of ToJSON_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function ToJSON_1(jarg0) {
        if (::jquirreloverload([jarg0], "GDStructure")) return this.ToJSON_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "String")) return this.ToJSON_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "int")) return this.ToJSON_1_jo3(jarg0);
        return this.ToJSON_1_jo4(jarg0);
    }
    

    function SceneInstancesCount_1(size) {
        return size;
    }
    

    function MouseX_0() {
        return this.gameGlobalsFactory.point.getX_0();
    }
    

    function MouseY_0() {
        return this.gameGlobalsFactory.point.getY_0();
    }
    

    function MouseX_2(layer, camera) {
        local zoom = (::GDSceneGlobals.hasCurrent_0() ? ::GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) : 1.0);
        local offset = ::jint(this.MouseX_0() - (this.SceneWindowWidth_0() / 2));
        return ::jint(this.CameraX_2(layer, camera) + ::jint(::Math.round_1((zoom != 0 ? ((offset).tofloat()).tofloat() / zoom : ::jfdiv(((offset).tofloat()).tofloat(), zoom)))));
    }
    

    function MouseY_2(layer, camera) {
        local zoom = (::GDSceneGlobals.hasCurrent_0() ? ::GDSceneGlobals.current_0().instructions.cameraZoom_1(layer) : 1.0);
        local offset = ::jint(this.MouseY_0() - (this.SceneWindowHeight_0() / 2));
        return ::jint(this.CameraY_2(layer, camera) + ::jint(::Math.round_1((zoom != 0 ? ((offset).tofloat()).tofloat() / zoom : ::jfdiv(((offset).tofloat()).tofloat(), zoom)))));
    }
    

    function CameraCenterX_0() {
        return this.CameraX_2("", 0);
    }
    

    function CameraCenterY_0() {
        return this.CameraY_2("", 0);
    }
    

    function CameraCenterX_1(layer) {
        return this.CameraX_2(layer, 0);
    }
    

    function CameraCenterY_1(layer) {
        return this.CameraY_2(layer, 0);
    }
    

    function CameraCenterX_2(layer, camera) {
        return this.CameraX_2(layer, camera);
    }
    

    function CameraCenterY_2(layer, camera) {
        return this.CameraY_2(layer, camera);
    }
    

    function CameraX_0() {
        return this.CameraX_2("", 0);
    }
    

    function CameraX_2(layer, camera) {
        return ::jint(((::GDSceneGlobals.hasCurrent_0() ? ::GDSceneGlobals.current_0().instructions.cameraLeft_1(layer) : 0)) + (this.SceneWindowWidth_0() / 2));
    }
    

    function CameraY_2(layer, camera) {
        return ::jint(((::GDSceneGlobals.hasCurrent_0() ? ::GDSceneGlobals.current_0().instructions.cameraTop_1(layer) : 0)) + (this.SceneWindowHeight_0() / 2));
    }
    

    function CameraWidth_0() {
        return this.CameraWidth_2("", 0);
    }
    

    function CameraHeight_0() {
        return this.CameraHeight_2("", 0);
    }
    

    function CameraWidth_2(layer, camera) {
        return this.SceneWindowWidth_0();
    }
    

    function CameraHeight_2(layer, camera) {
        return this.SceneWindowHeight_0();
    }
    

    function TimerElapsedTime_1(timeDelayHelper) {
        return (timeDelayHelper.getElapsed_1(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000);
    }
    

    function GetArgumentAsNumber_1(value) {
        return value;
    }
    

    function trunc_1(value) {
        return ::jd2i(value);
    }
    

    // jquirrel overload: int
    function floor_1_jo1(value) {
        return value;
    }
    

    // jquirrel overload: long
    function floor_1_jo2(value) {
        return ::jtofloat(value);
    }
    

    // jquirrel overload: float
    function floor_1_jo3(value) {
        return ::jtofloat(::Math.floor_1(value));
    }
    

    // jquirrel overload: double
    function floor_1_jo4(value) {
        return ::jd2i(::Math.floor_1(value));
    }

    // Quirrel: Java overloads of floor_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function floor_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.floor_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "long")) return this.floor_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "float")) return this.floor_1_jo3(jarg0);
        return this.floor_1_jo4(jarg0);
    }
    

    // jquirrel overload: double double
    function mod_2_jo1(value, mod) {
        return ::jtofloat(((mod != 0 ? value % mod : ::jfrem(value, mod))));
    }
    

    // jquirrel overload: int int
    function mod_2_jo2(value, mod) {
        return (value % mod);
    }

    // Quirrel: Java overloads of mod_2 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function mod_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "int int")) return this.mod_2_jo2(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "double double")) return this.mod_2_jo1(jarg0, jarg1);
        return this.mod_2_jo2(jarg0, jarg1);
    }
    

    function XFromAngleAndDistance_2(degrees, distance) {
        return (distance * ::Math.cos_1(::Math.toRadians_1(degrees)));
    }
    

    function YFromAngleAndDistance_2(degrees, distance) {
        return (distance * ::Math.sin_1(::Math.toRadians_1(degrees)));
    }
    

    function AngleDifference_2(first, second) {
        return ::Math.IEEEremainder_2((first - second), 360.0);
    }
    

    function AngleBetweenPositions_4(x1, y1, x2, y2) {
        return ::Math.toDegrees_1(::Math.atan2_2((y2 - y1), (x2 - x1)));
    }
    

    function clamp_3(value, minimum, maximum) {
        return ::Math.min_2(maximum, ::Math.max_2(minimum, value));
    }
    

    // jquirrel overload: int
    function round_1_jo1(value) {
        return value;
    }
    

    // jquirrel overload: long
    // Quirrel: round_1 (value) left out: Java overloads with the same arity and the same body as the round_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: double
    function round_1_jo2(value) {
        return ::Math.round_1(value);
    }
    

    // jquirrel overload: float
    function round_1_jo3(value) {
        return ::jtofloat(::Math.round_1(value));
    }

    // Quirrel: Java overloads of round_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function round_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.round_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "long")) return this.round_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "double")) return this.round_1_jo2(jarg0);
        return this.round_1_jo3(jarg0);
    }
    

    // jquirrel overload: int
    function abs_1(value) {
        return ::Math.abs_1(value);
    }
    

    // jquirrel overload: double
    // Quirrel: abs_1 (value) left out: Java overloads with the same arity and the same body as the abs_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: float
    // Quirrel: abs_1 (value) left out: Java overloads with the same arity and the same body as the abs_1 above (Quirrel rejects a duplicate class member)
    

    function log2_1(value) {
        return ::Math.log_1((value).tofloat());
    }
    

    function sqrt_1(value) {
        return ::Math.sqrt_1(value);
    }
    

    function sin_1(angle) {
        return ::Math.sin_1(angle);
    }
    

    function cos_1(angle) {
        return ::Math.cos_1(angle);
    }
    

    // jquirrel overload: double double
    function min_2(first, second) {
        return ::Math.min_2(first, second);
    }
    

    // jquirrel overload: double double
    function max_2(first, second) {
        return ::Math.max_2(first, second);
    }
    

    // jquirrel overload: int int
    // Quirrel: min_2 (min, max) left out: Java overloads with the same arity and the same body as the min_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: int int
    // Quirrel: max_2 (min, max) left out: Java overloads with the same arity and the same body as the max_2 above (Quirrel rejects a duplicate class member)
    

    function ceil_1(value) {
        return ::jd2i(::Math.ceil_1(value));
    }
    

    function ToRad_1(angdeg) {
        return angdeg;
    }
    

    function Time_1(field) {
        local now = ::Date().jinit_Date_0();
        switch (field) {
        case "timestamp":
                return now.getTime_0();
        case "hour":
                return now.getHours_0();
        case "min":
                return now.getMinutes_0();
        case "sec":
                return now.getSeconds_0();
        case "mday":
                return now.getDate_0();
        case "mon":
                return now.getMonth_0();
        case "year":
                return now.getYear_0();
        case "wday":
                return now.getDay_0();
        case "yday":
                return (((now.getTime_0() - ::Date().jinit_Date_3(now.getYear_0(), 0, 0).getTime_0())) / 86400000);
        default:
                return 0;
        }
    }
    

    function TimeFromStart_0() {
        return (this.globalsGameTickTimeDelayHelper.getTimeFromStart_0() / 100);
    }
    

    function NewLine_0() {
        return this.commonSeps.NEW_LINE;
    }
    

    function LastTouchId_0() {
        return 0;
    }
    

    function LastEndedTouchId_0() {
        return 0;
    }
    

    function StartedTouchCount_0() {
        return ::GDSceneGlobals.current_0().instructions.startedTouches_0();
    }
    

    function StartedTouchId_1(index) {
        return ::GDSceneGlobals.current_0().instructions.startedId_1(index);
    }
    

    function TouchX_1(touchId) {
        return ::GDSceneGlobals.current_0().instructions.touchCoordinate_2(touchId, true);
    }
    

    function TouchY_1(touchId) {
        return ::GDSceneGlobals.current_0().instructions.touchCoordinate_2(touchId, false);
    }
    

    function TouchX_3(touchId, name, unknown) {
        return ::jint(this.TouchX_1(touchId) + ::GDSceneGlobals.current_0().instructions.cameraLeft_1(name));
    }
    

    function TouchY_3(touchId, name, unknown) {
        return ::jint(this.TouchY_1(touchId) + ::GDSceneGlobals.current_0().instructions.cameraTop_1(name));
    }
    

    function ToNumber_1(string) {
        return ::Float.parseFloat_1(string);
    }
    

    function StrLength_1(string) {
        return ::jcall(string, "length_0");
    }
    

    function StrFind_2(string, key) {
        return ::jcall(string, "indexOf_1", key);
    }
    

    function StrReplaceAll_3(string, find, replace) {
        return ::jcall(string, "replace_2", find, replace);
    }
    

    function SubStr_3(string, startIndex, endIndex) {
        return ::jcall(string, "substring_2", startIndex, endIndex);
    }
    

    // jquirrel overload: String
    function ToString_1_jo1(value) {
        return value;
    }
    

    // jquirrel overload: int
    function ToString_1_jo2(value) {
        if ((this.abs_1(value) > 499)) {
            return ::Integer.toString_1(value);
        } else {
            return this.smallIntegerSingletonFactory.getString_1(value);
        }
    }
    

    // jquirrel overload: long
    function ToString_1_jo3(value) {
        return ::Long.toString_1(value);
    }
    

    // jquirrel overload: long
    function LargeNumberToString_1_jo1(value) {
        return ::Long.toString_1(value);
    }
    

    // jquirrel overload: float
    function LargeNumberToString_1_jo2(value) {
        return ::Long.toString_1(::jd2l(value));
    }

    // Quirrel: Java overloads of LargeNumberToString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function LargeNumberToString_1(jarg0) {
        if (::jquirreloverload([jarg0], "long")) return this.LargeNumberToString_1_jo1(jarg0);
        return this.LargeNumberToString_1_jo2(jarg0);
    }
    

    // jquirrel overload: float
    function ToString_1_jo4(value) {
        this.fStringMaker.delete_2(0, ::jcall(this.fStringMaker, "length_0"));
        return ::jcall(this.fStringMaker.appendfloat_1(value), "toString_0");
    }

    // Quirrel: Java overloads of ToString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function ToString_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.ToString_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "int")) return this.ToString_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "long")) return this.ToString_1_jo3(jarg0);
        return this.ToString_1_jo4(jarg0);
    }
    

    function ToNotString_1(value) {
        return value;
    }
}


