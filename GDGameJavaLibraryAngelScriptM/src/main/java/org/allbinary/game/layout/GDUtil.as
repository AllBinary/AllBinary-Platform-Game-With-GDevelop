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

class GDUtil : JObjectBase
{
    CommonSeps@ commonSeps_GDUtil;
    SmallIntegerSingletonFactory@ smallIntegerSingletonFactory_GDUtil;
    MyRandomFactory@ randomFactory_GDUtil;
    GameGlobalsFactory@ gameGlobalsFactory_GDUtil;
    GameTickDisplayInfoSingleton@ gameTickDisplayInfoSingleton_GDUtil;
    GameTickTimeDelayHelper@ globalsGameTickTimeDelayHelper;
    bool adaptResolution_GDUtil;
    string resizeMode_GDUtil;
    int resolutionWidth_GDUtil;
    int resolutionHeight_GDUtil;
    string currentSceneName_GDUtil;
    StringMaker@ fStringMaker_GDUtil;

    // Java field initializers run after the super constructor
    void jfields_GDUtil()
    {
    @this.commonSeps_GDUtil = CommonSeps::getInstance();
    @this.smallIntegerSingletonFactory_GDUtil = SmallIntegerSingletonFactory::getInstance();
    @this.randomFactory_GDUtil = MyRandomFactory::getInstance();
    @this.gameGlobalsFactory_GDUtil = GameGlobalsFactory::getInstance();
    @this.gameTickDisplayInfoSingleton_GDUtil = GameTickDisplayInfoSingleton::getInstance();
    @this.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper().jinit_GameTickTimeDelayHelper(System::currentTimeMillis());
    
    this.resizeMode_GDUtil = "";
    
    
    this.currentSceneName_GDUtil = "";
    @this.fStringMaker_GDUtil = StringMaker().jinit_StringMaker();
    }

    GDUtil@ jinit_GDUtil()
    {
        this.jfields_GDUtil();
        return this;
    }
    

    double TimeDelta()
    {
        return double(this.globalsGameTickTimeDelayHelper.timeDelta) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
    }
    

    void setAdaptResolution(bool enabled, int projectWidth, int projectHeight)
    {
        if (enabled && this.resolutionWidth_GDUtil == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution_GDUtil = enabled;
    }
    

    void setResizeMode(string mode)
    {
        this.resizeMode_GDUtil = mode;
    }
    

    bool mouseInsideCanvas()
    {
        int x = this.MouseX();
        int y = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton_GDUtil.getLastHeight();
    }
    

    void setResolution(int width, int height)
    {
        if (width > 0 && height > 0) {
            this.resolutionWidth_GDUtil = width;
            this.resolutionHeight_GDUtil = height;
        }
    }
    

    void resetResolution()
    {
        this.adaptResolution_GDUtil = false;
        this.resizeMode_GDUtil = "";
        this.resolutionWidth_GDUtil = 0;
        this.resolutionHeight_GDUtil = 0;
    }
    

    int ScreenWidth()
    {
        return this.gameTickDisplayInfoSingleton_GDUtil.getLastWidth();
    }
    

    void setCurrentSceneName(string name)
    {
        this.currentSceneName_GDUtil = name;
    }
    

    string CurrentSceneName()
    {
        return this.currentSceneName_GDUtil;
    }
    

    int SceneWindowWidth()
    {
        int physical = this.gameTickDisplayInfoSingleton_GDUtil.getLastWidth();
        int other = this.gameTickDisplayInfoSingleton_GDUtil.getLastHeight();
        if (this.adaptResolution_GDUtil && this.resolutionHeight_GDUtil > 0 && physical > 0 && other > 0 && (("adaptWidth" == this.resizeMode_GDUtil) || (("scaleOuter" == this.resizeMode_GDUtil) && int64(physical) * int64(this.resolutionHeight_GDUtil) > int64(other) * int64(this.resolutionWidth_GDUtil)))) {
            return int(((int64(other) == -1 ? jdiv(int64(other), int64(this.resolutionHeight_GDUtil) * int64(physical)) : int64(this.resolutionHeight_GDUtil) * int64(physical) / int64(other))));
        }
        return (this.resolutionWidth_GDUtil > 0 ? this.resolutionWidth_GDUtil : physical);
    }
    

    float getWindowHeightScale(int designHeight)
    {
        int height = this.gameTickDisplayInfoSingleton_GDUtil.getLastHeight();
        return (height > 0 ? (float(designHeight) == 0 ? jdiv(float(designHeight), (float(height))) : (float(height)) / float(designHeight)) : 1.0f);
    }
    

    int SceneWindowHeight()
    {
        int physical = this.gameTickDisplayInfoSingleton_GDUtil.getLastHeight();
        int other = this.gameTickDisplayInfoSingleton_GDUtil.getLastWidth();
        if (this.adaptResolution_GDUtil && this.resolutionWidth_GDUtil > 0 && physical > 0 && other > 0 && (("adaptHeight" == this.resizeMode_GDUtil) || (("scaleOuter" == this.resizeMode_GDUtil) && int64(physical) * int64(this.resolutionWidth_GDUtil) > int64(other) * int64(this.resolutionHeight_GDUtil)))) {
            return int(((int64(other) == -1 ? jdiv(int64(other), int64(this.resolutionWidth_GDUtil) * int64(physical)) : int64(this.resolutionWidth_GDUtil) * int64(physical) / int64(other))));
        }
        return (this.resolutionHeight_GDUtil > 0 ? this.resolutionHeight_GDUtil : physical);
    }
    

    BasicColor@ createTint(int argb)
    {
        return BasicColorFactory::getInstance().createInstanceA(argb & int(0xff000000), argb & int(0xffffff));
    }
    

    int RandomInRange(int a, int b)
    {
        return Math::min(a, b) + this.Random(Math::abs(b - a));
    }
    

    int CameraBorderLeft()
    {
        return this.CameraX("", 0) - this.SceneWindowWidth() / 2;
    }
    

    int CameraBorderLeft(string layer)
    {
        return this.CameraBorderLeft(layer, 0);
    }
    

    int CameraBorderTop(string layer)
    {
        return this.CameraBorderTop(layer, 0);
    }
    

    int CameraBorderBottom(string layer)
    {
        return this.CameraBorderBottom(layer, 0);
    }
    

    double CameraZoom(string layer, int camera)
    {
        return (GDSceneGlobals::hasCurrent() ? GDSceneGlobals::current().instructions.cameraZoom(layer) : 1.0);
    }
    

    int CameraBorderLeft(string layer, int camera)
    {
        return this.CameraX(layer, camera) - this.SceneWindowWidth() / 2;
    }
    

    int CameraBorderTop(string layer, int camera)
    {
        return this.CameraY(layer, camera) - this.SceneWindowHeight() / 2;
    }
    

    int CameraBorderRight(string layer, int camera)
    {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth();
    }
    

    int CameraBorderBottom(string layer, int camera)
    {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight();
    }
    

    int CameraBorderTop()
    {
        return this.CameraY("", 0) - this.SceneWindowHeight() / 2;
    }
    

    int CameraBorderRight()
    {
        return this.CameraBorderLeft() + this.SceneWindowWidth();
    }
    

    int CameraBorderRight(string layer)
    {
        int width = this.SceneWindowWidth();
        return this.CameraX(layer, 0) - width / 2 + width;
    }
    

    int CameraBorderBottom()
    {
        return this.CameraBorderTop() + this.SceneWindowHeight();
    }
    

    int CursorX()
    {
        return this.MouseX() + this.CameraBorderLeft();
    }
    

    int CursorY()
    {
        return this.MouseY() + this.CameraBorderTop();
    }
    

    int CursorX(string layer, int camera)
    {
        return this.MouseX() + this.CameraBorderLeft(layer, camera);
    }
    

    int CursorY(string layer, int camera)
    {
        return this.MouseY() + this.CameraBorderTop(layer, camera);
    }
    

    int Random(int range)
    {
        return this.randomFactory_GDUtil.getAbsoluteNextInt(range + 1);
    }
    

    double DistanceBetweenPositions(double x, double y, double otherX, double otherY)
    {
        double dx = otherX - x;
        double dy = otherY - y;
        return Math::sqrt(dx * dx + dy * dy);
    }
    

    int lerp(int start, int end, double fraction)
    {
        return int(Math::round(double(start) + (double(end) - double(start)) * fraction));
    }
    

    double RandomWithStep(double min, double max, double step)
    {
        if (max <= min || step <= 0.0) {
            return min;
        }
        double intervals = (step == 0 ? jdiv(step, (max - min)) : (max - min) / step);
        double choices = Math::floor(intervals + Math::ulp(intervals)) + 1.0;
        return Math::min(max, min + Math::floor(Math::random() * choices) * step);
    }
    

    int RandomWithStep(int min, int max, int step)
    {
        if (max <= min) {
            return min;
        }
        int64 stride = Math::max(1, step);
        int64 choices = (stride == -1 ? jdiv(stride, (int64(max) - int64(min))) : (int64(max) - int64(min)) / stride) + 1;
        if (choices <= int64(Integer::MAX_VALUE)) {
            return int((min + this.Random(int(choices) - 1) * stride));
        }
        return int((int64(min) + jdoubleToLong((Math::random() * double(choices))) * stride));
    }
    

    float RandomFloat(double range)
    {
        if (range <= 0.0) {
            return 0.0f;
        }
        return this.Random(range);
    }
    

    float Random(double range)
    {
        return (float(this.randomFactory_GDUtil.getAbsoluteNextInt(int(jdoubleToInt((range * 1000.0)))))) / 1000.0f;
    }
    

    float RandomFloatInRange(double min, double max)
    {
        double next = (max - min);
        float nextF = float(next) * 1000.0f;
        int nextI = Math::round(nextF);
        int random = this.randomFactory_GDUtil.getAbsoluteNextInt(nextI);
        float randomF = float(random);
        float result = float(min) + (randomF / 1000.0f);
        return result;
    }
    

    float RandomFloatInRange(float min, float max)
    {
        float nextF = (max - min) * 1000.0f;
        int nextI = Math::round(nextF);
        int random = this.randomFactory_GDUtil.getAbsoluteNextInt(nextI);
        float randomF = float(random);
        float result = min + (randomF / 1000.0f);
        return result;
    }
    

    int Variable(int value)
    {
        return value;
    }
    

    float Variable(float value)
    {
        return value;
    }
    

    double Variable(double value)
    {
        return value;
    }
    

    string Variable(string value)
    {
        return value;
    }
    

    string VariableString(string string_)
    {
        return string_;
    }
    

    string VariableString(JObject@ anyType)
    {
        return anyType.toString();
    }
    

    int VariableString(int value)
    {
        return value;
    }
    

    int VariableChildCount(string[]@ array_)
    {
        return int(array_.length());
    }
    

    int VariableChildCount(int[]@ array_)
    {
        return int(array_.length());
    }
    

    string GlobalVariable(string value)
    {
        return value;
    }
    

    float GlobalVariable(float value)
    {
        return value;
    }
    

    int64 GlobalVariable(int64 value)
    {
        return value;
    }
    

    int GlobalVariable(int value)
    {
        return value;
    }
    

    string GlobalVariableString(int value)
    {
        return Integer::toString(value);
    }
    

    string GlobalVariableString(int64 value)
    {
        return Long::toString(value);
    }
    

    string GlobalVariableString(string value)
    {
        return value;
    }
    

    int GlobalVariableChildCount(string[]@ array_)
    {
        return int(array_.length());
    }
    

    int GlobalVariableChildCount(int[]@ array_)
    {
        return int(array_.length());
    }
    

    int GlobalVariableChildCount(int64[]@ array_)
    {
        return int(array_.length());
    }
    

    string GlobalVarToJSON(string value)
    {
        return value;
    }
    

    string GlobalVarToJSON(int value)
    {
        return Integer::toString(value);
    }
    

    string GlobalVarToJSON(int64 value)
    {
        return Long::toString(value);
    }
    

    int ToJSONType(GDStructure@ value)
    {
        return value.getJSONType();
    }
    

    string ToJSON(GDStructure@ value)
    {
        return value.toJSONAsString();
    }
    

    string ToJSON(string value)
    {
        return value;
    }
    

    string ToJSON(int value)
    {
        return Integer::toString(value);
    }
    

    string ToJSON(int64 value)
    {
        return Long::toString(value);
    }
    

    int SceneInstancesCount(int size)
    {
        return size;
    }
    

    int MouseX()
    {
        return this.gameGlobalsFactory_GDUtil.point.getX();
    }
    

    int MouseY()
    {
        return this.gameGlobalsFactory_GDUtil.point.getY();
    }
    

    int MouseX(string layer, int camera)
    {
        double zoom = (GDSceneGlobals::hasCurrent() ? GDSceneGlobals::current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseX() - this.SceneWindowWidth() / 2;
        return this.CameraX(layer, camera) + int(Math::round((zoom == 0 ? jdiv(zoom, double(offset)) : double(offset) / zoom)));
    }
    

    int MouseY(string layer, int camera)
    {
        double zoom = (GDSceneGlobals::hasCurrent() ? GDSceneGlobals::current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseY() - this.SceneWindowHeight() / 2;
        return this.CameraY(layer, camera) + int(Math::round((zoom == 0 ? jdiv(zoom, double(offset)) : double(offset) / zoom)));
    }
    

    int CameraCenterX()
    {
        return this.CameraX("", 0);
    }
    

    int CameraCenterY()
    {
        return this.CameraY("", 0);
    }
    

    int CameraCenterX(string layer)
    {
        return this.CameraX(layer, 0);
    }
    

    int CameraCenterY(string layer)
    {
        return this.CameraY(layer, 0);
    }
    

    int CameraCenterX(string layer, int camera)
    {
        return this.CameraX(layer, camera);
    }
    

    int CameraCenterY(string layer, int camera)
    {
        return this.CameraY(layer, camera);
    }
    

    int CameraX()
    {
        return this.CameraX("", 0);
    }
    

    int CameraX(string layer, int camera)
    {
        return ((GDSceneGlobals::hasCurrent() ? GDSceneGlobals::current().instructions.cameraLeft(layer) : 0)) + this.SceneWindowWidth() / 2;
    }
    

    int CameraY(string layer, int camera)
    {
        return ((GDSceneGlobals::hasCurrent() ? GDSceneGlobals::current().instructions.cameraTop(layer) : 0)) + this.SceneWindowHeight() / 2;
    }
    

    int CameraWidth()
    {
        return this.CameraWidth("", 0);
    }
    

    int CameraHeight()
    {
        return this.CameraHeight("", 0);
    }
    

    int CameraWidth(string layer, int camera)
    {
        return this.SceneWindowWidth();
    }
    

    int CameraHeight(string layer, int camera)
    {
        return this.SceneWindowHeight();
    }
    

    int64 TimerElapsedTime(TimeDelayHelper@ timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000;
    }
    

    int GetArgumentAsNumber(int value)
    {
        return value;
    }
    

    int trunc(double value)
    {
        return int(jdoubleToInt(value));
    }
    

    int floor(int value)
    {
        return value;
    }
    

    float floor(int64 value)
    {
        return float(value);
    }
    

    float floor(float value)
    {
        return float(Math::floor(double(value)));
    }
    

    int floor(double value)
    {
        return int(jdoubleToInt(Math::floor(value)));
    }
    

    float mod(double value, double mod)
    {
        return float(((mod == 0 ? jrem(mod, value) : value % mod)));
    }
    

    int mod(int value, int mod)
    {
        return (mod == -1 ? jrem(mod, value) : value % mod);
    }
    

    double XFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math::cos(Math::toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math::sin(Math::toRadians(degrees));
    }
    

    double AngleDifference(double first, double second)
    {
        return Math::IEEEremainder(first - second, 360.0);
    }
    

    double AngleBetweenPositions(double x1, double y1, double x2, double y2)
    {
        return Math::toDegrees(Math::atan2(y2 - y1, x2 - x1));
    }
    

    int clamp(int value, int minimum, int maximum)
    {
        return Math::min(maximum, Math::max(minimum, value));
    }
    

    int round(int value)
    {
        return value;
    }
    

    int64 round(int64 value)
    {
        return value;
    }
    

    int64 round(double value)
    {
        return Math::round(value);
    }
    

    float round(float value)
    {
        return float(Math::round(value));
    }
    

    int abs(int value)
    {
        return Math::abs(value);
    }
    

    double abs(double value)
    {
        return Math::abs(value);
    }
    

    float abs(float value)
    {
        return Math::abs(value);
    }
    

    double log2(int value)
    {
        return Math::log(double(value));
    }
    

    double sqrt(double value)
    {
        return Math::sqrt(value);
    }
    

    double sin(double angle)
    {
        return Math::sin(angle);
    }
    

    double cos(double angle)
    {
        return Math::cos(angle);
    }
    

    double min(double first, double second)
    {
        return Math::min(first, second);
    }
    

    double max(double first, double second)
    {
        return Math::max(first, second);
    }
    

    int min(int min, int max)
    {
        return Math::min(min, max);
    }
    

    int max(int min, int max)
    {
        return Math::max(min, max);
    }
    

    int ceil(double value)
    {
        return int(jdoubleToInt(Math::ceil(value)));
    }
    

    double ToRad(double angdeg)
    {
        return angdeg;
    }
    

    int64 Time(string field)
    {
        Date@ now = Date().jinit_Date();
        { string jswitch0 = field; int jcase0 = -1;
        switch (int(jswitch0.length())) {
        case 9: if (jswitch0 == "timestamp") { jcase0 = 0; } break;
        case 4: if (jswitch0 == "hour") { jcase0 = 1; } else if (jswitch0 == "mday") { jcase0 = 4; } else if (jswitch0 == "year") { jcase0 = 6; } else if (jswitch0 == "wday") { jcase0 = 7; } else if (jswitch0 == "yday") { jcase0 = 8; } break;
        case 3: if (jswitch0 == "min") { jcase0 = 2; } else if (jswitch0 == "sec") { jcase0 = 3; } else if (jswitch0 == "mon") { jcase0 = 5; } break; }
        switch (jcase0) {
        case 0:
                return now.getTime();
        case 1:
                return now.getHours();
        case 2:
                return now.getMinutes();
        case 3:
                return now.getSeconds();
        case 4:
                return now.getDate();
        case 5:
                return now.getMonth();
        case 6:
                return now.getYear();
        case 7:
                return now.getDay();
        case 8:
                return (now.getTime() - Date().jinit_Date(now.getYear(), 0, 0).getTime()) / int64(86400000);
        default:
                return 0;
        } }
        return 0;
    }
    

    int64 TimeFromStart()
    {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() / 100;
    }
    

    string NewLine()
    {
        return this.commonSeps_GDUtil.NEW_LINE;
    }
    

    int LastTouchId()
    {
        return 0;
    }
    

    int LastEndedTouchId()
    {
        return 0;
    }
    

    int StartedTouchCount()
    {
        return GDSceneGlobals::current().instructions.startedTouches();
    }
    

    int StartedTouchId(int index)
    {
        return GDSceneGlobals::current().instructions.startedId(index);
    }
    

    int TouchX(int touchId)
    {
        return GDSceneGlobals::current().instructions.touchCoordinate(touchId, true);
    }
    

    int TouchY(int touchId)
    {
        return GDSceneGlobals::current().instructions.touchCoordinate(touchId, false);
    }
    

    int TouchX(int touchId, string name, int unknown)
    {
        return this.TouchX(touchId) + GDSceneGlobals::current().instructions.cameraLeft(name);
    }
    

    int TouchY(int touchId, string name, int unknown)
    {
        return this.TouchY(touchId) + GDSceneGlobals::current().instructions.cameraTop(name);
    }
    

    float ToNumber(string string_)
    {
        return Float::parseFloat(string_);
    }
    

    int StrLength(string string_)
    {
        return int(string_.length());
    }
    

    int StrFind(string string_, string key)
    {
        return String::indexOf(string_, key);
    }
    

    string StrReplaceAll(string string_, string find, string replace)
    {
        return String::replace(string_, find, replace);
    }
    

    string SubStr(string string_, int startIndex, int endIndex)
    {
        return String::substring(string_, startIndex, endIndex);
    }
    

    string ToString(string value)
    {
        return value;
    }
    

    string ToString(int value)
    {
        if (this.abs(value) > 499) {
            return Integer::toString(value);
        } else {
            return this.smallIntegerSingletonFactory_GDUtil.getString(value);
        }
        return "";
    }
    

    string ToString(int64 value)
    {
        return Long::toString(value);
    }
    

    string LargeNumberToString(int64 value)
    {
        return Long::toString(value);
    }
    

    string LargeNumberToString(float value)
    {
        return Long::toString(jdoubleToLong(value));
    }
    

    string ToString(float value)
    {
        this.fStringMaker_GDUtil.delete(0, this.fStringMaker_GDUtil.length());
        return this.fStringMaker_GDUtil.appendfloat(value).toString();
    }
    

    int ToNotString(int value)
    {
        return value;
    }
}

namespace GDUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDUtil().jinit_GDUtil();
    }

    GDUtil@ jcell_instance;
    GDUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GDUtil@ getInstance()
    {
        return GDUtil::instance;
    }
}

