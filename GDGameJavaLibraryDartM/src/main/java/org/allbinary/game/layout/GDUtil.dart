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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Date.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/canvas/GameGlobalsFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/GDStructure.dart';
import 'package:allbinary/org/allbinary/game/rand/MyRandomFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';

class GDUtil {
    static final GDUtil instance = GDUtil();
    late CommonSeps commonSeps;
    late SmallIntegerSingletonFactory smallIntegerSingletonFactory;
    late MyRandomFactory randomFactory;
    late GameGlobalsFactory gameGlobalsFactory;
    late GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
    late GameTickTimeDelayHelper globalsGameTickTimeDelayHelper;
    bool adaptResolution = false;
    dynamic resizeMode;
    int resolutionWidth = 0;
    int resolutionHeight = 0;
    late String currentSceneName;
    late StringMaker fStringMaker;

    // Java field initializers run after the base constructor
    void initFieldsGDUtil() {
    this.commonSeps = CommonSeps.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper(JSystem.currentTimeMillis());
    this.adaptResolution = false;
    this.resizeMode = "";
    this.resolutionWidth = 0;
    this.resolutionHeight = 0;
    this.currentSceneName = "";
    this.fStringMaker = StringMaker();
    }

    GDUtil() {
        this.initFieldsGDUtil();
    }
    

    static GDUtil getInstance() {
        return GDUtil.instance;
    }
    

    double TimeDelta() {
        return (this.globalsGameTickTimeDelayHelper.timeDelta).toDouble() * 0.001;
    }
    

    void setAdaptResolution(bool enabled, int projectWidth, int projectHeight) {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }
    

    void setResizeMode(dynamic mode) {
        this.resizeMode = mode;
    }
    

    bool mouseInsideCanvas() {
        final int x = this.MouseX();
        final int y = this.MouseY();
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }
    

    void setResolution(int width, int height) {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }
    

    void resetResolution() {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }
    

    int ScreenWidth() {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    void setCurrentSceneName(String name) {
        this.currentSceneName = name;
    }
    

    String CurrentSceneName() {
        return this.currentSceneName;
    }
    

    int SceneWindowWidth() {
        final int physical = this.gameTickDisplayInfoSingleton.getLastWidth();
        final int other = this.gameTickDisplayInfoSingleton.getLastHeight();
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" == this.resizeMode) || (("scaleOuter" == this.resizeMode) && physical * this.resolutionHeight > other * this.resolutionWidth))) {
            return jint((this.resolutionHeight * physical ~/ other));
        }
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }
    

    double getWindowHeightScale(int designHeight) {
        final int height = this.gameTickDisplayInfoSingleton.getLastHeight();
        return (height > 0 ? jfloat((jfloat((height).toDouble())) / jfloat((designHeight).toDouble())) : 1.0);
    }
    

    int SceneWindowHeight() {
        final int physical = this.gameTickDisplayInfoSingleton.getLastHeight();
        final int other = this.gameTickDisplayInfoSingleton.getLastWidth();
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" == this.resizeMode) || (("scaleOuter" == this.resizeMode) && physical * this.resolutionWidth > other * this.resolutionHeight))) {
            return jint((this.resolutionWidth * physical ~/ other));
        }
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }
    

    BasicColor createTint(int argb) {
        return BasicColorFactory.getInstance().createInstanceA(argb & -16777216, argb & 0xffffff);
    }
    

    int RandomInRange(int a, int b) {
        return jint((a < b ? a : b) + (this.Random(jint((jint(b - a)).abs())) as int));
    }
    

    int CameraBorderLeft([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraBorderLeft$0();
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraBorderLeft$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraBorderLeft$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraBorderLeft');
    }

    int CameraBorderLeft$0() {
        return jint(this.CameraX("", 0) - (this.SceneWindowWidth() ~/ 2 as int));
    }
    

    int CameraBorderLeft$1(String layer) {
        return this.CameraBorderLeft(layer, 0);
    }
    

    int CameraBorderTop([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraBorderTop$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraBorderTop$2(p0, p1);
        }
        if (identical(p0, jnone)) {
            return this.CameraBorderTop$0();
        }
        throw JException('NoSuchMethodError', 'CameraBorderTop');
    }

    int CameraBorderTop$1(String layer) {
        return this.CameraBorderTop(layer, 0);
    }
    

    int CameraBorderBottom([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraBorderBottom$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraBorderBottom$2(p0, p1);
        }
        if (identical(p0, jnone)) {
            return this.CameraBorderBottom$0();
        }
        throw JException('NoSuchMethodError', 'CameraBorderBottom');
    }

    int CameraBorderBottom$1(String layer) {
        return this.CameraBorderBottom(layer, 0);
    }
    

    double CameraZoom(String layer, int camera) {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
    }
    

    int CameraBorderLeft$2(String layer, int camera) {
        return jint(this.CameraX(layer, camera) - (this.SceneWindowWidth() ~/ 2 as int));
    }
    

    int CameraBorderTop$2(String layer, int camera) {
        return jint(this.CameraY(layer, camera) - (this.SceneWindowHeight() ~/ 2 as int));
    }
    

    int CameraBorderRight([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraBorderRight$2(p0, p1);
        }
        if (identical(p0, jnone)) {
            return this.CameraBorderRight$0();
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraBorderRight$1(p0);
        }
        throw JException('NoSuchMethodError', 'CameraBorderRight');
    }

    int CameraBorderRight$2(String layer, int camera) {
        return jint(this.CameraBorderLeft(layer, camera) + (this.SceneWindowWidth() as int));
    }
    

    int CameraBorderBottom$2(String layer, int camera) {
        return jint(this.CameraBorderTop(layer, camera) + (this.SceneWindowHeight() as int));
    }
    

    int CameraBorderTop$0() {
        return jint(this.CameraY("", 0) - (this.SceneWindowHeight() ~/ 2 as int));
    }
    

    int CameraBorderRight$0() {
        return jint(this.CameraBorderLeft() + (this.SceneWindowWidth() as int));
    }
    

    int CameraBorderRight$1(String layer) {
        final int width = this.SceneWindowWidth();
        return jint(this.CameraX(layer, 0) - width ~/ 2 + width);
    }
    

    int CameraBorderBottom$0() {
        return jint(this.CameraBorderTop() + (this.SceneWindowHeight() as int));
    }
    

    int CursorX([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CursorX$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CursorX$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CursorX');
    }

    int CursorX$0() {
        return jint(this.MouseX() + (this.CameraBorderLeft() as int));
    }
    

    int CursorY([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CursorY$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CursorY$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CursorY');
    }

    int CursorY$0() {
        return jint(this.MouseY() + (this.CameraBorderTop() as int));
    }
    

    int CursorX$2(String layer, int camera) {
        return jint(this.MouseX() + (this.CameraBorderLeft(layer, camera) as int));
    }
    

    int CursorY$2(String layer, int camera) {
        return jint(this.MouseY() + (this.CameraBorderTop(layer, camera) as int));
    }
    

    dynamic Random([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.Random$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.Random$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'Random');
    }

    int Random$1$I(int range) {
        return this.randomFactory.getAbsoluteNextInt(jint(range + 1));
    }
    

    double DistanceBetweenPositions(double x, double y, double otherX, double otherY) {
        final double dx = otherX - x;
        final double dy = otherY - y;
        return JMath.sqrt(dx * dx + dy * dy);
    }
    

    int lerp(int start, int end, double fraction) {
        return jint(JMath.round((start).toDouble() + ((end).toDouble() - (start).toDouble()) * fraction));
    }
    

    dynamic RandomWithStep([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p2, jnone) && p0 is double && p1 is double && p2 is double) {
            return this.RandomWithStep$3$D_D_D(p0, p1, p2);
        }
        if (!identical(p2, jnone) && p0 is int && p1 is int && p2 is int) {
            return this.RandomWithStep$3$I_I_I(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'RandomWithStep');
    }

    double RandomWithStep$3$D_D_D(double min, double max, double step) {
        if (max <= min || step <= 0.0) {
            return min;
        }
        final double intervals = (max - min) / step;
        final double choices = JMath.floor(intervals + JMath.ulp(intervals)) + 1.0;
        return JMath.minDouble(max, min + JMath.floor(JMath.random() * choices) * step);
    }
    

    int RandomWithStep$3$I_I_I(int min, int max, int step) {
        if (max <= min) {
            return min;
        }
        final int stride = (1 > step ? 1 : step);
        final int choices = (max - min) ~/ stride + 1;
        if (choices <= Integer.MAX_VALUE) {
            return jint((min + (this.Random$1$I(jint(jint(choices) - 1)) * stride as int)));
        }
        return jint((min + JMath.toInt64((JMath.random() * (choices).toDouble())) * stride));
    }
    

    double RandomFloat(double range) {
        if (range <= 0.0) {
            return 0.0;
        }
        return this.Random$1$D(range);
    }
    

    double Random$1$D(double range) {
        return jfloat((jfloat((this.randomFactory.getAbsoluteNextInt(JMath.toInt32((range * 1000.0)))).toDouble())) / 1000.0);
    }
    

    double RandomFloatInRange(double min, double max) {
        final double next = (max - min);
        final double nextF = jfloat(jfloat(next) * 1000.0);
        final int nextI = jsaturate(JMath.round(nextF));
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        final double randomF = jfloat((random).toDouble());
        final double result = jfloat(jfloat(min) + (jfloat(randomF / 1000.0)));
        return result;
    }
    

    double RandomFloatInRange_2(double min, double max) {
        final double nextF = jfloat((jfloat(max - min)) * 1000.0);
        final int nextI = jsaturate(JMath.round(nextF));
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        final double randomF = jfloat((random).toDouble());
        final double result = jfloat(min + (jfloat(randomF / 1000.0)));
        return result;
    }
    

    dynamic Variable([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.Variable$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.Variable$1$D(p0);
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.Variable$1$S(p0);
        }
        throw JException('NoSuchMethodError', 'Variable');
    }

    int Variable$1$I(int value) {
        return value;
    }
    

    double Variable$1$D(double value) {
        return value;
    }
    

    double Variable$1$D_2(double value) {
        return value;
    }
    

    String Variable$1$S(String value) {
        return value;
    }
    

    dynamic VariableString([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.VariableString$1$S(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.VariableString$1$I(p0);
        }
        if (!identical(p0, jnone)) {
            return this.VariableString$1$O(p0);
        }
        throw JException('NoSuchMethodError', 'VariableString');
    }

    dynamic VariableString$1$S(String string) {
        return string;
    }
    

    String VariableString$1$O(dynamic anyType) {
        return jToString(anyType);
    }
    

    int VariableString$1$I(int value) {
        return value;
    }
    

    int VariableChildCount(List<String?> array) {
        return array.length;
    }
    

    int VariableChildCount_2(List<int> array) {
        return array.length;
    }
    

    dynamic GlobalVariable([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.GlobalVariable$1$S(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.GlobalVariable$1$D(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.GlobalVariable$1$I(p0);
        }
        throw JException('NoSuchMethodError', 'GlobalVariable');
    }

    String GlobalVariable$1$S(String value) {
        return value;
    }
    

    double GlobalVariable$1$D(double value) {
        return value;
    }
    

    int GlobalVariable$1$I(int value) {
        return value;
    }
    

    int GlobalVariable$1$I_2(int value) {
        return value;
    }
    

    String GlobalVariableString([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.GlobalVariableString$1$I(p0);
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.GlobalVariableString$1$S(p0);
        }
        throw JException('NoSuchMethodError', 'GlobalVariableString');
    }

    String GlobalVariableString$1$I(int value) {
        return jstr(value);
    }
    

    String GlobalVariableString$1$I_2(int value) {
        return jstr(value);
    }
    

    dynamic GlobalVariableString$1$S(String value) {
        return value;
    }
    

    int GlobalVariableChildCount(List<String?> array) {
        return array.length;
    }
    

    int GlobalVariableChildCount_2(List<int> array) {
        return array.length;
    }
    

    int GlobalVariableChildCount_3(List<int> array) {
        return array.length;
    }
    

    String GlobalVarToJSON([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.GlobalVarToJSON$1$S(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.GlobalVarToJSON$1$I(p0);
        }
        throw JException('NoSuchMethodError', 'GlobalVarToJSON');
    }

    dynamic GlobalVarToJSON$1$S(String value) {
        return value;
    }
    

    String GlobalVarToJSON$1$I(int value) {
        return jstr(value);
    }
    

    String GlobalVarToJSON$1$I_2(int value) {
        return jstr(value);
    }
    

    int ToJSONType(GDStructure value) {
        return value.getJSONType();
    }
    

    String ToJSON([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<GDStructure>(p0)) {
            return this.ToJSON$1$GDStructure(p0);
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.ToJSON$1$S(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.ToJSON$1$I(p0);
        }
        throw JException('NoSuchMethodError', 'ToJSON');
    }

    String ToJSON$1$GDStructure(GDStructure value) {
        return value.toJSONAsString();
    }
    

    dynamic ToJSON$1$S(String value) {
        return value;
    }
    

    String ToJSON$1$I(int value) {
        return jstr(value);
    }
    

    String ToJSON$1$I_2(int value) {
        return jstr(value);
    }
    

    int SceneInstancesCount(int size) {
        return size;
    }
    

    int MouseX([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.MouseX$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.MouseX$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'MouseX');
    }

    int MouseX$0() {
        return this.gameGlobalsFactory.point.getX();
    }
    

    int MouseY([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.MouseY$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.MouseY$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'MouseY');
    }

    int MouseY$0() {
        return this.gameGlobalsFactory.point.getY();
    }
    

    int MouseX$2(String layer, int camera) {
        final double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        final int offset = jint(this.MouseX() - (this.SceneWindowWidth() ~/ 2 as int));
        return jint(this.CameraX(layer, camera) + jint(JMath.round((offset).toDouble() / zoom)));
    }
    

    int MouseY$2(String layer, int camera) {
        final double zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        final int offset = jint(this.MouseY() - (this.SceneWindowHeight() ~/ 2 as int));
        return jint(this.CameraY(layer, camera) + jint(JMath.round((offset).toDouble() / zoom)));
    }
    

    int CameraCenterX([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraCenterX$0();
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraCenterX$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraCenterX$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraCenterX');
    }

    int CameraCenterX$0() {
        return this.CameraX("", 0);
    }
    

    int CameraCenterY([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraCenterY$0();
        }
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.CameraCenterY$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraCenterY$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraCenterY');
    }

    int CameraCenterY$0() {
        return this.CameraY("", 0);
    }
    

    int CameraCenterX$1(String layer) {
        return this.CameraX(layer, 0);
    }
    

    int CameraCenterY$1(String layer) {
        return this.CameraY(layer, 0);
    }
    

    int CameraCenterX$2(String layer, int camera) {
        return this.CameraX(layer, camera);
    }
    

    int CameraCenterY$2(String layer, int camera) {
        return this.CameraY(layer, camera);
    }
    

    int CameraX([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraX$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraX$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraX');
    }

    int CameraX$0() {
        return this.CameraX("", 0);
    }
    

    int CameraX$2(String layer, int camera) {
        return jint(((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + (this.SceneWindowWidth() ~/ 2 as int));
    }
    

    int CameraY(String layer, int camera) {
        return jint(((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + (this.SceneWindowHeight() ~/ 2 as int));
    }
    

    int CameraWidth([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraWidth$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraWidth$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraWidth');
    }

    int CameraWidth$0() {
        return this.CameraWidth("", 0);
    }
    

    int CameraHeight([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.CameraHeight$0();
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.CameraHeight$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'CameraHeight');
    }

    int CameraHeight$0() {
        return this.CameraHeight("", 0);
    }
    

    int CameraWidth$2(String layer, int camera) {
        return this.SceneWindowWidth();
    }
    

    int CameraHeight$2(String layer, int camera) {
        return this.SceneWindowHeight();
    }
    

    int TimerElapsedTime(TimeDelayHelper timeDelayHelper) {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) ~/ 1000;
    }
    

    int GetArgumentAsNumber(int value) {
        return value;
    }
    

    int trunc(double value) {
        return JMath.toInt32(value);
    }
    

    dynamic floor([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.floor$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.floor$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'floor');
    }

    int floor$1$I(int value) {
        return value;
    }
    

    double floor$1$I_2(int value) {
        return jfloat((value).toDouble());
    }
    

    double floor$1$D(double value) {
        return jfloat(JMath.floor(value));
    }
    

    int floor$1$D_2(double value) {
        return JMath.toInt32(JMath.floor(value));
    }
    

    dynamic mod([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is double && p1 is double) {
            return this.mod$2$D_D(p0, p1);
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            return this.mod$2$I_I(p0, p1);
        }
        throw JException('NoSuchMethodError', 'mod');
    }

    double mod$2$D_D(double value, double mod) {
        return jfloat(((value).remainder(mod)));
    }
    

    int mod$2$I_I(int value, int mod) {
        return (value).remainder(mod);
    }
    

    double XFromAngleAndDistance(double degrees, double distance) {
        return distance * JMath.cos(JMath.toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance) {
        return distance * JMath.sin(JMath.toRadians(degrees));
    }
    

    double AngleDifference(double first, double second) {
        return JMath.IEEEremainder(first - second, 360.0);
    }
    

    double AngleBetweenPositions(double x1, double y1, double x2, double y2) {
        return JMath.toDegrees(JMath.atan2(y2 - y1, x2 - x1));
    }
    

    int clamp(int value, int minimum, int maximum) {
        return JMath.minInt(maximum, (minimum > value ? minimum : value));
    }
    

    dynamic round([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.round$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.round$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'round');
    }

    int round$1$I(int value) {
        return value;
    }
    

    int round$1$I_2(int value) {
        return value;
    }
    

    int round$1$D(double value) {
        return JMath.round(value);
    }
    

    double round$1$D_2(double value) {
        return jfloat((jsaturate(JMath.round(value))).toDouble());
    }
    

    dynamic abs([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.abs$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.abs$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'abs');
    }

    int abs$1$I(int value) {
        return jint((value).abs());
    }
    

    double abs$1$D(double value) {
        return (value).abs();
    }
    

    double abs$1$D_2(double value) {
        return (value).abs();
    }
    

    double log2(int value) {
        return JMath.log((value).toDouble());
    }
    

    double sqrt(double value) {
        return JMath.sqrt(value);
    }
    

    double sin(double angle) {
        return JMath.sin(angle);
    }
    

    double cos(double angle) {
        return JMath.cos(angle);
    }
    

    dynamic min([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is double && p1 is double) {
            return this.min$2$D_D(p0, p1);
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            return this.min$2$I_I(p0, p1);
        }
        throw JException('NoSuchMethodError', 'min');
    }

    double min$2$D_D(double first, double second) {
        return JMath.minDouble(first, second);
    }
    

    dynamic max([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is double && p1 is double) {
            return this.max$2$D_D(p0, p1);
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            return this.max$2$I_I(p0, p1);
        }
        throw JException('NoSuchMethodError', 'max');
    }

    double max$2$D_D(double first, double second) {
        return JMath.maxDouble(first, second);
    }
    

    int min$2$I_I(int min, int max) {
        return (min < max ? min : max);
    }
    

    int max$2$I_I(int min, int max) {
        return (min > max ? min : max);
    }
    

    int ceil(double value) {
        return JMath.toInt32(JMath.ceil(value));
    }
    

    double ToRad(double angdeg) {
        return angdeg;
    }
    

    int Time(dynamic field) {
        final Date now = Date();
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
                return (now.getTime() - (Date(now.getYear(), 0, 0).getTime() as int)) ~/ 86400000;
            default:
                return 0;
        }
    }
    

    int TimeFromStart() {
        return this.globalsGameTickTimeDelayHelper.getTimeFromStart() ~/ 100;
    }
    

    String NewLine() {
        return this.commonSeps.NEW_LINE;
    }
    

    int LastTouchId() {
        return 0;
    }
    

    int LastEndedTouchId() {
        return 0;
    }
    

    int StartedTouchCount() {
        return GDSceneGlobals.current().instructions.startedTouches();
    }
    

    int StartedTouchId(int index) {
        return GDSceneGlobals.current().instructions.startedId(index);
    }
    

    int TouchX([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is int) {
            return this.TouchX$1(p0);
        }
        if (!identical(p2, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && p2 is int) {
            return this.TouchX$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'TouchX');
    }

    int TouchX$1(int touchId) {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true);
    }
    

    int TouchY([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is int) {
            return this.TouchY$1(p0);
        }
        if (!identical(p2, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && p2 is int) {
            return this.TouchY$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'TouchY');
    }

    int TouchY$1(int touchId) {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false);
    }
    

    int TouchX$3(int touchId, String name, int unknown) {
        return jint(this.TouchX(touchId) + (GDSceneGlobals.current().instructions.cameraLeft(name) as int));
    }
    

    int TouchY$3(int touchId, String name, int unknown) {
        return jint(this.TouchY(touchId) + (GDSceneGlobals.current().instructions.cameraTop(name) as int));
    }
    

    double ToNumber(String string) {
        return Float.parseFloat(string);
    }
    

    int StrLength(String string) {
        return string.length;
    }
    

    int StrFind(String string, String key) {
        return JString.indexOf(string, key);
    }
    

    String StrReplaceAll(String string, String find, String replace) {
        return JString.replace(string, find, replace);
    }
    

    String SubStr(String string, int startIndex, int endIndex) {
        return string.substring(startIndex, endIndex);
    }
    

    String ToString([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.ToString$1$S(p0);
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.ToString$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.ToString$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'ToString');
    }

    dynamic ToString$1$S(String value) {
        return value;
    }
    

    String ToString$1$I(int value) {
        if (this.abs$1$I(value) > 499) {
            return jstr(value);
        } else {
            return this.smallIntegerSingletonFactory.getString(value);
        }
    }
    

    String ToString$1$I_2(int value) {
        return jstr(value);
    }
    

    String LargeNumberToString([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.LargeNumberToString$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.LargeNumberToString$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'LargeNumberToString');
    }

    String LargeNumberToString$1$I(int value) {
        return jstr(value);
    }
    

    String LargeNumberToString$1$D(double value) {
        return jstr(JMath.toInt64(value));
    }
    

    String ToString$1$D(double value) {
        this.fStringMaker.delete(0, this.fStringMaker.length());
        return jToString(this.fStringMaker.appendfloat(value));
    }
    

    int ToNotString(int value) {
        return value;
    }
}

