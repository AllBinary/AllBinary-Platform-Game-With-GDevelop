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
    alias GameGlobalsFactory = org_allbinary_canvas_GameGlobalsFactory.GameGlobalsFactory;
    alias GDStructure = org_allbinary_game_configuration_persistance_GDStructure.GDStructure;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private CommonSeps commonSeps;
    private SmallIntegerSingletonFactory smallIntegerSingletonFactory;
    private MyRandomFactory randomFactory;
    private GameGlobalsFactory gameGlobalsFactory;
    private GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
    GameTickTimeDelayHelper globalsGameTickTimeDelayHelper;
    private StringMaker fStringMaker;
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
    

    int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
    }
    

    int Random(int range)
    {
        return this.randomFactory.getAbsoluteNextInt(range + 1);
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
    

    int MouseX(string string_, int value)
    {
        return this.gameGlobalsFactory.point.getX();
    }
    

    int MouseY(string string_, int value)
    {
        return this.gameGlobalsFactory.point.getY();
    }
    

    int CameraX(string string_, int value)
    {
        return 0;
    }
    

    int CameraY(string string_, int value)
    {
        return 0;
    }
    

    int CameraWidth(string string_, int value)
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    long TimerElapsedTime(TimeDelayHelper timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000L;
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
    

    int mod(int value, int mod)
    {
        return value % mod;
    }
    

    int round(int value)
    {
        return value;
    }
    

    long round(long value)
    {
        return value;
    }
    

    float round(float value)
    {
        return cast(float) (Math.round(value));
    }
    

    int abs(int value)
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
    

    double sin(double angle)
    {
        return Math.sin(angle);
    }
    

    double cos(double angle)
    {
        return Math.cos(angle);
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
    

    int TouchX(int touchId, string name, int unknown)
    {
        return 0;
    }
    

    int TouchY(int touchId, string name, int unknown)
    {
        return 0;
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

