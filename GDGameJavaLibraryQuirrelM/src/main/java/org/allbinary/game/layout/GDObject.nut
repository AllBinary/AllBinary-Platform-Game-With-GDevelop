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
// package org.allbinary.game.layout

::GDObject <- class(::JObject) {
    static jclassname = "GDObject";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDObject"];
    logUtil = null;
    noDecimalTrigTable = null;
    initialVariables = null;
    name = null;
    type_ = null;
    behaviorArray = null;
    isBehaviorEnabledArray = null;
    hasBehaviorArray = null;
    offsetBehavior = null;
    xP = 0;
    yP = 0;
    zOrder = 0;
    placementDepthBase = 0;
    gdLayerName = null;
    sharedFrame = null;
    rotationP = 0.0;
    rotationZP = 0.0;
    angleP = 0;
    movement_angle = 0;
    scaleX = 0.0;
    scaleY = 0.0;
    initScaleX = 0.0;
    initScaleY = 0.0;
    customScale = 0.0;
    maskAnchorX = 0.0;
    maskAnchorY = 0.0;
    animation = 0;
    video = null;
    turrets = null;
    timeScale = 0.0;
    animationMixingDuration = 0.0;
    opacity = 0.0;
    basicColor = null;
    widthAtInitialScale = 0;
    heightAtInitialScale = 0;
    width = 0;
    height = 0;
    halfWidth = 0;
    halfHeight = 0;
    updateSinceSetAngle = false;
    forceAngle = 0;
    remainderX = 0.0;
    remainderY = 0.0;
    centeredParts = null;
    animationParts = null;
    orbitSurface = false;
    boxOriginX = 0.0;
    boxOriginY = 0.0;
    centerAtOrigin = false;
    offsetX = 0.0;
    offsetY = 0.0;

    function initFields_GDObject() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.noDecimalTrigTable = ::NoDecimalTrigTable.getInstance_0();
        this.initialVariables = ::GDInitialVariables.getInstance_0();
        ;
        ;
        this.behaviorArray = ::jnewarray(::GDBehaviorUtil.getInstance_0().MAX, null);
        this.isBehaviorEnabledArray = ::jnewarray(10, false);
        this.hasBehaviorArray = ::jnewarray(10, false);
        ;
        ;
        ;
        ;
        ;
        this.gdLayerName = "";
        this.sharedFrame = ::GDObject.staticGet_NO_SHARED_FRAME();
        ;
        ;
        ;
        ;
        this.scaleX = ::jtofloat(1.0);
        this.scaleY = ::jtofloat(1.0);
        this.initScaleX = ::jtofloat(1.0);
        this.initScaleY = ::jtofloat(1.0);
        this.customScale = ::jtofloat(1.0);
        ;
        ;
        ;
        this.video = ::GDVideoTimeline.staticGet_EMPTY();
        this.turrets = ::GDObject.staticGet_NO_TURRETS();
        this.timeScale = ::jtofloat(1.0);
        ;
        this.opacity = 255.0;
        this.basicColor = ::BasicColorFactory.getInstance_0().NULL_COLOR;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.forceAngle = 0;
        ;
        ;
        this.centeredParts = ::GDObject.staticGet_NO_PARTS();
        this.animationParts = ::GDObject.staticGet_NO_ANIMATION_PARTS();
        ;
        ;
        ;
        ;
        this.offsetX = ::GDConfig.getInstance_0().getInverseScale_0();
        this.offsetY = ::jtofloat(1.00);
    }
    function staticGet_NO_SHARED_FRAME() {
        if (::GDObject.jclinitstate[0] != 3) {
            ::jclinit(::GDObject);
            if (!("GDObject.NO_SHARED_FRAME" in ::jstatic)) {
                ::jstatic["GDObject.NO_SHARED_FRAME"] <- null;
                ::jstatic["GDObject.NO_SHARED_FRAME"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDObject.NO_SHARED_FRAME"];
    }
    function staticSet_NO_SHARED_FRAME(value) {
        if (::GDObject.jclinitstate[0] != 3) ::jclinit(::GDObject);
        ::jstatic["GDObject.NO_SHARED_FRAME"] <- value;
        return value;
    };
    function staticGet_NO_TURRETS() {
        if (::GDObject.jclinitstate[0] != 3) {
            ::jclinit(::GDObject);
            if (!("GDObject.NO_TURRETS" in ::jstatic)) {
                ::jstatic["GDObject.NO_TURRETS"] <- null;
                ::jstatic["GDObject.NO_TURRETS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDObject.NO_TURRETS"];
    }
    function staticSet_NO_TURRETS(value) {
        if (::GDObject.jclinitstate[0] != 3) ::jclinit(::GDObject);
        ::jstatic["GDObject.NO_TURRETS"] <- value;
        return value;
    };
    function staticGet_NO_PARTS() {
        if (::GDObject.jclinitstate[0] != 3) {
            ::jclinit(::GDObject);
            if (!("GDObject.NO_PARTS" in ::jstatic)) {
                ::jstatic["GDObject.NO_PARTS"] <- null;
                ::jstatic["GDObject.NO_PARTS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDObject.NO_PARTS"];
    }
    function staticSet_NO_PARTS(value) {
        if (::GDObject.jclinitstate[0] != 3) ::jclinit(::GDObject);
        ::jstatic["GDObject.NO_PARTS"] <- value;
        return value;
    };
    function staticGet_NO_ANIMATION_PARTS() {
        if (::GDObject.jclinitstate[0] != 3) {
            ::jclinit(::GDObject);
            if (!("GDObject.NO_ANIMATION_PARTS" in ::jstatic)) {
                ::jstatic["GDObject.NO_ANIMATION_PARTS"] <- null;
                ::jstatic["GDObject.NO_ANIMATION_PARTS"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDObject.NO_ANIMATION_PARTS"];
    }
    function staticSet_NO_ANIMATION_PARTS(value) {
        if (::GDObject.jclinitstate[0] != 3) ::jclinit(::GDObject);
        ::jstatic["GDObject.NO_ANIMATION_PARTS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDObject, ["NO_SHARED_FRAME", "NO_TURRETS", "NO_PARTS", "NO_ANIMATION_PARTS"]);
    }
    

    function configureTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
        local configured = ::jnewarray(::jint(this.turrets.len() + 1), null);
        ::System.arraycopy_5(this.turrets, 0, configured, 0, this.turrets.len());
        { let jix1 = this.turrets.len(); configured[jix1] = ::GDTurret().jinit_GDTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) };
        this.turrets = configured;
    }
    

    function turret_1(name) {
        foreach (turret in ::jforeach(this.turrets)) {
            if (::jcall(turret.name, "equals_1", name)) {
                return turret;
            }
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unknown turret " + name));
    }
    

    function configureClip_5(frames, strip, rate, loop, volume) {
        this.video = ::GDVideoTimeline().jinit_GDVideoTimeline_5(frames, strip, rate, loop, volume);
    }
    

    function jinit_GDObject_4(width, height, name, type_) {
        if (::GDObject.jclinitstate[0] != 3) ::jclinit(::GDObject);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDObject();
        this.name = name;
        this.type_ = type_;
        this.updateSize_2(width, height);
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            this.offsetBehavior = ::BaseOffsetBehavior.getInstance_0();
        } else {
            this.offsetBehavior = ::OffsetBehavior.getInstance_0();
        }
        return this;
    }
    

    // jquirrel overload: String double double int
    function set_4_jo1(unknown, x, y, zOrder) {
        this.set_4(unknown, ::jd2i(x), ::jd2i(y), zOrder);
    }
    

    // jquirrel overload: String int int int
    function set_4_jo2(unknown, x, y, zOrder) {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }

    // Quirrel: Java overloads of set_4 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function set_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "String int int int")) return this.set_4_jo2(jarg0, jarg1, jarg2, jarg3);
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "String double double int")) return this.set_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.set_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
    

    function updateScale_2(scaleX, scaleY) {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize_2(::jd2i((::jtofloat(::jtofloat(this.width) * scaleX))), ::jd2i((::jtofloat(::jtofloat(this.height) * scaleY))));
    }
    

    function updateSize_2(width, height) {
        this.width = width;
        this.height = height;
        this.halfWidth = (width / 2);
        this.halfHeight = (height / 2);
    }
    

    function hasEffect_1(name) {
        return false;
    }
    

    function usesMultipleDirections_0() {
        return false;
    }
    

    function Direction_0() {
        return this.directionOrAngle_0();
    }
    

    function Animation_0() {
        return this.animation;
    }
    

    function directionOrAngle_0() {
        local angle = ::jint(this.Angle_0());
        if (this.usesMultipleDirections_0()) {
            local normalized = ((::jint(((angle % 360)) + 360)) % 360);
            return ((((::jint(normalized + 22)) / 45)) % 8);
        }
        return angle;
    }
    

    function ForceAngle_0() {
        return this.forceAngle;
    }
    

    function animationFrameCount_0() {
        return 0;
    }
    

    function setAnimationByIndex_1(index) {
        return this.setAnimation_1(this.getAnimationFromIndex_1(index));
    }
    

    function getAnimationFromIndex_1(index) {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function getAnimation_1(animationName) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setAnimation_1(animationName) {
        return false;
    }
    

    function Width_1(graphicsCanBeNull) {
        return this.width;
    }
    

    function Height_1(graphicsCanBeNull) {
        return this.height;
    }
    

    function addX_1(change) {
        this.remainderX = (this.remainderX + change);
        local delta = ::jint(::Math.round_1(this.remainderX));
        this.remainderX = (this.remainderX - (delta).tofloat());
        this.xP = ::jint(this.xP + delta);
    }
    

    // jquirrel overload: double
    function setX_1_jo1(x) {
        this.setX_1(::jd2i(x));
    }
    

    // jquirrel overload: int
    function setX_1_jo2(x) {
        this.xP = x;
    }

    // Quirrel: Java overloads of setX_1 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function setX_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.setX_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "double")) return this.setX_1_jo1(jarg0);
        return this.setX_1_jo2(jarg0);
    }
    

    function addY_1(change) {
        this.remainderY = (this.remainderY + change);
        local delta = ::jint(::Math.round_1(this.remainderY));
        this.remainderY = (this.remainderY - (delta).tofloat());
        this.yP = ::jint(this.yP + delta);
    }
    

    // jquirrel overload: double
    function setY_1_jo1(y) {
        this.setY_1(::jd2i(y));
    }
    

    // jquirrel overload: int
    function setY_1_jo2(y) {
        this.yP = y;
    }

    // Quirrel: Java overloads of setY_1 with the same arity, chosen by the argument kinds, the most specific (a subclass parameter) first (Quirrel has one class member per name)
    function setY_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.setY_1_jo2(jarg0);
        if (::jquirreloverload([jarg0], "double")) return this.setY_1_jo1(jarg0);
        return this.setY_1_jo2(jarg0);
    }
    

    function X_0() {
        return this.xP;
    }
    

    function Y_0() {
        return this.yP;
    }
    

    function AngleToObject_1(other) {
        return this.AngleToPosition_2(other.CenterX_0(), other.CenterY_0());
    }
    

    function AngleToPosition_2(x, y) {
        return ::jint(::Math.round_1(::Math.toDegrees_1(::Math.atan2_2(::jint(y - this.CenterY_0()), ::jint(x - this.CenterX_0())))));
    }
    

    function BoundingBoxLeft_0() {
        return this.X_0();
    }
    

    function BoundingBoxBottom_0() {
        return this.Y2_0();
    }
    

    function BoundingBoxTop_0() {
        return this.Y_0();
    }
    

    function XFromAngleAndDistance_2(degrees, distance) {
        return ((this.CenterX_0()).tofloat() + (distance * ::Math.cos_1(::Math.toRadians_1(degrees))));
    }
    

    function YFromAngleAndDistance_2(degrees, distance) {
        return ((this.CenterY_0()).tofloat() + (distance * ::Math.sin_1(::Math.toRadians_1(degrees))));
    }
    

    function BoundingBoxCenterX_0() {
        return this.CenterX_0();
    }
    

    function BoundingBoxCenterY_0() {
        return this.CenterY_0();
    }
    

    function BoundingBoxRight_0() {
        return this.X2_0();
    }
    

    function ScaleX_0() {
        return this.scaleX;
    }
    

    function ScaleY_0() {
        return this.scaleY;
    }
    

    function collisionParts_0() {
        return (((this.animation >= 0) && (this.animation < this.animationParts.len())) ? this.animationParts[this.animation] : this.centeredParts);
    }
    

    function intersectsCenteredParts_1(box) {
        if (((this.scaleX == 0.0) || (this.scaleY == 0.0))) {
            return false;
        }
        local cx = (this.scaleX != 0 ? ((((box.X_0() + (box.width * 0.5)) - (box.boxOriginX * ::Math.abs_1(box.scaleX))) - this.X_0())) / this.scaleX : ::jfdiv(((((box.X_0() + (box.width * 0.5)) - (box.boxOriginX * ::Math.abs_1(box.scaleX))) - this.X_0())), this.scaleX));
        local cy = (this.scaleY != 0 ? ((((box.Y_0() + (box.height * 0.5)) - (box.boxOriginY * ::Math.abs_1(box.scaleY))) - this.Y_0())) / this.scaleY : ::jfdiv(((((box.Y_0() + (box.height * 0.5)) - (box.boxOriginY * ::Math.abs_1(box.scaleY))) - this.Y_0())), this.scaleY));
        local halfWidth = (::Math.abs_1((this.scaleX != 0 ? (box.width * 0.5) / this.scaleX : ::jfdiv((box.width * 0.5), this.scaleX)))).tofloat();
        local halfHeight = (::Math.abs_1((this.scaleY != 0 ? (box.height * 0.5) / this.scaleY : ::jfdiv((box.height * 0.5), this.scaleY)))).tofloat();
        foreach (vertices in ::jforeach(this.collisionParts_0())) {
            local separated = false;
            for (local edge = ::jint(-4); (edge < vertices.len()); edge += (edge <= 2147483645 ? 2 : 2 - 4294967296)) {
                local next = ((::jint(edge + 2) == vertices.len()) ? 0 : ::jint(edge + 2));
                local nx = ((edge < 0) ? (((edge == ::jint(-4)) ? 1 : 0)) : (vertices[::jint(next + 1)] - vertices[::jint(edge + 1)]));
                local ny = ((edge < 0) ? (((edge == ::jint(-2)) ? 1 : 0)) : (vertices[edge] - vertices[next]));
                if (((nx == 0.0) && (ny == 0.0))) {
                    continue;
                }
                local radius = ((halfWidth * (::Math.abs_1(nx)).tofloat()) + (halfHeight * (::Math.abs_1(ny)).tofloat()));
                local min = ::Double.staticGet_POSITIVE_INFINITY();
                local max = ::Double.staticGet_NEGATIVE_INFINITY();
                for (local point = 0; (point < vertices.len()); point += (point <= 2147483645 ? 2 : 2 - 4294967296)) {
                    local distance = ((((vertices[point] - cx)) * nx) + (((vertices[::jint(point + 1)] - cy)) * ny));
                    min = (::Math.min_2(min, distance)).tofloat();
                    max = (::Math.max_2(max, distance)).tofloat();
                }
                if (((min > radius) || (max < -radius))) {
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
    

    function rotateAboutOrigin_2(originX, originY) {
        this.centerAtOrigin = true;
        local radians = ::Math.toRadians_1(this.Angle_0());
        local cosine = ::Math.cos_1(radians);
        local sine = ::Math.sin_1(radians);
        local x = (((this.width).tofloat() * 0.5) - originX);
        local y = (((this.height).tofloat() * 0.5) - originY);
        this.boxOriginX = (((this.width).tofloat() * 0.5) - (((x * cosine) - (y * sine))));
        this.boxOriginY = (((this.height).tofloat() * 0.5) - (((x * sine) + (y * cosine))));
    }
    

    function CenterX_0() {
        return (this.centerAtOrigin ? this.X_0() : ::jint(::jint(this.X_0() + (this.width / 2)) - ::jd2i((((this.width).tofloat() * this.maskAnchorX)))));
    }
    

    function CenterY_0() {
        return (this.centerAtOrigin ? this.Y_0() : ::jint(::jint(this.Y_0() + (this.height / 2)) - ::jd2i((((this.height).tofloat() * this.maskAnchorY)))));
    }
    

    function X2_0() {
        return ::jint(this.xP + this.width);
    }
    

    function Y2_0() {
        return ::jint(this.yP + this.height);
    }
    

    function PointX_1(point) {
        local adjustedAngle = ::jint(this.angleP);
        while ((adjustedAngle > 359)) {
            adjustedAngle -= (adjustedAngle >= -2147483288 ? 360 : 360 - 4294967296);
        }
        while ((adjustedAngle < 0)) {
            adjustedAngle += (adjustedAngle <= 2147483287 ? 360 : 360 - 4294967296);
        }
        local x = ::jint(::jint(((this.noDecimalTrigTable.cos_1(adjustedAngle) * (::jint(::jint(point.getX_0() - this.halfWidth) - ((this.halfWidth / 2))))))) / this.noDecimalTrigTable.SCALE);
        return ::jint(((::jtofloat(::jtofloat(this.xP) + (::jtofloat(::jtofloat(x) * this.offsetX))) + this.offsetBehavior.PointX_1(this.halfWidth))));
    }
    

    function PointY_1(point) {
        local adjustedAngle = ::jint(this.angleP);
        while ((adjustedAngle > 359)) {
            adjustedAngle -= (adjustedAngle >= -2147483288 ? 360 : 360 - 4294967296);
        }
        while ((adjustedAngle < 0)) {
            adjustedAngle += (adjustedAngle <= 2147483287 ? 360 : 360 - 4294967296);
        }
        if ((point.getX_0() > this.halfWidth)) {
            local y = ::jint(::jint(((this.noDecimalTrigTable.sin_1(adjustedAngle) * (::jint(point.getY_0() - ((this.halfHeight / 2))))))) / this.noDecimalTrigTable.SCALE);
            return ::jint(((::jtofloat(::jtofloat(this.yP) + (::jtofloat(::jtofloat(y) * this.offsetY))) + this.offsetBehavior.PointY_1(this.halfHeight))));
        } else {
            local y = ::jint(::jint(((this.noDecimalTrigTable.sin_1(adjustedAngle) * ::jint(-(::jint(point.getY_0() - ((this.halfHeight / 2)))))))) / this.noDecimalTrigTable.SCALE);
            return ::jint(((::jtofloat(::jtofloat(this.yP) + (::jtofloat(::jtofloat(y) * this.offsetY))) + this.offsetBehavior.PointY_1(this.halfHeight))));
        }
    }
    

    function setAngle_1(angle) {
        this.angleP = angle;
    }
    

    function setAngle_2(angle, gameLayer) {
        this.updateSinceSetAngle = false;
        local adjustedAngle = angle;
        while ((::jint(adjustedAngle) > 359)) {
            adjustedAngle = ::jshort(::jint(adjustedAngle - 360));
        }
        while ((::jint(adjustedAngle) < 0)) {
            adjustedAngle = ::jshort(::jint(adjustedAngle + 360));
        }
        local change = ::jshort((::jint(adjustedAngle - this.angleP)));
        this.angleP = adjustedAngle;
        gameLayer.setRotation_1(change);
    }
    

    function Angle_1(gameLayer) {
        return this.angleP;
    }
    

    function Angle_0() {
        return this.angleP;
    }
    

    // jquirrel overload: int
    function Variable_1(value) {
        return value;
    }
    

    // jquirrel overload: float
    // Quirrel: Variable_1 (value) left out: Java overloads with the same arity and the same body as the Variable_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: []
    function VariableChildCount_1(array_) {
        return array_.len();
    }
    

    // jquirrel overload: []
    // Quirrel: VariableChildCount_1 (array_) left out: Java overloads with the same arity and the same body as the VariableChildCount_1 above (Quirrel rejects a duplicate class member)
    

    function ObjectName_0() {
        return this.name;
    }
    

    function reset_0() {
    }
    

    function getBehavior_1(index) {
        return this.behaviorArray[index];
    }
    

    function toShortString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local gdObjectStrings = ::GDObjectStrings.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        return ::jcall(stringBuilder.append_1(gdObjectStrings.GDOBJECT).append_1(::CommonSeps.getInstance_0().COLON).append_1(this.name).append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(this.xP).append_1(positionStrings.Y_LABEL).appendint_1(this.yP).append_1(commonLabels.WIDTH_LABEL).appendint_1(this.width).append_1(commonLabels.HEIGHT_LABEL).appendint_1(this.height), "toString_0");
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local graphicsStrings = ::GraphicsStrings.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        local gdObjectStrings = ::GDObjectStrings.getInstance_0();
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        return ::jcall(stringBuilder.append_1(gdObjectStrings.GDOBJECT).append_1(::CommonSeps.getInstance_0().COLON).append_1(this.name).appendint_1(this.hashCode_0()).append_1(commonSeps.SPACE).append_1(positionStrings.X_LABEL).appendint_1(this.xP).append_1(positionStrings.Y_LABEL).appendint_1(this.yP).append_1(commonSeps.SPACE).append_1(positionStrings.Z_LABEL).appendint_1(this.zOrder).append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(this.width).append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(this.height).append_1(commonSeps.SPACE).append_1(commonLabels.WIDTH_LABEL).appendint_1(this.halfWidth).append_1(commonSeps.SPACE).append_1(commonLabels.HEIGHT_LABEL).appendint_1(this.halfHeight).append_1(commonSeps.SPACE).append_1(graphicsStrings.ANIMATION).appendint_1(this.animation).append_1(commonSeps.SPACE).append_1(graphicsStrings.ANGLE).append_1(commonSeps.COLON).appendint_1(::jint(this.angleP)).append_1(commonSeps.SPACE).append_1(graphicsStrings.MOVEMENT_ANGLE).append_1(commonSeps.COLON).appendint_1(this.movement_angle).append_1(commonSeps.SPACE).append_1(graphicsStrings.ROTATION).append_1(commonSeps.COLON).appendfloat_1(this.rotationP).append_1(commonSeps.SPACE).append_1(graphicsStrings.OPACITY).append_1(commonSeps.COLON).appendfloat_1(this.opacity), "toString_0");
    }
}


