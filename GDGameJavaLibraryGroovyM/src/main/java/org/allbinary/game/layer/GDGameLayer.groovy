/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.NullGraphics;
import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.NullIndexedAnimationFactory;
import org.allbinary.animation.RotationAnimation;
import org.allbinary.animation.text.TextChangeListener;
import org.allbinary.canvas.Processor;
import org.allbinary.game.combat.CombatBaseBehavior;
import org.allbinary.game.combat.damage.DamageableBaseBehavior;
import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.identification.Group;
import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.VelocityBehaviorBase;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.math.ScaleFactorFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.math.FrameUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPosition;
import org.allbinary.view.ViewPositionBase;
import org.allbinary.animation.text.TextInterface;
import org.allbinary.graphics.color.BasicColorFactory;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDGameLayer extends MultiPlayerGameLayer {
    //VelocityInterfaceCompositeInterface 
    protected final StringUtil stringUtil = StringUtil.getInstance();

    protected final FrameUtil frameUtil = FrameUtil.getInstance();

    private static final String HACK_ANIMATION_NAME = 'ttack';

    //protected final NoDecimalTrigTable noDecimalTrigTable = NoDecimalTrigTable.getInstance();
    private final ScaleFactorFactory scaleFactorFactory = ScaleFactorFactory.getInstance();

    //protected final int SCALE_FACTOR_VALUE = (scaleFactorFactory.DEFAULT_SCALE_VALUE / scaleFactorFactory.DEFAULT_SCALE_FACTOR) * 2 / 3;
    protected final int SCALE_FACTOR = this.scaleFactorFactory.@DEFAULT_SCALE_FACTOR;

    protected final int SCALE_FACTOR2 = this.SCALE_FACTOR * 2;

    protected final int quarterWidth = (this.getHalfWidth() >> 1) - 1;

    protected final int quarterHeight = (this.getHalfHeight() >> 1) - 1;

    protected final CombatBaseBehavior combatBaseBehaviorP;

    protected final IndexedAnimation[] initIndexedAnimationInterfaceArrayP;

    protected IndexedAnimation[] indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;

    private final ResetAnimationBehavior resetAnimationBehavior;

    protected final VelocityProperties velocityInterface;

    //protected final BasicAccelerationProperties acceleration;
    protected long realX;

    protected long realY;

    private final GDTwodBehavior dimensionalBehavior;

    protected final BasicArrayList gameLayerList;

    protected final BasicArrayList gameLayerDestroyedList;

    protected final BasicArrayList behaviorList;

    public final Rectangle[][] rectangleArrayOfArrays;

    public final BasicArrayList linkedGDGameLayerList = new BasicArrayListD();

    public GDObject gdObject;

    public Animation primitiveDrawing;

    protected ScalableBaseProcessor scalableProcessor = ScalableBaseProcessor.getInstance();

    class MoveProcessor extends Processor {
        private final GDGameLayer gameLayer;

        MoveProcessor(final GDGameLayer gameLayer) {
            this.@gameLayer = gameLayer;
        }

        @Override
        public void processt(final long timeDelta) throws Exception {
            this.gameLayer.move();
        }

    }

    class MoveAndUpdateProcessor extends Processor {
        private final GDGameLayer gameLayer;

        MoveAndUpdateProcessor(final GDGameLayer gameLayer) {
            this.@gameLayer = gameLayer;
        }

        @Override
        public void processt(final long timeDelta) throws Exception {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }

    }

    protected Processor moveProcessor = new MoveProcessor(this);

    protected Processor processor = this.moveProcessor;

    public VelocityBehaviorBase velocityBehavior = DragVelocityBehavior.instance;

    //    private float lastScaleY = 1;
    class GDTextChangeListener extends TextChangeListener {
        private final GDGameLayer gameLayer;

        GDTextChangeListener(final GDGameLayer gameLayer) {
            this.@gameLayer = gameLayer;
        }

        @Override
        public void onMeasure() {
            this.gameLayer.onMeasure();
        }

    }

    private TextChangeListener textChangeListener = new GDTextChangeListener(this);

    public GDGameLayer(final Animation primitiveDrawing, final BasicArrayList gameLayerList, final BasicArrayList gameLayerDestroyedList, final BasicArrayList behaviorList, final VelocityProperties velocityInterface, final RemoteInfo remoteInfo, final Group[] groupInterface, final String gdName, final AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, final BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, final Rectangle layerInfo, final Rectangle[][] rectangleArrayOfArrays, final ViewPosition viewPosition, final GDObject gdObject, final GDAnimationBehaviorBase animationBehavior, final boolean rotationAdjustment) throws Exception {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        //            );
        this.@primitiveDrawing = primitiveDrawing;
        this.@gameLayerList = gameLayerList;
        this.@gameLayerDestroyedList = gameLayerDestroyedList;
        this.@behaviorList = behaviorList;
        this.@gdObject = gdObject;
        //new VelocityProperties(3200, 3200);
        this.@velocityInterface = velocityInterface;
        /*                 this.acceleration = new BasicAccelerationProperties(                 this.velocityInterface.getMaxForwardVelocity() / 12,                 -this.velocityInterface.getMaxReverseVelocity() / 12                 );         */
        this.initPositionXYZ(this.gdObject.@xP, this.gdObject.@yP, this.gdObject.@zOrder);
        this.initPosition();
        //logUtil.put(this.gdObject.toShortString(), this, commonStrings.CONSTRUCTOR);
        final int size = animationInterfaceFactoryInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            final String animationName = this.gdObject.getAnimationFromIndex(index);
            final ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.@scaleX = ((float) (this.gdObject.@initScaleX * this.gdObject.@customScale));
            scaleProperties.@scaleY = ((float) (this.gdObject.@initScaleY * this.gdObject.@customScale));
            scaleProperties.@scaleWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
            scaleProperties.@scaleHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
            if (animationName !== StringUtil.getInstance().@EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.@shouldScale = true;
            }
            animationInterfaceFactoryInterfaceArray[index].setInitialScale(scaleProperties);
        }
        this.@initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        //logUtil.putF(new StringMaker().append(this.gdObject.name).append(" s: ").appendint(this.initIndexedAnimationInterfaceArray[0].getSize()).append(" rotationAdjustment: ").appendboolean(rotationAdjustment).toString(), this, commonStrings.CONSTRUCTOR);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.@resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.@resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior dimensionalBehavior;
        if (this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, ((RotationAnimation[]) this.initIndexedAnimationInterfaceArrayP));
        } else {
            //            } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.@dimensionalBehavior = dimensionalBehavior;
        this.@combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        //logUtil.put(this.toString(), this, commonStrings.CONSTRUCTOR);
        this.dimensionalBehavior.reset(this, gdObject);
        this.@rectangleArrayOfArrays = rectangleArrayOfArrays;
    }

    public boolean hasCollisionMask() {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0].length > 0) {
            return true;
        } else {
            return false;
        }
    }

    public void setGDObject(final GDObject gdObject) throws Exception {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(((short) 0), 1));
        }
        //gdObject.setAngle(this.gdObject.angle);
        gdObject.@angleP = this.gdObject.@angleP;
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior.reset(this, gdObject);
        this.@gdObject = gdObject;
        this.initPositionXYZ(this.gdObject.@xP, this.gdObject.@yP, this.gdObject.@zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }

    //    }
    @Override
    public void set(final GL gl) throws Exception {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = ((OpenGLSurfaceChangedInterface) this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }

    public VelocityProperties getVelocityProperties() {
        return this.velocityInterface;
    }

    public void setRotation(final short angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }

    protected IndexedAnimation[] getInitIndexedAnimationInterfaceArray() {
        return this.initIndexedAnimationInterfaceArrayP;
    }

    protected void setIndexedAnimationInterfaceArray(final IndexedAnimation[] animationInterface) {
        this.@indexedAnimationInterfaceArrayP = animationInterface;
    }

    public IndexedAnimation[] getIndexedAnimationInterfaceArray() {
        return this.indexedAnimationInterfaceArrayP;
    }

    public IndexedAnimation getIndexedAnimationInterface() {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.@animation];
    }

    //    }
    public CombatBaseBehavior getCombatBaseBehavior() {
        return this.combatBaseBehaviorP;
    }

    @Override
    public void damage(final int damage, final int damageType) throws Exception {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }

    @Override
    public int getDamage(final int damageType) throws Exception {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }

    @Override
    public boolean isDestroyed() throws Exception {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }

    public void setDestroyed(final boolean destroyed) throws Exception {
        //super.setDestroyed(destroyed);
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        //logUtil.putF(this.toString(), this, "setDestroyed");
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }

    //    private final String MOVE = "move";
    @Override
    public void move() {
        //super.move(dx, dy);
        final long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        final long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        //final long priorRealY = this.realY;
        this.@realX = this.realX + velocityX;
        this.@realY = this.realY + velocityY;
        final int scaleFactorValue = this.scaleFactorFactory.@DEFAULT_SCALE_VALUE;
        final int x = ((int) (Math.divideExact(this.realX, ((long) scaleFactorValue))));
        final int y = ((int) (Math.divideExact(this.realY, ((long) scaleFactorValue))));
        //        }
        super.setPosition(x, y, this.@z);
    }

    public int isMovingX() {
        return ((int) (Math.divideExact(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public int isMovingY() {
        return ((int) (Math.divideExact(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    @Override
    public void setPosition(final int x, final int y, final int z) {
        super.setPosition(x, y, z);
        final int scaleFactorValue = ScaleFactorFactory.getInstance().@DEFAULT_SCALE_VALUE;
        this.@realX = x * scaleFactorValue;
        this.@realY = y * scaleFactorValue;
    }

    //RuntimeObject.cpp
    public void AddForceUsingPolarCoordinates(final float angle, final float length, final float clearing) {
        //this.gdObject.updateSinceSetAngle = true;
        short adjustedAngle = ((short) angle);
        while (adjustedAngle > 359) {
            adjustedAngle = ((short) (adjustedAngle - 360));
        }
        while (adjustedAngle < 0) {
            adjustedAngle = ((short) (adjustedAngle + 360));
        }
        //angle *= Math.PI / 180.0;
        this.gdObject.@forceAngle = ((int) adjustedAngle);
        this.velocityInterface.setVelocityi(((long) length) * this.SCALE_FACTOR2, ((int) adjustedAngle), 0);
        //TWB - The ChangePlan might cause this logic instead.
        if (clearing == 1) {
            if (this.processor === this.moveProcessor) {
                this.@processor = new MoveAndUpdateProcessor(this);
            }
        }
    }

    public void StopForce() {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }

    public void AddForce(final int x, final int y) {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }

    //}
    public void updatePosition() {
        this.setPosition(this.gdObject.@xP, this.gdObject.@yP, this.gdObject.@zOrder);
    }

    public void updateSize() {
        this.setWidth(this.gdObject.@width);
        this.setHeight(this.gdObject.@height);
    }

    public void process(final long timeDelta) throws Exception {
        this.processor.processt(timeDelta);
    }

    public void updateGDObject(final long timeDelta) {
        //this.gdObject.y = this.y;
        this.gdObject.setX(this.@x);
        this.gdObject.setY(this.@y);
        this.updateRotation(timeDelta);
        int opacity = ((int) this.gdObject.@opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            //logUtil.put(this.getName(), this, "updateGDObject2");
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.@basicColor !== BasicColorFactory.getInstance().@NULL_COLOR) {
                //logUtil.put("setBasicColor: " + this.gdObject.basicColor, this, "updateGDObject");
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.@basicColor);
            }
        }
    }

    public void resetAnimation() {
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.@animation);
    }

    public void animate(final long timeDelta) throws Exception {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        this.primitiveDrawing.nextFrame();
    }

    public void updateRotation(final long timeDelta) {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }

    //    private float lastScaleY = Float.MIN_VALUE;
    public void setScalable() {
        //        }
        if (this.scalableProcessor === ScalableBaseProcessor.getInstance()) {
            //logUtil.put("set maxscaleallowed 5", this, commonStrings.PROCESS);
            final int size = this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.@scalableProcessor = ScalableProcessor.getInstance();
    }

    public boolean isDestination(final GDGameLayer gdGameLayer) throws Exception {
        throw new RuntimeException();
    }

    public int AnimationFrameCount() throws Exception {
        return this.getIndexedAnimationInterface().getSize();
    }

    //private final String PAINT = "paint";
    @Override
    public void paint(final Graphics graphics) {
        try {
            super.paintFirst(graphics);
            //int y = this.y - quarterHeight;
            final ViewPositionBase viewPosition = this.getViewPosition();
            final int x = viewPosition.getX();
            final int y = viewPosition.getY();
            //for (int index = 0; index < SIZE; index++) {
            this.indexedAnimationInterfaceArrayP[this.gdObject.@animation].paintXY(graphics, x, y);
            //}
            this.primitiveDrawing.paintXY(graphics, x, y);
            //this.paintPoints(graphics);
            this.paintDebug(graphics);
        } catch (Exception e) {
            //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "paint");
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, 'paint', e);
        }
    }

    @Override
    public void paintThreed(final Graphics graphics) {
        try {
            final ViewPositionBase viewPosition = this.getViewPosition();
            final int x = viewPosition.getX();
            final int y = viewPosition.getY();
            final int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.@animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, 'paintThreed', e);
        }
    }

    //private final String E = "E";
    public void paintPoints(final Graphics graphics) {
    }

    //    private final String PLAYER = "player";
    public void paintAngle(final short angle, final Graphics graphics) {
        int adjustedAngle = angle;
    }

    @Override
    public void paintDebug(final Graphics graphics) {
        //        graphics.drawRect(viewX - this.getHalfWidth(), viewY - this.getHalfHeight(), this.getWidth() * 2, this.getHeight() * 2);
        super.paintDebug(graphics);
        //        logUtil.put(stringBuilder.append(" c: ").append(EnemiesGDGameLayer.c).append(" r: ").append(EnemiesGDGameLayer.r).toString(), this, commonStrings.PROCESS);
        this.getCollidableInferface().paint(this, graphics);
    }

    //    public int r;
    public void setBasicColor(final BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }

    public void setBackgroundBasicColor(final BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }

    public void setText(final int value) {
        this.setText(Integer.toString(value));
    }

    public void setText(final String text) {
        final TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.@EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }

    public void onMeasure() {
        throw new RuntimeException();
    }

    public String Text() {
        final TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }

    public GDTwodBehavior getDimensionalBehavior() {
        return this.dimensionalBehavior;
    }

    public void setValue(final int value) {
        throw new RuntimeException();
    }

    public int Value() {
        throw new RuntimeException();
    }

    @Override
    public void toStringAppend(final StringMaker stringBuffer) {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }

    public String toString() {
        final StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
    }

}


