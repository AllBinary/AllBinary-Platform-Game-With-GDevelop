/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehaviorUtil.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/GraphicsStrings.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/NoDecimalTrigTable.dart';
import 'package:allbinary/org/allbinary/math/PositionStrings.dart';
import 'package:allbinary/org/allbinary/string/CommonLabels.dart';
import 'package:allbinary/org/allbinary/game/layout/GDInitialVariables.dart';
import 'package:allbinary/org/allbinary/game/layout/BaseOffsetBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDVideoTimeline.dart';
import 'package:allbinary/org/allbinary/game/layout/GDTurret.dart';
import 'package:allbinary/org/allbinary/game/layout/OffsetBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObjectStrings.dart';

class GDObject {
    static final List<GDWorldImage?> NO_SHARED_FRAME = List<GDWorldImage?>.filled(0, null);
    static final List<GDTurret?> NO_TURRETS = List<GDTurret?>.filled(0, null);
    static final List<List<double>?> NO_PARTS = List<List<double>?>.filled(0, null);
    static final List<List<List<double>?>?> NO_ANIMATION_PARTS = List<List<List<double>>?>.filled(0, null);
    late LogUtil logUtil;
    late NoDecimalTrigTable noDecimalTrigTable;
    late GDInitialVariables initialVariables;
    dynamic name;
    late String type;
    late List<GDBehavior?> behaviorArray;
    late List<bool> isBehaviorEnabledArray;
    late List<bool> hasBehaviorArray;
    late BaseOffsetBehavior offsetBehavior;
    int xP = 0;
    int yP = 0;
    int zOrder = 0;
    int placementDepthBase = 0;
    late String gdLayerName;
    late List<GDWorldImage?> sharedFrame;
    double rotationP = 0.0;
    double rotationZP = 0.0;
    int angleP = 0;
    int movement_angle = 0;
    double scaleX = 0.0;
    double scaleY = 0.0;
    double initScaleX = 0.0;
    double initScaleY = 0.0;
    double customScale = 0.0;
    double maskAnchorX = 0.0;
    double maskAnchorY = 0.0;
    int animation = 0;
    late GDVideoTimeline video;
    late List<GDTurret?> turrets;
    double timeScale = 0.0;
    double animationMixingDuration = 0.0;
    double opacity = 0.0;
    late BasicColor basicColor;
    int widthAtInitialScale = 0;
    int heightAtInitialScale = 0;
    int width = 0;
    int height = 0;
    int halfWidth = 0;
    int halfHeight = 0;
    bool updateSinceSetAngle = false;
    int forceAngle = 0;
    double remainderX = 0.0;
    double remainderY = 0.0;
    late List<List<double>?> centeredParts;
    late List<List<List<double>?>?> animationParts;
    bool orbitSurface = false;
    double boxOriginX = 0.0;
    double boxOriginY = 0.0;
    bool centerAtOrigin = false;
    double offsetX = 0.0;
    double offsetY = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDObject() {
    this.logUtil = LogUtil.getInstance();
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    this.initialVariables = GDInitialVariables.getInstance();
    
    
    this.behaviorArray = List<GDBehavior?>.filled(GDBehaviorUtil.getInstance().MAX, null);
    this.isBehaviorEnabledArray = jTagJavaArray('BOOLEAN', List<bool>.filled(10, false));
    this.hasBehaviorArray = jTagJavaArray('BOOLEAN', List<bool>.filled(10, false));
    
    this.xP = 0;
    this.yP = 0;
    this.zOrder = 0;
    this.placementDepthBase = 0;
    this.gdLayerName = "";
    this.sharedFrame = GDObject.NO_SHARED_FRAME;
    this.rotationP = 0.0;
    this.rotationZP = 0.0;
    this.angleP = 0;
    this.movement_angle = 0;
    this.scaleX = 1.0;
    this.scaleY = 1.0;
    this.initScaleX = 1.0;
    this.initScaleY = 1.0;
    this.customScale = 1.0;
    this.maskAnchorX = 0.0;
    this.maskAnchorY = 0.0;
    this.animation = 0;
    this.video = GDVideoTimeline.EMPTY;
    this.turrets = GDObject.NO_TURRETS;
    this.timeScale = 1.0;
    this.animationMixingDuration = 0.0;
    this.opacity = 255.0;
    this.basicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.widthAtInitialScale = 0;
    this.heightAtInitialScale = 0;
    this.width = 0;
    this.height = 0;
    this.halfWidth = 0;
    this.halfHeight = 0;
    this.updateSinceSetAngle = false;
    this.forceAngle = 0;
    this.remainderX = 0.0;
    this.remainderY = 0.0;
    this.centeredParts = GDObject.NO_PARTS;
    this.animationParts = GDObject.NO_ANIMATION_PARTS;
    this.orbitSurface = false;
    this.boxOriginX = 0.0;
    this.boxOriginY = 0.0;
    this.centerAtOrigin = false;
    this.offsetX = GDConfig.getInstance().getInverseScale();
    this.offsetY = 1.00;
    }
    

    void configureTurret(String name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) {
        final List<GDTurret?> configured = List<GDTurret?>.filled(jint(this.turrets.length + 1), null);
        JSystem.arraycopy(this.turrets, 0, configured, 0, this.turrets.length);
        configured[this.turrets.length] = GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }
    

    GDTurret turret(String name) {
        for (GDTurret turret in jiterate<GDTurret>(this.turrets)) {
            if ((turret.name == name)) {
                return turret;
            }
        }
        throw JException('IllegalArgumentException', "Unknown turret " + jstr(name));
    }
    

    void configureClip(int frames, int strip, double rate, bool loop, double volume) {
        this.video = GDVideoTimeline(frames, strip, rate, loop, volume);
    }
    

    GDObject(int width, int height, String name, String type) {
        this.initFieldsGDObject();
        this.name = name;
        this.type = type;
        this.updateSize(width, height);
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance();
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance();
        }
    }
    

    void set([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && jMatchesJavaReference<String>(p0) && p1 is double && p2 is double && p3 is int) {
            this.set$4$S_D_D_I(p0, p1, p2, p3);
            return;
        }
        if (!identical(p3, jnone) && jMatchesJavaReference<String>(p0) && p1 is int && p2 is int && p3 is int) {
            this.set$4$S_I_I_I(p0, p1, p2, p3);
            return;
        }
        throw JException('NoSuchMethodError', 'set');
    }

    void set$4$S_D_D_I(String unknown, double x, double y, int zOrder) {
        this.set(unknown, JMath.toInt32(x), JMath.toInt32(y), zOrder);
    }
    

    void set$4$S_I_I_I(String unknown, int x, int y, int zOrder) {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    

    void updateScale(double scaleX, double scaleY) {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(JMath.toInt32((jfloat(jfloat((this.width).toDouble()) * scaleX))), JMath.toInt32((jfloat(jfloat((this.height).toDouble()) * scaleY))));
    }
    

    void updateSize(int width, int height) {
        this.width = width;
        this.height = height;
        this.halfWidth = width ~/ 2;
        this.halfHeight = height ~/ 2;
    }
    

    bool hasEffect(String name) {
        return false;
    }
    

    bool usesMultipleDirections() {
        return false;
    }
    

    int Direction_Method() {
        return this.directionOrAngle();
    }
    

    int Animation_Method() {
        return this.animation;
    }
    

    int directionOrAngle() {
        final int angle = this.Angle_Method();
        if (this.usesMultipleDirections()) {
            final int normalized = (((angle).remainder(360)) + 360) % 360;
            return ((normalized + 22) ~/ 45) % 8;
        }
        return angle;
    }
    

    int ForceAngle() {
        return this.forceAngle;
    }
    

    int animationFrameCount() {
        return 0;
    }
    

    bool setAnimationByIndex(int index) {
        return this.setAnimation(this.getAnimationFromIndex(index));
    }
    

    String getAnimationFromIndex(int index) {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    String getAnimation(dynamic animationName) {
        throw JException('RuntimeException', '');
    }
    

    bool setAnimation(String animationName) {
        return false;
    }
    

    int Width(dynamic graphicsCanBeNull) {
        return this.width;
    }
    

    int Height(dynamic graphicsCanBeNull) {
        return this.height;
    }
    

    void addX(double change) {
        this.remainderX += change;
        final int delta = jint(JMath.round(this.remainderX));
        this.remainderX -= (delta).toDouble();
        this.xP = jint(this.xP + delta);
    }
    

    void setX([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is double) {
            this.setX$1$D(p0);
            return;
        }
        if (!identical(p0, jnone) && p0 is int) {
            this.setX$1$I(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'setX');
    }

    void setX$1$D(double x) {
        this.setX(JMath.toInt32(x));
    }
    

    void setX$1$I(int x) {
        this.xP = x;
    }
    

    void addY(double change) {
        this.remainderY += change;
        final int delta = jint(JMath.round(this.remainderY));
        this.remainderY -= (delta).toDouble();
        this.yP = jint(this.yP + delta);
    }
    

    void setY([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is double) {
            this.setY$1$D(p0);
            return;
        }
        if (!identical(p0, jnone) && p0 is int) {
            this.setY$1$I(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'setY');
    }

    void setY$1$D(double y) {
        this.setY(JMath.toInt32(y));
    }
    

    void setY$1$I(int y) {
        this.yP = y;
    }
    

    int X() {
        return this.xP;
    }
    

    int Y() {
        return this.yP;
    }
    

    int AngleToObject(GDObject other) {
        return this.AngleToPosition(other.CenterX(), other.CenterY());
    }
    

    int AngleToPosition(int x, int y) {
        return jint(JMath.round(JMath.toDegrees(JMath.atan2((jint(y - (this.CenterY() as int))).toDouble(), (jint(x - (this.CenterX() as int))).toDouble()))));
    }
    

    int BoundingBoxLeft() {
        return this.X();
    }
    

    int BoundingBoxBottom() {
        return this.Y2();
    }
    

    int BoundingBoxTop() {
        return this.Y();
    }
    

    double XFromAngleAndDistance(double degrees, double distance) {
        return (this.CenterX()).toDouble() + distance * JMath.cos(JMath.toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance) {
        return (this.CenterY()).toDouble() + distance * JMath.sin(JMath.toRadians(degrees));
    }
    

    int BoundingBoxCenterX() {
        return this.CenterX();
    }
    

    int BoundingBoxCenterY() {
        return this.CenterY();
    }
    

    int BoundingBoxRight() {
        return this.X2();
    }
    

    double ScaleX() {
        return this.scaleX;
    }
    

    double ScaleY() {
        return this.scaleY;
    }
    

    List<List<double>?> collisionParts() {
        return (this.animation >= 0 && this.animation < this.animationParts.length ? (this.animationParts[this.animation] as dynamic) : this.centeredParts);
    }
    

    bool intersectsCenteredParts(GDObject box) {
        if (this.scaleX == 0.0 || this.scaleY == 0.0) {
            return false;
        }
        final double cx = ((box.X()).toDouble() + (box.width).toDouble() * 0.5 - box.boxOriginX * (box.scaleX).abs() - (this.X()).toDouble()) / this.scaleX;
        final double cy = ((box.Y()).toDouble() + (box.height).toDouble() * 0.5 - box.boxOriginY * (box.scaleY).abs() - (this.Y()).toDouble()) / this.scaleY;
        final double halfWidth = ((box.width).toDouble() * 0.5 / this.scaleX).abs();
        final double halfHeight = ((box.height).toDouble() * 0.5 / this.scaleY).abs();
        for (List<double> vertices in jiterate<List<double>>(this.collisionParts())) {
            bool separated = false;
            for (int edge = -4; edge < vertices.length; edge = jint(edge + 2)) {
                final int next = (jint(edge + 2) == vertices.length ? 0 : jint(edge + 2));
                final double nx = (edge < 0 ? (((edge == -4 ? 1 : 0))).toDouble() : vertices[next + 1] - vertices[edge + 1]);
                final double ny = (edge < 0 ? (((edge == -2 ? 1 : 0))).toDouble() : vertices[edge] - vertices[next]);
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                final double radius = halfWidth * (nx).abs() + halfHeight * (ny).abs();
                double min = Double.POSITIVE_INFINITY;
                double max = Double.NEGATIVE_INFINITY;
                for (int point = 0; point < vertices.length; point = jint(point + 2)) {
                    final double distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    min = JMath.minDouble(min, distance);
                    max = JMath.maxDouble(max, distance);
                }
                if (min > radius || max < -radius) {
                    separated = true;
                    break;
                }
            }
            if (!separated) {
                return true;
            }
        }
        return false;
    }
    

    void rotateAboutOrigin(double originX, double originY) {
        this.centerAtOrigin = true;
        final double radians = JMath.toRadians((this.Angle_Method()).toDouble());
        final double cosine = JMath.cos(radians);
        final double sine = JMath.sin(radians);
        final double x = (this.width).toDouble() * 0.5 - originX;
        final double y = (this.height).toDouble() * 0.5 - originY;
        this.boxOriginX = (this.width).toDouble() * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = (this.height).toDouble() * 0.5 - (x * sine + y * cosine);
    }
    

    int CenterX() {
        return (this.centerAtOrigin ? this.X() : jint(this.X() + this.width ~/ 2 - JMath.toInt32(((this.width).toDouble() * this.maskAnchorX))));
    }
    

    int CenterY() {
        return (this.centerAtOrigin ? this.Y() : jint(this.Y() + this.height ~/ 2 - JMath.toInt32(((this.height).toDouble() * this.maskAnchorY))));
    }
    

    int X2() {
        return jint(this.xP + this.width);
    }
    

    int Y2() {
        return jint(this.yP + this.height);
    }
    

    int PointX(GPoint point) {
        int adjustedAngle = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle = jint(adjustedAngle - 360);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = jint(adjustedAngle + 360);
        }
        final int x = jint(jint((this.noDecimalTrigTable.cos(adjustedAngle) * jint((point.getX() - this.halfWidth - (this.halfWidth ~/ 2))))) ~/ this.noDecimalTrigTable.SCALE);
        return JMath.toInt32((jfloat(jfloat(jfloat((this.xP).toDouble()) + (jfloat(jfloat((x).toDouble()) * this.offsetX))) + jfloat((this.offsetBehavior.PointX(this.halfWidth)).toDouble()))));
    }
    

    int PointY(GPoint point) {
        int adjustedAngle = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle = jint(adjustedAngle - 360);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = jint(adjustedAngle + 360);
        }
        if (point.getX() > this.halfWidth) {
            final int y = jint(jint((this.noDecimalTrigTable.sin(adjustedAngle) * jint((point.getY() - (this.halfHeight ~/ 2))))) ~/ this.noDecimalTrigTable.SCALE);
            return JMath.toInt32((jfloat(jfloat(jfloat((this.yP).toDouble()) + (jfloat(jfloat((y).toDouble()) * this.offsetY))) + jfloat((this.offsetBehavior.PointY(this.halfHeight)).toDouble()))));
        } else {
            final int y = jint(jint((this.noDecimalTrigTable.sin(adjustedAngle) * jint(-(point.getY() - (this.halfHeight ~/ 2))))) ~/ this.noDecimalTrigTable.SCALE);
            return JMath.toInt32((jfloat(jfloat(jfloat((this.yP).toDouble()) + (jfloat(jfloat((y).toDouble()) * this.offsetY))) + jfloat((this.offsetBehavior.PointY(this.halfHeight)).toDouble()))));
        }
    }
    

    void setAngle([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is int) {
            this.setAngle$1(p0);
            return;
        }
        if (!identical(p1, jnone) && p0 is int && jMatchesJavaReference<GDGameLayer>(p1)) {
            this.setAngle$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'setAngle');
    }

    void setAngle$1(int angle) {
        this.angleP = angle;
    }
    

    void setAngle$2(int angle, dynamic gameLayer) {
        this.updateSinceSetAngle = false;
        int adjustedAngle = angle;
        while (adjustedAngle > 359) {
            adjustedAngle = jshort(adjustedAngle - 360);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = jshort(adjustedAngle + 360);
        }
        final int change = jshort((adjustedAngle - this.angleP));
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
    }
    

    int Angle_Method([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.Angle$1(p0);
        }
        if (identical(p0, jnone)) {
            return this.Angle$0();
        }
        throw JException('NoSuchMethodError', 'Angle');
    }

    int Angle$1(GDGameLayer gameLayer) {
        return this.angleP;
    }
    

    int Angle$0() {
        return this.angleP;
    }
    

    dynamic Variable([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            return this.Variable$1$I(p0);
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.Variable$1$D(p0);
        }
        throw JException('NoSuchMethodError', 'Variable');
    }

    int Variable$1$I(int value) {
        return value;
    }
    

    double Variable$1$D(double value) {
        return value;
    }
    

    int VariableChildCount(List<int> array) {
        return array.length;
    }
    

    int VariableChildCount_2(List<String?> array) {
        return array.length;
    }
    

    String ObjectName() {
        return this.name;
    }
    

    void reset() {
    }
    

    GDBehavior getBehavior(int index) {
        return ((this.behaviorArray[index] as dynamic) as GDBehavior);
    }
    

    String toShortString() {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        final PositionStrings positionStrings = PositionStrings.getInstance();
        final CommonLabels commonLabels = CommonLabels.getInstance();
        final StringMaker stringBuilder = StringMaker();
        return jToString(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height));
    }
    

    @override
    String toString() {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        final PositionStrings positionStrings = PositionStrings.getInstance();
        final CommonLabels commonLabels = CommonLabels.getInstance();
        final GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        final StringMaker stringBuilder = StringMaker();
        return jToString(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity));
    }
}

