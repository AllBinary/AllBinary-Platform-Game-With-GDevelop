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
using GL = javax.microedition.khronos.opengles.GL;
using Graphics = javax.microedition.lcdui.Graphics;
using NullGraphics = javax.microedition.lcdui.NullGraphics;
using Animation = org.allbinary.animation.Animation;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using BasicAnimationInterfaceFactoryInterface = org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using NullIndexedAnimationFactory = org.allbinary.animation.NullIndexedAnimationFactory;
using RotationAnimation = org.allbinary.animation.RotationAnimation;
using TextChangeListener = org.allbinary.animation.text.TextChangeListener;
using Processor = org.allbinary.canvas.Processor;
using CombatBaseBehavior = org.allbinary.game.combat.CombatBaseBehavior;
using DamageableBaseBehavior = org.allbinary.game.combat.damage.DamageableBaseBehavior;
using GDDestroyableSimpleBehavior = org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior;
using GDObject = org.allbinary.game.layout.GDObject;
using Group = org.allbinary.game.identification.Group;
using MultiPlayerGameLayer = org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer;
using RemoteInfo = org.allbinary.game.multiplayer.layer.RemoteInfo;
using VelocityProperties = org.allbinary.game.physics.velocity.VelocityProperties;
using DragVelocityBehavior = org.allbinary.game.physics.velocity.DragVelocityBehavior;
using VelocityBehaviorBase = org.allbinary.game.physics.velocity.VelocityBehaviorBase;
using Rectangle = org.allbinary.graphics.Rectangle;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using OpenGLSurfaceChangedInterface = org.allbinary.image.opengles.OpenGLSurfaceChangedInterface;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using ScaleFactorFactory = org.allbinary.logic.math.ScaleFactorFactory;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using FrameUtil = org.allbinary.math.FrameUtil;
using ScaleProperties = org.allbinary.media.ScaleProperties;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using ViewPosition = org.allbinary.view.ViewPosition;
using ViewPositionBase = org.allbinary.view.ViewPositionBase;
using TextInterface = org.allbinary.animation.text.TextInterface;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;

namespace org.allbinary.game.layer;

public class GDGameLayer : MultiPlayerGameLayer
{
    public readonly StringUtil stringUtil;
    public readonly FrameUtil frameUtil;
    private const string HACK_ANIMATION_NAME = "ttack";
    private readonly ScaleFactorFactory scaleFactorFactory;
    public readonly int SCALE_FACTOR;
    public readonly int SCALE_FACTOR2;
    public readonly int quarterWidth;
    public readonly int quarterHeight;
    public readonly CombatBaseBehavior combatBaseBehaviorP;
    public readonly IndexedAnimation[] initIndexedAnimationInterfaceArrayP;
    public IndexedAnimation[] indexedAnimationInterfaceArrayP;
    private readonly ResetAnimationBehavior resetAnimationBehavior = null;
    public readonly VelocityProperties velocityInterface;
    public long realX = 0L;
    public long realY = 0L;
    private readonly GDTwodBehavior dimensionalBehavior;
    public readonly BasicArrayList gameLayerList;
    public readonly BasicArrayList gameLayerDestroyedList;
    public readonly BasicArrayList behaviorList;
    public readonly Rectangle[][] rectangleArrayOfArrays;
    public readonly BasicArrayList linkedGDGameLayerList;
    public GDObject gdObject;
    public Animation primitiveDrawing;
    public ScalableBaseProcessor scalableProcessor;
    public class MoveProcessor : Processor
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public MoveProcessor(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        // throws Exception
        public override void processt(long timeDelta)
        {
            this.gameLayer.move();
        }

    }
    public class MoveAndUpdateProcessor : Processor
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public MoveAndUpdateProcessor(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        // throws Exception
        public override void processt(long timeDelta)
        {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }

    }
    public Processor moveProcessor;
    public Processor processor;
    public VelocityBehaviorBase velocityBehavior;
    //    private float lastScaleY = 1;
    public class GDTextChangeListener : TextChangeListener
    {
        private readonly GDGameLayer outer;

        internal readonly GDGameLayer gameLayer;
        public GDTextChangeListener(GDGameLayer outer, GDGameLayer gameLayer)
        {
            this.outer = outer;
            this.gameLayer = gameLayer;
        }

        public override void onMeasure()
        {
            this.gameLayer.onMeasure();
        }

    }
    private TextChangeListener textChangeListener;
    public GDGameLayer(Animation primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, Group[] groupInterface, string gdName, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, ViewPosition viewPosition, GDObject gdObject, GDAnimationBehaviorBase animationBehavior, bool rotationAdjustment) : base(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    {
        this.stringUtil = StringUtil.getInstance();
        this.frameUtil = FrameUtil.getInstance();
        this.scaleFactorFactory = ScaleFactorFactory.getInstance();
        this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
        this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
        this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
        this.linkedGDGameLayerList = new BasicArrayListD();
        this.scalableProcessor = ScalableBaseProcessor.getInstance();
        this.moveProcessor = new MoveProcessor(this, this);
        this.processor = this.moveProcessor;
        this.velocityBehavior = DragVelocityBehavior.instance;
        this.textChangeListener = new GDTextChangeListener(this, this);
        // Constructor invocation emitted in the initializer.
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        int size = animationInterfaceFactoryInterfaceArray.Length;
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
            scaleProperties.scaleHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
            if (animationName != StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            animationInterfaceFactoryInterfaceArray[index].setInitialScale(scaleProperties);
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior dimensionalBehavior = null;
        if (this.initIndexedAnimationInterfaceArrayP.Length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, ((RotationAnimation[]) this.initIndexedAnimationInterfaceArrayP));
        } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }

    public virtual bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.Length > 0 && this.rectangleArrayOfArrays[0].Length > 0) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public virtual void setGDObject(GDObject gdObject)
    {
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(unchecked(((short) 0)), 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior.reset(this, gdObject);
        this.gdObject = gdObject;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }

    // throws Exception
    public override void set(GL gl)
    {
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface = null;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = ((OpenGLSurfaceChangedInterface) this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }

    public virtual VelocityProperties getVelocityProperties()
    {
        return this.velocityInterface;
    }

    public virtual void setRotation(short angleAdjustment)
    {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }

    public virtual IndexedAnimation[] getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }

    public virtual void setIndexedAnimationInterfaceArray(IndexedAnimation[] animationInterface)
    {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }

    public virtual IndexedAnimation[] getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }

    public virtual IndexedAnimation getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }

    public virtual CombatBaseBehavior getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }

    // throws Exception
    public override void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }

    // throws Exception
    public override int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }

    // throws Exception
    public override bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }

    // throws Exception
    public virtual void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }

    public override void move()
    {
        long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        int x = unchecked(((int) (JavaOps.div(this.realX, unchecked(((long) scaleFactorValue))))));
        int y = unchecked(((int) (JavaOps.div(this.realY, unchecked(((long) scaleFactorValue))))));
        base.setPosition(x, y, this.z);
    }

    public virtual int isMovingX()
    {
        return ((int) (JavaOps.div(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public virtual int isMovingY()
    {
        return ((int) (JavaOps.div(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR)));
    }

    public override void setPosition(int x, int y, int z)
    {
        base.setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = unchecked(((long) (x * scaleFactorValue)));
        this.realY = unchecked(((long) (y * scaleFactorValue)));
    }

    public virtual void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        short adjustedAngle = ((short) angle);
        while (unchecked(((int) adjustedAngle)) > 359) {
            adjustedAngle -= unchecked((short) (360));
        }
        while (unchecked(((int) adjustedAngle)) < 0) {
            adjustedAngle += unchecked((short) (360));
        }
        this.gdObject.forceAngle = unchecked(((int) adjustedAngle));
        this.velocityInterface.setVelocityi(((long) length) * unchecked(((long) this.SCALE_FACTOR2)), unchecked(((int) adjustedAngle)), 0);
        if (clearing == 1f) {
            if (this.processor == this.moveProcessor) {
                this.processor = new MoveAndUpdateProcessor(this, this);
            }
        }
    }

    public virtual void StopForce()
    {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }

    public virtual void AddForce(int x, int y)
    {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }

    public virtual void updatePosition()
    {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }

    public virtual void updateSize()
    {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    // throws Exception
    public virtual void process(long timeDelta)
    {
        this.processor.processt(timeDelta);
    }

    public virtual void updateGDObject(long timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = ((int) this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int size = this.initIndexedAnimationInterfaceArrayP.Length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }

    public virtual void resetAnimation()
    {
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }

    // throws Exception
    public virtual void animate(long timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        this.primitiveDrawing.nextFrame();
    }

    public virtual void updateRotation(long timeDelta)
    {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }

    public virtual void setScalable()
    {
        if (this.scalableProcessor == ScalableBaseProcessor.getInstance()) {
            int size = this.initIndexedAnimationInterfaceArrayP.Length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }

    // throws Exception
    public virtual bool isDestination(GDGameLayer gdGameLayer)
    {
        throw new SystemException();
    }

    // throws Exception
    public virtual int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }

    public override void paint(Graphics graphics)
    {
        try {
            base.paintFirst(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(graphics, x, y);
            this.primitiveDrawing.paintXY(graphics, x, y);
            this.paintDebug(graphics);
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
    }

    public override void paintThreed(Graphics graphics)
    {
        try {
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }

    public virtual void paintPoints(Graphics graphics)
    {
    }

    public virtual void paintAngle(short angle, Graphics graphics)
    {
        int adjustedAngle = unchecked(((int) angle));
    }

    public override void paintDebug(Graphics graphics)
    {
        base.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }

    public virtual void setBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }

    public virtual void setBackgroundBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }

    public virtual void setText(int value)
    {
        this.setText((value).ToString());
    }

    public virtual void setText(string text)
    {
        TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }

    public virtual void onMeasure()
    {
        throw new SystemException();
    }

    public virtual string Text()
    {
        TextInterface textInterface = (((TextInterface) this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }

    public virtual GDTwodBehavior getDimensionalBehavior()
    {
        return this.dimensionalBehavior;
    }

    public virtual void setValue(int value)
    {
        throw new SystemException();
    }

    public virtual int Value()
    {
        throw new SystemException();
    }

    public override void toStringAppend(StringMaker stringBuffer)
    {
        base.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.ToString());
    }

    public override string ToString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.ToString();
    }

}

