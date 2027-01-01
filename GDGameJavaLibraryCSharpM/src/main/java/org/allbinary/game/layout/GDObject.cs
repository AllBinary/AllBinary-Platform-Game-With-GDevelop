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

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
//using AndroidUtil = org.allbinary.AndroidUtil;
using Features = org.allbinary.game.configuration.feature.Features;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;
using GDBehavior = org.allbinary.game.layer.behavior.GDBehavior;
using GDBehaviorUtil = org.allbinary.game.layer.behavior.GDBehaviorUtil;
using GPoint = org.allbinary.graphics.GPoint;
using GraphicsStrings = org.allbinary.graphics.GraphicsStrings;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using OpenGLFeatureFactory = org.allbinary.graphics.opengles.OpenGLFeatureFactory;
using CommonSeps = org.allbinary.@string.CommonSeps;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using NoDecimalTrigTable = org.allbinary.math.NoDecimalTrigTable;
using PositionStrings = org.allbinary.math.PositionStrings;
using CommonLabels = org.allbinary.@string.CommonLabels;

namespace org.allbinary.game.layout;

public class GDObject
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly NoDecimalTrigTable noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    public GDInitialVariables initialVariables = GDInitialVariables.getInstance();
    public readonly string name;
    public readonly string type;
    public readonly GDBehavior[] behaviorArray = new GDBehavior[GDBehaviorUtil.getInstance().MAX];
    public readonly bool[] isBehaviorEnabledArray = new bool[10];
    public readonly bool[] hasBehaviorArray = new bool[10];
    private readonly BaseOffsetBehavior offsetBehavior = null;
    public int xP = 0;
    public int yP = 0;
    public int zOrder = 0;
    public int placementDepthBase = 0;
    public string gdLayerName = "";
    public static readonly GDWorldImage[] NO_SHARED_FRAME = new GDWorldImage[0];
    public GDWorldImage[] sharedFrame = GDObject.NO_SHARED_FRAME;
    public float rotationP = 0f;
    public float rotationZP = 0f;
    public short angleP = 0;
    public int movement_angle = 0;
    public float scaleX = 1.0f;
    public float scaleY = 1.0f;
    public float initScaleX = 1.0f;
    public float initScaleY = 1.0f;
    public float customScale = 1.0f;
    public double maskAnchorX = 0.0;
    public double maskAnchorY = 0.0;
    public int animation = 0;
    public GDVideoTimeline video = GDVideoTimeline.EMPTY;
    private static readonly GDTurret[] NO_TURRETS = new GDTurret[0];
    private GDTurret[] turrets = GDObject.NO_TURRETS;
    public virtual void configureTurret(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
        GDTurret[] configured = new GDTurret[this.turrets.Length + 1];
        Array.Copy((Array) this.turrets, 0, (Array) configured, 0, this.turrets.Length);
        configured[this.turrets.Length] = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }

    public virtual GDTurret turret(string name)
    {
        foreach (GDTurret turret in this.turrets) {
            if (turret.name.Equals(name)) {
                return turret;
            }
        }
        throw new ArgumentException("Unknown turret " + JavaText.of(name));
    }

    public virtual void configureClip(int frames, int strip, double rate, bool loop, double volume)
    {
        this.video = new GDVideoTimeline(frames, strip, rate, loop, volume);
    }

    public float timeScale = 1.0f;
    public float animationMixingDuration = 0f;
    public float opacity = 255f;
    public BasicColor basicColor = BasicColorFactory.getInstance().NULL_COLOR;
    public int widthAtInitialScale = 0;
    public int heightAtInitialScale = 0;
    public int width = 0;
    public int height = 0;
    private int halfWidth = 0;
    private int halfHeight = 0;
    public bool updateSinceSetAngle = false;
    public int forceAngle = 0;
    public GDObject(int width, int height, string name, string type)
    {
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

    public virtual void set(string unknown, double x, double y, int zOrder)
    {
        this.set(unknown, ((int) x), ((int) y), zOrder);
    }

    public virtual void set(string unknown, int x, int y, int zOrder)
    {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }

    public virtual void updateScale(float scaleX, float scaleY)
    {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize(((int) (((float) this.width) * scaleX)), ((int) (((float) this.height) * scaleY)));
    }

    public virtual void updateSize(int width, int height)
    {
        this.width = width;
        this.height = height;
        this.halfWidth = width / 2;
        this.halfHeight = height / 2;
    }

    public virtual bool hasEffect(string name)
    {
        return false;
    }

    public virtual bool usesMultipleDirections()
    {
        return false;
    }

    public virtual int Direction()
    {
        return this.directionOrAngle();
    }

    public virtual int Animation()
    {
        return this.animation;
    }

    public virtual int directionOrAngle()
    {
        int angle = unchecked(((int) this.Angle()));
        if (this.usesMultipleDirections()) {
            int normalized = ((angle % 360) + 360) % 360;
            return ((normalized + 22) / 45) % 8;
        }
        return angle;
    }

    public virtual int ForceAngle()
    {
        return this.forceAngle;
    }

    public virtual int animationFrameCount()
    {
        return 0;
    }

    public virtual bool setAnimationByIndex(int index)
    {
        return this.setAnimation(this.getAnimationFromIndex(index));
    }

    public virtual string getAnimationFromIndex(int index)
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public virtual string getAnimation(string animationName)
    {
        throw new SystemException();
    }

    public virtual bool setAnimation(string animationName)
    {
        return false;
    }

    public virtual int Width(Graphics graphicsCanBeNull)
    {
        return this.width;
    }

    public virtual int Height(Graphics graphicsCanBeNull)
    {
        return this.height;
    }

    private double remainderX = 0.0;
    public virtual void addX(double change)
    {
        this.remainderX += change;
        int delta = ((int) global::java.lang.JavaMath.round(this.remainderX));
        this.remainderX -= delta;
        this.xP += delta;
    }

    public virtual void setX(double x)
    {
        this.setX(((int) x));
    }

    public virtual void setX(int x)
    {
        this.xP = x;
    }

    private double remainderY = 0.0;
    public virtual void addY(double change)
    {
        this.remainderY += change;
        int delta = ((int) global::java.lang.JavaMath.round(this.remainderY));
        this.remainderY -= delta;
        this.yP += delta;
    }

    public virtual void setY(double y)
    {
        this.setY(((int) y));
    }

    public virtual void setY(int y)
    {
        this.yP = y;
    }

    public virtual int X()
    {
        return this.xP;
    }

    public virtual int Y()
    {
        return this.yP;
    }

    public virtual int AngleToObject(GDObject other)
    {
        return this.AngleToPosition(other.CenterX(), other.CenterY());
    }

    public virtual int AngleToPosition(int x, int y)
    {
        return ((int) global::java.lang.JavaMath.round(((Math.Atan2(y - this.CenterY(), x - this.CenterX())) * 57.29577951308232)));
    }

    public virtual int BoundingBoxLeft()
    {
        return this.X();
    }

    public virtual int BoundingBoxBottom()
    {
        return this.Y2();
    }

    public virtual int BoundingBoxTop()
    {
        return this.Y();
    }

    public virtual double XFromAngleAndDistance(double degrees, double distance)
    {
        return this.CenterX() + distance * Math.Cos(((degrees) * 0.017453292519943295));
    }

    public virtual double YFromAngleAndDistance(double degrees, double distance)
    {
        return this.CenterY() + distance * Math.Sin(((degrees) * 0.017453292519943295));
    }

    public virtual int BoundingBoxCenterX()
    {
        return this.CenterX();
    }

    public virtual int BoundingBoxCenterY()
    {
        return this.CenterY();
    }

    public virtual int BoundingBoxRight()
    {
        return this.X2();
    }

    public virtual float ScaleX()
    {
        return this.scaleX;
    }

    public virtual float ScaleY()
    {
        return this.scaleY;
    }

    private static readonly double[][] NO_PARTS = new double[0][];
    public double[][] centeredParts = GDObject.NO_PARTS;
    private static readonly double[][][] NO_ANIMATION_PARTS = new double[0][][];
    public double[][][] animationParts = GDObject.NO_ANIMATION_PARTS;
    public bool orbitSurface = false;
    public double boxOriginX = 0.0;
    public double boxOriginY = 0.0;
    public virtual double[][] collisionParts()
    {
        return (this.animation >= 0 && this.animation < this.animationParts.Length ? this.animationParts[this.animation] : this.centeredParts);
    }

    public virtual bool intersectsCenteredParts(GDObject box)
    {
        if (this.scaleX == 0f || this.scaleY == 0f) {
            return false;
        }
        double cx = (box.X() + box.width * 0.5 - box.boxOriginX * JavaOps.abs(box.scaleX) - this.X()) / this.scaleX;
        double cy = (box.Y() + box.height * 0.5 - box.boxOriginY * JavaOps.abs(box.scaleY) - this.Y()) / this.scaleY;
        double halfWidth = JavaOps.abs(box.width * 0.5 / this.scaleX);
        double halfHeight = JavaOps.abs(box.height * 0.5 / this.scaleY);
        foreach (double[] vertices in this.collisionParts()) {
            bool separated = false;
            for (int edge = -4; edge < vertices.Length; edge += 2) {
                int next = (edge + 2 == vertices.Length ? 0 : edge + 2);
                double nx = (edge < 0 ? ((edge == -4 ? 1 : 0)) : vertices[next + 1] - vertices[edge + 1]);
                double ny = (edge < 0 ? ((edge == -2 ? 1 : 0)) : vertices[edge] - vertices[next]);
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                double radius = halfWidth * JavaOps.abs(nx) + halfHeight * JavaOps.abs(ny);
                double min = double.PositiveInfinity;
                double max = double.NegativeInfinity;
                for (int point = 0; point < vertices.Length; point += 2) {
                    double distance = (vertices[point] - cx) * nx + (vertices[point + 1] - cy) * ny;
                    min = Math.Min(min, distance);
                    max = Math.Max(max, distance);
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

    private bool centerAtOrigin = false;
    public virtual void rotateAboutOrigin(double originX, double originY)
    {
        this.centerAtOrigin = true;
        double radians = ((this.Angle()) * 0.017453292519943295);
        double cosine = Math.Cos(radians);
        double sine = Math.Sin(radians);
        double x = ((double) this.width) * 0.5 - originX;
        double y = ((double) this.height) * 0.5 - originY;
        this.boxOriginX = ((double) this.width) * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = ((double) this.height) * 0.5 - (x * sine + y * cosine);
    }

    public virtual int CenterX()
    {
        return (this.centerAtOrigin ? this.X() : this.X() + this.width / 2 - ((int) (((double) this.width) * this.maskAnchorX)));
    }

    public virtual int CenterY()
    {
        return (this.centerAtOrigin ? this.Y() : this.Y() + this.height / 2 - ((int) (((double) this.height) * this.maskAnchorY)));
    }

    public virtual int X2()
    {
        return this.xP + this.width;
    }

    public virtual int Y2()
    {
        return this.yP + this.height;
    }

    private readonly float offsetX = GDConfig.getInstance().getInverseScale();
    private readonly float offsetY = 1.00f;
    public virtual int PointX(GPoint point)
    {
        int adjustedAngle = unchecked(((int) this.angleP));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        int x = JavaOps.div(((int) (this.noDecimalTrigTable.cos(adjustedAngle) * (point.getX() - this.halfWidth - (this.halfWidth / 2)))), this.noDecimalTrigTable.SCALE);
        return ((int) (((float) this.xP) + (((float) x) * this.offsetX) + this.offsetBehavior.PointX(this.halfWidth)));
    }

    public virtual int PointY(GPoint point)
    {
        int adjustedAngle = unchecked(((int) this.angleP));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (point.getX() > this.halfWidth) {
            int y_swtLocal1 = JavaOps.div(((int) (this.noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - (this.halfHeight / 2)))), this.noDecimalTrigTable.SCALE);
            return ((int) (((float) this.yP) + (((float) y_swtLocal1) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        } else {
            int y_swtLocal0 = JavaOps.div(((int) (this.noDecimalTrigTable.sin(adjustedAngle) * -(point.getY() - (this.halfHeight / 2)))), this.noDecimalTrigTable.SCALE);
            return ((int) (((float) this.yP) + (((float) y_swtLocal0) * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight)));
        }
    }

    public virtual void setAngle(short angle)
    {
        this.angleP = angle;
    }

    public virtual void setAngle(short angle, GDGameLayer gameLayer)
    {
        this.updateSinceSetAngle = false;
        short adjustedAngle = angle;
        while (unchecked(((int) adjustedAngle)) > 359) {
            adjustedAngle -= unchecked((short) (360));
        }
        while (unchecked(((int) adjustedAngle)) < 0) {
            adjustedAngle += unchecked((short) (360));
        }
        short change = unchecked(((short) (adjustedAngle - this.angleP)));
        this.angleP = adjustedAngle;
        gameLayer.setRotation(change);
    }

    public virtual short Angle(GDGameLayer gameLayer)
    {
        return this.angleP;
    }

    public virtual short Angle()
    {
        return this.angleP;
    }

    public virtual int Variable(int value)
    {
        return value;
    }

    public virtual float Variable(float value)
    {
        return value;
    }

    public virtual int VariableChildCount(int[] array)
    {
        return array.Length;
    }

    public virtual int VariableChildCount(string[] array)
    {
        return array.Length;
    }

    public virtual string ObjectName()
    {
        return this.name;
    }

    public virtual void reset()
    {
    }

    public virtual GDBehavior getBehavior(int index)
    {
        return ((GDBehavior) this.behaviorArray[index]);
    }

    public virtual string toShortString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuilder = new StringMaker();
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonLabels.HEIGHT_LABEL).appendint(this.height).ToString();
    }

    public override string ToString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        StringMaker stringBuilder = new StringMaker();
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(this.name).appendint(this.GetHashCode()).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(this.xP).append(positionStrings.Y_LABEL).appendint(this.yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(this.zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(this.animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(unchecked(((int) this.angleP))).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity).ToString();
    }

}

