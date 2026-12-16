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
module org_allbinary_game_layout_GDObject;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_behavior_GDBehavior;
static import org_allbinary_game_layer_behavior_GDBehaviorUtil;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_GraphicsStrings;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_NoDecimalTrigTable;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_game_layout_GDInitialVariables;
static import org_allbinary_game_layout_BaseOffsetBehavior;
static import org_allbinary_game_layout_OffsetBehavior;
static import org_allbinary_game_layout_GDConfig;
static import org_allbinary_game_layout_GDObjectStrings;

class GDObject : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    alias GDBehaviorUtil = org_allbinary_game_layer_behavior_GDBehaviorUtil.GDBehaviorUtil;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias GraphicsStrings = org_allbinary_graphics_GraphicsStrings.GraphicsStrings;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias NoDecimalTrigTable = org_allbinary_math_NoDecimalTrigTable.NoDecimalTrigTable;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias GDInitialVariables = org_allbinary_game_layout_GDInitialVariables.GDInitialVariables;
    alias BaseOffsetBehavior = org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior;
    alias OffsetBehavior = org_allbinary_game_layout_OffsetBehavior.OffsetBehavior;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    alias GDObjectStrings = org_allbinary_game_layout_GDObjectStrings.GDObjectStrings;
    LogUtil logUtil;
    private NoDecimalTrigTable noDecimalTrigTable;
    GDInitialVariables initialVariables;
    string name;
    string type;
    GDBehavior[] behaviorArray;
    bool[] isBehaviorEnabledArray;
    bool[] hasBehaviorArray;
    private BaseOffsetBehavior offsetBehavior;
    int xP;
    int yP;
    int zOrder;
    float rotationP = 0;
    float rotationZP = 0;
    short angleP;
    int movement_angle;
    float scaleX = 1.0f;
    float scaleY = 1.0f;
    float initScaleX = 1.0f;
    float initScaleY = 1.0f;
    float customScale = 1.0f;
    int animation;
    float timeScale = 1.0f;
    float opacity = 255.0f;
    BasicColor basicColor;
    int widthAtInitialScale;
    int heightAtInitialScale;
    int width;
    int height;
    private int halfWidth;
    private int halfHeight;
    bool updateSinceSetAngle;
    int forceAngle = 0;
    private float offsetX;
    private float offsetY = 1.00f;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDObject()
{
    this.logUtil = LogUtil.getInstance();
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    this.initialVariables = GDInitialVariables.getInstance();
    this.behaviorArray = new GDBehavior[](GDBehaviorUtil.getInstance_jstatic().MAX);
    this.isBehaviorEnabledArray = new bool[](10);
    this.hasBehaviorArray = new bool[](10);
    this.basicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.offsetX = GDConfig.getInstance().getInverseScale();
}
    

    this(int width, int height, string name, string type)
    {
        this.jfields_GDObject();
        this.name = name;
        this.type = type;
        this.updateSize(width, height);
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance();
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance();
        }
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
        this.updateSize(jdoubleToInt((cast(float) (this.width) * scaleX)), jdoubleToInt((cast(float) (this.height) * scaleY)));
    }
    

    void updateSize(int width, int height)
    {
        this.width = width;
        this.height = height;
        this.halfWidth = width / 2;
        this.halfHeight = height / 2;
    }
    

    int ForceAngle()
    {
        return this.forceAngle;
    }
    

    string getAnimationFromIndex(int index)
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    string getAnimation(string animationName)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool setAnimation(string animationName)
    {
        return false;
    }
    

    int Width(Graphics graphicsCanBeNull)
    {
        return this.width;
    }
    

    int Height(Graphics graphicsCanBeNull)
    {
        return this.height;
    }
    

    void setX(double x)
    {
        this.setX(jdoubleToInt(x));
    }
    

    void setX(int x)
    {
        this.xP = x;
    }
    

    void setY(double y)
    {
        this.setY(jdoubleToInt(y));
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
    

    int PointX(GPoint point)
    {
        int adjustedAngle = cast(int) (this.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        int x = cast(int) ((this.noDecimalTrigTable.cos(adjustedAngle) * cast(long) ((point.getX() - this.halfWidth - (this.halfWidth / 2))))) / this.noDecimalTrigTable.SCALE;
        return cast(int) ((cast(float) (this.xP) + (cast(float) (x) * this.offsetX) + this.offsetBehavior.PointX(this.halfWidth)));
    }
    

    int PointY(GPoint point)
    {
        int adjustedAngle = cast(int) (this.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (point.getX() > this.halfWidth) {
            int y = cast(int) ((this.noDecimalTrigTable.sin(adjustedAngle) * cast(long) ((point.getY() - (this.halfHeight / 2))))) / this.noDecimalTrigTable.SCALE;
            return cast(int) ((cast(float) (this.yP) + (cast(float) (y) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        } else {
            int y = cast(int) ((this.noDecimalTrigTable.sin(adjustedAngle) * cast(long) (-(point.getY() - (this.halfHeight / 2))))) / this.noDecimalTrigTable.SCALE;
            return cast(int) ((cast(float) (this.yP) + (cast(float) (y) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        }
        return 0;
    }
    

    void setAngle(short angle)
    {
        this.angleP = angle;
    }
    

    void setAngle(short angle, GDGameLayer gameLayer)
    {
        this.updateSinceSetAngle = false;
        short adjustedAngle = angle;
        while (cast(int) (adjustedAngle) > 359) {
            adjustedAngle = cast(short) (adjustedAngle - 360);
        }
        while (cast(int) (adjustedAngle) < 0) {
            adjustedAngle = cast(short) (adjustedAngle + 360);
        }
        this.angleP = adjustedAngle;
        gameLayer.setRotation(adjustedAngle);
    }
    

    short Angle(GDGameLayer gameLayer)
    {
        return this.angleP;
    }
    

    short Angle()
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
    

    int VariableChildCount(int[] array)
    {
        return cast(int) array.length;
    }
    

    int VariableChildCount(string[] array)
    {
        return cast(int) array.length;
    }
    

    string ObjectName()
    {
        return this.name;
    }
    

    void reset()
    {
    }
    

    GDBehavior getBehavior(int index)
    {
        return jcast!(GDBehavior)(this.behaviorArray[index]);
    }
    

    string toShortString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuilder = new StringMaker();
        return jstr(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height));
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        StringMaker stringBuilder = new StringMaker();
        return jstr(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(cast(int) (this.angleP)).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity));
    }
}

