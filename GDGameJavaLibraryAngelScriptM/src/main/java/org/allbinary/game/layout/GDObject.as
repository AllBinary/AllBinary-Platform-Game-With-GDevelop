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

class GDObject : JObjectBase
{
    LogUtil@ logUtil;
    NoDecimalTrigTable@ noDecimalTrigTable_GDObject;
    GDInitialVariables@ initialVariables;
    string name;
    string type;
    GDBehavior@[]@ behaviorArray;
    bool[]@ isBehaviorEnabledArray;
    bool[]@ hasBehaviorArray;
    BaseOffsetBehavior@ offsetBehavior_GDObject;
    int xP;
    int yP;
    int zOrder;
    int placementDepthBase;
    string gdLayerName;
    GDWorldImage@[]@ sharedFrame;
    float rotationP;
    float rotationZP;
    int16 angleP;
    int movement_angle;
    float scaleX;
    float scaleY;
    float initScaleX;
    float initScaleY;
    float customScale;
    double maskAnchorX;
    double maskAnchorY;
    int animation;
    GDVideoTimeline@ video;
    GDTurret@[]@ turrets_GDObject;
    float timeScale;
    float animationMixingDuration;
    float opacity;
    BasicColor@ basicColor;
    int widthAtInitialScale;
    int heightAtInitialScale;
    int width;
    int height;
    int halfWidth_GDObject;
    int halfHeight_GDObject;
    bool updateSinceSetAngle;
    int forceAngle;
    double remainderX_GDObject;
    double remainderY_GDObject;
    double[]@[]@ centeredParts;
    double[]@[]@[]@ animationParts;
    bool orbitSurface;
    double boxOriginX;
    double boxOriginY;
    bool centerAtOrigin_GDObject;
    float offsetX_GDObject;
    float offsetY_GDObject;

    // Java field initializers run after the super constructor
    void jfields_GDObject()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.noDecimalTrigTable_GDObject = NoDecimalTrigTable::getInstance();
    @this.initialVariables = GDInitialVariables::getInstance();
    
    
    @this.behaviorArray = array<GDBehavior@>(GDBehaviorUtil::getInstance_jstatic().MAX);
    @this.isBehaviorEnabledArray = array<bool>(10);
    @this.hasBehaviorArray = array<bool>(10);
    
    
    
    
    
    this.gdLayerName = "";
    @this.sharedFrame = GDObject::NO_SHARED_FRAME;
    
    
    
    
    this.scaleX = 1.0f;
    this.scaleY = 1.0f;
    this.initScaleX = 1.0f;
    this.initScaleY = 1.0f;
    this.customScale = 1.0f;
    
    
    
    @this.video = GDVideoTimeline::EMPTY;
    @this.turrets_GDObject = GDObject::NO_TURRETS;
    this.timeScale = 1.0f;
    
    this.opacity = 255.0f;
    @this.basicColor = BasicColorFactory::getInstance().NULL_COLOR;
    
    
    
    
    
    
    
    this.forceAngle = 0;
    
    
    @this.centeredParts = GDObject::NO_PARTS;
    @this.animationParts = GDObject::NO_ANIMATION_PARTS;
    
    
    
    
    this.offsetX_GDObject = GDConfig::getInstance().getInverseScale();
    this.offsetY_GDObject = 1.00f;
    }
    

    void configureTurret(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
        GDTurret@[]@ configured = array<GDTurret@>(int(this.turrets_GDObject.length()) + 1);
        System::arraycopy(@this.turrets_GDObject, 0, @configured, 0, int(this.turrets_GDObject.length()));
        @configured[int(this.turrets_GDObject.length())] = GDTurret().jinit_GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        @this.turrets_GDObject = configured;
    }
    

    GDTurret@ turret(string name)
    {
        { auto@ jeach0 = this.turrets_GDObject; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            GDTurret@ turret = jeach0[jindex0];
            if ((turret.name == name)) {
                return turret;
            }
        } }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unknown turret " + name));
        return null;
    }
    

    void configureClip(int frames, int strip, double rate, bool loop, double volume)
    {
        @this.video = GDVideoTimeline().jinit_GDVideoTimeline(frames, strip, rate, loop, volume);
    }
    

    GDObject@ jinit_GDObject(int width, int height, string name, string type)
    {
        this.jfields_GDObject();
        this.name = name;
        this.type = type;
        this.updateSize(width, height);
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            @this.offsetBehavior_GDObject = BaseOffsetBehavior::getInstance();
        } else {
            @this.offsetBehavior_GDObject = OffsetBehavior::getInstance();
        }
        return this;
    }
    

    void set(string unknown, double x, double y, int zOrder)
    {
        this.set(unknown, int(jdoubleToInt(x)), int(jdoubleToInt(y)), zOrder);
    }
    

    void set(string unknown, int x, int y, int zOrder)
    {
        this.xP = x;
        this.yP = y;
        this.remainderX_GDObject = 0.0;
        this.remainderY_GDObject = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    

    void updateScale(float scaleX, float scaleY)
    {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(int(jdoubleToInt((float(this.width) * scaleX))), int(jdoubleToInt((float(this.height) * scaleY))));
    }
    

    void updateSize(int width, int height)
    {
        this.width = width;
        this.height = height;
        this.halfWidth_GDObject = width / 2;
        this.halfHeight_GDObject = height / 2;
    }
    

    bool hasEffect(string name)
    {
        return false;
    }
    

    bool usesMultipleDirections()
    {
        return false;
    }
    

    int Direction()
    {
        return this.directionOrAngle();
    }
    

    int Animation()
    {
        return this.animation;
    }
    

    int directionOrAngle()
    {
        int angle = int(this.Angle());
        if (this.usesMultipleDirections()) {
            int normalized = ((angle % 360) + 360) % 360;
            return ((normalized + 22) / 45) % 8;
        }
        return angle;
    }
    

    int ForceAngle()
    {
        return this.forceAngle;
    }
    

    int animationFrameCount()
    {
        return 0;
    }
    

    bool setAnimationByIndex(int index)
    {
        return this.setAnimation(this.getAnimationFromIndex(index));
    }
    

    string getAnimationFromIndex(int index)
    {
        return StringUtil::getInstance().EMPTY_STRING;
    }
    

    string getAnimation(string animationName)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    bool setAnimation(string animationName)
    {
        return false;
    }
    

    int Width(Graphics@ graphicsCanBeNull)
    {
        return this.width;
    }
    

    int Height(Graphics@ graphicsCanBeNull)
    {
        return this.height;
    }
    

    void addX(double change)
    {
        this.remainderX_GDObject += change;
        int delta = int(Math::round(this.remainderX_GDObject));
        this.remainderX_GDObject -= double(delta);
        this.xP += delta;
    }
    

    void setX(double x)
    {
        this.setX(int(jdoubleToInt(x)));
    }
    

    void setX(int x)
    {
        this.xP = x;
    }
    

    void addY(double change)
    {
        this.remainderY_GDObject += change;
        int delta = int(Math::round(this.remainderY_GDObject));
        this.remainderY_GDObject -= double(delta);
        this.yP += delta;
    }
    

    void setY(double y)
    {
        this.setY(int(jdoubleToInt(y)));
    }
    

    void setY(int y)
    {
        this.yP = y;
    }
    

    int X()
    {
        return this.xP;
    }
    

    int Y()
    {
        return this.yP;
    }
    

    int AngleToObject(GDObject@ other)
    {
        return this.AngleToPosition(other.CenterX(), other.CenterY());
    }
    

    int AngleToPosition(int x, int y)
    {
        return int(Math::round(Math::toDegrees(Math::atan2(y - this.CenterY(), x - this.CenterX()))));
    }
    

    int BoundingBoxLeft()
    {
        return this.X();
    }
    

    int BoundingBoxBottom()
    {
        return this.Y2();
    }
    

    int BoundingBoxTop()
    {
        return this.Y();
    }
    

    double XFromAngleAndDistance(double degrees, double distance)
    {
        return double(this.CenterX()) + distance * Math::cos(Math::toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance)
    {
        return double(this.CenterY()) + distance * Math::sin(Math::toRadians(degrees));
    }
    

    int BoundingBoxCenterX()
    {
        return this.CenterX();
    }
    

    int BoundingBoxCenterY()
    {
        return this.CenterY();
    }
    

    int BoundingBoxRight()
    {
        return this.X2();
    }
    

    float ScaleX()
    {
        return this.scaleX;
    }
    

    float ScaleY()
    {
        return this.scaleY;
    }
    

    double[]@[]@ collisionParts()
    {
        return (this.animation >= 0 && this.animation < int(this.animationParts.length()) ? this.animationParts[this.animation] : this.centeredParts);
    }
    

    bool intersectsCenteredParts(GDObject@ box)
    {
        if (this.scaleX == 0.0f || this.scaleY == 0.0f) {
            return false;
        }
        double cx = (this.scaleX == 0 ? jdiv(this.scaleX, (box.X() + box.width * 0.5 - box.boxOriginX * Math::abs(box.scaleX) - this.X())) : (box.X() + box.width * 0.5 - box.boxOriginX * Math::abs(box.scaleX) - this.X()) / this.scaleX);
        double cy = (this.scaleY == 0 ? jdiv(this.scaleY, (box.Y() + box.height * 0.5 - box.boxOriginY * Math::abs(box.scaleY) - this.Y())) : (box.Y() + box.height * 0.5 - box.boxOriginY * Math::abs(box.scaleY) - this.Y()) / this.scaleY);
        double halfWidth = Math::abs((this.scaleX == 0 ? jdiv(this.scaleX, box.width * 0.5) : box.width * 0.5 / this.scaleX));
        double halfHeight = Math::abs((this.scaleY == 0 ? jdiv(this.scaleY, box.height * 0.5) : box.height * 0.5 / this.scaleY));
        { auto@ jeach1 = this.collisionParts(); for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
            double[]@ vertices = jeach1[jindex1];
            bool separated = false;
            for (int edge = -4; edge < int(vertices.length()); edge += 2) {
                int next = (edge + 2 == int(vertices.length()) ? 0 : edge + 2);
                double nx = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next + 1] - vertices[edge + 1]);
                double ny = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next]);
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                double radius = halfWidth * Math::abs(nx) + halfHeight * Math::abs(ny);
                double min = Double::POSITIVE_INFINITY;
                double max = Double::NEGATIVE_INFINITY;
                for (int point = 0; point < int(vertices.length()); point += 2) {
                    double distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    min = Math::min(min, distance);
                    max = Math::max(max, distance);
                }
                if (radius < min || max < -radius) {
                    separated = true;
                    break;
                }
            }
            if (!separated) {
                return true;
            }
        } }
        return false;
    }
    

    void rotateAboutOrigin(double originX, double originY)
    {
        this.centerAtOrigin_GDObject = true;
        double radians = Math::toRadians(this.Angle());
        double cosine = Math::cos(radians);
        double sine = Math::sin(radians);
        double x = double(this.width) * 0.5 - originX;
        double y = double(this.height) * 0.5 - originY;
        this.boxOriginX = double(this.width) * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = double(this.height) * 0.5 - (x * sine + y * cosine);
    }
    

    int CenterX()
    {
        return (this.centerAtOrigin_GDObject ? this.X() : this.X() + this.width / 2 - int(jdoubleToInt((double(this.width) * this.maskAnchorX))));
    }
    

    int CenterY()
    {
        return (this.centerAtOrigin_GDObject ? this.Y() : this.Y() + this.height / 2 - int(jdoubleToInt((double(this.height) * this.maskAnchorY))));
    }
    

    int X2()
    {
        return this.xP + this.width;
    }
    

    int Y2()
    {
        return this.yP + this.height;
    }
    

    int PointX(GPoint@ point)
    {
        int adjustedAngle = int(this.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        int x = jdiv(this.noDecimalTrigTable_GDObject.SCALE, int((this.noDecimalTrigTable_GDObject.cos(adjustedAngle) * (point.getX() - this.halfWidth_GDObject - (this.halfWidth_GDObject / 2)))));
        return int(jdoubleToInt((float(this.xP) + (float(x) * this.offsetX_GDObject) + this.offsetBehavior_GDObject.PointX(this.halfWidth_GDObject))));
    }
    

    int PointY(GPoint@ point)
    {
        int adjustedAngle = int(this.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (point.getX() > this.halfWidth_GDObject) {
            int y = jdiv(this.noDecimalTrigTable_GDObject.SCALE, int((this.noDecimalTrigTable_GDObject.sin(adjustedAngle) * (point.getY() - (this.halfHeight_GDObject / 2)))));
            return int(jdoubleToInt((float(this.yP) + (float(y) * this.offsetY_GDObject) + this.offsetBehavior_GDObject.PointY(this.halfHeight_GDObject))));
        } else {
            int y = jdiv(this.noDecimalTrigTable_GDObject.SCALE, int((this.noDecimalTrigTable_GDObject.sin(adjustedAngle) * -(point.getY() - (this.halfHeight_GDObject / 2)))));
            return int(jdoubleToInt((float(this.yP) + (float(y) * this.offsetY_GDObject) + this.offsetBehavior_GDObject.PointY(this.halfHeight_GDObject))));
        }
        return 0;
    }
    

    void setAngle(int16 angle)
    {
        this.angleP = angle;
    }
    

    void setAngle(int16 angle, GDGameLayer@ gameLayer)
    {
        this.updateSinceSetAngle = false;
        int16 adjustedAngle = angle;
        while (int(adjustedAngle) > 359) {
            adjustedAngle = int16(adjustedAngle - 360);
        }
        while (int(adjustedAngle) < 0) {
            adjustedAngle = int16(adjustedAngle + 360);
        }
        int16 change = int16((adjustedAngle - this.angleP));
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
    }
    

    int16 Angle(GDGameLayer@ gameLayer)
    {
        return this.angleP;
    }
    

    int16 Angle()
    {
        return this.angleP;
    }
    

    int Variable(int value)
    {
        return value;
    }
    

    float Variable(float value)
    {
        return value;
    }
    

    int VariableChildCount(int[]@ array_)
    {
        return int(array_.length());
    }
    

    int VariableChildCount(string[]@ array_)
    {
        return int(array_.length());
    }
    

    string ObjectName()
    {
        return this.name;
    }
    

    void reset()
    {
    }
    

    GDBehavior@ getBehavior(int index)
    {
        return cast<GDBehavior>(this.behaviorArray[index]);
    }
    

    string toShortString()
    {
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        GDObjectStrings@ gdObjectStrings = GDObjectStrings::getInstance();
        PositionStrings@ positionStrings = PositionStrings::getInstance();
        CommonLabels@ commonLabels = CommonLabels::getInstance();
        StringMaker@ stringBuilder = StringMaker().jinit_StringMaker();
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps::getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).toString();
    }
    

    string toString()
    {
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        GraphicsStrings@ graphicsStrings = GraphicsStrings::getInstance();
        PositionStrings@ positionStrings = PositionStrings::getInstance();
        CommonLabels@ commonLabels = CommonLabels::getInstance();
        GDObjectStrings@ gdObjectStrings = GDObjectStrings::getInstance();
        StringMaker@ stringBuilder = StringMaker().jinit_StringMaker();
        auto jo1 = stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps::getInstance().COLON).append(this.name); auto jo2 = jo1.appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL); auto jo3 = jo2.appendint(this.xP).append(positionStrings.Y_LABEL); auto jo4 = jo3.appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL); auto jo5 = jo4.appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL); auto jo6 = jo5.appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL); auto jo7 = jo6.appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL); auto jo8 = jo7.appendint(this.halfWidth_GDObject).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL); auto jo9 = jo8.appendint(this.halfHeight_GDObject).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION); auto jo10 = jo9.appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON); auto jo11 = jo10.appendint(int(this.angleP)).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON); return jo11.appendfloat(this.opacity).toString();
    }
}

namespace GDObject
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NO_SHARED_FRAME = array<GDWorldImage@>(0);
        @jcell_NO_TURRETS = array<GDTurret@>(0);
        @jcell_NO_PARTS = array<double[]@>(0);
        @jcell_NO_ANIMATION_PARTS = array<double[]@[]@>(0);
    }

    GDWorldImage@[]@ jcell_NO_SHARED_FRAME;
    GDWorldImage@[]@ get_NO_SHARED_FRAME() property { jclinit(); return jcell_NO_SHARED_FRAME; }
    void set_NO_SHARED_FRAME(GDWorldImage@[]@ value) property { jclinit(); @jcell_NO_SHARED_FRAME = value; }

    GDTurret@[]@ jcell_NO_TURRETS;
    GDTurret@[]@ get_NO_TURRETS() property { jclinit(); return jcell_NO_TURRETS; }
    void set_NO_TURRETS(GDTurret@[]@ value) property { jclinit(); @jcell_NO_TURRETS = value; }

    double[]@[]@ jcell_NO_PARTS;
    double[]@[]@ get_NO_PARTS() property { jclinit(); return jcell_NO_PARTS; }
    void set_NO_PARTS(double[]@[]@ value) property { jclinit(); @jcell_NO_PARTS = value; }

    double[]@[]@[]@ jcell_NO_ANIMATION_PARTS;
    double[]@[]@[]@ get_NO_ANIMATION_PARTS() property { jclinit(); return jcell_NO_ANIMATION_PARTS; }
    void set_NO_ANIMATION_PARTS(double[]@[]@[]@ value) property { jclinit(); @jcell_NO_ANIMATION_PARTS = value; }
}

