/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import java.util.Date;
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

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDUtil {
    private static final GDUtil instance = new GDUtil();

    /**      * @return the instance      */
    public static GDUtil getInstance() {
        return GDUtil.instance;
    }

    private final CommonSeps commonSeps = CommonSeps.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final MyRandomFactory randomFactory = MyRandomFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    public final GameTickTimeDelayHelper globalsGameTickTimeDelayHelper = new GameTickTimeDelayHelper(System.currentTimeMillis());

    public double TimeDelta() {
        return this.globalsGameTickTimeDelayHelper.@timeDelta * 0.001d;
    }

    private boolean adaptResolution;

    private String resizeMode = '';

    public void setAdaptResolution(final boolean enabled, final int projectWidth, final int projectHeight) {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.@adaptResolution = enabled;
    }

    public void setResizeMode(final String mode) {
        this.@resizeMode = mode;
    }

    public boolean mouseInsideCanvas() {
        final int x = this.MouseX();
        final int y = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }

    private int resolutionWidth;

    private int resolutionHeight;

    public void setResolution(final int width, final int height) {
        if (width > 0 && height > 0) {
            this.@resolutionWidth = width;
            this.@resolutionHeight = height;
        }
    }

    public void resetResolution() {
        this.@adaptResolution = false;
        this.@resizeMode = '';
        this.@resolutionWidth = 0;
        this.@resolutionHeight = 0;
    }

    public int ScreenWidth() {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    private String currentSceneName = '';

    public void setCurrentSceneName(final String name) {
        this.@currentSceneName = name;
    }

    public String CurrentSceneName() {
        return this.currentSceneName;
    }

    public int SceneWindowWidth() {
        final int physical = this.gameTickDisplayInfoSingleton.getLastWidth();
        final int other = this.gameTickDisplayInfoSingleton.getLastHeight();
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && ('adaptWidth'.equals(this.resizeMode) || ('scaleOuter'.equals(this.resizeMode) && ((long) physical) * this.resolutionHeight > ((long) other) * this.resolutionWidth))) {
            return ((int) (Math.divideExact(((long) this.resolutionHeight) * physical, ((long) other))));
        }
        return this.resolutionWidth > 0 ? this.resolutionWidth : physical;
    }

    /**      * @return the height of the window as a share of the height the game was made for      */
    public float getWindowHeightScale(final int designHeight) {
        final int height = this.gameTickDisplayInfoSingleton.getLastHeight();
        return height > 0 ? ((float) ((((float) height)) / designHeight)) : 1.0f;
    }

    public int SceneWindowHeight() {
        final int physical = this.gameTickDisplayInfoSingleton.getLastHeight();
        final int other = this.gameTickDisplayInfoSingleton.getLastWidth();
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && ('adaptHeight'.equals(this.resizeMode) || ('scaleOuter'.equals(this.resizeMode) && ((long) physical) * this.resolutionWidth > ((long) other) * this.resolutionHeight))) {
            return ((int) (Math.divideExact(((long) this.resolutionWidth) * physical, ((long) other))));
        }
        return this.resolutionHeight > 0 ? this.resolutionHeight : physical;
    }

    // Event expressions can generate a different tint on every spawn.
    public BasicColor createTint(final int argb) {
        return BasicColorFactory.getInstance().createInstanceA(argb & ((int) 0xff000000L), argb & 0xffffff);
    }

    public int RandomInRange(final int a, final int b) {
        return Math.min(a, b) + this.Random(Math.abs(b - a));
    }

    public int CameraBorderLeft() {
        return this.CameraX('', 0) - Math.divideExact(this.SceneWindowWidth(), 2);
    }

    public int CameraBorderLeft(final String layer) {
        return this.CameraBorderLeft(layer, 0);
    }

    public int CameraBorderTop(final String layer) {
        return this.CameraBorderTop(layer, 0);
    }

    public int CameraBorderBottom(final String layer) {
        return this.CameraBorderBottom(layer, 0);
    }

    public double CameraZoom(final String layer, final int camera) {
        return GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().@instructions.cameraZoom(layer) : 1.0d;
    }

    public int CameraBorderLeft(final String layer, final int camera) {
        return this.CameraX(layer, camera) - Math.divideExact(this.SceneWindowWidth(), 2);
    }

    public int CameraBorderTop(final String layer, final int camera) {
        return this.CameraY(layer, camera) - Math.divideExact(this.SceneWindowHeight(), 2);
    }

    public int CameraBorderRight(final String layer, final int camera) {
        return this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth();
    }

    public int CameraBorderBottom(final String layer, final int camera) {
        return this.CameraBorderTop(layer, camera) + this.SceneWindowHeight();
    }

    public int CameraBorderTop() {
        return this.CameraY('', 0) - Math.divideExact(this.SceneWindowHeight(), 2);
    }

    public int CameraBorderRight() {
        return this.CameraBorderLeft() + this.SceneWindowWidth();
    }

    public int CameraBorderRight(final String layer) {
        final int width = this.SceneWindowWidth();
        return this.CameraX(layer, 0) - Math.divideExact(width, 2) + width;
    }

    public int CameraBorderBottom() {
        return this.CameraBorderTop() + this.SceneWindowHeight();
    }

    public int CursorX() {
        return this.MouseX() + this.CameraBorderLeft();
    }

    public int CursorY() {
        return this.MouseY() + this.CameraBorderTop();
    }

    public int CursorX(final String layer, final int camera) {
        return this.MouseX() + this.CameraBorderLeft(layer, camera);
    }

    public int CursorY(final String layer, final int camera) {
        return this.MouseY() + this.CameraBorderTop(layer, camera);
    }

    public int Random(final int range) {
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }

    public double DistanceBetweenPositions(final double x, final double y, final double otherX, final double otherY) {
        final double dx = otherX - x;
        final double dy = otherY - y;
        return Math.sqrt(dx * dx + dy * dy);
    }

    public int lerp(final int start, final int end, final double fraction) {
        return ((int) Math.round(start + (((double) end) - start) * fraction));
    }

    public double RandomWithStep(final double min, final double max, final double step) {
        if (max <= min || step <= 0) {
            return min;
        }
        final double intervals = (max - min) / step;
        final double choices = Math.floor(intervals + Math.ulp(intervals)) + 1;
        return Math.min(max, min + Math.floor(Math.random() * choices) * step);
    }

    public int RandomWithStep(final int min, final int max, final int step) {
        if (max <= min) {
            return min;
        }
        final long stride = Math.max(1, step);
        final long choices = Math.divideExact((((long) max) - min), stride) + 1;
        if (choices <= Integer.MAX_VALUE) {
            return ((int) (min + this.Random(((int) choices) - 1) * stride));
        }
        return ((int) (min + ((long) (Math.random() * choices)) * stride));
    }

    public float RandomFloat(final double range) {
        if (range <= 0) {
            return 0;
        }
        return this.Random(range);
    }

    public float Random(final double range) {
        return ((float) ((((float) this.randomFactory.getAbsoluteNextInt(((int) (range * 1000))))) / 1000));
    }

    public float RandomFloatInRange(final double min, final double max) {
        final double next = (max - min);
        //this.logUtil.putF("NEXT: " + next, this, this.commonStrings.PROCESS);
        final float nextF = ((float) (((float) next) * 1000));
        //this.logUtil.putF("NEXTF: " + nextF, this, this.commonStrings.PROCESS);
        final int nextI = Math.round(nextF);
        //this.logUtil.putF("NEXTI: " + nextI, this, this.commonStrings.PROCESS);
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        //this.logUtil.putF("RANDOM: " + random, this, this.commonStrings.PROCESS);
        final float randomF = ((float) random);
        //this.logUtil.putF("RANDOMF: " + randomF, this, this.commonStrings.PROCESS);
        final float result = ((float) (((float) min) + (((float) (randomF / 1000)))));
        //this.logUtil.putF("RESULT: " + result, this, this.commonStrings.PROCESS);
        return result;
    }

    public float RandomFloatInRange(final float min, final float max) {
        final float nextF = ((float) (((float) (((float) (max - min)))) * 1000));
        //this.logUtil.putF("NEXTF: " + nextF, this, this.commonStrings.PROCESS);
        final int nextI = Math.round(nextF);
        //this.logUtil.putF("NEXTI: " + nextI, this, this.commonStrings.PROCESS);
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        //this.logUtil.putF("RANDOM: " + random, this, this.commonStrings.PROCESS);
        final float randomF = ((float) random);
        //this.logUtil.putF("RANDOMF: " + randomF, this, this.commonStrings.PROCESS);
        final float result = ((float) (((float) min) + (((float) (randomF / 1000)))));
        //this.logUtil.putF("RESULT: " + result, this, this.commonStrings.PROCESS);
        return result;
    }

    public int Variable(final int value) {
        return value;
    }

    public float Variable(final float value) {
        return value;
    }

    public double Variable(final double value) {
        return value;
    }

    public String Variable(final String value) {
        return value;
    }

    public String VariableString(final String string) {
        return string;
    }

    public String VariableString(final Object anyType) {
        return anyType.toString();
    }

    public int VariableString(final int value) {
        return value;
    }

    public int VariableChildCount(final String[] array) {
        return array.length;
    }

    public int VariableChildCount(final int[] array) {
        return array.length;
    }

    public String GlobalVariable(final String value) {
        return value;
    }

    public float GlobalVariable(final float value) {
        return value;
    }

    public long GlobalVariable(final long value) {
        return value;
    }

    public int GlobalVariable(final int value) {
        return value;
    }

    public String GlobalVariableString(final int value) {
        return Integer.toString(value);
    }

    public String GlobalVariableString(final long value) {
        return Long.toString(value);
    }

    public String GlobalVariableString(final String value) {
        return value;
    }

    public int GlobalVariableChildCount(final String[] array) {
        return array.length;
    }

    public int GlobalVariableChildCount(final int[] array) {
        return array.length;
    }

    public int GlobalVariableChildCount(final long[] array) {
        return array.length;
    }

    public String GlobalVarToJSON(final String value) {
        return value;
    }

    public String GlobalVarToJSON(final int value) {
        return Integer.toString(value);
    }

    public String GlobalVarToJSON(final long value) {
        return Long.toString(value);
    }

    public int ToJSONType(final GDStructure value) {
        return value.getJSONType();
    }

    public String ToJSON(final GDStructure value) {
        return value.toJSONAsString();
    }

    public String ToJSON(final String value) {
        return value;
    }

    public String ToJSON(final int value) {
        return Integer.toString(value);
    }

    public String ToJSON(final long value) {
        return Long.toString(value);
    }

    public int SceneInstancesCount(final int size) {
        return size;
    }

    public int MouseX() {
        return this.gameGlobalsFactory.@point.getX();
    }

    public int MouseY() {
        return this.gameGlobalsFactory.@point.getY();
    }

    public int MouseX(final String layer, final int camera) {
        final double zoom = GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().@instructions.cameraZoom(layer) : 1.0d;
        final int offset = this.MouseX() - Math.divideExact(this.SceneWindowWidth(), 2);
        return this.CameraX(layer, camera) + ((int) Math.round(offset / zoom));
    }

    public int MouseY(final String layer, final int camera) {
        final double zoom = GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().@instructions.cameraZoom(layer) : 1.0d;
        final int offset = this.MouseY() - Math.divideExact(this.SceneWindowHeight(), 2);
        return this.CameraY(layer, camera) + ((int) Math.round(offset / zoom));
    }

    public int CameraCenterX() {
        return this.CameraX('', 0);
    }

    public int CameraCenterY() {
        return this.CameraY('', 0);
    }

    public int CameraCenterX(final String layer) {
        return this.CameraX(layer, 0);
    }

    public int CameraCenterY(final String layer) {
        return this.CameraY(layer, 0);
    }

    public int CameraCenterX(final String layer, final int camera) {
        return this.CameraX(layer, camera);
    }

    public int CameraCenterY(final String layer, final int camera) {
        return this.CameraY(layer, camera);
    }

    public int CameraX() {
        return this.CameraX('', 0);
    }

    public int CameraX(final String layer, final int camera) {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().@instructions.cameraLeft(layer) : 0) + Math.divideExact(this.SceneWindowWidth(), 2);
    }

    public int CameraY(final String layer, final int camera) {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().@instructions.cameraTop(layer) : 0) + Math.divideExact(this.SceneWindowHeight(), 2);
    }

    public int CameraWidth() {
        return this.CameraWidth('', 0);
    }

    public int CameraHeight() {
        return this.CameraHeight('', 0);
    }

    public int CameraWidth(final String layer, final int camera) {
        return this.SceneWindowWidth();
    }

    public int CameraHeight(final String layer, final int camera) {
        return this.SceneWindowHeight();
    }

    public long TimerElapsedTime(final TimeDelayHelper timeDelayHelper) {
        return Math.divideExact(timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.@lastStartTime), ((long) 1000));
    }

    // Legacy event wrappers resolve the named argument to an integer before evaluation.
    public int GetArgumentAsNumber(final int value) {
        return value;
    }

    public int trunc(final double value) {
        return ((int) value);
    }

    public int floor(final int value) {
        return value;
    }

    public float floor(final long value) {
        return ((float) value);
    }

    public float floor(final float value) {
        return ((float) Math.floor(((double) value)));
    }

    public int floor(final double value) {
        return ((int) Math.floor(value));
    }

    public float mod(final double value, final double mod) {
        return ((float) (value % mod));
    }

    public int mod(final int value, final int mod) {
        return value % mod;
    }

    // The global expressions return offsets. GDObject adds its center for object expressions.
    public double XFromAngleAndDistance(final double degrees, final double distance) {
        return distance * Math.cos(Math.toRadians(degrees));
    }

    public double YFromAngleAndDistance(final double degrees, final double distance) {
        return distance * Math.sin(Math.toRadians(degrees));
    }

    public double AngleDifference(final double first, final double second) {
        return Math.IEEEremainder(first - second, 360.0d);
    }

    public double AngleBetweenPositions(final double x1, final double y1, final double x2, final double y2) {
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1));
    }

    public int clamp(final int value, final int minimum, final int maximum) {
        return Math.min(maximum, Math.max(minimum, value));
    }

    public int round(final int value) {
        return value;
    }

    public long round(final long value) {
        return value;
    }

    public long round(final double value) {
        return Math.round(value);
    }

    public float round(final float value) {
        return ((float) Math.round(value));
    }

    public int abs(final int value) {
        return Math.abs(value);
    }

    public double abs(final double value) {
        return Math.abs(value);
    }

    public float abs(final float value) {
        return Math.abs(value);
    }

    public double log2(final int value) {
        return Math.log(((double) value));
    }

    public double sqrt(final double value) {
        return Math.sqrt(value);
    }

    public double sin(final double angle) {
        return Math.sin(angle);
    }

    public double cos(final double angle) {
        return Math.cos(angle);
    }

    public double min(final double first, final double second) {
        return Math.min(first, second);
    }

    public double max(final double first, final double second) {
        return Math.max(first, second);
    }

    public int min(final int min, final int max) {
        return Math.min(min, max);
    }

    public int max(final int min, final int max) {
        return Math.max(min, max);
    }

    public int ceil(final double value) {
        return ((int) Math.ceil(value));
    }

    public double ToRad(final double angdeg) {
        //return Math.toRadians(angdeg);
        return angdeg;
    }

    // Date's local-time accessors match GDevelop's JS Date fields and work in GWT.
    @SuppressWarnings('deprecation')
    public long Time(final String field) {
        final Date now = new Date();
        switch (field) {
            case 'timestamp':
                return now.getTime();
            case 'hour':
                return now.getHours();
            case 'min':
                return now.getMinutes();
            case 'sec':
                return now.getSeconds();
            case 'mday':
                return now.getDate();
            case 'mon':
                return now.getMonth();
            case 'year':
                return now.getYear();
            case 'wday':
                return now.getDay();
            case 'yday':
                return Math.divideExact((now.getTime() - new Date(now.getYear(), 0, 0).getTime()), 86400000L);
            default:
                return 0;
        }
    }

    public long TimeFromStart() {
        return Math.divideExact(this.globalsGameTickTimeDelayHelper.getTimeFromStart(), ((long) 100));
    }

    public String NewLine() {
        return this.commonSeps.@NEW_LINE;
    }

    public int LastTouchId() {
        return 0;
    }

    public int LastEndedTouchId() {
        return 0;
    }

    public int StartedTouchCount() {
        return GDSceneGlobals.current().@instructions.startedTouches();
    }

    public int StartedTouchId(final int index) {
        return GDSceneGlobals.current().@instructions.startedId(index);
    }

    public int TouchX(final int touchId) {
        return GDSceneGlobals.current().@instructions.touchCoordinate(touchId, true);
    }

    public int TouchY(final int touchId) {
        return GDSceneGlobals.current().@instructions.touchCoordinate(touchId, false);
    }

    public int TouchX(final int touchId, final String name, final int unknown) {
        return this.TouchX(touchId) + GDSceneGlobals.current().@instructions.cameraLeft(name);
    }

    public int TouchY(final int touchId, final String name, final int unknown) {
        return this.TouchY(touchId) + GDSceneGlobals.current().@instructions.cameraTop(name);
    }

    public float ToNumber(final String string) {
        return Float.parseFloat(string);
    }

    public int StrLength(final String string) {
        return string.length();
    }

    public int StrFind(final String string, final String key) {
        return string.indexOf(key);
    }

    public String StrReplaceAll(final String string, final String find, final String replace) {
        return string.replace(find, replace);
    }

    public String SubStr(final String string, final int startIndex, final int endIndex) {
        return string.substring(startIndex, endIndex);
    }

    public String ToString(final String value) {
        return value;
    }

    public String ToString(final int value) {
        if (this.abs(value) > 499) {
            return Integer.toString(value);
        } else {
            return this.smallIntegerSingletonFactory.getString(value);
        }
    }

    public String ToString(final long value) {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return Long.toString(value);
    }

    public String LargeNumberToString(final long value) {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return Long.toString(value);
    }

    public String LargeNumberToString(final float value) {
        //this.primitiveLongUtil = new PrimitiveLongUtil(max + 1);
        return Long.toString(((long) value));
    }

    private final StringMaker fStringMaker = new StringMaker();

    public String ToString(final float value) {
        this.fStringMaker.delete(0, this.fStringMaker.length());
        return this.fStringMaker.appendfloat(value).toString();
    }

    public int ToNotString(final int value) {
        return value;
    }

}


