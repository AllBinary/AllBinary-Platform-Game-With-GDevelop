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
module org_allbinary_game_layout_GDUtil;

import jall;
static import java_util_Date;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_canvas_GameGlobalsFactory;
static import org_allbinary_game_configuration_persistance_GDStructure;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_TimeDelayHelper;

class GDUtil : JObjectBase
{
    alias Date = java_util_Date.Date;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias GameGlobalsFactory = org_allbinary_canvas_GameGlobalsFactory.GameGlobalsFactory;
    alias GDStructure = org_allbinary_game_configuration_persistance_GDStructure.GDStructure;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private CommonSeps commonSeps; alias commonSeps_jfield = commonSeps;
    private SmallIntegerSingletonFactory smallIntegerSingletonFactory; alias smallIntegerSingletonFactory_jfield = smallIntegerSingletonFactory;
    private MyRandomFactory randomFactory; alias randomFactory_jfield = randomFactory;
    private GameGlobalsFactory gameGlobalsFactory; alias gameGlobalsFactory_jfield = gameGlobalsFactory;
    private GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton; alias gameTickDisplayInfoSingleton_jfield = gameTickDisplayInfoSingleton;
    GameTickTimeDelayHelper globalsGameTickTimeDelayHelper; alias globalsGameTickTimeDelayHelper_jfield = globalsGameTickTimeDelayHelper;
    private bool adaptResolution; alias adaptResolution_jfield = adaptResolution;
    private string resizeMode = ""; alias resizeMode_jfield = resizeMode;
    private int resolutionWidth; alias resolutionWidth_jfield = resolutionWidth;
    private int resolutionHeight; alias resolutionHeight_jfield = resolutionHeight;
    private string currentSceneName = ""; alias currentSceneName_jfield = currentSceneName;
    private StringMaker fStringMaker; alias fStringMaker_jfield = fStringMaker;
    private static __gshared GDUtil jcell_instance;
    private static ref GDUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDUtil()
{
    this.commonSeps = CommonSeps.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.globalsGameTickTimeDelayHelper = new GameTickTimeDelayHelper(System.currentTimeMillis());
    this.fStringMaker = new StringMaker();
}

this()
{
    this.jfields_GDUtil();
}
    

    static GDUtil getInstance()
    {
        return GDUtil.instance;
    }
    

    double TimeDelta()
    {
        return cast(double) (this.globalsGameTickTimeDelayHelper.timeDelta) * 0.001;
    }
    

    void setAdaptResolution(bool enabled, int projectWidth, int projectHeight)
    {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }
    

    void setResizeMode(string mode)
    {
        this.resizeMode = mode;
    }
    

    bool mouseInsideCanvas()
    {
        int x = this.MouseX();
        int y = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }
    

    void setResolution(int width, int height)
    {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }
    

    void resetResolution()
    {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }
    

    int ScreenWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    void setCurrentSceneName(string name)
    {
        this.currentSceneName = name;
    }
    

    string CurrentSceneName()
    {
        return this.currentSceneName;
    }
    

    int SceneWindowWidth()
    {
        int physical = this.gameTickDisplayInfoSingleton.getLastWidth();
        int other = this.gameTickDisplayInfoSingleton.getLastHeight();
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (jstring_equals("adaptWidth", this.resizeMode) || (jstring_equals("scaleOuter", this.resizeMode) && cast(long) (physical) * cast(long) (this.resolutionHeight) > cast(long) (other) * cast(long) (this.resolutionWidth)))) {
            return cast(int) ((jdiv(cast(long) (this.resolutionHeight) * cast(long) (physical), cast(long) (other))));
        }
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }
    

    float getWindowHeightScale(int designHeight)
    {
        int height = this.gameTickDisplayInfoSingleton.getLastHeight();
        return (height > 0 ? (cast(float) (height)) / cast(float) (designHeight) : 1.0f);
    }
    

    int SceneWindowHeight()
    {
        int physical = this.gameTickDisplayInfoSingleton.getLastHeight();
        int other = this.gameTickDisplayInfoSingleton.getLastWidth();
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (jstring_equals("adaptHeight", this.resizeMode) || (jstring_equals("scaleOuter", this.resizeMode) && cast(long) (physical) * cast(long) (this.resolutionWidth) > cast(long) (other) * cast(long) (this.resolutionHeight)))) {
            return cast(int) ((jdiv(cast(long) (this.resolutionWidth) * cast(long) (physical), cast(long) (other))));
        }
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }
    

    BasicColor createTint(int argb)
    {
        return BasicColorFactory.getInstance().createInstanceA(argb & cast(int) 0xff000000, argb & 0xffffff);
    }
    

    int RandomInRange(int a, int b)
    {
        return Math.min(a, b) + this.Random(Math.abs(b - a));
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
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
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
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }
    

    double DistanceBetweenPositions(double x, double y, double otherX, double otherY)
    {
        double dx = otherX - x;
        double dy = otherY - y;
        return Math.sqrt(dx * dx + dy * dy);
    }
    

    int lerp(int start, int end, double fraction)
    {
        return jprim!(int)(Math.round(cast(double) (start) + (cast(double) (end) - cast(double) (start)) * fraction));
    }
    

    double RandomWithStep(double min, double max, double step)
    {
        if (max <= min || step <= 0.0) {
            return min;
        }
        double intervals = (max - min) / step;
        double choices = Math.floor(intervals + Math.ulp(intervals)) + 1.0;
        return Math.min(max, min + Math.floor(Math.random() * choices) * step);
    }
    

    int RandomWithStep(int min, int max, int step)
    {
        if (max <= min) {
            return min;
        }
        long stride = Math.max(1, step);
        long choices = jdiv((cast(long) (max) - cast(long) (min)), stride) + 1L;
        if (choices <= cast(long) (Integer.MAX_VALUE)) {
            return jprim!(int)((min + this.Random(cast(int) (choices) - 1) * stride));
        }
        return cast(int) ((cast(long) (min) + jdoubleToLong((Math.random() * cast(double) (choices))) * stride));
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
        return (cast(float) (this.randomFactory.getAbsoluteNextInt(jdoubleToInt((range * 1000.0))))) / 1000.0f;
    }
    

    float RandomFloatInRange(double min, double max)
    {
        double next = (max - min);
        float nextF = cast(float) (next) * 1000.0f;
        int nextI = Math.round(nextF);
        int random = this.randomFactory.getAbsoluteNextInt(nextI);
        float randomF = cast(float) (random);
        float result = cast(float) (min) + (randomF / 1000.0f);
        return result;
    }
    

    float RandomFloatInRange(float min, float max)
    {
        float nextF = (max - min) * 1000.0f;
        int nextI = Math.round(nextF);
        int random = this.randomFactory.getAbsoluteNextInt(nextI);
        float randomF = cast(float) (random);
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
    

    string VariableString(JObject anyType)
    {
        return jstr(anyType);
    }
    

    int VariableString(int value)
    {
        return value;
    }
    

    int VariableChildCount(string[] array)
    {
        return cast(int) array.length;
    }
    

    int VariableChildCount(int[] array)
    {
        return cast(int) array.length;
    }
    

    string GlobalVariable(string value)
    {
        return value;
    }
    

    float GlobalVariable(float value)
    {
        return value;
    }
    

    long GlobalVariable(long value)
    {
        return value;
    }
    

    int GlobalVariable(int value)
    {
        return value;
    }
    

    string GlobalVariableString(int value)
    {
        return Integer.toString(value);
    }
    

    string GlobalVariableString(long value)
    {
        return Long.toString(value);
    }
    

    string GlobalVariableString(string value)
    {
        return value;
    }
    

    int GlobalVariableChildCount(string[] array)
    {
        return cast(int) array.length;
    }
    

    int GlobalVariableChildCount(int[] array)
    {
        return cast(int) array.length;
    }
    

    int GlobalVariableChildCount(long[] array)
    {
        return cast(int) array.length;
    }
    

    string GlobalVarToJSON(string value)
    {
        return value;
    }
    

    string GlobalVarToJSON(int value)
    {
        return Integer.toString(value);
    }
    

    string GlobalVarToJSON(long value)
    {
        return Long.toString(value);
    }
    

    int ToJSONType(GDStructure value)
    {
        return value.getJSONType();
    }
    

    string ToJSON(GDStructure value)
    {
        return value.toJSONAsString();
    }
    

    string ToJSON(string value)
    {
        return value;
    }
    

    string ToJSON(int value)
    {
        return Integer.toString(value);
    }
    

    string ToJSON(long value)
    {
        return Long.toString(value);
    }
    

    int SceneInstancesCount(int size)
    {
        return size;
    }
    

    int MouseX()
    {
        return this.gameGlobalsFactory.point.getX();
    }
    

    int MouseY()
    {
        return this.gameGlobalsFactory.point.getY();
    }
    

    int MouseX(string layer, int camera)
    {
        double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseX() - this.SceneWindowWidth() / 2;
        return this.CameraX(layer, camera) + jprim!(int)(Math.round(cast(double) (offset) / zoom));
    }
    

    int MouseY(string layer, int camera)
    {
        double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseY() - this.SceneWindowHeight() / 2;
        return this.CameraY(layer, camera) + jprim!(int)(Math.round(cast(double) (offset) / zoom));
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
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + this.SceneWindowWidth() / 2;
    }
    

    int CameraY(string layer, int camera)
    {
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + this.SceneWindowHeight() / 2;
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
    

    long TimerElapsedTime(TimeDelayHelper timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000L;
    }
    

    int GetArgumentAsNumber(int value)
    {
        return value;
    }
    

    int trunc(double value)
    {
        return jdoubleToInt(value);
    }
    

    int floor(int value)
    {
        return value;
    }
    

    float floor(long value)
    {
        return cast(float) (value);
    }
    

    float floor(float value)
    {
        return cast(float) (Math.floor(cast(double) (value)));
    }
    

    int floor(double value)
    {
        return jdoubleToInt(Math.floor(value));
    }
    

    float mod(double value, double mod)
    {
        return cast(float) ((value % mod));
    }
    

    int mod(int value, int mod)
    {
        return jrem(value, mod);
    }
    

    double XFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math.cos(Math.toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math.sin(Math.toRadians(degrees));
    }
    

    double AngleDifference(double first, double second)
    {
        return Math.IEEEremainder(first - second, 360.0);
    }
    

    double AngleBetweenPositions(double x1, double y1, double x2, double y2)
    {
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1));
    }
    

    int clamp(int value, int minimum, int maximum)
    {
        return Math.min(maximum, Math.max(minimum, value));
    }
    

    int round(int value)
    {
        return value;
    }
    

    long round(long value)
    {
        return value;
    }
    

    long round(double value)
    {
        return Math.round(value);
    }
    

    float round(float value)
    {
        return cast(float) (Math.round(value));
    }
    

    int abs(int value)
    {
        return Math.abs(value);
    }
    

    double abs(double value)
    {
        return Math.abs(value);
    }
    

    float abs(float value)
    {
        return Math.abs(value);
    }
    

    double log2(int value)
    {
        return Math.log(cast(double) (value));
    }
    

    double sqrt(double value)
    {
        return Math.sqrt(value);
    }
    

    double sin(double angle)
    {
        return Math.sin(angle);
    }
    

    double cos(double angle)
    {
        return Math.cos(angle);
    }
    

    double min(double first, double second)
    {
        return Math.min(first, second);
    }
    

    double max(double first, double second)
    {
        return Math.max(first, second);
    }
    

    int min(int min, int max)
    {
        return Math.min(min, max);
    }
    

    int max(int min, int max)
    {
        return Math.max(min, max);
    }
    

    int ceil(double value)
    {
        return jdoubleToInt(Math.ceil(value));
    }
    

    double ToRad(double angdeg)
    {
        return angdeg;
    }
    

    long Time(string field)
    {
        Date now = new Date();
        switch (field) {
        case "timestamp": {
                return now.getTime();
        }
        case "hour": {
                return now.getHours();
        }
        case "min": {
                return now.getMinutes();
        }
        case "sec": {
                return now.getSeconds();
        }
        case "mday": {
                return now.getDate();
        }
        case "mon": {
                return now.getMonth();
        }
        case "year": {
                return now.getYear();
        }
        case "wday": {
                return now.getDay();
        }
        case "yday": {
                return (now.getTime() - new Date(now.getYear(), 0, 0).getTime()) / 86400000L;
        }
        default: {
                return 0L;
        }
        }
        return 0;
    }
    

    long TimeFromStart()
    {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() / 100L;
    }
    

    string NewLine()
    {
        return this.commonSeps.NEW_LINE;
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
        return GDSceneGlobals.current().instructions.startedTouches();
    }
    

    int StartedTouchId(int index)
    {
        return GDSceneGlobals.current().instructions.startedId(index);
    }
    

    int TouchX(int touchId)
    {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true);
    }
    

    int TouchY(int touchId)
    {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false);
    }
    

    int TouchX(int touchId, string name, int unknown)
    {
        return this.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name);
    }
    

    int TouchY(int touchId, string name, int unknown)
    {
        return this.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name);
    }
    

    float ToNumber(string string_)
    {
        return Float.parseFloat(string_);
    }
    

    int StrLength(string string_)
    {
        return jlength(string_);
    }
    

    int StrFind(string string_, string key)
    {
        return jstring_indexOf(string_, key);
    }
    

    string StrReplaceAll(string string_, string find, string replace)
    {
        return jstring_replace(string_, find, replace);
    }
    

    string SubStr(string string_, int startIndex, int endIndex)
    {
        return jstring_substring(string_, startIndex, endIndex);
    }
    

    string ToString(string value)
    {
        return value;
    }
    

    string ToString(int value)
    {
        if (this.abs(value) > 499) {
            return Integer.toString(value);
        } else {
            return this.smallIntegerSingletonFactory.getString(value);
        }
        return null;
    }
    

    string ToString(long value)
    {
        return Long.toString(value);
    }
    

    string LargeNumberToString(long value)
    {
        return Long.toString(value);
    }
    

    string LargeNumberToString(float value)
    {
        return Long.toString(jdoubleToLong(value));
    }
    

    string ToString(float value)
    {
        this.fStringMaker.delete_(0, this.fStringMaker.length());
        return jstr(this.fStringMaker.appendfloat(value));
    }
    

    int ToNotString(int value)
    {
        return value;
    }
}

