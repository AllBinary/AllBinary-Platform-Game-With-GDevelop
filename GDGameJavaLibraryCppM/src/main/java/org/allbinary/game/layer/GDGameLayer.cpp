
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayer.h"
        
#include <org/allbinary/game/ag/layer/weapon/mine/MineLayer.h>
#include <org/allbinary/game/layer/GDCustomGameLayer.h>
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/animation/image/AdjustedLeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedRightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinaryAdjustedSpriteRotationAnimation.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/animation/image/AdjustedImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/NullRotationAnimation2.h>
#include <org/allbinary/animation/text/AdjustCustomTextAnimation.h>
#include <org/allbinary/animation/VectorRotationAnimation.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/AdjustedVectorAnimation.h>
#include <org/allbinary/animation/ColorLessVectorAnimation.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageArrayAnimation.h>
#include <org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageArraySpecialAnimation.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/NullIndexedAnimationInner.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/animation/TimedVectorAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/layer/GDGameLayerManager.h>
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/graphics/form/item/SelectableTextItem.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/microemu/graphics/form/item/TextItem.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelper.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/FillAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/special/SpecialAnimation.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/animation/text/TextAnimation.h>
#include <org/allbinary/animation/vector/AdjustedCircleAnimation.h>
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/health/HealthBarTwodAnimation.h>
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/microemu/graphics/form/item/CustomCustomItem.h>
#include <org/allbinary/android/input/motion/AllAnalogControllerVisitor.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h>
#include <org/allbinary/animation/caption/CaptionAnimation.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelperBase.h>
#include <org/allbinary/animation/compound/ScrollBarAnimationInterfaceFactory.h>
#include <org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h>
#include <org/allbinary/animation/vector/CircleAnimation.h>
#include <org/allbinary/animation/vector/CircleFilledAnimation.h>
#include <org/allbinary/animation/vector/LineAnimation.h>
#include <org/allbinary/animation/vector/RectangleAdjustedAnimation.h>
#include <org/allbinary/animation/vector/RectangleAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAnimation.h>
#include <org/allbinary/game/ag/layer/hud/basic/health/HealthHudWidget.h>
#include <org/allbinary/game/ag/layer/hud/basic/life/LivesHudWidget.h>
#include <org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/configuration/event/GameFeatureEventHandler.h>
#include <org/allbinary/game/configuration/event/GameInitializedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/mapping/event/InputMappingEventHandler.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/GDIndividualAnimationBehavior.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h>
#include <org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h>
#include <org/allbinary/game/layer/GDRotationBehavior.h>
#include <org/allbinary/game/layer/GDSingleAnimationBehavior.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h>
#include <org/allbinary/game/layer/GDThreedBehavior.h>
#include <org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h>
#include <org/allbinary/game/layer/ResetRotationAnimationBehavior.h>
#include <org/allbinary/game/layer/ScalableProcessor.h>
#include <org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h>
#include <org/allbinary/game/layer/TileLayerItem.h>
#include <org/allbinary/game/midlet/DemoGameMidletEventHandler.h>
#include <org/allbinary/game/midlet/GameMidletEventHandler.h>
#include <org/allbinary/game/paint/ColorFillBasePaintable.h>
#include <org/allbinary/game/paint/OwnershipPaintable.h>
#include <org/allbinary/game/physics/velocity/DragVelocityBehavior.h>
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>
#include <org/allbinary/game/score/HighScoresPaintable.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/game/tracking/TrackingEventHandler.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h>
#include <org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h>
#include <org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h>
#include <org/allbinary/graphics/paint/SimpleTextPaintable.h>
#include <org/allbinary/graphics/paint/StringLocationPaintable.h>
#include <org/allbinary/input/DirectionalAnalogLocationInputProcessor.h>
#include <org/allbinary/input/event/VirtualKeyboardEventHandler.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/layer/event/ScrollMapEventHandler.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>
#include <org/microemu/util/RecordStoreImpl.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/khronos/opengles/GL.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/NullGraphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/NullIndexedAnimationFactory.h>

      
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/animation/text/TextChangeListener.h>

      
#include <org/allbinary/canvas/Processor.h>

      
#include <org/allbinary/game/combat/CombatBaseBehavior.h>

      
#include <org/allbinary/game/combat/damage/DamageableBaseBehavior.h>

      
#include <org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h>

      
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/game/physics/velocity/DragVelocityBehavior.h>

      
#include <org/allbinary/game/physics/velocity/VelocityBehaviorBase.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/math/ScaleFactorFactory.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
#include <org/allbinary/media/ScaleProperties.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/view/ViewPosition.h>

      
#include <org/allbinary/view/ViewPositionBase.h>

      
#include <org/allbinary/animation/text/TextInterface.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#elif __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#elif __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#elif __has_include("ScalableBaseProcessor.h")
#include "ScalableBaseProcessor.h"
#endif
//#include "org/allbinary/game/layer/MoveProcessor.h"
//#include "org/allbinary/game/layer/GDTextChangeListener.h"
#if __has_include("org/allbinary/game/layer/ResetRotationAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
#elif __has_include("ResetRotationAnimationBehavior.h")
#include "ResetRotationAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDThreedBehavior.h")
#include "org/allbinary/game/layer/GDThreedBehavior.h"
#elif __has_include("GDThreedBehavior.h")
#include "GDThreedBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
//#include "org/allbinary/game/layer/MoveAndUpdateProcessor.h"
#if __has_include("org/allbinary/game/layer/ScalableProcessor.h")
#include "org/allbinary/game/layer/ScalableProcessor.h"
#elif __has_include("ScalableProcessor.h")
#include "ScalableProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/Object.h")
#include "org/allbinary/game/layer/Object.h"
#elif __has_include("Object.h")
#include "Object.h"
#endif


GDGameLayer::MoveProcessor::MoveProcessor(GDGameLayer* gameLayer){
this->gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::MoveProcessor::processt(int64_t timeDelta) -> void{
this->gameLayer->move();
    
}


GDGameLayer::MoveAndUpdateProcessor::MoveAndUpdateProcessor(GDGameLayer* gameLayer){
this->gameLayer= gameLayer;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::MoveAndUpdateProcessor::processt(int64_t timeDelta) -> void{
this->gameLayer->move();
    
this->gameLayer->updateGDObject(timeDelta);
    
}


GDGameLayer::GDTextChangeListener::GDTextChangeListener(GDGameLayer* gameLayer){
this->gameLayer= gameLayer;
    
}


    auto GDGameLayer::GDTextChangeListener::onMeasure() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->onMeasure(values...)) { if (auto* widget = dynamic_cast<GDCustomGameLayer*>(receiver)) return widget->GDCustomGameLayer::onMeasure(values...); return receiver->onMeasure(values...); }(this->gameLayer));;
    
}


GDGameLayer::GDGameLayer(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, std::vector<Group*> groupInterface, std::string gdName, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment) : MultiPlayerGameLayer(remoteInfo, groupInterface, gdName, layerInfo, viewPosition), stringUtil(StringUtil::getInstance()), frameUtil(FrameUtil::getInstance()), scaleFactorFactory(ScaleFactorFactory::getInstance()), SCALE_FACTOR(this->scaleFactorFactory->DEFAULT_SCALE_FACTOR), SCALE_FACTOR2(this->SCALE_FACTOR *2), quarterWidth((this->getHalfWidth()>>1) -1), quarterHeight((this->getHalfHeight()>>1) -1), indexedAnimationInterfaceArrayP(NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY), linkedGDGameLayerList(new BasicArrayListD()), scalableProcessor(ScalableBaseProcessor::getInstance()), moveProcessor(javaConstructInner([&]() { return new MoveProcessor(this); }, this)), processor(this->moveProcessor), velocityBehavior(DragVelocityBehavior::instance), textChangeListener(javaConstructInner([&]() { return new GDTextChangeListener(this); }, this)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->primitiveDrawing= primitiveDrawing;
    
this->gameLayerList= gameLayerList;
    
this->gameLayerDestroyedList= gameLayerDestroyedList;
    
this->behaviorList= behaviorList;
    
this->gdObject= gdObject;
    
this->velocityInterface= velocityInterface;
    
this->initPositionXYZ(this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
    
this->initPosition();
    

    int32_t size = static_cast<int32_t>(animationInterfaceFactoryInterfaceArray.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    std::string animationName = this->gdObject->getAnimationFromIndex(index);;
    

    ScaleProperties* scaleProperties = new ScaleProperties();;
    
scaleProperties->scaleX= this->gdObject->initScaleX *this->gdObject->customScale;
    
scaleProperties->scaleY= this->gdObject->initScaleY *this->gdObject->customScale;
    
scaleProperties->scaleWidth= this->gdObject->Width(NullGraphics::NULL_GRAPHICS);
    
scaleProperties->scaleHeight= this->gdObject->Height(NullGraphics::NULL_GRAPHICS);
    

                        if(animationName != StringUtil::getInstance()->EMPTY_STRING && JavaString::indexOf(animationName, GDGameLayer::HACK_ANIMATION_NAME) >= 0)
                        
                                    {
                                    scaleProperties->shouldScale= true;
    

                                    }
                                
animationInterfaceFactoryInterfaceArray[index]->setInitialScale(scaleProperties);
    
}

this->initIndexedAnimationInterfaceArrayP= ([](auto* receiver, auto&&... values) -> decltype(receiver->init(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::init(values...); if (auto* widget = dynamic_cast<GDSoftJoystickAnimationBehavior*>(receiver)) return widget->GDSoftJoystickAnimationBehavior::init(values...); return receiver->init(values...); }(animationBehavior, this->gdObject, animationInterfaceFactoryInterfaceArray));
    
this->setIndexedAnimationInterfaceArray(this->initIndexedAnimationInterfaceArrayP);
    

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->getSize(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::getSize(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::getSize(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::getSize(values...); return receiver->getSize(values...); }(this->initIndexedAnimationInterfaceArrayP[0])) >= 90 && rotationAdjustment)
                        
                                    {
                                    this->resetAnimationBehavior= ResetRotationAnimationBehavior::getInstance();
    

                                    }
                                
                        else {
                            this->resetAnimationBehavior= ResetAnimationBehavior::getInstance();
    

                        }
                            
animationBehavior->add(this);
    

    GDTwodBehavior* dimensionalBehavior;;
    

                        if(static_cast<int32_t>(this->initIndexedAnimationInterfaceArrayP.size()) > 0 && this->initIndexedAnimationInterfaceArrayP[0]->isThreed())
                        
                                    {
                                    dimensionalBehavior= new GDThreedBehavior(animationBehavior, JavaBoxes::unbox<std::vector<RotationAnimation*>>(this->initIndexedAnimationInterfaceArrayP));
    

                                    }
                                
                        else {
                            dimensionalBehavior= new GDTwodBehavior(animationBehavior);
    

                        }
                            
this->dimensionalBehavior= dimensionalBehavior;
    
this->combatBaseBehaviorP= new CombatBaseBehavior(DamageableBaseBehavior::getInstance(), new GDDestroyableSimpleBehavior(this));
    
([](auto* receiver, auto&&... values) -> decltype(receiver->reset(values...)) { if (auto* widget = dynamic_cast<GDThreedBehavior*>(receiver)) return widget->GDThreedBehavior::reset(values...); return receiver->reset(values...); }(this->dimensionalBehavior, this, gdObject));;
    
this->rectangleArrayOfArrays= rectangleArrayOfArrays;
    
}


    auto GDGameLayer::hasCollisionMask() -> bool{

                        if(!cppDesktopNull(this->rectangleArrayOfArrays) && static_cast<int32_t>(this->rectangleArrayOfArrays.size()) > 0 && static_cast<int32_t>(this->rectangleArrayOfArrays[0].size()) > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::setGDObject(GDObject* gdObject) -> void{

    int32_t size = static_cast<int32_t>(this->initIndexedAnimationInterfaceArrayP.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->setFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorRotationAnimation*>(receiver)) return widget->VectorRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::setFrame(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setFrame(values...); return receiver->setFrame(values...); }(this->initIndexedAnimationInterfaceArrayP[index], this->frameUtil->getFrameForAngle(static_cast<int16_t>(0), 1)));;
    
}

gdObject->angleP= this->gdObject->angleP;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setAnimationArray(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::setAnimationArray(values...); return receiver->setAnimationArray(values...); }(this->dimensionalBehavior->getAnimationBehavior(), this->initIndexedAnimationInterfaceArrayP));;
    
this->setIndexedAnimationInterfaceArray(this->initIndexedAnimationInterfaceArrayP);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->reset(values...)) { if (auto* widget = dynamic_cast<GDThreedBehavior*>(receiver)) return widget->GDThreedBehavior::reset(values...); return receiver->reset(values...); }(this->dimensionalBehavior, this, gdObject));;
    
this->gdObject= gdObject;
    
this->initPositionXYZ(this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
    
this->initPosition();
    
this->setDestroyed(false);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::set(GL* gl) -> void{

    int32_t size = static_cast<int32_t>(this->initIndexedAnimationInterfaceArrayP.size());;
    

    OpenGLSurfaceChangedInterface* openGLSurfaceChangedInterface;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
openGLSurfaceChangedInterface= dynamic_cast<OpenGLSurfaceChangedInterface*>(this->initIndexedAnimationInterfaceArrayP[index]);
    
openGLSurfaceChangedInterface->set(gl);
    
}

}


    auto GDGameLayer::getVelocityProperties() -> VelocityProperties*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->velocityInterface;
}


    auto GDGameLayer::setRotation(int16_t angleAdjustment) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->setRotation(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::setRotation(values...); return receiver->setRotation(values...); }(this->dimensionalBehavior->getAnimationBehavior(), this, angleAdjustment));;
    
}


    auto GDGameLayer::getInitIndexedAnimationInterfaceArray() -> std::vector<IndexedAnimation*>&{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->initIndexedAnimationInterfaceArrayP;
}


    auto GDGameLayer::setIndexedAnimationInterfaceArray(std::vector<IndexedAnimation*> animationInterface) -> void{
this->indexedAnimationInterfaceArrayP= animationInterface;
    
}


    auto GDGameLayer::getIndexedAnimationInterfaceArray() -> std::vector<IndexedAnimation*>&{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->indexedAnimationInterfaceArrayP;
}


    auto GDGameLayer::getIndexedAnimationInterface() -> IndexedAnimation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->indexedAnimationInterfaceArrayP[this->gdObject->animation];
}


    auto GDGameLayer::getCombatBaseBehavior() -> CombatBaseBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->combatBaseBehaviorP;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::damage(int32_t damage, int32_t damageType) -> void{
this->combatBaseBehaviorP->getDamageableBaseBehavior()->damage(damage, damageType);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::getDamage(int32_t damageType) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->combatBaseBehaviorP->getDamageableBaseBehavior()->getDamage(damageType);;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::isDestroyed() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<DestroyableSimpleBehavior*>(receiver)) return widget->DestroyableSimpleBehavior::isDestroyed(values...); return receiver->isDestroyed(values...); }(this->combatBaseBehaviorP->getDestroyableBaseBehavior()));;
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::setDestroyed(bool destroyed) -> void{
this->gameLayerList->remove(this);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->gameLayerDestroyedList, this));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDestroyed(values...)) { if (auto* widget = dynamic_cast<GDDestroyableSimpleBehavior*>(receiver)) return widget->GDDestroyableSimpleBehavior::setDestroyed(values...); if (auto* widget = dynamic_cast<DestroyableSimpleBehavior*>(receiver)) return widget->DestroyableSimpleBehavior::setDestroyed(values...); return receiver->setDestroyed(values...); }(this->combatBaseBehaviorP->getDestroyableBaseBehavior(), destroyed));;
    
}


    auto GDGameLayer::move() -> void{

    int64_t velocityX = this->velocityInterface->getVelocityXBasicDecimalP()->getUnscaled();;
    

    int64_t velocityY = this->velocityInterface->getVelocityYBasicDecimalP()->getUnscaled();;
    
this->realX= this->realX +velocityX;
    
this->realY= this->realY +velocityY;
    

    int32_t scaleFactorValue = this->scaleFactorFactory->DEFAULT_SCALE_VALUE;;
    

    int32_t x = static_cast<int32_t>((this->realX /scaleFactorValue));;
    

    int32_t y = static_cast<int32_t>((this->realY /scaleFactorValue));;
    
MultiPlayerGameLayer::setPosition(x, y, this->z);
    
}


    auto GDGameLayer::isMovingX() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>((this->velocityInterface->getVelocityXBasicDecimalP()->getScaled() /this->SCALE_FACTOR));
}


    auto GDGameLayer::isMovingY() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<int32_t>((this->velocityInterface->getVelocityYBasicDecimalP()->getScaled() /this->SCALE_FACTOR));
}


    auto GDGameLayer::setPosition(int32_t x, int32_t y, int32_t z) -> void{
MultiPlayerGameLayer::setPosition(x, y, z);
    

    int32_t scaleFactorValue = ScaleFactorFactory::getInstance()->DEFAULT_SCALE_VALUE;;
    
this->realX= x *scaleFactorValue;
    
this->realY= y *scaleFactorValue;
    
}


    auto GDGameLayer::AddForceUsingPolarCoordinates(float angle, float length, float clearing) -> void{

    int16_t adjustedAngle = static_cast<int16_t>(angle);;
    

        while(adjustedAngle > 359)
        {
adjustedAngle -= 360;
    
}


        while(adjustedAngle < 0)
        {
adjustedAngle += 360;
    
}

this->gdObject->forceAngle= static_cast<int32_t>(adjustedAngle);
    
this->velocityInterface->setVelocityi(length *this->SCALE_FACTOR2, static_cast<int32_t>(adjustedAngle), int32_t(0));
    

                        if(clearing == 1)
                        
                                    {
                                    
                        if(this->processor == this->moveProcessor)
                        
                                    {
                                    this->processor= javaConstructInner([&]() { return new MoveAndUpdateProcessor(this); }, this);
    

                                    }
                                

                                    }
                                
}


    auto GDGameLayer::StopForce() -> void{
this->velocityInterface->setVelocityi(int32_t(0), int32_t(0), int32_t(0));
    
}


    auto GDGameLayer::AddForce(int32_t x, int32_t y) -> void{
this->velocityInterface->getVelocityXBasicDecimalP()->setint(x *this->SCALE_FACTOR2);
    
this->velocityInterface->getVelocityYBasicDecimalP()->setint(y *this->SCALE_FACTOR2);
    
}


    auto GDGameLayer::updatePosition() -> void{
this->setPosition(this->gdObject->xP, this->gdObject->yP, this->gdObject->zOrder);
    
}


    auto GDGameLayer::updateSize() -> void{
this->setWidth(this->gdObject->width);
    
this->setHeight(this->gdObject->height);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::process(int64_t timeDelta) -> void{
this->processor->processt(timeDelta);
    
}


    auto GDGameLayer::updateGDObject(int64_t timeDelta) -> void{
this->gdObject->setX(this->x);
    
this->gdObject->setY(this->y);
    
this->updateRotation(timeDelta);
    

    int32_t opacity = static_cast<int32_t>(this->gdObject->opacity);;
    

                        if(opacity < 0)
                        
                                    {
                                    opacity= 0;
    

                                    }
                                

    int32_t size = static_cast<int32_t>(this->initIndexedAnimationInterfaceArrayP.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->setAlpha(values...)) { if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::setAlpha(values...); if (auto* widget = dynamic_cast<FillAnimation*>(receiver)) return widget->FillAnimation::setAlpha(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setAlpha(values...); return receiver->setAlpha(values...); }(this->initIndexedAnimationInterfaceArrayP[index], opacity));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->process(values...)) { if (auto* widget = dynamic_cast<ScalableProcessor*>(receiver)) return widget->ScalableProcessor::process(values...); return receiver->process(values...); }(this->scalableProcessor, this, this->initIndexedAnimationInterfaceArrayP[index]));;
    

                        if(this->gdObject->basicColor != BasicColorFactory::getInstance()->NULL_COLOR)
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->changeBasicColor(values...)) { if (auto* widget = dynamic_cast<FillAnimation*>(receiver)) return widget->FillAnimation::changeBasicColor(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::changeBasicColor(values...); return receiver->changeBasicColor(values...); }(this->initIndexedAnimationInterfaceArrayP[index], this->gdObject->basicColor));;
    

                                    }
                                
}

}


    auto GDGameLayer::resetAnimation() -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->resetAnimation(values...)) { if (auto* widget = dynamic_cast<ResetRotationAnimationBehavior*>(receiver)) return widget->ResetRotationAnimationBehavior::resetAnimation(values...); return receiver->resetAnimation(values...); }(this->resetAnimationBehavior, this->indexedAnimationInterfaceArrayP, this->gdObject->animation));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::animate(int64_t timeDelta) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->reduce(values...)) { if (auto* widget = dynamic_cast<DragVelocityBehavior*>(receiver)) return widget->DragVelocityBehavior::reduce(values...); return receiver->reduce(values...); }(this->velocityBehavior, this->velocityInterface, 30, 100));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->animate(values...)) { if (auto* widget = dynamic_cast<GDIndividualAnimationBehavior*>(receiver)) return widget->GDIndividualAnimationBehavior::animate(values...); if (auto* widget = dynamic_cast<GDSingleAnimationBehavior*>(receiver)) return widget->GDSingleAnimationBehavior::animate(values...); return receiver->animate(values...); }(this->dimensionalBehavior->getAnimationBehavior(), this->gdObject, this->initIndexedAnimationInterfaceArrayP, timeDelta));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->nextFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TimedVectorAnimation*>(receiver)) return widget->TimedVectorAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpecialAnimation*>(receiver)) return widget->SpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ARectangleFilledAnimation*>(receiver)) return widget->ARectangleFilledAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RectangleFilledAdjustedAnimation*>(receiver)) return widget->RectangleFilledAdjustedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CaptionAnimation*>(receiver)) return widget->CaptionAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CircleAnimation*>(receiver)) return widget->CircleAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CircleFilledAnimation*>(receiver)) return widget->CircleFilledAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<LineAnimation*>(receiver)) return widget->LineAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RectangleAdjustedAnimation*>(receiver)) return widget->RectangleAdjustedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RectangleAnimation*>(receiver)) return widget->RectangleAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RectangleFilledAnimation*>(receiver)) return widget->RectangleFilledAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawing*>(receiver)) return widget->GDPrimitiveDrawing::nextFrame(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawingLinesOnly*>(receiver)) return widget->GDPrimitiveDrawingLinesOnly::nextFrame(values...); if (auto* widget = dynamic_cast<GDRectOnlyPrimitiveDrawing*>(receiver)) return widget->GDRectOnlyPrimitiveDrawing::nextFrame(values...); return receiver->nextFrame(values...); }(this->primitiveDrawing));;
    
}


    auto GDGameLayer::updateRotation(int64_t timeDelta) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->updateRotation(values...)) { if (auto* widget = dynamic_cast<GDThreedBehavior*>(receiver)) return widget->GDThreedBehavior::updateRotation(values...); return receiver->updateRotation(values...); }(this->dimensionalBehavior, this, timeDelta));;
    
}


    auto GDGameLayer::setScalable() -> void{

                        if((dynamic_cast<const void*>(this->scalableProcessor) == dynamic_cast<const void*>(ScalableBaseProcessor::getInstance())))
                        
                                    {
                                    
    int32_t size = static_cast<int32_t>(this->initIndexedAnimationInterfaceArrayP.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->setMaxScale(values...)) { if (auto* widget = dynamic_cast<FillAnimation*>(receiver)) return widget->FillAnimation::setMaxScale(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setMaxScale(values...); return receiver->setMaxScale(values...); }(this->initIndexedAnimationInterfaceArrayP[index], 5.0, 5.0));;
    
}


                                    }
                                
this->scalableProcessor= ScalableProcessor::getInstance();
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::isDestination(GDGameLayer* gdGameLayer) -> bool{



                            throw RuntimeException();
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayer::AnimationFrameCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getSize(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::getSize(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::getSize(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::getSize(values...); return receiver->getSize(values...); }(this->getIndexedAnimationInterface()));;
}


    auto GDGameLayer::paint(Graphics* graphics) -> void{

        try {
            MultiPlayerGameLayer::paintFirst(graphics);
    

    ViewPositionBase* viewPosition = this->getViewPosition();;
    

    int32_t x = ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); return receiver->getX(values...); }(viewPosition));;
    

    int32_t y = ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); return receiver->getY(values...); }(viewPosition));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paintXY(values...)) { if (auto* widget = dynamic_cast<AdjustedLeftToRightImageAnimation*>(receiver)) return widget->AdjustedLeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedRightToLeftImageAnimation*>(receiver)) return widget->AdjustedRightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AllBinaryAdjustedSpriteRotationAnimation*>(receiver)) return widget->AllBinaryAdjustedSpriteRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageBaseRotationAnimation*>(receiver)) return widget->AdjustedImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullRotationAnimation2*>(receiver)) return widget->NullRotationAnimation2::paintXY(values...); if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedVectorAnimation*>(receiver)) return widget->AdjustedVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ColorLessVectorAnimation*>(receiver)) return widget->ColorLessVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageBaseRotationAnimation*>(receiver)) return widget->ImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedSpriteIndexedAnimation*>(receiver)) return widget->AdjustedSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullIndexedAnimationInner*>(receiver)) return widget->NullIndexedAnimationInner::paintXY(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextAnimation*>(receiver)) return widget->CustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::paintXY(values...); return receiver->paintXY(values...); }(this->indexedAnimationInterfaceArrayP[this->gdObject->animation], graphics, x, y));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paintXY(values...)) { if (auto* widget = dynamic_cast<AdjustedLeftToRightImageAnimation*>(receiver)) return widget->AdjustedLeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedRightToLeftImageAnimation*>(receiver)) return widget->AdjustedRightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AllBinaryAdjustedSpriteRotationAnimation*>(receiver)) return widget->AllBinaryAdjustedSpriteRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageBaseRotationAnimation*>(receiver)) return widget->AdjustedImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullRotationAnimation2*>(receiver)) return widget->NullRotationAnimation2::paintXY(values...); if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedVectorAnimation*>(receiver)) return widget->AdjustedVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ColorLessVectorAnimation*>(receiver)) return widget->ColorLessVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageBaseRotationAnimation*>(receiver)) return widget->ImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedSpriteIndexedAnimation*>(receiver)) return widget->AdjustedSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullIndexedAnimationInner*>(receiver)) return widget->NullIndexedAnimationInner::paintXY(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextAnimation*>(receiver)) return widget->CustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimationHelper*>(receiver)) return widget->CaptionAnimationHelper::paintXY(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedCircleAnimation*>(receiver)) return widget->AdjustedCircleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ARectangleFilledAnimation*>(receiver)) return widget->ARectangleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleFilledAdjustedAnimation*>(receiver)) return widget->RectangleFilledAdjustedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HealthBarTwodAnimation*>(receiver)) return widget->HealthBarTwodAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimation*>(receiver)) return widget->CaptionAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimationHelperBase*>(receiver)) return widget->CaptionAnimationHelperBase::paintXY(values...); if (auto* widget = dynamic_cast<CircleAnimation*>(receiver)) return widget->CircleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CircleFilledAnimation*>(receiver)) return widget->CircleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LineAnimation*>(receiver)) return widget->LineAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleAdjustedAnimation*>(receiver)) return widget->RectangleAdjustedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleAnimation*>(receiver)) return widget->RectangleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleFilledAnimation*>(receiver)) return widget->RectangleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawing*>(receiver)) return widget->GDPrimitiveDrawing::paintXY(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawingLinesOnly*>(receiver)) return widget->GDPrimitiveDrawingLinesOnly::paintXY(values...); if (auto* widget = dynamic_cast<GDRectOnlyPrimitiveDrawing*>(receiver)) return widget->GDRectOnlyPrimitiveDrawing::paintXY(values...); return receiver->paintXY(values...); }(this->primitiveDrawing, graphics, x, y));;
    
this->paintDebug(graphics);
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "paint", &e);
    
}

}


    auto GDGameLayer::paintThreed(Graphics* graphics) -> void{

        try {
            
    ViewPositionBase* viewPosition = this->getViewPosition();;
    

    int32_t x = ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); return receiver->getX(values...); }(viewPosition));;
    

    int32_t y = ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); return receiver->getY(values...); }(viewPosition));;
    

    int32_t z = ([](auto* receiver, auto&&... values) -> decltype(receiver->getZ(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getZ(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getZ(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getZ(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getZ(values...); return receiver->getZ(values...); }(viewPosition));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paintThreedXYZ(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintThreedXYZ(values...); return receiver->paintThreedXYZ(values...); }(this->indexedAnimationInterfaceArrayP[this->gdObject->animation], graphics, x, y, z));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paintThreedXYZ(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CaptionAnimation*>(receiver)) return widget->CaptionAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawing*>(receiver)) return widget->GDPrimitiveDrawing::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawingLinesOnly*>(receiver)) return widget->GDPrimitiveDrawingLinesOnly::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<GDRectOnlyPrimitiveDrawing*>(receiver)) return widget->GDRectOnlyPrimitiveDrawing::paintThreedXYZ(values...); return receiver->paintThreedXYZ(values...); }(this->primitiveDrawing, graphics, x, y, z));;
    

                //: 
} catch(Exception& e) 
            {
this->logUtil->put(this->commonStrings->EXCEPTION, this, "paintThreed", &e);
    
}

}


    auto GDGameLayer::paintPoints(Graphics* graphics) -> void{
}


    auto GDGameLayer::paintAngle(int16_t angle, Graphics* graphics) -> void{

    int32_t adjustedAngle = angle;;
    
}


    auto GDGameLayer::paintDebug(Graphics* graphics) -> void{
MultiPlayerGameLayer::paintDebug(graphics);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->paint(values...)) { if (auto* widget = dynamic_cast<GDCustomMaskCollidableBehavior*>(receiver)) return widget->GDCustomMaskCollidableBehavior::paint(values...); return receiver->paint(values...); }(this->getCollidableInferface(), this, graphics));;
    
}


    auto GDGameLayer::setBasicColor(BasicColor* basicColor) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->setBasicColorP(values...)) { if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<FillAnimation*>(receiver)) return widget->FillAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setBasicColorP(values...); return receiver->setBasicColorP(values...); }(this->initIndexedAnimationInterfaceArrayP[0], basicColor));;
    
}


    auto GDGameLayer::setBackgroundBasicColor(BasicColor* basicColor) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->setBackgroundBasicColorP(values...)) { if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::setBackgroundBasicColorP(values...); return receiver->setBackgroundBasicColorP(values...); }(this->initIndexedAnimationInterfaceArrayP[0], basicColor));;
    
}


    auto GDGameLayer::setText(int32_t value) -> void{
this->setText(std::to_string(value));
    
}


    auto GDGameLayer::setText(std::string text) -> void{

    TextInterface* textInterface = (dynamic_cast<TextInterface*>(this->initIndexedAnimationInterfaceArrayP[0]));;
    

                        if(cppDesktopNull(text))
                        
                                    {
                                    textInterface->setTextWithOnMeasure(this->stringUtil->EMPTY_STRING, this->textChangeListener);
    

                                    }
                                
                        else {
                            textInterface->setTextWithOnMeasure(text, this->textChangeListener);
    

                        }
                            
}


    auto GDGameLayer::onMeasure() -> void{



                            throw RuntimeException();
                    
}


    auto GDGameLayer::Text() -> std::string{

    TextInterface* textInterface = (dynamic_cast<TextInterface*>(this->initIndexedAnimationInterfaceArrayP[0]));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return textInterface->getText();;
}


    auto GDGameLayer::getDimensionalBehavior() -> GDTwodBehavior*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->dimensionalBehavior;
}


    auto GDGameLayer::setValue(int32_t value) -> void{



                            throw RuntimeException();
                    
}


    auto GDGameLayer::Value() -> int32_t{



                            throw RuntimeException();
                    
}


    auto GDGameLayer::toStringAppend(StringMaker* stringBuffer) -> void{
MultiPlayerGameLayer::toStringAppend(stringBuffer);
    

                        if(!cppDesktopNull(this->dimensionalBehavior))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->toString(values...)) { if (auto* widget = dynamic_cast<GDRotationBehavior*>(receiver)) return widget->GDRotationBehavior::toString(values...); return receiver->toString(values...); }(this->dimensionalBehavior->getAnimationBehavior(), this->gdObject, stringBuffer));;
    

                                    }
                                
stringBuffer->append(JavaString::valueOf(this->gdObject));
    
}


    auto GDGameLayer::toString() -> std::string{

    StringMaker* stringBuffer = new StringMaker();;
    
this->toStringAppend(stringBuffer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuffer);;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_CPP
