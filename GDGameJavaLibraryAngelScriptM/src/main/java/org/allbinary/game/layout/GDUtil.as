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
    @this.fStringMaker_GDUtil = StringMaker().jinit_StringMaker();
    }

    GDUtil@ jinit_GDUtil()
    {
        this.jfields_GDUtil();
        return this;
    }
    

    double TimeDelta()
    {
        return this.globalsGameTickTimeDelayHelper.timeDelta * .001;
    }
    

    int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton_GDUtil.getLastWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton_GDUtil.getLastHeight();
    }
    

    int Random(int range)
    {
        return this.randomFactory_GDUtil.getAbsoluteNextInt(range + 1);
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
    

    int MouseX(string string_, int value)
    {
        return this.gameGlobalsFactory_GDUtil.point.getX();
    }
    

    int MouseY(string string_, int value)
    {
        return this.gameGlobalsFactory_GDUtil.point.getY();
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
        return this.gameTickDisplayInfoSingleton_GDUtil.getLastWidth();
    }
    

    int64 TimerElapsedTime(TimeDelayHelper@ timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000;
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
    

    int mod(int value, int mod)
    {
        return value % mod;
    }
    

    int round(int value)
    {
        return value;
    }
    

    int64 round(int64 value)
    {
        return value;
    }
    

    float round(float value)
    {
        return float(Math::round(value));
    }
    

    int abs(int value)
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
    

    double sin(double angle)
    {
        return Math::sin(angle);
    }
    

    double cos(double angle)
    {
        return Math::cos(angle);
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

