
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/behavior/topview/GeographicMapTopViewMaskGameLayerBehavior.h"
        
#include <org/allbinary/game/map/GDGeographicMap.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/behavior/topview/GeographicMapTopViewMaskGameLayerBehavior.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/graphics/form/PaintableForm.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/android/input/motion/AllAnalogControllerVisitor.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/configuration/event/GameFeatureEventHandler.h>
#include <org/allbinary/game/configuration/event/GameInitializedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/mapping/event/InputMappingEventHandler.h>
#include <org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h>
#include <org/allbinary/game/layer/ScalableProcessor.h>
#include <org/allbinary/game/midlet/DemoGameMidletEventHandler.h>
#include <org/allbinary/game/midlet/GameMidletEventHandler.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/game/tracking/TrackingEventHandler.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h>
#include <org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h>
#include <org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h>
#include <org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h>
#include <org/allbinary/input/DirectionalAnalogLocationInputProcessor.h>
#include <org/allbinary/input/event/VirtualKeyboardEventHandler.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/layer/event/ScrollMapEventHandler.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h>

      
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>

      
#include <org/allbinary/game/layer/GDCustomGameLayer.h>

      
#include <org/allbinary/game/physics/acceleration/GravityUtil.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>

      
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/view/ViewPositionBase.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h")
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#elif __has_include("GeographicMapTopViewLayerBehavior.h")
#include "GeographicMapTopViewLayerBehavior.h"
#endif
#if __has_include("org/allbinary/game/behavior/topview/TopViewCharacterInterface.h")
#include "org/allbinary/game/behavior/topview/TopViewCharacterInterface.h"
#elif __has_include("TopViewCharacterInterface.h")
#include "TopViewCharacterInterface.h"
#endif


GeographicMapTopViewMaskGameLayerBehavior::GeographicMapTopViewMaskGameLayerBehavior(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY) : GeographicMapTopViewLayerBehavior(maxGravityActionIndex), logUtil(LogUtil::getInstance()), gravityUtil(GravityUtil::getInstance()), geographicMapBehavior(new MultiGeographicMapBehavior()), unsafeGeographicMapCellPositionList(new BasicArrayListD()), unsafePossibleGeographicMapCellPositionList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->autoStepBlocks= autoStepBlocks;
    
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::gravity(VelocityProperties* velocityProperties, std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition) -> void{

                        if((dynamic_cast<const void*>(geographicMapCellPosition) != dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    this->geographicMapBehavior->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
    

    bool hasSolidBlock = this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);;
    

                        if(!hasSolidBlock)
                        
                                    {
                                    this->gravityUtil->process(velocityProperties, this->gravityUtil->GAME_GRAVITY_VELOCITY);
    
velocityProperties->limitXYToForwardAndReverseMaxVelocity();
    
this->GeographicMapTopViewLayerBehavior::gravity();
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::get(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, BasicArrayList* geographicMapCellPositionList, AllBinaryLayer* layer, int32_t x, int32_t y) -> BasicArrayList*{

    GDCustomGameLayer* customGameLayer = dynamic_cast<GDCustomGameLayer*>(layer);;
    

    int32_t frame = customGameLayer->getIndexedAnimationInterface()->getFrame();;
    

    Rectangle* maskRectangle = customGameLayer->rectangleArrayOfArrays[customGameLayer->gdObject->animation][frame];;
    

    GPoint* maskPoint = maskRectangle->getPoint();;
    

    ViewPositionBase* viewPosition = customGameLayer->getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); return receiver->getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); return receiver->getY(values...); }(viewPosition));;
    

    int32_t xCellPosition = viewX +([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(maskPoint)) + -x;;
    

    int32_t yCellPosition = viewY +([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(maskPoint)) + -y;;
    

    int32_t x2CellPosition = viewX +([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(maskPoint)) + -x +maskRectangle->getWidth();;
    

    int32_t y2CellPosition = viewY +([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(maskPoint)) + -y +maskRectangle->getHeight();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return geographicMapInterfaceArray[0]->getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getLeftPosition(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer) -> GeographicMapCellPosition*{

    GDCustomGameLayer* customGameLayer = dynamic_cast<GDCustomGameLayer*>(layer);;
    

    int32_t frame = customGameLayer->getIndexedAnimationInterface()->getFrame();;
    

    Rectangle* maskRectangle = customGameLayer->rectangleArrayOfArrays[customGameLayer->gdObject->animation][frame];;
    

    GPoint* maskPoint = maskRectangle->getPoint();;
    

    ViewPositionBase* viewPosition = customGameLayer->getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); return receiver->getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); return receiver->getY(values...); }(viewPosition));;
    

    int32_t xCellPosition = viewX +([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(maskPoint));;
    

    int32_t yCellPosition = viewY +([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(maskPoint)) +maskRectangle->getHeight();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getCellPositionAtXYNoThrow(values...)) { if (auto* widget = dynamic_cast<GDGeographicMap*>(receiver)) return widget->GDGeographicMap::getCellPositionAtXYNoThrow(values...); return receiver->getCellPositionAtXYNoThrow(values...); }(geographicMapInterfaceArray[0], xCellPosition, yCellPosition));;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getRightPosition(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, AllBinaryLayer* layer) -> GeographicMapCellPosition*{

    GDCustomGameLayer* customGameLayer = dynamic_cast<GDCustomGameLayer*>(layer);;
    

    int32_t frame = customGameLayer->getIndexedAnimationInterface()->getFrame();;
    

    Rectangle* maskRectangle = customGameLayer->rectangleArrayOfArrays[customGameLayer->gdObject->animation][frame];;
    

    GPoint* maskPoint = maskRectangle->getPoint();;
    

    ViewPositionBase* viewPosition = customGameLayer->getViewPosition();;
    

    int32_t viewX = ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); return receiver->getX(values...); }(viewPosition));;
    

    int32_t viewY = ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); return receiver->getY(values...); }(viewPosition));;
    

    int32_t xCellPosition = viewX +([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(maskPoint)) +maskRectangle->getWidth();;
    

    int32_t yCellPosition = viewY +([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(maskPoint)) +maskRectangle->getHeight();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getCellPositionAtXYNoThrow(values...)) { if (auto* widget = dynamic_cast<GDGeographicMap*>(receiver)) return widget->GDGeographicMap::getCellPositionAtXYNoThrow(values...); return receiver->getCellPositionAtXYNoThrow(values...); }(geographicMapInterfaceArray[0], xCellPosition, yCellPosition));;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> GeographicMapCellPosition*{

    BasicArrayList* geographicMapCellPositionList = this->unsafeGeographicMapCellPositionList;;
    
this->get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
    

    GeographicMapCellPosition* geographicMapCellPosition = this->getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return geographicMapCellPosition;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> GeographicMapCellPosition*{
this->unsafePossibleGeographicMapCellPositionList->clear();
    

                        if(geographicMapCellPositionList->size() > 0)
                        
                                    {
                                    
    int32_t size = geographicMapCellPositionList->size();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    GeographicMapCellPosition* possibleStepGeographicMapCellPosition = dynamic_cast<GeographicMapCellPosition*>(geographicMapCellPositionList->get(index));;
    

    AllBinaryTiledLayer* tiledLayer = geographicMapInterfaceArray[0]->getAllBinaryTiledLayer();;
    

                        if(possibleStepGeographicMapCellPosition->getColumn() > 0 && possibleStepGeographicMapCellPosition->getRow() > 0 && possibleStepGeographicMapCellPosition->getColumn() < ([](auto* receiver, auto&&... values) -> decltype(receiver->getColumns(values...)) { if (auto* widget = dynamic_cast<AllBinaryJ2METiledLayer*>(receiver)) return widget->AllBinaryJ2METiledLayer::getColumns(values...); return receiver->getColumns(values...); }(tiledLayer)) && possibleStepGeographicMapCellPosition->getRow() < ([](auto* receiver, auto&&... values) -> decltype(receiver->getRows(values...)) { if (auto* widget = dynamic_cast<AllBinaryJ2METiledLayer*>(receiver)) return widget->AllBinaryJ2METiledLayer::getRows(values...); return receiver->getRows(values...); }(tiledLayer)))
                        
                                    {
                                    this->geographicMapBehavior->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
    

    bool hasSolidBlock = this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);;
    

    bool hasOffMap = this->isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);;
    

                        if(hasSolidBlock || hasOffMap)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;

                                    }
                                
                        else {
                            ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->unsafePossibleGeographicMapCellPositionList, possibleStepGeographicMapCellPosition));;
    

                        }
                            

                                    }
                                
}


                        if(this->unsafePossibleGeographicMapCellPositionList->size() > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast<GeographicMapCellPosition*>(this->unsafePossibleGeographicMapCellPositionList->get(int32_t(0)));

                                    }
                                

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::moveAndLand(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> void{

                        if((dynamic_cast<const void*>(geographicMapCellPosition) != dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    
    TopViewCharacterInterface* topViewCharacterInterface = (dynamic_cast<TopViewCharacterInterface*>(layer));;
    
topViewCharacterInterface->terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
    

                                    }
                                
                        else {
                            
                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::move(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y) -> bool{

    GeographicMapCellPosition* geographicMapCellPosition = this->getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);;
    
this->moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::left(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> void{

    GeographicMapCellPosition* geographicMapCellPosition = this->getLeftPosition(geographicMapInterfaceArray, layer);;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) != dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    
    GeographicMapCellPosition* possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]->getGeographicMapCellPositionFactory()->getAt(geographicMapCellPosition->getColumn(), geographicMapCellPosition->getRow() -1);;
    
this->geographicMapBehavior->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
    

    bool hasSolidBlock = this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);;
    

    TopViewCharacterInterface* topViewCharacterInterface = (dynamic_cast<TopViewCharacterInterface*>(layer));;
    

                        if(hasSolidBlock)
                        
                                    {
                                    
                        if(this->autoStepBlocks)
                        
                                    {
                                    topViewCharacterInterface->leftp();
    

                                    }
                                
                        else {
                            velocityProperties->getVelocityXBasicDecimalP()->setint(int32_t(0));
    

                        }
                            

                                    }
                                
                        else {
                            topViewCharacterInterface->leftp();
    

                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GeographicMapTopViewMaskGameLayerBehavior::right(std::vector<BasicGeographicMap*> geographicMapInterfaceArray, std::vector<GeographicMapCellType*> geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer) -> void{

    GeographicMapCellPosition* geographicMapCellPosition = this->getRightPosition(geographicMapInterfaceArray, layer);;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) != dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    
    GeographicMapCellPosition* possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0]->getGeographicMapCellPositionFactory()->getAt(geographicMapCellPosition->getColumn(), geographicMapCellPosition->getRow() -1);;
    
this->geographicMapBehavior->getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
    

    bool hasSolidBlock = this->hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);;
    

    TopViewCharacterInterface* topViewCharacterInterface = (dynamic_cast<TopViewCharacterInterface*>(layer));;
    

                        if(hasSolidBlock)
                        
                                    {
                                    
                        if(this->autoStepBlocks)
                        
                                    {
                                    topViewCharacterInterface->rightp();
    

                                    }
                                
                        else {
                            velocityProperties->getVelocityXBasicDecimalP()->setint(int32_t(0));
    

                        }
                            

                                    }
                                
                        else {
                            topViewCharacterInterface->rightp();
    

                        }
                            

                                    }
                                
}




        #endif //ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_CPP
