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
using Date = java.util.Date;
using GDSceneGlobals = org.allbinary.game.canvas.GDSceneGlobals;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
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

    private bool adaptResolution = false;
    private string resizeMode = "";
    public virtual void setAdaptResolution(bool enabled, int projectWidth, int projectHeight)
    {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }

    public virtual void setResizeMode(string mode)
    {
        this.resizeMode = mode;
    }

    public virtual bool mouseInsideCanvas()
    {
        int x = this.MouseX();
        int y = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }

    private int resolutionWidth = 0;
    private int resolutionHeight = 0;
    public virtual void setResolution(int width, int height)
    {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }

    public virtual void resetResolution()
    {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }

    public virtual int ScreenWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    private string currentSceneName = "";
    public virtual void setCurrentSceneName(string name)
    {
        this.currentSceneName = name;
    }

    public virtual string CurrentSceneName()
    {
        return this.currentSceneName;
    }

    public virtual int SceneWindowWidth()
    {
        int physical = this.gameTickDisplayInfoSingleton.getLastWidth();
        int other = this.gameTickDisplayInfoSingleton.getLastHeight();
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && ("adaptWidth".Equals(this.resizeMode) || ("scaleOuter".Equals(this.resizeMode) && unchecked(((long) physical)) * unchecked(((long) this.resolutionHeight)) > unchecked(((long) other)) * unchecked(((long) this.resolutionWidth))))) {
            return unchecked(((int) (JavaOps.div(unchecked(((long) this.resolutionHeight)) * unchecked(((long) physical)), unchecked(((long) other))))));
        }
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }

    public virtual float getWindowHeightScale(int designHeight)
    {
        int height = this.gameTickDisplayInfoSingleton.getLastHeight();
        return (height > 0 ? (((float) height)) / ((float) designHeight) : 1.0f);
    }

    public virtual int SceneWindowHeight()
    {
        int physical = this.gameTickDisplayInfoSingleton.getLastHeight();
        int other = this.gameTickDisplayInfoSingleton.getLastWidth();
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && ("adaptHeight".Equals(this.resizeMode) || ("scaleOuter".Equals(this.resizeMode) && unchecked(((long) physical)) * unchecked(((long) this.resolutionWidth)) > unchecked(((long) other)) * unchecked(((long) this.resolutionHeight))))) {
            return unchecked(((int) (JavaOps.div(unchecked(((long) this.resolutionWidth)) * unchecked(((long) physical)), unchecked(((long) other))))));
        }
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }

    public virtual BasicColor createTint(int argb)
    {
        return BasicColorFactory.getInstance().createInstanceA(argb & unchecked((int) 0xff000000), argb & 0xffffff);
    }

    public virtual int RandomInRange(int a, int b)
    {
        return Math.Min(a, b) + this.Random(JavaOps.abs(b - a));
    }

    public virtual int CameraBorderLeft()
    {
        return this.CameraX("", 0) - this.SceneWindowWidth() / 2;
    }

    public virtual int CameraBorderLeft(string layer)
    {
        return this.CameraBorderLeft(layer, 0);
    }

    public virtual int CameraBorderTop(string layer)
    {
        return this.CameraBorderTop(layer, 0);
    }

    public virtual int CameraBorderBottom(string layer)
    {
        return this.CameraBorderBottom(layer, 0);
    }

    public virtual double CameraZoom(string layer, int camera)
    {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
    }

    public virtual int CameraBorderLeft(string layer, int camera)
    {
        return this.CameraX(layer, camera) - this.SceneWindowWidth() / 2;
    }

    public virtual int CameraBorderTop(string layer, int camera)
    {
        return this.CameraY(layer, camera) - this.SceneWindowHeight() / 2;
    }

    public virtual int CameraBorderRight(string layer, int camera)
    {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth();
    }

    public virtual int CameraBorderBottom(string layer, int camera)
    {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight();
    }

    public virtual int CameraBorderTop()
    {
        return this.CameraY("", 0) - this.SceneWindowHeight() / 2;
    }

    public virtual int CameraBorderRight()
    {
        return this.CameraBorderLeft() + this.SceneWindowWidth();
    }

    public virtual int CameraBorderRight(string layer)
    {
        int width = this.SceneWindowWidth();
        return this.CameraX(layer, 0) - width / 2 + width;
    }

    public virtual int CameraBorderBottom()
    {
        return this.CameraBorderTop() + this.SceneWindowHeight();
    }

    public virtual int CursorX()
    {
        return this.MouseX() + this.CameraBorderLeft();
    }

    public virtual int CursorY()
    {
        return this.MouseY() + this.CameraBorderTop();
    }

    public virtual int CursorX(string layer, int camera)
    {
        return this.MouseX() + this.CameraBorderLeft(layer, camera);
    }

    public virtual int CursorY(string layer, int camera)
    {
        return this.MouseY() + this.CameraBorderTop(layer, camera);
    }

    public virtual int Random(int range)
    {
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }

    public virtual double DistanceBetweenPositions(double x, double y, double otherX, double otherY)
    {
        double dx = otherX - x;
        double dy = otherY - y;
        return Math.Sqrt(dx * dx + dy * dy);
    }

    public virtual int lerp(int start, int end, double fraction)
    {
        return ((int) global::java.lang.JavaMath.round(((double) start) + (((double) end) - ((double) start)) * fraction));
    }

    public virtual double RandomWithStep(double min, double max, double step)
    {
        if (max <= min || step <= 0.0) {
            return min;
        }
        double intervals = (max - min) / step;
        double choices = Math.Floor(intervals + global::java.lang.JavaMath.ulp(intervals)) + 1;
        return Math.Min(max, min + Math.Floor(global::java.lang.JavaMath.random() * choices) * step);
    }

    public virtual int RandomWithStep(int min, int max, int step)
    {
        if (max <= min) {
            return min;
        }
        long stride = Math.Max(1, step);
        long choices = JavaOps.div((unchecked(((long) max)) - unchecked(((long) min))), stride) + 1L;
        if (choices <= unchecked(((long) int.MaxValue))) {
            return ((int) (min + this.Random(unchecked(((int) choices)) - 1) * stride));
        }
        return unchecked(((int) (unchecked(((long) min)) + ((long) (global::java.lang.JavaMath.random() * choices)) * stride)));
    }

    public virtual float RandomFloat(double range)
    {
        if (range <= 0.0) {
            return 0f;
        }
        return this.Random(range);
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

    public virtual string GlobalVariableString(int value)
    {
        return (value).ToString();
    }

    public virtual string GlobalVariableString(long value)
    {
        return (value).ToString();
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

    public virtual int MouseX(string layer, int camera)
    {
        double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseX() - this.SceneWindowWidth() / 2;
        return this.CameraX(layer, camera) + ((int) global::java.lang.JavaMath.round(((double) offset) / zoom));
    }

    public virtual int MouseY(string layer, int camera)
    {
        double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        int offset = this.MouseY() - this.SceneWindowHeight() / 2;
        return this.CameraY(layer, camera) + ((int) global::java.lang.JavaMath.round(((double) offset) / zoom));
    }

    public virtual int CameraCenterX()
    {
        return this.CameraX("", 0);
    }

    public virtual int CameraCenterY()
    {
        return this.CameraY("", 0);
    }

    public virtual int CameraCenterX(string layer)
    {
        return this.CameraX(layer, 0);
    }

    public virtual int CameraCenterY(string layer)
    {
        return this.CameraY(layer, 0);
    }

    public virtual int CameraCenterX(string layer, int camera)
    {
        return this.CameraX(layer, camera);
    }

    public virtual int CameraCenterY(string layer, int camera)
    {
        return this.CameraY(layer, camera);
    }

    public virtual int CameraX()
    {
        return this.CameraX("", 0);
    }

    public virtual int CameraX(string layer, int camera)
    {
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + this.SceneWindowWidth() / 2;
    }

    public virtual int CameraY(string layer, int camera)
    {
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + this.SceneWindowHeight() / 2;
    }

    public virtual int CameraWidth()
    {
        return this.CameraWidth("", 0);
    }

    public virtual int CameraHeight()
    {
        return this.CameraHeight("", 0);
    }

    public virtual int CameraWidth(string layer, int camera)
    {
        return this.SceneWindowWidth();
    }

    public virtual int CameraHeight(string layer, int camera)
    {
        return this.SceneWindowHeight();
    }

    public virtual long TimerElapsedTime(TimeDelayHelper timeDelayHelper)
    {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / 1000;
    }

    public virtual int GetArgumentAsNumber(int value)
    {
        return value;
    }

    public virtual int trunc(double value)
    {
        return ((int) value);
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

    public virtual int floor(double value)
    {
        return ((int) Math.Floor(value));
    }

    public virtual float mod(double value, double mod)
    {
        return ((float) (value % mod));
    }

    public virtual int mod(int value, int mod)
    {
        return JavaOps.rem(value, mod);
    }

    public virtual double XFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math.Cos(((degrees) * 0.017453292519943295));
    }

    public virtual double YFromAngleAndDistance(double degrees, double distance)
    {
        return distance * Math.Sin(((degrees) * 0.017453292519943295));
    }

    public virtual double AngleDifference(double first, double second)
    {
        return global::java.lang.JavaMath.IEEEremainder(first - second, 360.0);
    }

    public virtual double AngleBetweenPositions(double x1, double y1, double x2, double y2)
    {
        return ((Math.Atan2(y2 - y1, x2 - x1)) * 57.29577951308232);
    }

    public virtual int clamp(int value, int minimum, int maximum)
    {
        return Math.Min(maximum, Math.Max(minimum, value));
    }

    public virtual int round(int value)
    {
        return value;
    }

    public virtual long round(long value)
    {
        return value;
    }

    public virtual long round(double value)
    {
        return global::java.lang.JavaMath.round(value);
    }

    public virtual float round(float value)
    {
        return ((float) global::java.lang.JavaMath.round(value));
    }

    public virtual int abs(int value)
    {
        return JavaOps.abs(value);
    }

    public virtual double abs(double value)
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

    public virtual double sqrt(double value)
    {
        return Math.Sqrt(value);
    }

    public virtual double sin(double angle)
    {
        return Math.Sin(angle);
    }

    public virtual double cos(double angle)
    {
        return Math.Cos(angle);
    }

    public virtual double min(double first, double second)
    {
        return Math.Min(first, second);
    }

    public virtual double max(double first, double second)
    {
        return Math.Max(first, second);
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

    public virtual long Time(string field)
    {
        Date now = new Date();
        switch (field) {
            case "timestamp":
                return now.getTime();
            case "hour":
                return now.getHours();
            case "min":
                return now.getMinutes();
            case "sec":
                return now.getSeconds();
            case "mday":
                return now.getDate();
            case "mon":
                return now.getMonth();
            case "year":
                return now.getYear();
            case "wday":
                return now.getDay();
            case "yday":
                return (now.getTime() - new Date(now.getYear(), 0, 0).getTime()) / 86400000L;
            default:
                return 0L;
        }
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

    public virtual int StartedTouchCount()
    {
        return GDSceneGlobals.current().instructions.startedTouches();
    }

    public virtual int StartedTouchId(int index)
    {
        return GDSceneGlobals.current().instructions.startedId(index);
    }

    public virtual int TouchX(int touchId)
    {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true);
    }

    public virtual int TouchY(int touchId)
    {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false);
    }

    public virtual int TouchX(int touchId, string name, int unknown)
    {
        return this.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name);
    }

    public virtual int TouchY(int touchId, string name, int unknown)
    {
        return this.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name);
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

