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
    float rotationP;
    float rotationZP;
    int16 angleP;
    int movement_angle;
    float scaleX;
    float scaleY;
    float initScaleX;
    float initScaleY;
    float customScale;
    int animation;
    float timeScale;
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
    
    
    
    
    
    
    
    
    this.scaleX = 1.0f;
    this.scaleY = 1.0f;
    this.initScaleX = 1.0f;
    this.initScaleY = 1.0f;
    this.customScale = 1.0f;
    
    this.timeScale = 1.0f;
    this.opacity = 255.0f;
    @this.basicColor = BasicColorFactory::getInstance().NULL_COLOR;
    
    
    
    
    
    
    
    this.forceAngle = 0;
    this.offsetX_GDObject = GDConfig::getInstance().getInverseScale();
    this.offsetY_GDObject = 1.00f;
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
    

    void set(string unknown, int x, int y, int zOrder)
    {
        this.xP = x;
        this.yP = y;
        this.zOrder = zOrder;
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
    

    int ForceAngle()
    {
        return this.forceAngle;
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
    

    void setX(double x)
    {
        this.setX(int(jdoubleToInt(x)));
    }
    

    void setX(int x)
    {
        this.xP = x;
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
        int x = int((this.noDecimalTrigTable_GDObject.cos(adjustedAngle) * (point.getX() - this.halfWidth_GDObject - (this.halfWidth_GDObject / 2)))) / this.noDecimalTrigTable_GDObject.SCALE;
        return int((float(this.xP) + (float(x) * this.offsetX_GDObject) + this.offsetBehavior_GDObject.PointX(this.halfWidth_GDObject)));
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
            int y = int((this.noDecimalTrigTable_GDObject.sin(adjustedAngle) * (point.getY() - (this.halfHeight_GDObject / 2)))) / this.noDecimalTrigTable_GDObject.SCALE;
            return int((float(this.yP) + (float(y) * this.offsetY_GDObject) + this.offsetBehavior_GDObject.PointY(this.halfHeight_GDObject)));
        } else {
            int y = int((this.noDecimalTrigTable_GDObject.sin(adjustedAngle) * -(point.getY() - (this.halfHeight_GDObject / 2)))) / this.noDecimalTrigTable_GDObject.SCALE;
            return int((float(this.yP) + (float(y) * this.offsetY_GDObject) + this.offsetBehavior_GDObject.PointY(this.halfHeight_GDObject)));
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
        this.angleP = adjustedAngle;
        gameLayer.setRotation(adjustedAngle);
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
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps::getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth_GDObject).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight_GDObject).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(int(this.angleP)).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).toString();
    }
}

