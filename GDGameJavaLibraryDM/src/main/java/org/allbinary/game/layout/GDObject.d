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
static import org_allbinary_game_layer_GDWorldImage;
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
static import org_allbinary_game_layout_GDVideoTimeline;
static import org_allbinary_game_layout_GDTurret;
static import org_allbinary_game_layout_OffsetBehavior;
static import org_allbinary_game_layout_GDConfig;
static import org_allbinary_game_layout_GDObjectStrings;

class GDObject : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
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
    alias GDVideoTimeline = org_allbinary_game_layout_GDVideoTimeline.GDVideoTimeline;
    alias GDTurret = org_allbinary_game_layout_GDTurret.GDTurret;
    alias OffsetBehavior = org_allbinary_game_layout_OffsetBehavior.OffsetBehavior;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    alias GDObjectStrings = org_allbinary_game_layout_GDObjectStrings.GDObjectStrings;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private NoDecimalTrigTable noDecimalTrigTable; alias noDecimalTrigTable_jfield = noDecimalTrigTable;
    GDInitialVariables initialVariables; alias initialVariables_jfield = initialVariables;
    string name; alias name_jfield = name;
    string type; alias type_jfield = type;
    GDBehavior[] behaviorArray; alias behaviorArray_jfield = behaviorArray;
    bool[] isBehaviorEnabledArray; alias isBehaviorEnabledArray_jfield = isBehaviorEnabledArray;
    bool[] hasBehaviorArray; alias hasBehaviorArray_jfield = hasBehaviorArray;
    private BaseOffsetBehavior offsetBehavior; alias offsetBehavior_jfield = offsetBehavior;
    int xP; alias xP_jfield = xP;
    int yP; alias yP_jfield = yP;
    int zOrder; alias zOrder_jfield = zOrder;
    int placementDepthBase; alias placementDepthBase_jfield = placementDepthBase;
    string gdLayerName = ""; alias gdLayerName_jfield = gdLayerName;
    GDWorldImage[] sharedFrame; alias sharedFrame_jfield = sharedFrame;
    float rotationP = 0; alias rotationP_jfield = rotationP;
    float rotationZP = 0; alias rotationZP_jfield = rotationZP;
    short angleP; alias angleP_jfield = angleP;
    int movement_angle; alias movement_angle_jfield = movement_angle;
    float scaleX = 1.0f; alias scaleX_jfield = scaleX;
    float scaleY = 1.0f; alias scaleY_jfield = scaleY;
    float initScaleX = 1.0f; alias initScaleX_jfield = initScaleX;
    float initScaleY = 1.0f; alias initScaleY_jfield = initScaleY;
    float customScale = 1.0f; alias customScale_jfield = customScale;
    double maskAnchorX = 0; alias maskAnchorX_jfield = maskAnchorX;
    double maskAnchorY = 0; alias maskAnchorY_jfield = maskAnchorY;
    int animation; alias animation_jfield = animation;
    GDVideoTimeline video; alias video_jfield = video;
    private GDTurret[] turrets; alias turrets_jfield = turrets;
    float timeScale = 1.0f; alias timeScale_jfield = timeScale;
    float animationMixingDuration = 0; alias animationMixingDuration_jfield = animationMixingDuration;
    float opacity = 255.0f; alias opacity_jfield = opacity;
    BasicColor basicColor; alias basicColor_jfield = basicColor;
    int widthAtInitialScale; alias widthAtInitialScale_jfield = widthAtInitialScale;
    int heightAtInitialScale; alias heightAtInitialScale_jfield = heightAtInitialScale;
    int width; alias width_jfield = width;
    int height; alias height_jfield = height;
    private int halfWidth; alias halfWidth_jfield = halfWidth;
    private int halfHeight; alias halfHeight_jfield = halfHeight;
    bool updateSinceSetAngle; alias updateSinceSetAngle_jfield = updateSinceSetAngle;
    int forceAngle = 0; alias forceAngle_jfield = forceAngle;
    private double remainderX = 0; alias remainderX_jfield = remainderX;
    private double remainderY = 0; alias remainderY_jfield = remainderY;
    double[][] centeredParts; alias centeredParts_jfield = centeredParts;
    double[][][] animationParts; alias animationParts_jfield = animationParts;
    bool orbitSurface; alias orbitSurface_jfield = orbitSurface;
    double boxOriginX = 0; alias boxOriginX_jfield = boxOriginX;
    double boxOriginY = 0; alias boxOriginY_jfield = boxOriginY;
    private bool centerAtOrigin; alias centerAtOrigin_jfield = centerAtOrigin;
    private float offsetX; alias offsetX_jfield = offsetX;
    private float offsetY = 1.00f; alias offsetY_jfield = offsetY;
    private static __gshared GDWorldImage[] jcell_NO_SHARED_FRAME;
    static ref GDWorldImage[] NO_SHARED_FRAME() { jclinit(); return jcell_NO_SHARED_FRAME; }
    private static __gshared GDTurret[] jcell_NO_TURRETS;
    private static ref GDTurret[] NO_TURRETS() { jclinit(); return jcell_NO_TURRETS; }
    private static __gshared double[][] jcell_NO_PARTS;
    private static ref double[][] NO_PARTS() { jclinit(); return jcell_NO_PARTS; }
    private static __gshared double[][][] jcell_NO_ANIMATION_PARTS;
    private static ref double[][][] NO_ANIMATION_PARTS() { jclinit(); return jcell_NO_ANIMATION_PARTS; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_SHARED_FRAME = jnewArray!(GDWorldImage[])(0);
    jcell_NO_TURRETS = jnewArray!(GDTurret[])(0);
    jcell_NO_PARTS = jnewArray!(double[][])(0);
    jcell_NO_ANIMATION_PARTS = jnewArray!(double[][][])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDObject()
{
    this.logUtil = LogUtil.getInstance();
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    this.initialVariables = GDInitialVariables.getInstance();
    this.behaviorArray = jnewArray!(GDBehavior[])(GDBehaviorUtil.getInstance_jstatic().MAX);
    this.isBehaviorEnabledArray = new bool[](10);
    this.hasBehaviorArray = new bool[](10);
    this.sharedFrame = GDObject.NO_SHARED_FRAME;
    this.video = GDVideoTimeline.EMPTY;
    this.turrets = GDObject.NO_TURRETS;
    this.basicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.centeredParts = GDObject.NO_PARTS;
    this.animationParts = GDObject.NO_ANIMATION_PARTS;
    this.offsetX = GDConfig.getInstance().getInverseScale();
}
    

    void configureTurret(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
        GDTurret[] configured = jnewArray!(GDTurret[])(cast(int) this.turrets.length + 1);
        System.arraycopy(this.turrets, 0, configured, 0, cast(int) this.turrets.length);
        configured[cast(int) this.turrets.length] = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }
    

    GDTurret turret(string name)
    {
        foreach (GDTurret turret; this.turrets) {
            if (jstring_equals(turret.name, name)) {
                return turret;
            }
        }
        throw jthrowable(new JIllegalArgumentException("Unknown turret " ~ jstr(name)));
    }
    

    void configureClip(int frames, int strip, double rate, bool loop, double volume)
    {
        this.video = new GDVideoTimeline(frames, strip, rate, loop, volume);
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
    

    void set(string unknown, double x, double y, int zOrder)
    {
        this.set(unknown, jdoubleToInt(x), jdoubleToInt(y), zOrder);
    }
    

    void set(string unknown, int x, int y, int zOrder)
    {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    

    void updateScale(float scaleX, float scaleY)
    {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(jdoubleToInt((cast(float) (this.width_jfield) * scaleX)), jdoubleToInt((cast(float) (this.height_jfield) * scaleY)));
    }
    

    void updateSize(int width, int height)
    {
        this.width_jfield = width;
        this.height_jfield = height;
        this.halfWidth = width / 2;
        this.halfHeight = height / 2;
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
        int angle = cast(int) (this.Angle());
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
        return this.width_jfield;
    }
    

    int Height(Graphics graphicsCanBeNull)
    {
        return this.height_jfield;
    }
    

    void addX(double change)
    {
        this.remainderX += change;
        int delta = jprim!(int)(Math.round(this.remainderX));
        this.remainderX -= delta;
        this.xP += delta;
    }
    

    void setX(double x)
    {
        this.setX(jdoubleToInt(x));
    }
    

    void setX(int x)
    {
        this.xP = x;
    }
    

    void addY(double change)
    {
        this.remainderY += change;
        int delta = jprim!(int)(Math.round(this.remainderY));
        this.remainderY -= delta;
        this.yP += delta;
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
    

    int AngleToObject(GDObject other)
    {
        return this.AngleToPosition(other.CenterX(), other.CenterY());
    }
    

    int AngleToPosition(int x, int y)
    {
        return jprim!(int)(Math.round(Math.toDegrees(Math.atan2(y - this.CenterY(), x - this.CenterX()))));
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
        return cast(double) (this.CenterX()) + distance * Math.cos(Math.toRadians(degrees));
    }
    

    double YFromAngleAndDistance(double degrees, double distance)
    {
        return cast(double) (this.CenterY()) + distance * Math.sin(Math.toRadians(degrees));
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
    

    double[][] collisionParts()
    {
        return (this.animation >= 0 && this.animation < cast(int) this.animationParts.length ? this.animationParts[this.animation] : this.centeredParts);
    }
    

    bool intersectsCenteredParts(GDObject box)
    {
        if (this.scaleX == 0.0f || this.scaleY == 0.0f) {
            return false;
        }
        double cx = (box.X() + box.width_jfield * 0.5 - box.boxOriginX * Math.abs(box.scaleX) - this.X()) / this.scaleX;
        double cy = (box.Y() + box.height_jfield * 0.5 - box.boxOriginY * Math.abs(box.scaleY) - this.Y()) / this.scaleY;
        double halfWidth = cast(double) (Math.abs(box.width_jfield * 0.5 / this.scaleX));
        double halfHeight = cast(double) (Math.abs(box.height_jfield * 0.5 / this.scaleY));
        foreach (double[] vertices; this.collisionParts()) {
            bool separated = false;
            for (int edge = -4; edge < cast(int) vertices.length; edge += 2) {
                int next = (edge + 2 == cast(int) vertices.length ? 0 : edge + 2);
                double nx = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next + 1] - vertices[edge + 1]);
                double ny = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next]);
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                double radius = halfWidth * cast(double) (Math.abs(nx)) + halfHeight * cast(double) (Math.abs(ny));
                double min = Double.POSITIVE_INFINITY;
                double max = Double.NEGATIVE_INFINITY;
                for (int point = 0; point < cast(int) vertices.length; point += 2) {
                    double distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    min = cast(double) (Math.min(min, distance));
                    max = cast(double) (Math.max(max, distance));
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
    

    void rotateAboutOrigin(double originX, double originY)
    {
        this.centerAtOrigin = true;
        double radians = Math.toRadians(this.Angle());
        double cosine = Math.cos(radians);
        double sine = Math.sin(radians);
        double x = cast(double) (this.width_jfield) * 0.5 - originX;
        double y = cast(double) (this.height_jfield) * 0.5 - originY;
        this.boxOriginX = cast(double) (this.width_jfield) * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = cast(double) (this.height_jfield) * 0.5 - (x * sine + y * cosine);
    }
    

    int CenterX()
    {
        return (this.centerAtOrigin ? this.X() : this.X() + this.width_jfield / 2 - jdoubleToInt((cast(double) (this.width_jfield) * this.maskAnchorX)));
    }
    

    int CenterY()
    {
        return (this.centerAtOrigin ? this.Y() : this.Y() + this.height_jfield / 2 - jdoubleToInt((cast(double) (this.height_jfield) * this.maskAnchorY)));
    }
    

    int X2()
    {
        return this.xP + this.width_jfield;
    }
    

    int Y2()
    {
        return this.yP + this.height_jfield;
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
        int x = jdiv(cast(int) ((this.noDecimalTrigTable.cos(adjustedAngle) * cast(long) ((point.getX() - this.halfWidth - (this.halfWidth / 2))))), this.noDecimalTrigTable.SCALE);
        return jprim!(int)((cast(float) (this.xP) + (cast(float) (x) * this.offsetX) + this.offsetBehavior.PointX(this.halfWidth)));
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
            int y = jdiv(cast(int) ((this.noDecimalTrigTable.sin(adjustedAngle) * cast(long) ((point.getY() - (this.halfHeight / 2))))), this.noDecimalTrigTable.SCALE);
            return jprim!(int)((cast(float) (this.yP) + (cast(float) (y) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        } else {
            int y = jdiv(cast(int) ((this.noDecimalTrigTable.sin(adjustedAngle) * cast(long) (-(point.getY() - (this.halfHeight / 2))))), this.noDecimalTrigTable.SCALE);
            return jprim!(int)((cast(float) (this.yP) + (cast(float) (y) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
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
            adjustedAngle -= 360;
        }
        while (cast(int) (adjustedAngle) < 0) {
            adjustedAngle += 360;
        }
        short change = cast(short) ((adjustedAngle - this.angleP));
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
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
        return jstr(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width_jfield).append(commonLabels.HEIGHT_LABEL).appendint(this.height_jfield));
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        StringMaker stringBuilder = new StringMaker();
        return jstr(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.hashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width_jfield).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height_jfield).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(cast(int) (this.angleP)).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity));
    }
}

