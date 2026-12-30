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
package org.allbinary.game.layout;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.GraphicsStrings;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.math.PositionStrings;
import org.allbinary.string.CommonLabels;

class GDObject {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final noDecimalTrigTable : NoDecimalTrigTable = NoDecimalTrigTable.getInstance();
    public var initialVariables : GDInitialVariables = GDInitialVariables.getInstance();
    public final name : String;
    public final type : String;
    public final behaviorArray : haxe.ds.Vector<GDBehavior> = haxe.ds.Vector.fromArrayCopy([for (index in 0...GDBehaviorUtil.getInstance().MAX) null]);
    public final isBehaviorEnabledArray : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) false]);
    public final hasBehaviorArray : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) false]);
    private final offsetBehavior : BaseOffsetBehavior = null;
    public var xP : Int = 0;
    public var yP : Int = 0;
    public var zOrder : Int = 0;
    public var placementDepthBase : Int = 0;
    public var gdLayerName : String = "";
    public static final NO_SHARED_FRAME : haxe.ds.Vector<GDWorldImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var sharedFrame : haxe.ds.Vector<GDWorldImage> = GDObject.NO_SHARED_FRAME;
    public var rotationP : Float = 0.0;
    public var rotationZP : Float = 0.0;
    @:jshort public var angleP : Int = 0;
    public var movement_angle : Int = 0;
    public var scaleX : Float = 1.0;
    public var scaleY : Float = 1.0;
    public var initScaleX : Float = 1.0;
    public var initScaleY : Float = 1.0;
    public var customScale : Float = 1.0;
    public var maskAnchorX : Float = 0.0;
    public var maskAnchorY : Float = 0.0;
    public var animation : Int = 0;
    public var video : GDVideoTimeline = GDVideoTimeline.EMPTY;
    private static final NO_TURRETS : haxe.ds.Vector<GDTurret> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private var turrets : haxe.ds.Vector<GDTurret> = GDObject.NO_TURRETS;
    public function configureTurret(name : String, minimum : Float, maximum : Float, speedMax : Float, acceleration : Float, deceleration : Float, rotate : Bool) : Void {
        final configured : haxe.ds.Vector<GDTurret> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.turrets.length + 1) null]);
        haxe.ds.Vector.blit(this.turrets, 0, configured, 0, this.turrets.length);
        configured[this.turrets.length] = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }

    public function turret(name : String) : GDTurret {
        for (jforeachN67806 in jre.lang.JavaIterable.of(this.turrets)) {
            var turret : GDTurret = jforeachN67806;
            if (jre.lang.JavaObject.equals(turret.name, name)) {
                return turret;
            }
        }
        throw new IllegalArgumentException("Unknown turret " + name);
    }

    public function configureClip(frames : Int, strip : Int, rate : Float, loop : Bool, volume : Float) : Void {
        this.video = new GDVideoTimeline(frames, strip, rate, loop, volume);
    }

    public var timeScale : Float = 1.0;
    public var animationMixingDuration : Float = 0.0;
    public var opacity : Float = 255.0;
    public var basicColor : BasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    public var widthAtInitialScale : Int = 0;
    public var heightAtInitialScale : Int = 0;
    public var width : Int = 0;
    public var height : Int = 0;
    private var halfWidth : Int = 0;
    private var halfHeight : Int = 0;
    public var updateSinceSetAngle : Bool = false;
    public var forceAngle : Int = 0;
    public function new(width : Int, height : Int, name : String, type : String) {
        this.name = name;
        this.type = type;
        this.updateSize(width, height);
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance();
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance();
        }
    }

    public function set(...args : Dynamic) : Dynamic {
        if (args.length == 4 && (args[0] == null || Std.isOfType(args[0], String)) && Std.isOfType(args[1], Float) && Std.isOfType(args[2], Float) && Std.isOfType(args[3], Int)) {
            this.set_String_double_double_int(args[0], args[1], args[2], args[3]);
            return null;
        }
        if (args.length == 4) {
            this.set_String_int_int_int(args[0], args[1], args[2], args[3]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: set");
    }

    public function set_String_double_double_int(unknown : String, x : Float, y : Float, zOrder : Int) : Void {
        this.set_String_int_int_int(unknown, jre.lang.JavaMath.d2i(x), jre.lang.JavaMath.d2i(y), zOrder);
    }

    public function set_String_int_int_int(unknown : String, x : Int, y : Int, zOrder : Int) : Void {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }

    public function updateScale(scaleX : Float, scaleY : Float) : Void {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(jre.lang.JavaMath.d2i((this.width * scaleX)), jre.lang.JavaMath.d2i((this.height * scaleY)));
    }

    public function updateSize(width : Int, height : Int) : Void {
        this.width = width;
        this.height = height;
        this.halfWidth = Std.int(width / 2);
        this.halfHeight = Std.int(height / 2);
    }

    public function hasEffect(name : String) : Bool {
        return false;
    }

    public function usesMultipleDirections() : Bool {
        return false;
    }

    public function Direction() : Int {
        return this.directionOrAngle();
    }

    public function Animation() : Int {
        return this.animation;
    }

    public function directionOrAngle() : Int {
        final angle : Int = this.Angle();
        if (this.usesMultipleDirections()) {
            final normalized : Int = ((angle % 360) + 360) % 360;
            return (Std.int((normalized + 22) / 45)) % 8;
        }
        return angle;
    }

    public function ForceAngle() : Int {
        return this.forceAngle;
    }

    public function animationFrameCount() : Int {
        return 0;
    }

    public function setAnimationByIndex(index : Int) : Bool {
        return this.setAnimation(this.getAnimationFromIndex(index));
    }

    public function getAnimationFromIndex(index : Int) : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function getAnimation(animationName : String) : String {
        throw new jre.lang.JavaException();
    }

    public function setAnimation(animationName : String) : Bool {
        return false;
    }

    public function Width(graphicsCanBeNull : Graphics) : Int {
        return this.width;
    }

    public function Height(graphicsCanBeNull : Graphics) : Int {
        return this.height;
    }

    private var remainderX : Float = 0.0;
    public function addX(change : Float) : Void {
        this.remainderX += change;
        final delta : Int = (jre.lang.JavaMath.roundD(this.remainderX)).low;
        this.remainderX -= delta;
        this.xP += delta;
    }

    public function setX(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            this.setX_double(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.setX_int(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setX");
    }

    public function setX_double(x : Float) : Void {
        this.setX_int(jre.lang.JavaMath.d2i(x));
    }

    public function setX_int(x : Int) : Void {
        this.xP = x;
    }

    private var remainderY : Float = 0.0;
    public function addY(change : Float) : Void {
        this.remainderY += change;
        final delta : Int = (jre.lang.JavaMath.roundD(this.remainderY)).low;
        this.remainderY -= delta;
        this.yP += delta;
    }

    public function setY(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            this.setY_double(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.setY_int(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setY");
    }

    public function setY_double(y : Float) : Void {
        this.setY_int(jre.lang.JavaMath.d2i(y));
    }

    public function setY_int(y : Int) : Void {
        this.yP = y;
    }

    public function X() : Int {
        return this.xP;
    }

    public function Y() : Int {
        return this.yP;
    }

    public function AngleToObject(other : GDObject) : Int {
        return this.AngleToPosition(other.CenterX(), other.CenterY());
    }

    public function AngleToPosition(x : Int, y : Int) : Int {
        return (jre.lang.JavaMath.roundD(((Math.atan2(y - this.CenterY(), x - this.CenterX())) * 180 / Math.PI))).low;
    }

    public function BoundingBoxLeft() : Int {
        return this.X();
    }

    public function BoundingBoxBottom() : Int {
        return this.Y2();
    }

    public function BoundingBoxTop() : Int {
        return this.Y();
    }

    public function XFromAngleAndDistance(degrees : Float, distance : Float) : Float {
        return this.CenterX() + distance * Math.cos(((degrees) * Math.PI / 180));
    }

    public function YFromAngleAndDistance(degrees : Float, distance : Float) : Float {
        return this.CenterY() + distance * Math.sin(((degrees) * Math.PI / 180));
    }

    public function BoundingBoxCenterX() : Int {
        return this.CenterX();
    }

    public function BoundingBoxCenterY() : Int {
        return this.CenterY();
    }

    public function BoundingBoxRight() : Int {
        return this.X2();
    }

    public function ScaleX() : Float {
        return this.scaleX;
    }

    public function ScaleY() : Float {
        return this.scaleY;
    }

    private static final NO_PARTS : haxe.ds.Vector<haxe.ds.Vector<Float>> = new haxe.ds.Vector<haxe.ds.Vector<Float>>(0);
    public var centeredParts : haxe.ds.Vector<haxe.ds.Vector<Float>> = GDObject.NO_PARTS;
    private static final NO_ANIMATION_PARTS : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Float>>> = new haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Float>>>(0);
    public var animationParts : haxe.ds.Vector<haxe.ds.Vector<haxe.ds.Vector<Float>>> = GDObject.NO_ANIMATION_PARTS;
    public var orbitSurface : Bool = false;
    public var boxOriginX : Float = 0.0;
    public var boxOriginY : Float = 0.0;
    public function collisionParts() : haxe.ds.Vector<haxe.ds.Vector<Float>> {
        return (this.animation >= 0 && this.animation < this.animationParts.length ? this.animationParts[this.animation] : this.centeredParts);
    }

    public function intersectsCenteredParts(box : GDObject) : Bool {
        if (this.scaleX == 0.0 || this.scaleY == 0.0) {
            return false;
        }
        final cx : Float = (box.X() + jre.lang.JavaNumber.toFloat(box.width) *0.5 - box.boxOriginX * jre.lang.JavaMath.abs(box.scaleX) - this.X()) / this.scaleX;
        final cy : Float = (box.Y() + jre.lang.JavaNumber.toFloat(box.height) *0.5 - box.boxOriginY * jre.lang.JavaMath.abs(box.scaleY) - this.Y()) / this.scaleY;
        final halfWidth : Float = jre.lang.JavaMath.dabs(jre.lang.JavaNumber.toFloat(box.width) *0.5 / this.scaleX);
        final halfHeight : Float = jre.lang.JavaMath.dabs(jre.lang.JavaNumber.toFloat(box.height) *0.5 / this.scaleY);
        for (jforeachN73648 in jre.lang.JavaIterable.of(this.collisionParts())) {
            var vertices : haxe.ds.Vector<Float> = jforeachN73648;
            var separated : Bool = false;
            {
                var edge : Int = -4;
                while (edge < vertices.length) {
                    // continue skips the update below
                final next : Int = (edge + 2 == vertices.length ? 0 : edge + 2);
                final nx : Float = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next + 1] - vertices[edge + 1]);
                final ny : Float = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next]);
                if (nx == 0.0 && ny == 0.0) {
                    { edge += 2; continue; }
                }
                final radius : Float = halfWidth * jre.lang.JavaMath.dabs(nx) + halfHeight * jre.lang.JavaMath.dabs(ny);
                var min : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
                var max : Float = jre.lang.JavaNumber.toFloat(Math.NEGATIVE_INFINITY);
                {
                    var point : Int = 0;
                    while (point < vertices.length) {
                    final distance : Float = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    min = jre.lang.JavaMath.dmin(min, distance);
                    max = jre.lang.JavaMath.dmax(max, distance);
                        point += 2;
                    }
                }
                if (min > radius || max < -radius) {
                    separated = true;
                    break;
                }
                    edge += 2;
                }
            }
            if (!separated) {
                return true;
            }
        }
        return false;
    }

    private var centerAtOrigin : Bool = false;
    public function rotateAboutOrigin(originX : Float, originY : Float) : Void {
        this.centerAtOrigin = true;
        final radians : Float = ((this.Angle()) * Math.PI / 180);
        final cosine : Float = Math.cos(radians);
        final sine : Float = Math.sin(radians);
        final x : Float = this.width * 0.5 - originX;
        final y : Float = this.height * 0.5 - originY;
        this.boxOriginX = this.width * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = this.height * 0.5 - (x * sine + y * cosine);
    }

    public function CenterX() : Int {
        return (this.centerAtOrigin ? this.X() : this.X() + Std.int(this.width / 2) - jre.lang.JavaMath.d2i((this.width * this.maskAnchorX)));
    }

    public function CenterY() : Int {
        return (this.centerAtOrigin ? this.Y() : this.Y() + Std.int(this.height / 2) - jre.lang.JavaMath.d2i((this.height * this.maskAnchorY)));
    }

    public function X2() : Int {
        return this.xP + this.width;
    }

    public function Y2() : Int {
        return this.yP + this.height;
    }

    private final offsetX : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getInverseScale());
    private final offsetY : Float = 1.00;
    public function PointX(point : GPoint) : Int {
        var adjustedAngle : Int = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        final x : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toInt((this.noDecimalTrigTable.cos(adjustedAngle) * (point.getX() - this.halfWidth - (Std.int(this.halfWidth / 2))))), this.noDecimalTrigTable.SCALE));
        return jre.lang.JavaNumber.toInt((this.xP + (x * this.offsetX) + this.offsetBehavior.PointX(this.halfWidth)));
    }

    public function PointY(point : GPoint) : Int {
        var adjustedAngle : Int = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (point.getX() > this.halfWidth) {
            final y : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toInt((this.noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - (Std.int(this.halfHeight / 2))))), this.noDecimalTrigTable.SCALE));
            return jre.lang.JavaNumber.toInt((this.yP + (y * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        } else {
            final y : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toInt((this.noDecimalTrigTable.sin(adjustedAngle) * -(point.getY() - (Std.int(this.halfHeight / 2))))), this.noDecimalTrigTable.SCALE));
            return jre.lang.JavaNumber.toInt((this.yP + (y * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        }
    }

    public function setAngle(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.setAngle_short(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.setAngle_short_GDGameLayer(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setAngle");
    }

    public function setAngle_short(angle : Int) : Void {
        this.angleP = angle;
    }

    public function setAngle_short_GDGameLayer(angle : Int, gameLayer : GDGameLayer) : Void {
        this.updateSinceSetAngle = false;
        var adjustedAngle : Int = angle;
        while (adjustedAngle > 359) {
            adjustedAngle = (((adjustedAngle - 360) << 16) >> 16);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = (((adjustedAngle + 360) << 16) >> 16);
        }
        final change : Int = ((((adjustedAngle - this.angleP)) << 16) >> 16);
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
    }

    public function Angle(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.Angle_GDGameLayer(args[0]);
        }
        if (args.length == 0) {
            return this.Angle_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: Angle");
    }

    public function Angle_GDGameLayer(gameLayer : GDGameLayer) : Int {
        return this.angleP;
    }

    public function Angle_() : Int {
        return this.angleP;
    }

    public function Variable(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            return this.Variable_int(args[0]);
        }
        if (args.length == 1) {
            return this.Variable_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: Variable");
    }

    public function Variable_int(value : Int) : Int {
        return value;
    }

    public function Variable_float(value : Float) : Float {
        return value;
    }

    public function VariableChildCount(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            return this.VariableChildCount_intArray(args[0]);
        }
        if (args.length == 1) {
            return this.VariableChildCount_StringArray(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: VariableChildCount");
    }

    public function VariableChildCount_intArray(array : haxe.ds.Vector<Int>) : Int {
        return array.length;
    }

    public function VariableChildCount_StringArray(array : haxe.ds.Vector<String>) : Int {
        return array.length;
    }

    public function ObjectName() : String {
        return this.name;
    }

    public function reset() : Void {
    }

    public function getBehavior(index : Int) : GDBehavior {
        return (cast this.behaviorArray[index] : GDBehavior);
    }

    public function toShortString() : String {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        final gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance();
        final positionStrings : PositionStrings = PositionStrings.getInstance();
        final commonLabels : CommonLabels = CommonLabels.getInstance();
        final stringBuilder : StringMaker = new StringMaker();
        return Std.string(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height));
    }

    public function toString() : String {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        final graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance();
        final positionStrings : PositionStrings = PositionStrings.getInstance();
        final commonLabels : CommonLabels = CommonLabels.getInstance();
        final gdObjectStrings : GDObjectStrings = GDObjectStrings.getInstance();
        final stringBuilder : StringMaker = new StringMaker();
        return Std.string(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(jre.lang.JavaObject.hashCode(this)).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity));
    }

}

