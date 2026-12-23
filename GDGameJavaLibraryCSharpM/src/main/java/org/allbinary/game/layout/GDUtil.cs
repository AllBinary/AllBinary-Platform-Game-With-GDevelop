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

using System;
using System.Linq;
using GameGlobalsFactory = org.allbinary.canvas.GameGlobalsFactory;
using GDStructure = org.allbinary.game.configuration.persistance.GDStructure;
using MyRandomFactory = org.allbinary.game.rand.MyRandomFactory;
using GameTickDisplayInfoSingleton = org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using CommonSeps = org.allbinary.@string.CommonSeps;
using GameTickTimeDelayHelper = org.allbinary.time.GameTickTimeDelayHelper;
using TimeDelayHelper = org.allbinary.time.TimeDelayHelper;

namespace org.allbinary.game.layout;

public class GDUtil
{
    private static readonly GDUtil instance = new GDUtil();
    public static GDUtil getInstance()
    {
        return GDUtil.instance;
    }

    private readonly CommonSeps commonSeps = CommonSeps.getInstance();
    private readonly SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private readonly MyRandomFactory randomFactory = MyRandomFactory.getInstance();
    private readonly GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
    private readonly GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    public readonly GameTickTimeDelayHelper globalsGameTickTimeDelayHelper = new GameTickTimeDelayHelper(DateTimeOffset.Now.ToUnixTimeMilliseconds());
    public virtual double TimeDelta()
    {
        return this.globalsGameTickTimeDelayHelper.timeDelta * .001;
    }

    public virtual int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    public virtual int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
    }

    public virtual int Random(int range)
    {
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }

    public virtual float Random(double range)
    {
        return (((float) this.randomFactory.getAbsoluteNextInt(((int) (range * 1000.0))))) / 1000f;
    }

    public virtual float RandomFloatInRange(double min, double max)
    {
        double next = (max - min);
        float nextF = ((float) next) * 1000f;
        int nextI = global::java.lang.JavaMath.round(nextF);
        int random = this.randomFactory.getAbsoluteNextInt(nextI);
        float randomF = ((float) random);
        float result = ((float) min) + (randomF / 1000f);
        return result;
    }

    public virtual float RandomFloatInRange(float min, float max)
    {
        float nextF = (max - min) * 1000f;
        int nextI = global::java.lang.JavaMath.round(nextF);
        int random = this.randomFactory.getAbsoluteNextInt(nextI);
        float randomF = ((float) random);
        float result = min + (randomF / 1000f);
        return result;
    }

    public virtual int Variable(int value)
    {
        return value;
    }

    public virtual float Variable(float value)
    {
        return value;
    }

    public virtual double Variable(double value)
    {
        return value;
    }

    public virtual string Variable(string value)
    {
        return value;
    }

    public virtual string VariableString(string @string)
    {
        return @string;
    }

    public virtual string VariableString(object anyType)
    {
        return JavaText.toString(anyType);
    }

    public virtual int VariableString(int value)
    {
        return value;
    }

    public virtual int VariableChildCount(string[] array)
    {
        return array.Length;
    }

    public virtual int VariableChildCount(int[] array)
    {
        return array.Length;
    }

    public virtual string GlobalVariable(string value)
    {
        return value;
    }

    public virtual float GlobalVariable(float value)
    {
        return value;
    }

    public virtual long GlobalVariable(long value)
    {
        return value;
    }

    public virtual int GlobalVariable(int value)
    {
        return value;
    }

    public virtual string GlobalVariableString(string value)
    {
        return value;
    }

    public virtual int GlobalVariableChildCount(string[] array)
    {
        return array.Length;
    }

    public virtual int GlobalVariableChildCount(int[] array)
    {
        return array.Length;
    }

    public virtual int GlobalVariableChildCount(long[] array)
    {
        return array.Length;
    }

    public virtual string GlobalVarToJSON(string value)
    {
        return value;
    }

    public virtual string GlobalVarToJSON(int value)
    {
        return (value).ToString();
    }

    public virtual string GlobalVarToJSON(long value)
    {
        return (value).ToString();
    }

    public virtual int ToJSONType(GDStructure value)
    {
        return value.getJSONType();
    }

    public virtual string ToJSON(GDStructure value)
    {
        return value.toJSONAsString();
    }

    public virtual string ToJSON(string value)
    {
        return value;
    }

    public virtual string ToJSON(int value)
    {
        return (value).ToString();
    }

    public virtual string ToJSON(long value)
    {
        return (value).ToString();
    }

    public virtual int SceneInstancesCount(int size)
    {
        return size;
    }

    public virtual int MouseX()
    {
        return this.gameGlobalsFactory.point.getX();
    }

    public virtual int MouseY()
    {
        return this.gameGlobalsFactory.point.getY();
    }

    public virtual int MouseX(string @string, int value)
    {
        return this.gameGlobalsFactory.point.getX();
    }

    public virtual int MouseY(string @string, int value)
    {
        return this.gameGlobalsFactory.point.getY();
    }

    public virtual int CameraX(string @string, int value)
    {
        return 0;
    }

    public virtual int CameraY(string @string, int value)
    {
        return 0;
    }

    public virtual int CameraWidth(string @string, int value)
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    public virtual long TimerElapsedTime(TimeDelayHelper timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000;
    }

    public virtual int floor(int value)
    {
        return value;
    }

    public virtual float floor(long value)
    {
        return ((float) value);
    }

    public virtual float floor(float value)
    {
        return ((float) Math.Floor(((double) value)));
    }

    public virtual int mod(int value, int mod)
    {
        return JavaOps.rem(value, mod);
    }

    public virtual int round(int value)
    {
        return value;
    }

    public virtual long round(long value)
    {
        return value;
    }

    public virtual float round(float value)
    {
        return ((float) global::java.lang.JavaMath.round(value));
    }

    public virtual int abs(int value)
    {
        return JavaOps.abs(value);
    }

    public virtual float abs(float value)
    {
        return JavaOps.abs(value);
    }

    public virtual double log2(int value)
    {
        return Math.Log(((double) value));
    }

    public virtual double sin(double angle)
    {
        return Math.Sin(angle);
    }

    public virtual double cos(double angle)
    {
        return Math.Cos(angle);
    }

    public virtual int min(int min, int max)
    {
        return Math.Min(min, max);
    }

    public virtual int max(int min, int max)
    {
        return Math.Max(min, max);
    }

    public virtual int ceil(double value)
    {
        return ((int) Math.Ceiling(value));
    }

    public virtual double ToRad(double angdeg)
    {
        return angdeg;
    }

    public virtual long TimeFromStart()
    {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() / 100;
    }

    public virtual string NewLine()
    {
        return this.commonSeps.NEW_LINE;
    }

    public virtual int LastTouchId()
    {
        return 0;
    }

    public virtual int LastEndedTouchId()
    {
        return 0;
    }

    public virtual int TouchX(int touchId, string name, int unknown)
    {
        return 0;
    }

    public virtual int TouchY(int touchId, string name, int unknown)
    {
        return 0;
    }

    public virtual float ToNumber(string @string)
    {
        return JavaOps.parseFloat(@string);
    }

    public virtual int StrLength(string @string)
    {
        return @string.Length;
    }

    public virtual int StrFind(string @string, string key)
    {
        return @string.indexOf(key);
    }

    public virtual string StrReplaceAll(string @string, string find, string replace)
    {
        return @string.Replace(find, replace);
    }

    public virtual string SubStr(string @string, int startIndex, int endIndex)
    {
        return @string.Substring(startIndex, (endIndex) - (startIndex));
    }

    public virtual string ToString(string value)
    {
        return value;
    }

    public virtual string ToString(int value)
    {
        if (this.abs(value) > 499) {
            return (value).ToString();
        } else {
            return this.smallIntegerSingletonFactory.getString(value);
        }
    }

    public virtual string ToString(long value)
    {
        return (value).ToString();
    }

    public virtual string LargeNumberToString(long value)
    {
        return (value).ToString();
    }

    public virtual string LargeNumberToString(float value)
    {
        return (((long) value)).ToString();
    }

    private readonly StringMaker fStringMaker = new StringMaker();
    public virtual string ToString(float value)
    {
        this.fStringMaker.delete(0, this.fStringMaker.length());
        return this.fStringMaker.appendfloat(value).ToString();
    }

    public virtual int ToNotString(int value)
    {
        return value;
    }

}

