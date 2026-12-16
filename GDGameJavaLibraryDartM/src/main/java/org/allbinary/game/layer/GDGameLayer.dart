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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/khronos/opengles/GL.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/NullGraphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/NullIndexedAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/animation/text/TextChangeListener.dart';
import 'package:allbinary/org/allbinary/canvas/Processor.dart';
import 'package:allbinary/org/allbinary/game/combat/CombatBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/combat/damage/DamageableBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/DragVelocityBehavior.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityBehaviorBase.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/math/ScaleFactorFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/math/FrameUtil.dart';
import 'package:allbinary/org/allbinary/media/ScaleProperties.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/view/ViewPosition.dart';
import 'package:allbinary/org/allbinary/view/ViewPositionBase.dart';
import 'package:allbinary/org/allbinary/animation/text/TextInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/ResetAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDTwodBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/ScalableBaseProcessor.dart';
import 'package:allbinary/org/allbinary/game/layer/ResetRotationAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDThreedBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/ScalableProcessor.dart';

class GDGameLayer extends MultiPlayerGameLayer {
    static const String HACK_ANIMATION_NAME = "ttack";
    late StringUtil stringUtil;
    late FrameUtil frameUtil;
    late ScaleFactorFactory scaleFactorFactory;
    int SCALE_FACTOR = 0;
    int SCALE_FACTOR2 = 0;
    int quarterWidth = 0;
    int quarterHeight = 0;
    late CombatBaseBehavior combatBaseBehaviorP;
    late List<IndexedAnimation?> initIndexedAnimationInterfaceArrayP;
    late List<IndexedAnimation?> indexedAnimationInterfaceArrayP;
    late ResetAnimationBehavior resetAnimationBehavior;
    late VelocityProperties velocityInterface;
    int realX = 0;
    int realY = 0;
    dynamic dimensionalBehavior;
    late BasicArrayList gameLayerList;
    late BasicArrayList gameLayerDestroyedList;
    late BasicArrayList behaviorList;
    dynamic rectangleArrayOfArrays;
    late BasicArrayList linkedGDGameLayerList;
    late GDObject gdObject;
    dynamic primitiveDrawing;
    dynamic scalableProcessor;
    dynamic moveProcessor;
    dynamic processor;
    late VelocityBehaviorBase velocityBehavior;
    dynamic textChangeListener;

    // Java field initializers run after the base constructor
    void initFieldsGDGameLayer() {
    this.stringUtil = StringUtil.getInstance();
    this.frameUtil = FrameUtil.getInstance();
    this.scaleFactorFactory = ScaleFactorFactory.getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
    this.quarterWidth = (this.getHalfWidth() >> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >> 1) - 1;
    
    
    this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY;
    
    
    this.realX = 0;
    this.realY = 0;
    
    
    
    
    
    this.linkedGDGameLayerList = BasicArrayListD();
    
    
    this.scalableProcessor = ScalableBaseProcessor.getInstance();
    this.moveProcessor = MoveProcessor(this, this);
    this.processor = this.moveProcessor;
    this.velocityBehavior = DragVelocityBehavior.instance;
    this.textChangeListener = GDTextChangeListener(this, this);
    }
    

    GDGameLayer(dynamic primitiveDrawing, BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, BasicArrayList behaviorList, VelocityProperties velocityInterface, RemoteInfo remoteInfo, List<Group?> groupInterface, dynamic gdName, List<AnimationInterfaceFactoryInterface?> animationInterfaceFactoryInterfaceArray, List<BasicAnimationInterfaceFactoryInterface?> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, List<List<Rectangle?>?> rectangleArrayOfArrays, ViewPosition viewPosition, GDObject gdObject, dynamic animationBehavior, bool rotationAdjustment) : super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition) {
        this.initFieldsGDGameLayer();
        
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        final int size = animationInterfaceFactoryInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            final String animationName = this.gdObject.getAnimationFromIndex(index);
            final ScaleProperties scaleProperties = ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = this.gdObject.Width(NullGraphics.NULL_GRAPHICS);
            scaleProperties.scaleHeight = this.gdObject.Height(NullGraphics.NULL_GRAPHICS);
            if (animationName != StringUtil.getInstance().EMPTY_STRING && JString.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            animationInterfaceFactoryInterfaceArray[index]!.setInitialScale(scaleProperties);
        }
        this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0]!.getSize() >= 90 && rotationAdjustment) {
            this.resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance();
        } else {
            this.resetAnimationBehavior = ResetAnimationBehavior.getInstance();
        }
        animationBehavior.add(this);
        late GDTwodBehavior dimensionalBehavior;
        if (this.initIndexedAnimationInterfaceArrayP.length > 0 && this.initIndexedAnimationInterfaceArrayP[0]!.isThreed()) {
            dimensionalBehavior = GDThreedBehavior(animationBehavior, (this.initIndexedAnimationInterfaceArrayP as List<RotationAnimation?>));
        } else {
            dimensionalBehavior = GDTwodBehavior(animationBehavior);
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = CombatBaseBehavior(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior.reset(this, gdObject);
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
    }
    

    bool hasCollisionMask() {
        if (this.rectangleArrayOfArrays != null && this.rectangleArrayOfArrays.length > 0 && this.rectangleArrayOfArrays[0]!.length > 0) {
            return true;
        } else {
            return false;
        }
    }
    

    void setGDObject(GDObject gdObject) {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index]!.setFrame(this.frameUtil.getFrameForAngle(0, 1));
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
    

    @override
    void set(dynamic gl) {
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        late OpenGLSurfaceChangedInterface openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            openGLSurfaceChangedInterface = (this.initIndexedAnimationInterfaceArrayP[index]! as OpenGLSurfaceChangedInterface);
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    

    VelocityProperties getVelocityProperties() {
        return this.velocityInterface;
    }
    

    void setRotation(int angleAdjustment) {
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    List<IndexedAnimation?> getInitIndexedAnimationInterfaceArray() {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(List<IndexedAnimation?> animationInterface) {
        this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    List<IndexedAnimation?> getIndexedAnimationInterfaceArray() {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation getIndexedAnimationInterface() {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!;
    }
    

    CombatBaseBehavior getCombatBaseBehavior() {
        return this.combatBaseBehaviorP;
    }
    

    @override
    void damage(int damage, int damageType) {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    @override
    int getDamage(int damageType) {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    @override
    bool isDestroyed() {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed) {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    @override
    void move() {
        final int velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        final int velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = (this.realX + velocityX) as int;
        this.realY = (this.realY + velocityY) as int;
        final int scaleFactorValue = this.scaleFactorFactory.DEFAULT_SCALE_VALUE;
        final int x = ((this.realX ~/ scaleFactorValue)).toSigned(32);
        final int y = ((this.realY ~/ scaleFactorValue)).toSigned(32);
        super.setPosition(x, y, this.z);
    }
    

    int isMovingX() {
        return (this.velocityInterface.getVelocityXBasicDecimalP().getScaled() ~/ this.SCALE_FACTOR);
    }
    

    int isMovingY() {
        return (this.velocityInterface.getVelocityYBasicDecimalP().getScaled() ~/ this.SCALE_FACTOR);
    }
    

    @override
    void setPosition(int x, int y, int z) {
        super.setPosition(x, y, z);
        final int scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
        this.realX = (x * scaleFactorValue) as int;
        this.realY = (y * scaleFactorValue) as int;
    }
    

    void AddForceUsingPolarCoordinates(double angle, double length, double clearing) {
        int adjustedAngle = JMath.toInt32(angle).toSigned(16);
        while (adjustedAngle > 359) {
            adjustedAngle = (adjustedAngle - 360).toSigned(16);
        }
        while (adjustedAngle < 0) {
            adjustedAngle = (adjustedAngle + 360).toSigned(16);
        }
        this.gdObject.forceAngle = adjustedAngle;
        this.velocityInterface.setVelocityi(JMath.toInt64(length) * this.SCALE_FACTOR2, adjustedAngle, 0);
        if (clearing == 1.0) {
            if (identical(this.processor, this.moveProcessor)) {
                this.processor = MoveAndUpdateProcessor(this, this);
            }
        }
    }
    

    void StopForce() {
        this.velocityInterface.setVelocityi(0, 0, 0);
    }
    

    void AddForce(int x, int y) {
        this.velocityInterface.getVelocityXBasicDecimalP().setint(x * this.SCALE_FACTOR2);
        this.velocityInterface.getVelocityYBasicDecimalP().setint(y * this.SCALE_FACTOR2);
    }
    

    void updatePosition() {
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
    }
    

    void updateSize() {
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }
    

    void process(int timeDelta) {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(int timeDelta) {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = JMath.toInt32(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        final int size = this.initIndexedAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index]!.setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]!);
            if (this.gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index]!.changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    void resetAnimation() {
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(int timeDelta) {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(int timeDelta) {
        this.dimensionalBehavior.updateRotation(this, timeDelta);
    }
    

    void setScalable() {
        if (this.scalableProcessor == ScalableBaseProcessor.getInstance()) {
            final int size = this.initIndexedAnimationInterfaceArrayP.length;
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index]!.setMaxScale(5.0, 5.0);
            }
        }
        this.scalableProcessor = ScalableProcessor.getInstance();
    }
    

    bool isDestination(GDGameLayer gdGameLayer) {
        throw JException('RuntimeException', '');
    }
    

    int AnimationFrameCount() {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    @override
    void paint(dynamic graphics) {
        try {
            super.paintFirst(graphics);
            final dynamic viewPosition = this.getViewPosition();
            final int x = viewPosition.getX();
            final int y = viewPosition.getY();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintXY(graphics, x, y);
            this.primitiveDrawing.paintXY(graphics, x, y);
            this.paintDebug(graphics);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
            }
        }
    }
    

    @override
    void paintThreed(covariant Graphics graphics) {
        try {
            final dynamic viewPosition = this.getViewPosition();
            final int x = viewPosition.getX();
            final int y = viewPosition.getY();
            final int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation]!.paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            }
        }
    }
    

    void paintPoints(Graphics graphics) {
    }
    

    void paintAngle(int angle, Graphics graphics) {
        int adjustedAngle = angle;
    }
    

    @override
    void paintDebug(dynamic graphics) {
        super.paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0]!.setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor basicColor) {
        this.initIndexedAnimationInterfaceArrayP[0]!.setBackgroundBasicColorP(basicColor);
    }
    

    void setText([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is int) {
            this.setText$1$I(p0);
            return;
        }
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            this.setText$1$S(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'setText');
    }

    void setText$1$I(int value) {
        this.setText(jstr(value));
    }
    

    void setText$1$S(dynamic text) {
        final TextInterface textInterface = ((this.initIndexedAnimationInterfaceArrayP[0]! as TextInterface));
        if (text == null) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener);
        }
    }
    

    void onMeasure() {
        throw JException('RuntimeException', '');
    }
    

    String Text_Method() {
        final TextInterface textInterface = ((this.initIndexedAnimationInterfaceArrayP[0]! as TextInterface));
        return textInterface.getText();
    }
    

    GDTwodBehavior getDimensionalBehavior() {
        return this.dimensionalBehavior;
    }
    

    void setValue(int value) {
        throw JException('RuntimeException', '');
    }
    

    int Value() {
        throw JException('RuntimeException', '');
    }
    

    @override
    void toStringAppend(covariant StringMaker stringBuffer) {
        super.toStringAppend(stringBuffer);
        if (this.dimensionalBehavior != null) {
            this.dimensionalBehavior.getAnimationBehavior().toString2(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }
    

    @override
    String toString() {
        final StringMaker stringBuffer = StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
    }
}

class MoveProcessor extends Processor {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsMoveProcessor() {
        
    }
        

        MoveProcessor(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsMoveProcessor();
            this.gameLayer = gameLayer;
        }
        

        @override
        void processt(int timeDelta) {
            this.gameLayer.move();
        }
}

class MoveAndUpdateProcessor extends Processor {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsMoveAndUpdateProcessor() {
        
    }
        

        MoveAndUpdateProcessor(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsMoveAndUpdateProcessor();
            this.gameLayer = gameLayer;
        }
        

        @override
        void processt(int timeDelta) {
            this.gameLayer.move();
            this.gameLayer.updateGDObject(timeDelta);
        }
}

//    private float lastScaleY = 1;
class GDTextChangeListener extends TextChangeListener {
    covariant late GDGameLayer jouter;

    late GDGameLayer gameLayer;

    // Java field initializers run after the base constructor
    void initFieldsGDTextChangeListener() {
        
    }
        

        GDTextChangeListener(this.jouter, GDGameLayer gameLayer) {
            this.initFieldsGDTextChangeListener();
            this.gameLayer = gameLayer;
        }
        

        @override
        void onMeasure() {
            this.gameLayer.onMeasure();
        }
}

