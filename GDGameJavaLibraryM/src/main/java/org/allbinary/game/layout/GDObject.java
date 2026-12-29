/*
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

/**
 *
 * @author User
 */
public class GDObject
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final NoDecimalTrigTable noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    
    public GDInitialVariables initialVariables = GDInitialVariables.getInstance();

    //public boolean debug = false;
    
    public final String name;
    public final String type;
    
    public final GDBehavior[] behaviorArray = new GDBehavior[GDBehaviorUtil.getInstance().MAX];
    public final boolean[] isBehaviorEnabledArray = new boolean[10]; //BEHAVIOR_MAX
    public final boolean[] hasBehaviorArray = new boolean[10]; //BEHAVIOR_MAX
    private final BaseOffsetBehavior offsetBehavior;
    
    public int xP;
    public int yP;

    public int zOrder;
    public int placementDepthBase;
    public String gdLayerName = "";
    public static final GDWorldImage[] NO_SHARED_FRAME = new GDWorldImage[0];
    public GDWorldImage[] sharedFrame = GDObject.NO_SHARED_FRAME;
    
    public float rotationP;
    public float rotationZP;

    public short angleP;
    public int movement_angle;
    
    public float scaleX = 1.0f;
    public float scaleY = 1.0f;
    public float initScaleX = 1.0f;
    public float initScaleY = 1.0f;
    
    public float customScale = 1.0f;
    public double maskAnchorX;
    public double maskAnchorY;

    public int animation;
    public GDVideoTimeline video = GDVideoTimeline.EMPTY;
    private static final GDTurret[] NO_TURRETS = new GDTurret[0];
    private GDTurret[] turrets = GDObject.NO_TURRETS;

    public void configureTurret(final String name, final double minimum, final double maximum,
            final double speedMax, final double acceleration, final double deceleration, final boolean rotate) {
        final GDTurret[] configured = new GDTurret[this.turrets.length + 1];
        System.arraycopy(this.turrets, 0, configured, 0, this.turrets.length);
        configured[this.turrets.length] = new GDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        this.turrets = configured;
    }

    public GDTurret turret(final String name) {
        for (final GDTurret turret : this.turrets) {
            if (turret.name.equals(name)) { return turret; }
        }
        throw new IllegalArgumentException("Unknown turret " + name);
    }

    public void configureClip(final int frames, final int strip, final double rate, final boolean loop, final double volume) {
        this.video = new GDVideoTimeline(frames,strip,rate,loop,volume);
    }
    public float timeScale = 1.0f;
    public float animationMixingDuration;
    
    public float opacity = 255;
    public BasicColor basicColor = BasicColorFactory.getInstance().NULL_COLOR;

//    public int canvasWidth;
//    public int canvasHeight;

    public int widthAtInitialScale;
    public int heightAtInitialScale;
    
    public int width;
    public int height;
    private int halfWidth;
    private int halfHeight;
        
    public boolean updateSinceSetAngle;
    
    public int forceAngle = 0;
    
    public GDObject(final int width, final int height, final String name, final String type) {
        
        this.name = name;
        this.type = type;
        
        this.updateSize(width, height);

        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if(features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            this.offsetBehavior = BaseOffsetBehavior.getInstance();
        } else {
            this.offsetBehavior = OffsetBehavior.getInstance();
            
        }

        //TWB - validate name only occurs 1 time here
//            final org.allbinary.game.canvas.GD1SpecialAnimationGlobals globals1 = 
//                org.allbinary.game.canvas.GD1SpecialAnimationGlobals.getInstance();
//            if(name.compareTo(globals1.NAME) == 0) {
//                if(name != globals1._NAME) {
//                    throw new RuntimeException();
//                }
//            }

    }

    public void set(final String unknown, final double x, final double y, final int zOrder) {
        this.set(unknown, (int)x, (int)y, zOrder);
    }

    public void set(final String unknown, final int x, final int y, final int zOrder) {
        this.xP = x;
        this.yP = y;
        this.remainderX = 0;
        this.remainderY = 0;
        this.zOrder = zOrder;
        this.placementDepthBase = 0;
    }
    
    public void updateScale(final float scaleX, final float scaleY) {
        this.initScaleX = scaleX;
        this.initScaleY = scaleY;
        this.updateSize((int) (this.width * scaleX), (int) (this.height * scaleY));
    }
    
    public void updateSize(final int width, final int height) {
        this.width = width;
        this.height = height;
        this.halfWidth = width / 2;
        this.halfHeight = height / 2;
    }

    public boolean hasEffect(final String name) {
        return false;
    }

    public boolean usesMultipleDirections() {
        return false;
    }

    public int Direction() { return this.directionOrAngle(); }

    public int Animation() { return this.animation; }

    public int directionOrAngle() {
        final int angle = this.Angle();
        if (this.usesMultipleDirections()) {
            final int normalized = ((angle % 360) + 360) % 360;
            return ((normalized + 22) / 45) % 8;
        }
        return angle;
    }

    public int ForceAngle() {
        return this.forceAngle;
    }

    public int animationFrameCount() { return 0; }

    public boolean setAnimationByIndex(final int index) {
        return this.setAnimation(this.getAnimationFromIndex(index));
    }

    public String getAnimationFromIndex(final int index) {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public String getAnimation(final String animationName) {
        throw new RuntimeException();
    }

    public boolean setAnimation(final String animationName) {
        return false;
    }

    public int Width(final Graphics graphicsCanBeNull) {
        //return canvasWidth;
        return this.width;
    }
    
    public int Height(final Graphics graphicsCanBeNull) {
        //return canvasHeight;
        return this.height;
    }
   
    private double remainderX;

    public void addX(final double change) {
        this.remainderX += change;
        final int delta = (int)Math.round(this.remainderX);
        this.remainderX -= delta;
        this.xP += delta;
    }

    public void setX(final double x) {
        this.setX((int) x);
    }
    
    //private static final String MAP = "Map";

    public void setX(final int x) {
        //final int lastWidth = GameTickDisplayInfoSingleton.getInstance().getLastWidth();
//        if(x > lastWidth) {
//            logUtil.put("GameTickDisplayInfoSingleton lastWidth: " + lastWidth, this, "setX", new Exception());
//            this.x = lastWidth;
//        } else {
           this.xP = x;
//        }

//        if(this.name.indexOf(MAP) >= 0) {
//            logUtil.put("GDGameLevelLevelBuilder x: " + this.x, this, "setX");
//        }
    }

    private double remainderY;

    public void addY(final double change) {
        this.remainderY += change;
        final int delta = (int)Math.round(this.remainderY);
        this.remainderY -= delta;
        this.yP += delta;
    }

    public void setY(final double y) {
        this.setY((int) y);
    }

    public void setY(final int y) {
        //final int lastHeight = GameTickDisplayInfoSingleton.getInstance().getLastHeight();
//        if(y > lastHeight) {
//            logUtil.put("GameTickDisplayInfoSingleton lastHeight: " + lastHeight, this, "setX", new Exception());
//            this.y = lastHeight;
//        } else {
           this.yP = y;
//        }

//        if(this.name.indexOf(MAP) >= 0) {
//            logUtil.put("GDGameLevelLevelBuilder y: " + this.y, this, "setY");
//        }
    }
    
    public int X() {
        return this.xP;
    }

    public int Y() {
        return this.yP;
    }

    public int AngleToObject(final GDObject other) {
        return this.AngleToPosition(other.CenterX(),other.CenterY());
    }

    public int AngleToPosition(final int x, final int y) {
        return (int) Math.round(Math.toDegrees(Math.atan2(y - this.CenterY(), x - this.CenterX())));
    }

    public int BoundingBoxLeft() { return this.X(); }
    public int BoundingBoxBottom() { return this.Y2(); }
    public int BoundingBoxTop() { return this.Y(); }
    public double XFromAngleAndDistance(final double degrees, final double distance) {
        return this.CenterX() + distance * Math.cos(Math.toRadians(degrees));
    }

    public double YFromAngleAndDistance(final double degrees, final double distance) {
        return this.CenterY() + distance * Math.sin(Math.toRadians(degrees));
    }

    public int BoundingBoxCenterX() { return this.CenterX(); }
    public int BoundingBoxCenterY() { return this.CenterY(); }

    public int BoundingBoxRight() { return this.X2(); }

    public float ScaleX() { return this.scaleX; }

    public float ScaleY() { return this.scaleY; }

    private static final double[][] NO_PARTS = new double[0][];
    public double[][] centeredParts = GDObject.NO_PARTS;
    private static final double[][][] NO_ANIMATION_PARTS = new double[0][][];
    public double[][][] animationParts = GDObject.NO_ANIMATION_PARTS;
    public boolean orbitSurface;
    public double boxOriginX;
    public double boxOriginY;

    public double[][] collisionParts() {
        return this.animation >= 0 && this.animation < this.animationParts.length ? this.animationParts[this.animation] : this.centeredParts;
    }

    // Test each convex part against the box axes and every edge normal in unscaled sprite space.
    public boolean intersectsCenteredParts(final GDObject box) {
        if (this.scaleX==0 || this.scaleY==0) { return false; }
        final double cx = (box.X()+box.width*0.5-box.boxOriginX*Math.abs(box.scaleX)-this.X())/this.scaleX;
        final double cy = (box.Y()+box.height*0.5-box.boxOriginY*Math.abs(box.scaleY)-this.Y())/this.scaleY;
        final double halfWidth = Math.abs(box.width*0.5/this.scaleX);
        final double halfHeight = Math.abs(box.height*0.5/this.scaleY);
        for (final double[] vertices : this.collisionParts()) {
            boolean separated = false;
            for (int edge=-4; edge<vertices.length; edge+=2) {
                final int next = edge+2==vertices.length ? 0 : edge+2;
                final double nx = edge<0 ? (edge==-4 ? 1 : 0) : vertices[next+1]-vertices[edge+1];
                final double ny = edge<0 ? (edge==-2 ? 1 : 0) : vertices[edge]-vertices[next];
                if (nx==0 && ny==0) { continue; }
                final double radius = halfWidth*Math.abs(nx)+halfHeight*Math.abs(ny);
                double min = Double.POSITIVE_INFINITY;
                double max = Double.NEGATIVE_INFINITY;
                for (int point=0; point<vertices.length; point+=2) {
                    final double distance = (vertices[point]-cx)*nx+(vertices[point+1]-cy)*ny;
                    min = Math.min(min,distance);
                    max = Math.max(max,distance);
                }
                if (min>radius || max< -radius) { separated = true; break; }
            }
            if (!separated) { return true; }
        }
        return false;
    }

    private boolean centerAtOrigin;

    // A sprite whose rotation center is its origin keeps that point fixed as it
    // turns. GDWorldImage rotates about the middle, so offset its destination.
    public void rotateAboutOrigin(final double originX, final double originY) {
        this.centerAtOrigin = true;
        final double radians = Math.toRadians(this.Angle());
        final double cosine = Math.cos(radians);
        final double sine = Math.sin(radians);
        final double x = this.width * 0.5 - originX;
        final double y = this.height * 0.5 - originY;
        this.boxOriginX = this.width * 0.5 - (x * cosine - y * sine);
        this.boxOriginY = this.height * 0.5 - (x * sine + y * cosine);
    }

    public int CenterX() { return this.centerAtOrigin ? this.X() : this.X() + this.width / 2 - (int)(this.width*this.maskAnchorX); }

    public int CenterY() { return this.centerAtOrigin ? this.Y() : this.Y() + this.height / 2 - (int)(this.height*this.maskAnchorY); }

    public int X2() {
        return this.xP + this.width;
    }

    public int Y2() {
        return this.yP + this.height;
    }
    
    private final float offsetX = GDConfig.getInstance().getInverseScale();
    private final float offsetY = 1.00f;
    
    //private final StringMaker stringBuilder = new StringMaker();
    public int PointX(final GPoint point) {
        
        int adjustedAngle = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }

        final int x = (int) (this.noDecimalTrigTable.cos(adjustedAngle) * (point.getX() - this.halfWidth - (this.halfWidth / 2))) / this.noDecimalTrigTable.SCALE;

        //F <x>32</x>, <y>16</y>
        //E <x>0</x>, <y>16</y>        
        //final int y = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * 16) / noDecimalTrigTable.SCALE;
        //final int x = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * 16) / noDecimalTrigTable.SCALE;
        //final int x2 = (int) (noDecimalTrigTable.cos((short) adjustedAngle) * -16) / noDecimalTrigTable.SCALE;
        //final int y2 = (int) (noDecimalTrigTable.sin((short) adjustedAngle) * -16) / noDecimalTrigTable.SCALE;

        //final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
        //stringBuilder.delete(0, stringBuilder.length());
        //logUtil.put(commonStrings.PROCESS, this, stringBuilder.append(commonStrings.EXCEPTION_LABEL).append('g').append(objectStrings.ANGLE).append(adjustedAngle).append(commonSeps.COLON).append(this.x).append(commonSeps.COLON).append(x).append(commonSeps.COLON).append(halfWidth).toString());

        // + this.width
        return (int) (this.xP + (x * this.offsetX) + this.offsetBehavior.PointX(this.halfWidth));
        //return this.x;
    }

    public int PointY(final GPoint point) {
        
        int adjustedAngle = this.angleP;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }

        if(point.getX() > this.halfWidth) {
            final int y = (int) (this.noDecimalTrigTable.sin(adjustedAngle) * (point.getY() - (this.halfHeight / 2))) / this.noDecimalTrigTable.SCALE;
            return (int) (this.yP + (y * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight));
        } else {
            final int y = (int) (this.noDecimalTrigTable.sin(adjustedAngle) * -(point.getY() - (this.halfHeight / 2))) / this.noDecimalTrigTable.SCALE;
            return (int) (this.yP + (y * this.offsetY) + this.offsetBehavior.PointY(this.halfHeight));
        }

        //return this.y;
    }

    public void setAngle(final short angle) {
//        if(debug) {
//            logUtil.put("setAngle: " + angle, this, "setAngle");
//        }
        this.angleP = angle;
    }
    
    public void setAngle(final short angle, final GDGameLayer gameLayer) {

        this.updateSinceSetAngle = false;
        
        //int adjustedAngle = angle - 270;
        short adjustedAngle = angle;
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        
//        final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
//        logUtil.put(new StringMaker()
//            .append(gameLayer.getName())
//            .append(objectStrings.ANGLE).append(angle)
//            .append(objectStrings.ANGLE).append(adjustedAngle).toString(), this, objectStrings.ANGLE);

        // The animation advances by a relative rotation, even when the event sets an absolute heading.
        final short change = (short)(adjustedAngle - this.angleP);
        this.angleP = adjustedAngle;

//        if (gameLayer != CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) {
            gameLayer.setRotation(change);
//        } else {
//            final GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
//            final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
//            logUtil.put(objectStrings.GD_GAME_LAYER_WAS_NULL, this, graphicsStrings.ANGLE);
//        }
    }
         
    public short Angle(final GDGameLayer gameLayer) {
        return this.angleP;
    }

    public short Angle() {
        
        //final GDObjectStrings objectStrings = GDObjectStrings.getInstance();
        //logUtil.put(new StringMaker()
                //.append(objectStrings.ANGLE).append(angle).toString(), this, objectStrings.ANGLE);
        
        return this.angleP;
    }
    
    public int Variable(final int value)
    {
        return value;
    }

    public float Variable(final float value)
    {
        return value;
    }

    public int VariableChildCount(final int[] array) {
        return array.length;
    }

    public int VariableChildCount(final String[] array) {
        return array.length;
    }

    public String ObjectName() {
        return this.name;
    }
    
    public void reset() {
        
    }

    public GDBehavior getBehavior(final int index) {
        return (GDBehavior) this.behaviorArray[index];
    }

    public String toShortString() {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();
        final PositionStrings positionStrings = PositionStrings.getInstance();
        final CommonLabels commonLabels = CommonLabels.getInstance();

        final StringMaker stringBuilder = new StringMaker();
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON)
                .append(this.name)
                .append(commonSeps.SPACE)
                .append(positionStrings.X_LABEL).appendint(this.xP)
                .append(positionStrings.Y_LABEL).appendint(this.yP)
                .append(commonLabels.WIDTH_LABEL).appendint(this.width)
                .append(commonLabels.HEIGHT_LABEL).appendint(this.height)
                .toString();
    }

    public String toString() {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final GraphicsStrings graphicsStrings = GraphicsStrings.getInstance();
        final PositionStrings positionStrings = PositionStrings.getInstance();
        final CommonLabels commonLabels = CommonLabels.getInstance();
        final GDObjectStrings gdObjectStrings = GDObjectStrings.getInstance();

        final StringMaker stringBuilder = new StringMaker();
        return stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON)
                .append(this.name).appendint(this.hashCode())
                .append(commonSeps.SPACE)
                .append(positionStrings.X_LABEL).appendint(this.xP)
                .append(positionStrings.Y_LABEL).appendint(this.yP)
                .append(commonSeps.SPACE)
                .append(positionStrings.Z_LABEL).appendint(this.zOrder)
//                .append(commonSeps.SPACE)
//                .append(commonLabels.WIDTH_LABEL).append(this.canvasWidth)
//                .append(commonSeps.SPACE)
//                .append(commonLabels.HEIGHT_LABEL).append(this.canvasHeight)
                .append(commonSeps.SPACE)
                .append(commonLabels.WIDTH_LABEL).appendint(this.width)
                .append(commonSeps.SPACE)
                .append(commonLabels.HEIGHT_LABEL).appendint(this.height)
                .append(commonSeps.SPACE)
                .append(commonLabels.WIDTH_LABEL).appendint(this.halfWidth)
                .append(commonSeps.SPACE)
                .append(commonLabels.HEIGHT_LABEL).appendint(this.halfHeight)
                .append(commonSeps.SPACE)
                .append(graphicsStrings.ANIMATION).appendint(this.animation)
                .append(commonSeps.SPACE)
                .append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(this.angleP)
                .append(commonSeps.SPACE)
                .append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(this.movement_angle)
                .append(commonSeps.SPACE)
                .append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(this.rotationP)
                .append(commonSeps.SPACE)
                .append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(this.opacity)
                .toString();
    }
}
