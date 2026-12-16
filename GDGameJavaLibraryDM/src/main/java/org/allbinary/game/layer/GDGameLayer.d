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
module org_allbinary_game_layer_GDGameLayer;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_NullGraphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_text_TextChangeListener;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_combat_CombatBaseBehavior;
static import org_allbinary_game_combat_damage_DamageableBaseBehavior;
static import org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_game_physics_velocity_DragVelocityBehavior;
static import org_allbinary_game_physics_velocity_VelocityBehaviorBase;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_math_ScaleFactorFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_animation_text_TextInterface;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_game_layer_ResetAnimationBehavior;
static import org_allbinary_game_layer_GDTwodBehavior;
static import org_allbinary_game_layer_ScalableBaseProcessor;
static import org_allbinary_game_layer_ResetRotationAnimationBehavior;
static import org_allbinary_game_layer_GDThreedBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_ScalableProcessor;

class GDGameLayer : org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullGraphics = javax_microedition_lcdui_NullGraphics.NullGraphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias TextChangeListener = org_allbinary_animation_text_TextChangeListener.TextChangeListener;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias CombatBaseBehavior = org_allbinary_game_combat_CombatBaseBehavior.CombatBaseBehavior;
    alias DamageableBaseBehavior = org_allbinary_game_combat_damage_DamageableBaseBehavior.DamageableBaseBehavior;
    alias GDDestroyableSimpleBehavior = org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior.GDDestroyableSimpleBehavior;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias MultiPlayerGameLayer = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias DragVelocityBehavior = org_allbinary_game_physics_velocity_DragVelocityBehavior.DragVelocityBehavior;
    alias VelocityBehaviorBase = org_allbinary_game_physics_velocity_VelocityBehaviorBase.VelocityBehaviorBase;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias TextInterface = org_allbinary_animation_text_TextInterface.TextInterface;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ResetAnimationBehavior = org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior;
    alias GDTwodBehavior = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior;
    alias ScalableBaseProcessor = org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor;
    alias ResetRotationAnimationBehavior = org_allbinary_game_layer_ResetRotationAnimationBehavior.ResetRotationAnimationBehavior;
    alias GDThreedBehavior = org_allbinary_game_layer_GDThreedBehavior.GDThreedBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias ScalableProcessor = org_allbinary_game_layer_ScalableProcessor.ScalableProcessor;
    StringUtil stringUtil;
    FrameUtil frameUtil;
    private ScaleFactorFactory scaleFactorFactory;
    int SCALE_FACTOR;
    int SCALE_FACTOR2;
    int quarterWidth;
    int quarterHeight;
    CombatBaseBehavior combatBaseBehaviorP;
    IndexedAnimation[] initIndexedAnimationInterfaceArrayP;
    IndexedAnimation[] indexedAnimationInterfaceArrayP;
    private ResetAnimationBehavior resetAnimationBehavior;
    VelocityProperties velocityInterface;
    long realX;
    long realY;
    private GDTwodBehavior dimensionalBehavior;
    BasicArrayList gameLayerList;
    BasicArrayList gameLayerDestroyedList;
    BasicArrayList behaviorList;
    Rectangle[][] rectangleArrayOfArrays;
    BasicArrayList linkedGDGameLayerList;
    GDObject gdObject;
    Animation primitiveDrawing;
    ScalableBaseProcessor scalableProcessor;
    Processor moveProcessor;
    Processor processor;
    VelocityBehaviorBase velocityBehavior;
    private TextChangeListener textChangeListener;
    enum string HACK_ANIMATION_NAME = "ttack";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameLayer()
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
    this.moveProcessor = new GDGameLayer.MoveProcessor(this);
    this.processor = this.moveProcessor;
    this.velocityBehavior = DragVelocityBehavior.instance;
    this.textChangeListener = new GDGameLayer.GDTextChangeListener(this);
}
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "set").length > 0) alias set = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.set;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage").length > 0) alias damage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "getDamage").length > 0) alias getDamage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.getDamage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "move") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "move").length > 0) alias move = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.move;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setPosition") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setPosition").length > 0) alias setPosition = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.setPosition;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint").length > 0) alias paint = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintThreed").length > 0) alias paintThreed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintThreed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintDebug") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paintDebug").length > 0) alias paintDebug = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paintDebug;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toStringAppend") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toStringAppend").length > 0) alias toStringAppend = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.toStringAppend;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toString") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "toString").length > 0) alias toString = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.toString;
    

    this(Animation primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, Group[] groupInterface, string gdName, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, ViewPosition viewPosition, GDObject gdObject, GDAnimationBehaviorBase animationBehavior, bool rotationAdjustment)
    {
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.jfields_GDGameLayer();
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        int size = cast(int) animationInterfaceFactoryInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties scaleProperties = new ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
            scaleProperties.scaleHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
            if (animationName != StringUtil.getInstance().EMPTY_STRING && jstring_indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            animationInterfaceFactoryInterfaceArray[index].setInitialScale(scaleProperties);
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init_(this.gdObject, animationInterfaceFactoryInterfaceArray);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior dimensionalBehavior;
        if (cast(int) this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            dimensionalBehavior = new GDThreedBehavior(animationBehavior, jarrayOf!(RotationAnimation[])(this.initIndexedAnimationInterfaceArrayP));
        } else {
            dimensionalBehavior = new GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), new GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }
    

    bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays !is null && cast(int) this.rectangleArrayOfArrays.length > 0 && cast(int) this.rectangleArrayOfArrays[0].length > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setGDObject(GDObject gdObject)
    {
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(cast(short) (0), 1));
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
    

    override void set(GL gl)
    {
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = jcast!(OpenGLSurfaceChangedInterface)(this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    

    VelocityProperties getVelocityProperties()
    {
        return this.velocityInterface;
    }
    

    void setRotation(short angleAdjustment)
    {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    IndexedAnimation[] getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(IndexedAnimation[] animationInterface)
    {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    IndexedAnimation[] getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    

    CombatBaseBehavior getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }
    

    override void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    override int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    override bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    override void move()
    {
        long velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        long velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        int x = cast(int) ((this.realX / cast(long) (scaleFactorValue)));
        int y = cast(int) ((this.realY / cast(long) (scaleFactorValue)));
        super.setPosition(x, y, this.z);
    }
    

    int isMovingX()
    {
        return (this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR);
    }
    

    int isMovingY()
    {
        return (this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR);
    }
    

    override void setPosition(int x, int y, int z)
    {
        super.setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = cast(long) (x * scaleFactorValue);
        this.realY = cast(long) (y * scaleFactorValue);
    }
    

    void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        short adjustedAngle = cast(short) jdoubleToInt(angle);
        while (cast(int) (adjustedAngle) > 359) {
            adjustedAngle = cast(short) (adjustedAngle - 360);
        }
        while (cast(int) (adjustedAngle) < 0) {
            adjustedAngle = cast(short) (adjustedAngle + 360);
        }
        this.gdObject.forceAngle = cast(int) (adjustedAngle);
        this.velocityInterface.setVelocityi(jdoubleToLong(length) * cast(long) (this.SCALE_FACTOR2), cast(int) (adjustedAngle), 0);
        if (clearing == 1.0f) {
            if (this.processor is this.moveProcessor) {
                this.processor = new GDGameLayer.MoveAndUpdateProcessor(this);
            }
        }
    }
    

    void StopForce()
    {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    

    void AddForce(int x, int y)
    {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }
    

    void updatePosition()
    {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    void updateSize()
    {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    

    void process(long timeDelta)
    {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(long timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = jdoubleToInt(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor !is BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    void resetAnimation()
    {
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(long timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(long timeDelta)
    {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }
    

    void setScalable()
    {
        if (this.scalableProcessor is ScalableBaseProcessor.getInstance()) {
            int size = cast(int) this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }
    

    bool isDestination(GDGameLayer gdGameLayer)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    override void paint(Graphics graphics)
    {
        try {
            super.paintFirst(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(graphics, x, y);
            this.primitiveDrawing.paintXY(graphics, x, y);
            this.paintDebug(graphics);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
        }
    }
    

    override void paintThreed(Graphics graphics)
    {
        try {
            ViewPositionBase viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
        }
    }
    

    void paintPoints(Graphics graphics)
    {
    }
    

    void paintAngle(short angle, Graphics graphics)
    {
        int adjustedAngle = cast(int) (angle);
    }
    

    override void paintDebug(Graphics graphics)
    {
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    

    void setText(int value)
    {
        this.setText(Integer.toString(value));
    }
    

    void setText(string text)
    {
        TextInterface textInterface = (jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]));
        if (text is null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }
    

    void onMeasure()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string Text()
    {
        TextInterface textInterface = (jcast!(TextInterface)(this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }
    

    GDTwodBehavior getDimensionalBehavior()
    {
        return this.dimensionalBehavior;
    }
    

    void setValue(int value)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int Value()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override void toStringAppend(StringMaker stringBuffer)
    {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior !is null) {
            this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(jstr(this.gdObject));
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return jstr(stringBuffer);
    }

    class MoveProcessor : org_allbinary_canvas_Processor.Processor
    {
        private GDGameLayer gameLayer;
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "processt") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "processt").length > 0) alias processt = org_allbinary_canvas_Processor.Processor.processt;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void processt(long timeDelta)
        {
            this.gameLayer.move();
        }
    }

    class MoveAndUpdateProcessor : org_allbinary_canvas_Processor.Processor
    {
        private GDGameLayer gameLayer;
        static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "processt") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "processt").length > 0) alias processt = org_allbinary_canvas_Processor.Processor.processt;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void processt(long timeDelta)
        {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }
    }

    //private float lastScaleY = 1;
    class GDTextChangeListener : org_allbinary_animation_text_TextChangeListener.TextChangeListener
    {
        private GDGameLayer gameLayer;
        static if (__traits(hasMember, org_allbinary_animation_text_TextChangeListener.TextChangeListener, "onMeasure") && __traits(getOverloads, org_allbinary_animation_text_TextChangeListener.TextChangeListener, "onMeasure").length > 0) alias onMeasure = org_allbinary_animation_text_TextChangeListener.TextChangeListener.onMeasure;
        

        this(GDGameLayer gameLayer)
        {
            this.gameLayer = gameLayer;
        }
        

        override void onMeasure()
        {
            this.gameLayer.onMeasure();
        }
    }
}

