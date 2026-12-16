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
// package org.allbinary.game.layer

class GDGameLayer : MultiPlayerGameLayer
{
    StringUtil@ stringUtil;
    FrameUtil@ frameUtil;
    ScaleFactorFactory@ scaleFactorFactory_GDGameLayer;
    int SCALE_FACTOR;
    int SCALE_FACTOR2;
    int quarterWidth;
    int quarterHeight;
    CombatBaseBehavior@ combatBaseBehaviorP;
    IndexedAnimation@[]@ initIndexedAnimationInterfaceArrayP;
    IndexedAnimation@[]@ indexedAnimationInterfaceArrayP;
    ResetAnimationBehavior@ resetAnimationBehavior_GDGameLayer;
    VelocityProperties@ velocityInterface;
    int64 realX;
    int64 realY;
    GDTwodBehavior@ dimensionalBehavior_GDGameLayer;
    BasicArrayList@ gameLayerList;
    BasicArrayList@ gameLayerDestroyedList;
    BasicArrayList@ behaviorList;
    Rectangle@[]@[]@ rectangleArrayOfArrays;
    BasicArrayList@ linkedGDGameLayerList;
    GDObject@ gdObject;
    Animation@ primitiveDrawing;
    ScalableBaseProcessor@ scalableProcessor;
    Processor@ moveProcessor;
    Processor@ processor;
    VelocityBehaviorBase@ velocityBehavior;
    TextChangeListener@ textChangeListener_GDGameLayer;

    // Java field initializers run after the super constructor
    void jfields_GDGameLayer()
    {
    @this.stringUtil = StringUtil::getInstance();
    @this.frameUtil = FrameUtil::getInstance();
    @this.scaleFactorFactory_GDGameLayer = ScaleFactorFactory::getInstance();
    this.SCALE_FACTOR = this.scaleFactorFactory_GDGameLayer.DEFAULT_SCALE_FACTOR;
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
    this.quarterWidth = (this.getHalfWidth() >>> 1) - 1;
    this.quarterHeight = (this.getHalfHeight() >>> 1) - 1;
    
    
    @this.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY;
    
    
    
    
    
    
    
    
    
    @this.linkedGDGameLayerList = BasicArrayListD().jinit_BasicArrayListD();
    
    
    @this.scalableProcessor = ScalableBaseProcessor::getInstance();
    @this.moveProcessor = GDGameLayer_MoveProcessor().jinit_GDGameLayer_MoveProcessor(this, this);
    @this.processor = this.moveProcessor;
    @this.velocityBehavior = DragVelocityBehavior::instance;
    @this.textChangeListener_GDGameLayer = GDGameLayer_GDTextChangeListener().jinit_GDGameLayer_GDTextChangeListener(this, this);
    }
    

    GDGameLayer@ jinit_GDGameLayer(Animation@ primitiveDrawing, BasicArrayList@ gameLayerList, BasicArrayList@ gameLayerDestroyedList, BasicArrayList@ behaviorList, VelocityProperties@ velocityInterface, RemoteInfo@ remoteInfo, Group@[]@ groupInterface, string gdName, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface@[]@ proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle@ layerInfo, Rectangle@[]@[]@ rectangleArrayOfArrays, ViewPosition@ viewPosition, GDObject@ gdObject, GDAnimationBehaviorBase@ animationBehavior, bool rotationAdjustment)
    {
        this.jinit_MultiPlayerGameLayer(remoteInfo, groupInterface, gdName, layerInfo, viewPosition);
        this.jfields_GDGameLayer();
        @this.primitiveDrawing = primitiveDrawing;
        @this.gameLayerList = gameLayerList;
        @this.gameLayerDestroyedList = gameLayerDestroyedList;
        @this.behaviorList = behaviorList;
        @this.gdObject = gdObject;
        @this.velocityInterface = velocityInterface;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        int size = int(animationInterfaceFactoryInterfaceArray.length());
        for (int index = 0; index < size; index++) {
            string animationName = this.gdObject.getAnimationFromIndex(index);
            ScaleProperties@ scaleProperties = ScaleProperties().jinit_ScaleProperties();
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale;
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale;
            scaleProperties.scaleWidth = this.gdObject.Width(NullGraphics::NULL_GRAPHICS);
            scaleProperties.scaleHeight = this.gdObject.Height(NullGraphics::NULL_GRAPHICS);
            if (animationName != StringUtil::getInstance().EMPTY_STRING && String::indexOf(animationName, GDGameLayer::HACK_ANIMATION_NAME) >= 0) {
                scaleProperties.shouldScale = true;
            }
            animationInterfaceFactoryInterfaceArray[index].setInitialScale(scaleProperties);
        }
        @this.initIndexedAnimationInterfaceArrayP = animationBehavior.init(this.gdObject, animationInterfaceFactoryInterfaceArray);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        if (this.initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment) {
            @this.resetAnimationBehavior_GDGameLayer = ResetRotationAnimationBehavior::getInstance();
        } else {
            @this.resetAnimationBehavior_GDGameLayer = ResetAnimationBehavior::getInstance();
        }
        animationBehavior.add(this);
        GDTwodBehavior@ dimensionalBehavior;
        if (int(this.initIndexedAnimationInterfaceArrayP.length()) > 0 && this.initIndexedAnimationInterfaceArrayP[0].isThreed()) {
            @dimensionalBehavior = GDThreedBehavior().jinit_GDThreedBehavior(animationBehavior, GDGameLayer::jarrayCast_RotationAnimation_IndexedAnimation(this.initIndexedAnimationInterfaceArrayP));
        } else {
            @dimensionalBehavior = GDTwodBehavior().jinit_GDTwodBehavior(animationBehavior);
        }
        @this.dimensionalBehavior_GDGameLayer = dimensionalBehavior;
        @this.combatBaseBehaviorP = CombatBaseBehavior().jinit_CombatBaseBehavior(DamageableBaseBehavior::getInstance(), GDDestroyableSimpleBehavior().jinit_GDDestroyableSimpleBehavior(this));
        this.dimensionalBehavior_GDGameLayer.reset(this, gdObject);
        @this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        return this;
    }
    

    bool hasCollisionMask()
    {
        if (this.rectangleArrayOfArrays !is null && int(this.rectangleArrayOfArrays.length()) > 0 && int(this.rectangleArrayOfArrays[0].length()) > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setGDObject(GDObject@ gdObject)
    {
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(int16(0), 1));
        }
        gdObject.angleP = this.gdObject.angleP;
        this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP);
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP);
        this.dimensionalBehavior_GDGameLayer.reset(this, gdObject);
        @this.gdObject = gdObject;
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder);
        this.initPosition();
        this.setDestroyed(false);
    }
    

    void set(GL@ gl)
    {
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        OpenGLSurfaceChangedInterface@ openGLSurfaceChangedInterface;
        for (int index = 0; index < size; index++) {
            @openGLSurfaceChangedInterface = cast<OpenGLSurfaceChangedInterface>(this.initIndexedAnimationInterfaceArrayP[index]);
            openGLSurfaceChangedInterface.set(gl);
        }
    }
    

    VelocityProperties@ getVelocityProperties()
    {
        return this.velocityInterface;
    }
    

    void setRotation(int16 angleAdjustment)
    {
        this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().setRotation(this, angleAdjustment);
    }
    

    IndexedAnimation@[]@ getInitIndexedAnimationInterfaceArray()
    {
        return this.initIndexedAnimationInterfaceArrayP;
    }
    

    void setIndexedAnimationInterfaceArray(IndexedAnimation@[]@ animationInterface)
    {
        @this.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    IndexedAnimation@[]@ getIndexedAnimationInterfaceArray()
    {
        return this.indexedAnimationInterfaceArrayP;
    }
    

    IndexedAnimation@ getIndexedAnimationInterface()
    {
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation];
    }
    

    CombatBaseBehavior@ getCombatBaseBehavior()
    {
        return this.combatBaseBehaviorP;
    }
    

    void damage(int damage, int damageType)
    {
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType);
    }
    

    int getDamage(int damageType)
    {
        return this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType);
    }
    

    bool isDestroyed()
    {
        return this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed();
    }
    

    void setDestroyed(bool destroyed)
    {
        this.gameLayerList.remove(this);
        this.gameLayerDestroyedList.add(this);
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed);
    }
    

    void move()
    {
        int64 velocityX = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled();
        int64 velocityY = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled();
        this.realX = this.realX + velocityX;
        this.realY = this.realY + velocityY;
        int scaleFactorValue = this.scaleFactorFactory_GDGameLayer.DEFAULT_SCALE_VALUE;
        int x = int((this.realX / int64(scaleFactorValue)));
        int y = int((this.realY / int64(scaleFactorValue)));
        MultiPlayerGameLayer::setPosition(x, y, this.z);
    }
    

    int isMovingX()
    {
        return int((this.velocityInterface.getVelocityXBasicDecimalP().getScaled() / this.SCALE_FACTOR));
    }
    

    int isMovingY()
    {
        return int((this.velocityInterface.getVelocityYBasicDecimalP().getScaled() / this.SCALE_FACTOR));
    }
    

    void setPosition(int x, int y, int z)
    {
        MultiPlayerGameLayer::setPosition(x, y, z);
        int scaleFactorValue = ScaleFactorFactory::getInstance().DEFAULT_SCALE_VALUE;
        this.realX = int64(x * scaleFactorValue);
        this.realY = int64(y * scaleFactorValue);
    }
    

    void AddForceUsingPolarCoordinates(float angle, float length, float clearing)
    {
        int16 adjustedAngle = int16(jdoubleToInt(angle));
        while (int(adjustedAngle) > 359) {
            adjustedAngle = int16(adjustedAngle - 360);
        }
        while (int(adjustedAngle) < 0) {
            adjustedAngle = int16(adjustedAngle + 360);
        }
        this.gdObject.forceAngle = int(adjustedAngle);
        this.velocityInterface.setVelocityi(jdoubleToLong(length) * int64(this.SCALE_FACTOR2), int(adjustedAngle), 0);
        if (clearing == 1.0f) {
            if (this.processor is this.moveProcessor) {
                @this.processor = GDGameLayer_MoveAndUpdateProcessor().jinit_GDGameLayer_MoveAndUpdateProcessor(this, this);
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
    

    void process(int64 timeDelta)
    {
        this.processor.processt(timeDelta);
    }
    

    void updateGDObject(int64 timeDelta)
    {
        this.gdObject.setX(this.x);
        this.gdObject.setY(this.y);
        this.updateRotation(timeDelta);
        int opacity = int(this.gdObject.opacity);
        if (opacity < 0) {
            opacity = 0;
        }
        int size = int(this.initIndexedAnimationInterfaceArrayP.length());
        for (int index = 0; index < size; index++) {
            this.initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity);
            this.scalableProcessor.process(this, this.initIndexedAnimationInterfaceArrayP[index]);
            if (this.gdObject.basicColor !is BasicColorFactory::getInstance().NULL_COLOR) {
                this.initIndexedAnimationInterfaceArrayP[index].changeBasicColor(this.gdObject.basicColor);
            }
        }
    }
    

    void resetAnimation()
    {
        this.resetAnimationBehavior_GDGameLayer.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation);
    }
    

    void animate(int64 timeDelta)
    {
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100);
        this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta);
        this.primitiveDrawing.nextFrame();
    }
    

    void updateRotation(int64 timeDelta)
    {
        this.dimensionalBehavior_GDGameLayer.updateRotation(this, timeDelta);
    }
    

    void setScalable()
    {
        if (this.scalableProcessor is ScalableBaseProcessor::getInstance()) {
            int size = int(this.initIndexedAnimationInterfaceArrayP.length());
            for (int index = 0; index < size; index++) {
                this.initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0f, 5.0f);
            }
        }
        @this.scalableProcessor = ScalableProcessor::getInstance();
    }
    

    bool isDestination(GDGameLayer@ gdGameLayer)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int AnimationFrameCount()
    {
        return this.getIndexedAnimationInterface().getSize();
    }
    

    void paint(Graphics@ graphics)
    {
        try {
            MultiPlayerGameLayer::paintFirst(graphics);
            ViewPositionBase@ viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintXY(graphics, x, y);
            this.primitiveDrawing.paintXY(graphics, x, y);
            this.paintDebug(graphics);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void paintThreed(Graphics@ graphics)
    {
        try {
            ViewPositionBase@ viewPosition = this.getViewPosition();
            int x = viewPosition.getX();
            int y = viewPosition.getY();
            int z = viewPosition.getZ();
            this.indexedAnimationInterfaceArrayP[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z);
            this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z);
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void paintPoints(Graphics@ graphics)
    {
    }
    

    void paintAngle(int16 angle, Graphics@ graphics)
    {
        int adjustedAngle = int(angle);
    }
    

    void paintDebug(Graphics@ graphics)
    {
        MultiPlayerGameLayer::paintDebug(graphics);
        this.getCollidableInferface().paint(this, graphics);
    }
    

    void setBasicColor(BasicColor@ basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor);
    }
    

    void setBackgroundBasicColor(BasicColor@ basicColor)
    {
        this.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor);
    }
    

    void setText(int value)
    {
        this.setText(Integer::toString(value));
    }
    

    void setText(string text)
    {
        TextInterface@ textInterface = (cast<TextInterface>(this.initIndexedAnimationInterfaceArrayP[0]));
        if (text.isEmpty()) {
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener_GDGameLayer);
        } else {
            textInterface.setTextWithOnMeasure(text, this.textChangeListener_GDGameLayer);
        }
    }
    

    void onMeasure()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    string Text()
    {
        TextInterface@ textInterface = (cast<TextInterface>(this.initIndexedAnimationInterfaceArrayP[0]));
        return textInterface.getText();
    }
    

    GDTwodBehavior@ getDimensionalBehavior()
    {
        return this.dimensionalBehavior_GDGameLayer;
    }
    

    void setValue(int value)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    int Value()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    void toStringAppend(StringMaker@ stringBuffer)
    {
        MultiPlayerGameLayer::toStringAppend(stringBuffer);
        if (this.dimensionalBehavior_GDGameLayer !is null) {
            this.dimensionalBehavior_GDGameLayer.getAnimationBehavior().toString(this.gdObject, stringBuffer);
        }
        stringBuffer.append(this.gdObject.toString());
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
    }
}

namespace GDGameLayer
{

    RotationAnimation@[]@ jarrayCast_RotationAnimation_IndexedAnimation(IndexedAnimation@[]@ source)
    {
        if (source is null) { return null; }
        RotationAnimation@[]@ result = array<RotationAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<RotationAnimation>(source[i]); }
        return result;
    }
    const string HACK_ANIMATION_NAME = "ttack";
}

class GDGameLayer_MoveProcessor : Processor
{
    GDGameLayer@ jouter_GDGameLayer_MoveProcessor;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_MoveProcessor@ jinit_GDGameLayer_MoveProcessor(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_MoveProcessor = jouter;
            this.jinit_Processor();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void processt(int64 timeDelta)
        {
            this.gameLayer_MoveProcessor.move();
        }
}

class GDGameLayer_MoveAndUpdateProcessor : Processor
{
    GDGameLayer@ jouter_GDGameLayer_MoveAndUpdateProcessor;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_MoveAndUpdateProcessor@ jinit_GDGameLayer_MoveAndUpdateProcessor(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_MoveAndUpdateProcessor = jouter;
            this.jinit_Processor();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void processt(int64 timeDelta)
        {
            this.gameLayer_MoveProcessor.move();
            this.gameLayer_MoveProcessor.updateGDObject(timeDelta);
        }
}

//    private float lastScaleY = 1;
class GDGameLayer_GDTextChangeListener : TextChangeListener
{
    GDGameLayer@ jouter_GDGameLayer_GDTextChangeListener;
    GDGameLayer@ gameLayer_MoveProcessor;
        

        GDGameLayer_GDTextChangeListener@ jinit_GDGameLayer_GDTextChangeListener(GDGameLayer@ jouter, GDGameLayer@ gameLayer)
        {
            @this.jouter_GDGameLayer_GDTextChangeListener = jouter;
            this.jinit_TextChangeListener();
            @this.gameLayer_MoveProcessor = gameLayer;
            return this;
        }
        

        void onMeasure()
        {
            this.gameLayer_MoveProcessor.onMeasure();
        }
}

