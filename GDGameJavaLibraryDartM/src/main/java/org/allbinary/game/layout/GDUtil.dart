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
    late StringMaker fStringMaker;

    // Java field initializers run after the base constructor
    void initFieldsGDUtil() {
    this.commonSeps = CommonSeps.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.randomFactory = MyRandomFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper(JSystem.currentTimeMillis());
    this.fStringMaker = StringMaker();
    }

    GDUtil() {
        this.initFieldsGDUtil();
    }
    

    static GDUtil getInstance() {
        return GDUtil.instance;
    }
    

    double TimeDelta() {
        return (this.globalsGameTickTimeDelayHelper.timeDelta).toDouble() * .001;
    }
    

    int SceneWindowWidth() {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    int SceneWindowHeight() {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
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
        return this.randomFactory.getAbsoluteNextInt(range + 1);
    }
    

    double Random$1$D(double range) {
        return ((this.randomFactory.getAbsoluteNextInt(JMath.toInt32((range * 1000.0)))).toDouble()) / 1000.0;
    }
    

    double RandomFloatInRange(double min, double max) {
        final double next = (max - min);
        final double nextF = next * 1000.0;
        final int nextI = JMath.round(nextF);
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        final double randomF = (random).toDouble();
        final double result = min + (randomF / 1000.0);
        return result;
    }
    

    double RandomFloatInRange_2(double min, double max) {
        final double nextF = (max - min) * 1000.0;
        final int nextI = JMath.round(nextF);
        final int random = this.randomFactory.getAbsoluteNextInt(nextI);
        final double randomF = (random).toDouble();
        final double result = min + (randomF / 1000.0);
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
        return anyType.toString();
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
    

    String GlobalVariableString(String value) {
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
    

    int MouseX$2(String string, int value) {
        return this.gameGlobalsFactory.point.getX();
    }
    

    int MouseY$2(String string, int value) {
        return this.gameGlobalsFactory.point.getY();
    }
    

    int CameraX(String string, int value) {
        return 0;
    }
    

    int CameraY(String string, int value) {
        return 0;
    }
    

    int CameraWidth(String string, int value) {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    int TimerElapsedTime(TimeDelayHelper timeDelayHelper) {
        return timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) ~/ 1000;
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
        return (value).toDouble();
    }
    

    double floor$1$D(double value) {
        return JMath.floor(value);
    }
    

    int mod(int value, int mod) {
        return (value).remainder(mod);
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
    

    double round$1$D(double value) {
        return (JMath.round(value)).toDouble();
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
        return (value).abs();
    }
    

    double abs$1$D(double value) {
        return (value).abs();
    }
    

    double log2(int value) {
        return JMath.log((value).toDouble());
    }
    

    double sin(double angle) {
        return JMath.sin(angle);
    }
    

    double cos(double angle) {
        return JMath.cos(angle);
    }
    

    int min(int min, int max) {
        return (min < max ? min : max);
    }
    

    int max(int min, int max) {
        return (min > max ? min : max);
    }
    

    int ceil(double value) {
        return JMath.toInt32(JMath.ceil(value));
    }
    

    double ToRad(double angdeg) {
        return angdeg;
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
    

    int TouchX(int touchId, String name, int unknown) {
        return 0;
    }
    

    int TouchY(int touchId, String name, int unknown) {
        return 0;
    }
    

    double ToNumber(String string) {
        return double.parse(string);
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
        return this.fStringMaker.appendfloat(value).toString();
    }
    

    int ToNotString(int value) {
        return value;
    }
}

