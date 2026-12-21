
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                * 
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                * 
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                * 
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
class GL;
class Graphics;
class NullGraphics;
class Animation;
class AnimationInterfaceFactoryInterface;
class BasicAnimationInterfaceFactoryInterface;
class IndexedAnimation;
class NullIndexedAnimationFactory;
class RotationAnimation;
#include <org/allbinary/animation/text/TextChangeListener.h>
#include <org/allbinary/canvas/Processor.h>
class CombatBaseBehavior;
class DamageableBaseBehavior;
class GDDestroyableSimpleBehavior;
class GDObject;
class Group;
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>
class RemoteInfo;
class VelocityProperties;
class DragVelocityBehavior;
class VelocityBehaviorBase;
class Rectangle;
class BasicColor;
class OpenGLSurfaceChangedInterface;
class StringMaker;
class ScaleFactorFactory;
class StringUtil;
class FrameUtil;
class ScaleProperties;
class BasicArrayList;
class BasicArrayListD;
class ViewPosition;
class ViewPositionBase;
class TextInterface;
class BasicColorFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/ResetAnimationBehavior.h") && __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#else
class ResetAnimationBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDTwodBehavior.h") && __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#else
class GDTwodBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/ScalableBaseProcessor.h") && __has_include("ScalableBaseProcessor.h")
#include "ScalableBaseProcessor.h"
#else
class ScalableBaseProcessor;
#endif
//class MoveProcessor;
//class GDTextChangeListener;
#if !__has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h") && __has_include("ResetRotationAnimationBehavior.h")
#include "ResetRotationAnimationBehavior.h"
#else
class ResetRotationAnimationBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDThreedBehavior.h") && __has_include("GDThreedBehavior.h")
#include "GDThreedBehavior.h"
#else
class GDThreedBehavior;
#endif
#if !__has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h") && __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#else
class GDAnimationBehaviorBase;
#endif
//class MoveAndUpdateProcessor;
#if !__has_include("org/allbinary/game/layer/ScalableProcessor.h") && __has_include("ScalableProcessor.h")
#include "ScalableProcessor.h"
#else
class ScalableProcessor;
#endif
#if !__has_include("org/allbinary/game/layer/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameLayer: public MultiPlayerGameLayer {
public: class MoveProcessor;
public: class MoveAndUpdateProcessor;
public: class GDTextChangeListener;

    private: static inline const std::string HACK_ANIMATION_NAME = "ttack";

    /*protected*/ public: StringUtil* stringUtil;

    /*protected*/ public: FrameUtil* frameUtil;

    private: ScaleFactorFactory* scaleFactorFactory;

    /*protected*/ public: const int32_t SCALE_FACTOR;

    /*protected*/ public: const int32_t SCALE_FACTOR2;

    /*protected*/ public: const int32_t quarterWidth;

    /*protected*/ public: const int32_t quarterHeight;

    /*protected*/ public: CombatBaseBehavior* combatBaseBehaviorP = {};

    /*protected*/ public: std::vector<IndexedAnimation*> initIndexedAnimationInterfaceArrayP;

    /*protected*/ public: std::vector<IndexedAnimation*> indexedAnimationInterfaceArrayP;

    private: ResetAnimationBehavior* resetAnimationBehavior = {};

    /*protected*/ public: VelocityProperties* velocityInterface = {};

    /*protected*/ public: int64_t realX= 0;

    /*protected*/ public: int64_t realY= 0;

    private: GDTwodBehavior* dimensionalBehavior = {};

    /*protected*/ public: BasicArrayList* gameLayerList = {};

    /*protected*/ public: BasicArrayList* gameLayerDestroyedList = {};

    /*protected*/ public: BasicArrayList* behaviorList = {};

    public: std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays;

    public: BasicArrayList* linkedGDGameLayerList;

    public: GDObject* gdObject = {};

    public: Animation* primitiveDrawing = {};

    /*protected*/ public: ScalableBaseProcessor* scalableProcessor;

//inner= member=true isStatic=
public: class MoveProcessor: public Processor {

    public: GDGameLayer* outer = javaConstructingOuter<decltype(outer)>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GDGameLayer* gameLayer = {};

public: MoveProcessor(GDGameLayer* gameLayer);

                //@Throws(Exception.constructor)
            
    public: void processt(int64_t timeDelta);


};

            
//inner= member=true isStatic=
public: class MoveAndUpdateProcessor: public Processor {

    public: GDGameLayer* outer = javaConstructingOuter<decltype(outer)>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GDGameLayer* gameLayer = {};

public: MoveAndUpdateProcessor(GDGameLayer* gameLayer);

                //@Throws(Exception.constructor)
            
    public: void processt(int64_t timeDelta);


};

            
    /*protected*/ public: Processor* moveProcessor;

    /*protected*/ public: Processor* processor;

    public: VelocityBehaviorBase* velocityBehavior;
//    private float lastScaleY = 1;
//inner= member=true isStatic=
public: class GDTextChangeListener: public TextChangeListener {

    public: GDGameLayer* outer = javaConstructingOuter<decltype(outer)>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: GDGameLayer* gameLayer = {};

public: GDTextChangeListener(GDGameLayer* gameLayer);

    public: void onMeasure();


};

            
    private: TextChangeListener* textChangeListener;

public: GDGameLayer(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, std::vector<Group*> groupInterface, std::string gdName, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);

    public: bool hasCollisionMask();

                //@Throws(Exception.constructor)
            
    public: void setGDObject(GDObject* gdObject);

                //@Throws(Exception.constructor)
            
    public: void set(GL* gl);

    public: VelocityProperties* getVelocityProperties();

    public: void setRotation(int16_t angleAdjustment);

    /*protected*/ public: std::vector<IndexedAnimation*>& getInitIndexedAnimationInterfaceArray();

    /*protected*/ public: void setIndexedAnimationInterfaceArray(std::vector<IndexedAnimation*> animationInterface);

    public: std::vector<IndexedAnimation*>& getIndexedAnimationInterfaceArray();

    public: IndexedAnimation* getIndexedAnimationInterface();

    public: CombatBaseBehavior* getCombatBaseBehavior();

                //@Throws(Exception.constructor)
            
    public: void damage(int32_t damage, int32_t damageType);

                //@Throws(Exception.constructor)
            
    public: int32_t getDamage(int32_t damageType);

                //@Throws(Exception.constructor)
            
    public: bool isDestroyed();

                //@Throws(Exception.constructor)
            
    public: void setDestroyed(bool destroyed);

    public: void move();

    public: int32_t isMovingX();

    public: int32_t isMovingY();

    public: void setPosition(int32_t x, int32_t y, int32_t z);

    public: void AddForceUsingPolarCoordinates(float angle, float length, float clearing);

    public: void StopForce();

    public: void AddForce(int32_t x, int32_t y);

    public: void updatePosition();

    public: void updateSize();

                //@Throws(Exception.constructor)
            
    public: void process(int64_t timeDelta);

    public: void updateGDObject(int64_t timeDelta);

    public: void resetAnimation();

                //@Throws(Exception.constructor)
            
    public: void animate(int64_t timeDelta);

    public: void updateRotation(int64_t timeDelta);

    public: void setScalable();

                //@Throws(Exception.constructor)
            
    public: bool isDestination(GDGameLayer* gdGameLayer);

                //@Throws(Exception.constructor)
            
    public: int32_t AnimationFrameCount();

    public: void paint(Graphics* graphics);

    public: void paintThreed(Graphics* graphics);

    public: void paintPoints(Graphics* graphics);

    public: void paintAngle(int16_t angle, Graphics* graphics);

    public: void paintDebug(Graphics* graphics);

    public: void setBasicColor(BasicColor* basicColor);

    public: void setBackgroundBasicColor(BasicColor* basicColor);

    public: void setText(int32_t value);

    public: void setText(std::string text);

    public: void onMeasure();

    public: std::string Text();

    public: GDTwodBehavior* getDimensionalBehavior();

    public: void setValue(int32_t value);

    public: int32_t Value();

    public: void toStringAppend(StringMaker* stringBuffer);

    public: std::string toString();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_COMPLETE
        #if __has_include(<javax/microedition/khronos/opengles/GL.h>)
#include <javax/microedition/khronos/opengles/GL.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/NullGraphics.h>)
#include <javax/microedition/lcdui/NullGraphics.h>
#endif
#if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/AnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>)
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/NullIndexedAnimationFactory.h>)
#include <org/allbinary/animation/NullIndexedAnimationFactory.h>
#endif
#if __has_include(<org/allbinary/animation/RotationAnimation.h>)
#include <org/allbinary/animation/RotationAnimation.h>
#endif
#if __has_include(<org/allbinary/animation/text/TextChangeListener.h>)
#include <org/allbinary/animation/text/TextChangeListener.h>
#endif
#if __has_include(<org/allbinary/canvas/Processor.h>)
#include <org/allbinary/canvas/Processor.h>
#endif
#if __has_include(<org/allbinary/game/combat/CombatBaseBehavior.h>)
#include <org/allbinary/game/combat/CombatBaseBehavior.h>
#endif
#if __has_include(<org/allbinary/game/combat/damage/DamageableBaseBehavior.h>)
#include <org/allbinary/game/combat/damage/DamageableBaseBehavior.h>
#endif
#if __has_include(<org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>)
#include <org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/identification/Group.h>)
#include <org/allbinary/game/identification/Group.h>
#endif
#if __has_include(<org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>)
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/multiplayer/layer/RemoteInfo.h>)
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityProperties.h>)
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/DragVelocityBehavior.h>)
#include <org/allbinary/game/physics/velocity/DragVelocityBehavior.h>
#endif
#if __has_include(<org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>)
#include <org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/graphics/Rectangle.h>)
#include <org/allbinary/graphics/Rectangle.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>)
#include <org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/math/ScaleFactorFactory.h>)
#include <org/allbinary/logic/math/ScaleFactorFactory.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/math/FrameUtil.h>)
#include <org/allbinary/math/FrameUtil.h>
#endif
#if __has_include(<org/allbinary/media/ScaleProperties.h>)
#include <org/allbinary/media/ScaleProperties.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/allbinary/view/ViewPosition.h>)
#include <org/allbinary/view/ViewPosition.h>
#endif
#if __has_include(<org/allbinary/view/ViewPositionBase.h>)
#include <org/allbinary/view/ViewPositionBase.h>
#endif
#if __has_include(<org/allbinary/animation/text/TextInterface.h>)
#include <org/allbinary/animation/text/TextInterface.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDThreedBehavior.h")
#include "org/allbinary/game/layer/GDThreedBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableProcessor.h")
#include "org/allbinary/game/layer/ScalableProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#endif

        #endif
    
