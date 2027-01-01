/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2011 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { RuntimeException } from '../../../../java/lang/RuntimeException.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const AndroidUtil
import { Features } from '../../../../org/allbinary/game/configuration/feature/Features.js';
//not GWT import const GDBehavior
import { GDBehaviorUtil } from '../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.js';
//not GWT import const GPoint
import { GraphicsStrings } from '../../../../org/allbinary/graphics/GraphicsStrings.js';
//not GWT import const BasicColor
import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory
import { OpenGLFeatureFactory } from '../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.js';
//not GWT import const OpenGLFeatureFactory
//not plain js import { CommonSeps } 
const CommonSeps = globalThis.org.allbinary.string.CommonSeps;
//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
//not plain js import { StringUtil } 
const StringUtil = globalThis.org.allbinary.logic.string.StringUtil;
import { NoDecimalTrigTable } from '../../../../org/allbinary/math/NoDecimalTrigTable.js';
//not GWT import const NoDecimalTrigTable
//not plain js import { PositionStrings } 
const PositionStrings = globalThis.org.allbinary.math.PositionStrings;
//not plain js import { CommonLabels } 
const CommonLabels = globalThis.org.allbinary.string.CommonLabels;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDInitialVariables } from './GDInitialVariables.js';
//sameFolderImports - not GWT import - same folder const GDInitialVariables
import { BaseOffsetBehavior } from './BaseOffsetBehavior.js';
//sameFolderImports - not GWT import - same folder const BaseOffsetBehavior
import { GDVideoTimeline } from './GDVideoTimeline.js';
//sameFolderImports - not GWT import - same folder const GDVideoTimeline
import { GDTurret } from './GDTurret.js';
//sameFolderImports - not GWT import - same folder const GDTurret
import { OffsetBehavior } from './OffsetBehavior.js';
//sameFolderImports - not GWT import - same folder const OffsetBehavior
import { GDConfig } from './GDConfig.js';
//sameFolderImports - not GWT import - same folder const GDConfig
import { GDObjectStrings } from './GDObjectStrings.js';
//sameFolderImports - not GWT import - same folder const GDObjectStrings
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
export class GDObject extends Object {
    configureTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
        let configured = new Array((this.turrets.length + 1 | 0)).fill(null);
        ;
        System.arraycopy(this.turrets, 0, configured, 0, this.turrets.length);
        configured[this.turrets.length] = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }
    turret(name) {
        for (const turret of this.turrets) {
            if ((turret.name === name)) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return turret;
            }
        }
        throw new IllegalArgumentException("Unknown turret " + name);
    }
    configureClip(frames, strip, rate, loop, volume) {
        this.video = new GDVideoTimeline(frames, strip, rate, loop, volume);
    }
    constructor(width, height, name, type) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
        this.initialVariables = GDInitialVariables.getInstance();
        this.behaviorArray = new Array(GDBehaviorUtil.getInstance$overload1().MAX).fill(null);
        this.isBehaviorEnabledArray = new Array(10).fill(false);
        this.hasBehaviorArray = new Array(10).fill(false);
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
        this.opacity = 255;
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
        this.name = name;
        this.type = type;
        this.updateSize(width, height);
        let features = Features.getInstance();
        ;
        let openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        ;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance();
        }
        else {
            this.offsetBehavior = OffsetBehavior.getInstance();
        }
    }
    set(...args) {
        if (args.length === 4 && typeof args[0] === 'string' && typeof args[1] === 'number' && !Number.isInteger(args[1]) && typeof args[2] === 'number' && !Number.isInteger(args[2]) && typeof args[3] === 'number')
            return this.set$overload1(args[0], args[1], args[2], args[3]);
        if (args.length === 4 && typeof args[0] === 'string' && typeof args[1] === 'number' && Number.isInteger(args[1]) && typeof args[2] === 'number' && Number.isInteger(args[2]) && typeof args[3] === 'number')
            return this.set$overload2(args[0], args[1], args[2], args[3]);
        throw new TypeError('No matching overload: set');
    }
    set$overload1(unknown, x, y, zOrder) {
        this.set$overload2(unknown, jr$d2i(x), jr$d2i(y), zOrder);
    }
    set$overload2(unknown, x, y, zOrder) {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0;
        this.remainderY = 0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    updateScale(scaleX, scaleY) {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(jr$d2i(jr$fround(jr$fround(this.width) * scaleX)), jr$d2i(jr$fround(jr$fround(this.height) * scaleY)));
    }
    updateSize(width, height) {
        this.width = width;
        this.height = height;
        this.halfWidth = (width / 2 | 0);
        this.halfHeight = (height / 2 | 0);
    }
    hasEffect(name) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    usesMultipleDirections() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    Direction() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.directionOrAngle();
        ;
    }
    Animation() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.animation;
    }
    directionOrAngle() {
        let angle = this.Angle$overload2();
        ;
        if (this.usesMultipleDirections()) {
            let normalized = ((angle % 360) + 360) % 360;
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return (((normalized + 22 | 0) / 45 | 0)) % 8;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return angle;
    }
    ForceAngle() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.forceAngle;
    }
    animationFrameCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    setAnimationByIndex(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.setAnimation(this.getAnimationFromIndex(index));
        ;
    }
    getAnimationFromIndex(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return StringUtil.getInstance().EMPTY_STRING;
    }
    getAnimation(animationName) {
        throw new RuntimeException();
    }
    setAnimation(animationName) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    Width(graphicsCanBeNull) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.width;
    }
    Height(graphicsCanBeNull) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.height;
    }
    addX(change) {
        this.remainderX += change;
        let delta = jr$l2i(jr$d2l(Math.round(this.remainderX)));
        ;
        this.remainderX -= delta;
        this.xP = this.xP + delta | 0;
    }
    setX(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.setX$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.setX$overload2(args[0]);
        throw new TypeError('No matching overload: setX');
    }
    setX$overload1(x) {
        this.setX$overload2(jr$d2i(x));
    }
    setX$overload2(x) {
        this.xP = x;
    }
    addY(change) {
        this.remainderY += change;
        let delta = jr$l2i(jr$d2l(Math.round(this.remainderY)));
        ;
        this.remainderY -= delta;
        this.yP = this.yP + delta | 0;
    }
    setY(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.setY$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.setY$overload2(args[0]);
        throw new TypeError('No matching overload: setY');
    }
    setY$overload1(y) {
        this.setY$overload2(jr$d2i(y));
    }
    setY$overload2(y) {
        this.yP = y;
    }
    X() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.xP;
    }
    Y() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.yP;
    }
    AngleToObject(other) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.AngleToPosition(other.CenterX(), other.CenterY());
        ;
    }
    AngleToPosition(x, y) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(Math.toDegrees(Math.atan2((y - this.CenterY() | 0), (x - this.CenterX() | 0))))));
    }
    BoundingBoxLeft() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.X();
        ;
    }
    BoundingBoxBottom() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.Y2();
        ;
    }
    BoundingBoxTop() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.Y();
        ;
    }
    XFromAngleAndDistance(degrees, distance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CenterX() + distance * Math.cos(Math.toRadians(degrees));
    }
    YFromAngleAndDistance(degrees, distance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CenterY() + distance * Math.sin(Math.toRadians(degrees));
    }
    BoundingBoxCenterX() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CenterX();
        ;
    }
    BoundingBoxCenterY() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CenterY();
        ;
    }
    BoundingBoxRight() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.X2();
        ;
    }
    ScaleX() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.scaleX;
    }
    ScaleY() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.scaleY;
    }
    collisionParts() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.animation >= 0 && this.animation < this.animationParts.length ? this.animationParts[this.animation] : this.centeredParts);
    }
    intersectsCenteredParts(box) {
        if (this.scaleX == 0 || this.scaleY == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let cx = (box.X() + box.width * 0.5 - box.boxOriginX * Math.abs(box.scaleX) - this.X()) / this.scaleX;
        ;
        let cy = (box.Y() + box.height * 0.5 - box.boxOriginY * Math.abs(box.scaleY) - this.Y()) / this.scaleY;
        ;
        let halfWidth = Math.abs(box.width * 0.5 / this.scaleX);
        ;
        let halfHeight = Math.abs(box.height * 0.5 / this.scaleY);
        ;
        for (const vertices of this.collisionParts()) {
            let separated = false;
            ;
            for (let edge = -4; edge < vertices.length; edge = edge + 2 | 0) {
                let next = ((edge + 2 | 0) == vertices.length ? 0 : (edge + 2 | 0));
                ;
                let nx = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next + 1] - vertices[edge + 1]);
                ;
                let ny = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next]);
                ;
                if (nx == 0 && ny == 0) {
                    continue;
                }
                let radius = halfWidth * Math.abs(nx) + halfHeight * Math.abs(ny);
                ;
                let min = Infinity;
                ;
                let max = (-1 / 0);
                ;
                for (let point = 0; point < vertices.length; point = point + 2 | 0) {
                    let distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    ;
                    min = Math.min(min, distance);
                    max = Math.max(max, distance);
                }
                if (min > radius || max < -radius) {
                    separated = true;
                    break;
                }
            }
            if (!separated) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return true;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    rotateAboutOrigin(originX, originY) {
        this.centerAtOrigin = true;
        let radians = Math.toRadians(this.Angle$overload2());
        ;
        let cosine = Math.cos(radians);
        ;
        let sine = Math.sin(radians);
        ;
        let x = this.width * 0.5 - originX;
        ;
        let y = this.height * 0.5 - originY;
        ;
        this.boxOriginX = this.width * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = this.height * 0.5 - (x * sine + y * cosine);
    }
    CenterX() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.centerAtOrigin ? this.X() : (this.X() + (this.width / 2 | 0) - jr$d2i(this.width * this.maskAnchorX) | 0));
    }
    CenterY() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.centerAtOrigin ? this.Y() : (this.Y() + (this.height / 2 | 0) - jr$d2i(this.height * this.maskAnchorY) | 0));
    }
    X2() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.xP + this.width | 0;
    }
    Y2() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.yP + this.height | 0;
    }
    PointX(point) {
        let adjustedAngle = this.angleP;
        ;
        while (adjustedAngle > 359) {
            adjustedAngle = adjustedAngle - 360 | 0;
        }
        while (adjustedAngle < 0) {
            adjustedAngle = adjustedAngle + 360 | 0;
        }
        let x = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable.cos(adjustedAngle), (point.getX() - this.halfWidth - ((this.halfWidth / 2 | 0))) | 0)), this.noDecimalTrigTable.SCALE);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(jr$fround(jr$fround(jr$fround(this.xP) + (jr$fround(jr$fround(x) * this.offsetX))) + jr$fround(this.offsetBehavior.PointX(this.halfWidth))));
    }
    PointY(point) {
        let adjustedAngle = this.angleP;
        ;
        while (adjustedAngle > 359) {
            adjustedAngle = adjustedAngle - 360 | 0;
        }
        while (adjustedAngle < 0) {
            adjustedAngle = adjustedAngle + 360 | 0;
        }
        if (point.getX() > this.halfWidth) {
            let y = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable.sin(adjustedAngle), (point.getY() - ((this.halfHeight / 2 | 0))) | 0)), this.noDecimalTrigTable.SCALE);
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return jr$d2i(jr$fround(jr$fround(jr$fround(this.yP) + (jr$fround(y) * this.offsetY)) + jr$fround(this.offsetBehavior.PointY(this.halfHeight))));
        }
        else {
            let y = jr$div(jr$l2i(jr$lmul(this.noDecimalTrigTable.sin(adjustedAngle), -(point.getY() - ((this.halfHeight / 2 | 0))) | 0)), this.noDecimalTrigTable.SCALE);
            ;
            //if statement needs to be on the same line and ternary does not work the same way.
            return jr$d2i(jr$fround(jr$fround(jr$fround(this.yP) + (jr$fround(y) * this.offsetY)) + jr$fround(this.offsetBehavior.PointY(this.halfHeight))));
        }
    }
    setAngle(...args) {
        if (args.length === 1 && typeof args[0] === 'number')
            return this.setAngle$overload1(args[0]);
        if (args.length === 2 && typeof args[0] === 'number')
            return this.setAngle$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: setAngle');
    }
    setAngle$overload1(angle) {
        this.angleP = angle;
    }
    setAngle$overload2(angle, gameLayer) {
        this.updateSinceSetAngle = false;
        let adjustedAngle = angle;
        ;
        while (adjustedAngle > 359) {
            adjustedAngle = (adjustedAngle - 360) << 16 >> 16;
        }
        while (adjustedAngle < 0) {
            adjustedAngle = (adjustedAngle + 360) << 16 >> 16;
        }
        let change = ((adjustedAngle - this.angleP) << 16 >> 16);
        ;
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
    }
    Angle(...args) {
        if (args.length === 1)
            return this.Angle$overload1(args[0]);
        if (args.length === 0)
            return this.Angle$overload2();
        throw new TypeError('No matching overload: Angle');
    }
    Angle$overload1(gameLayer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.angleP;
    }
    Angle$overload2() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.angleP;
    }
    Variable(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.Variable$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.Variable$overload2(args[0]);
        throw new TypeError('No matching overload: Variable');
    }
    Variable$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    Variable$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    VariableChildCount(...args) {
        if (args.length === 1)
            return this.VariableChildCount$overload1(args[0]);
        if (args.length === 1)
            return this.VariableChildCount$overload2(args[0]);
        throw new TypeError('No matching overload: VariableChildCount');
    }
    VariableChildCount$overload1(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    VariableChildCount$overload2(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    ObjectName() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.name;
    }
    reset() {
    }
    getBehavior(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.behaviorArray[index];
    }
    toShortString() {
        let commonSeps = CommonSeps.getInstance();
        ;
        let gdObjectStrings = GDObjectStrings.getInstance();
        ;
        let positionStrings = PositionStrings.getInstance();
        ;
        let commonLabels = CommonLabels.getInstance();
        ;
        let stringBuilder = new StringMaker();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).toString();
        ;
    }
    toString() {
        let commonSeps = CommonSeps.getInstance();
        ;
        let graphicsStrings = GraphicsStrings.getInstance();
        ;
        let positionStrings = PositionStrings.getInstance();
        ;
        let commonLabels = CommonLabels.getInstance();
        ;
        let gdObjectStrings = GDObjectStrings.getInstance();
        ;
        let stringBuilder = new StringMaker();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).toString();
        ;
    }
}
GDObject.NO_SHARED_FRAME = [];
GDObject.NO_TURRETS = [];
GDObject.NO_PARTS = new Array(0).fill(null);
GDObject.NO_ANIMATION_PARTS = new Array(0).fill(null);
