
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h"
        
#include <org/allbinary/game/canvas/GDGamePhase1Canvas.h>
#include <org/allbinary/game/canvas/GDGameTitleCanvas.h>
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/displayable/canvas/NullGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h>
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
#include <org/allbinary/game/displayable/canvas/StartCanvas.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/layer/GDGameLayerManager.h>
#include <org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h>
#include <org/allbinary/game/view/TileLayerPositionIntoViewPosition.h>
#include <org/allbinary/view/StaticViewPosition.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelper.h>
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
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/view/ViewPosition.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/game/ag/ai/LastKeyAIVisitor.h>
#include <org/allbinary/game/ag/ai/ThrustAIVisitor.h>
#include <org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/graphics/CustomGPoint.h>
#include <org/allbinary/graphics/form/item/LimitCommandsVisitor.h>
#include <org/allbinary/graphics/form/item/validation/AllCommandsVisitor.h>
#include <org/allbinary/graphics/form/item/validation/TextItemNumberVisitor.h>
#include <org/allbinary/graphics/form/item/validation/TextItemUserIdentifierVisitor.h>
#include <org/allbinary/graphics/form/item/validation/TextItemVisitor.h>
#include <org/allbinary/input/motion/button/BasicNeededTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/BasicTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h>
#include <org/allbinary/input/motion/button/NoButtonsBuilder.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/layer/relationship/RelativeLayerRelationship.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/allbinary/media/graphics/geography/map/drop/AnyRandomDropCellPositionGenerator.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/thread/NullABRunnable.h>
#include <org/allbinary/thread/PathFindingThreadPool.h>
#include <org/allbinary/time/NoTimeDelayHelper.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>

      
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>

      
#include <org/allbinary/game/layer/SteeringVisitor.h>

      
#include <org/allbinary/game/layer/WaypointPathRunnable.h>

      
#include <org/allbinary/game/layer/WaypointPathRunnableBase.h>

      
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>

      
#include <org/allbinary/game/layer/unit/UnitWaypointStrings.h>

      
#include <org/allbinary/game/tracking/TrackingEventHandler.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/layer/AllBinaryLayerManager.h>

      
#include <org/allbinary/logic/NullUtil.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/math/LayerDistanceUtil.h>

      
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>

      
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>

      
#include <org/allbinary/thread/PathFindingThreadPool.h>

      
#include <org/allbinary/thread/ThreadPool.h>

      
#include <org/allbinary/time/TimeDelayHelper.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/util/BasicArrayListUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/waypoint/GDWaypointBehavior.h")
#include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
#elif __has_include("GDWaypointBehavior.h")
#include "GDWaypointBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/waypoint/WaypointBase.h")
#include "org/allbinary/game/layer/waypoint/WaypointBase.h"
#elif __has_include("WaypointBase.h")
#include "WaypointBase.h"
#endif
//#include "org/allbinary/game/layer/waypoint/BuildingSteeringVisitor.h"


GDWaypointBehavior2::GDWaypointBehavior2(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) : GDWaypointBehavior(ownerAdvancedRTSGameLayer, fakeWaypoint), unitWaypointStrings(UnitWaypointStrings::getInstance()), layerDistanceUtil(LayerDistanceUtil::getInstance()), pathFindingThreadPool(PathFindingThreadPool::getInstance()), nextUnvisitedPathGeographicMapCellPositionP(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION), afterNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION), targetWithoutCachedPathLayerInterface(CollidableDestroyableDamageableLayer::getNullInstance()), buildingSteeringVisitor(javaConstructInner([&]() { return new BuildingSteeringVisitor(); }, this)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->progressTimeDelayHelper= new TimeDelayHelper(5000);
    
this->wanderPathsList= new BasicArrayListD();
    
this->waypointPathRunnable= new WaypointPathRunnable();
    
}


    auto GDWaypointBehavior2::initRange(int32_t weaponRange) -> void{
GDWaypointBehavior::initRange(weaponRange);
    
this->closeRange= weaponRange;
    
this->sensorRange= weaponRange *4;
    
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->initRange(this->associatedAdvancedRTSGameLayer, this->closeRange, this->sensorRange);
    
}


    auto GDWaypointBehavior2::isRunning() -> bool{

                        if(this->waypointPathRunnable->isRunning())
                        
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
            
    auto GDWaypointBehavior2::processTick(AllBinaryLayerManager* allBinaryLayerManager) -> void{

                        if(this->waypointPathsListP == GDWaypointBehavior::DEFAULT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())) && this->getCurrentGeographicMapCellHistory()->getTotalVisited() > this->getCurrentGeographicMapCellHistory()->getTotalNotVisited())
                        
                                    {
                                    this->updatePathOnTargetMove(this->unitWaypointStrings->VISITED_MOST_OF_THE_PATH);
    

                                    }
                                

                        if(this->waypointPathRunnable->isRunning())
                        
                                    {
                                    
                        if(this->waypointPathsListP != GDWaypointBehavior2::runningWaypointPathList)
                        
                                    {
                                    this->waypointPathRunnable->setRunning(false);
    

                        if(this->waitingOnTargetPath)
                        
                                    {
                                    this->setTargetPath();
    

                                    }
                                
                             else 
                        if(this->waitingOnWaypointPath)
                        
                                    {
                                    this->setWaypointPath(this->waypointPathRunnable->getTargetLayer());
    

                                    }
                                
                        else {
                            


                            throw Exception("Should not happen");
                    

                        }
                            

                                    }
                                
                        else {
                            this->updatePathOnTargetMove(this->unitWaypointStrings->RETURNING_AS_WAYPOINT_PATH_LIST);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                                    }
                                
this->processTargetList();
    

                        if(!this->waypointPathRunnable->isRunning())
                        
                                    {
                                    this->processWaypoint();
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                        if(!this->waypointPathRunnable->isRunning())
                        
                                    {
                                    this->processTargeting();
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                        if(!this->waypointPathRunnable->isRunning())
                        
                                    {
                                    this->teleportIfNoProgress();
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::onEnemyMovement(PathFindingLayerInterface* layerInterface) -> void{

    int32_t anotherTargetDistance = this->layerDistanceUtil->getDistance(dynamic_cast<CollidableDestroyableDamageableLayer*>(this->associatedAdvancedRTSGameLayer), dynamic_cast<CollidableDestroyableDamageableLayer*>(layerInterface));;
    

                        if(layerInterface == this->currentTargetLayerInterfaceP)
                        
                                    {
                                    this->setCurrentTargetDistance(anotherTargetDistance);
    

                                    }
                                
                        else {
                            this->processPossibleTarget(layerInterface, anotherTargetDistance);
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processPossibleTarget(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) -> void{

    bool isShorterThanCurrentTargetDistance = this->getCurrentTargetDistance() > anotherTargetDistance;;
    

    bool isCurrentTargetDestroyed = (dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())) && ([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }(this->currentTargetLayerInterfaceP));;
    
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processPossibleTarget(this->associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
    

                        if(this->isWaypointListEmptyOrOnlyTargets() && this->isInSensorRange(dynamic_cast<CollidableDestroyableDamageableLayer*>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processSetTarget(this->associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
    
this->setTargetWithDistance(layerInterface, anotherTargetDistance);
    

                                    }
                                
                             else 
                        if(this->isCloseRange(dynamic_cast<CollidableDestroyableDamageableLayer*>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processPossibleTargetCloser(this->associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
    
this->setTargetWithDistance(layerInterface, anotherTargetDistance);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::teleportIfNoProgress() -> void{

                        if(this->isTrackingWaypoint())
                        
                                    {
                                    
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isTimeTNT(values...)) { if (auto* widget = dynamic_cast<NoTimeDelayHelper*>(receiver)) return widget->NoTimeDelayHelper::isTimeTNT(values...); return receiver->isTimeTNT(values...); }(this->progressTimeDelayHelper)) && this->nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->teleportTo(this->nextUnvisitedPathGeographicMapCellPositionP);
    

                                    }
                                

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isTimeTNT(values...)) { if (auto* widget = dynamic_cast<NoTimeDelayHelper*>(receiver)) return widget->NoTimeDelayHelper::isTimeTNT(values...); return receiver->isTimeTNT(values...); }(this->getCompleteTimeDelayHelper())))
                        
                                    {
                                    
    GeographicMapCellPosition* geographicMapCellPosition = dynamic_cast<GeographicMapCellPosition*>(this->currentGeographicMapCellHistoryP->getTracked()->get(this->currentGeographicMapCellHistoryP->getSize() -1));;
    
this->associatedAdvancedRTSGameLayer->teleportTo(geographicMapCellPosition);
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::updatePathOnTargetMove(std::string reason) -> void{

    CollidableDestroyableDamageableLayer* currentTargetLayerInterface = this->currentTargetLayerInterfaceP;;
    

                        if((dynamic_cast<const void*>(currentTargetLayerInterface) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    
    GeographicMapCellPosition* geographicMapCellPosition = (dynamic_cast<PathFindingLayerInterface*>(currentTargetLayerInterface))->getCurrentGeographicMapCellPosition();;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->currentTargetGeographicMapCellPosition != geographicMapCellPosition)
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->targetMovedSoRetarget(this->associatedAdvancedRTSGameLayer);
    
this->setWaypointPathsList(GDWaypointBehavior::DEFAULT);
    
this->setTarget(dynamic_cast<PathFindingLayerInterface*>(currentTargetLayerInterface));
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
                        else {
                            


                            throw RuntimeException();
                    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTarget(PathFindingLayerInterface* layerInterface) -> void{

    int32_t anotherTargetDistance = this->layerDistanceUtil->getDistance(dynamic_cast<AllBinaryLayer*>(this->associatedAdvancedRTSGameLayer), dynamic_cast<AllBinaryLayer*>(layerInterface));;
    
this->setTargetWithDistance(layerInterface, anotherTargetDistance);
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTargetWithDistance(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) -> void{
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->setTarget(this->associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->TARGET, BasicColorFactory::getInstance()->GREEN);
    
this->associatedAdvancedRTSGameLayer->setLoad(int32_t(0));
    
this->setCurrentTargetDistance(anotherTargetDistance);
    
this->setCurrentTargetLayerInterface(dynamic_cast<CollidableDestroyableDamageableLayer*>(layerInterface));
    
this->setTrackingWaypoint(false);
    
this->targetListP->clear();
    

                        if(!this->isCloseRange(dynamic_cast<CollidableDestroyableDamageableLayer*>(layerInterface), anotherTargetDistance) && this->canInsertWaypoint(int32_t(0), this->currentTargetLayerInterfaceP))
                        
                                    {
                                    
    GeographicMapCellPosition* geographicMapCellPosition = this->associatedAdvancedRTSGameLayer->getCurrentGeographicMapCellPosition();;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    PathFindingLayerInterface* pathFindingLayerInterface = (dynamic_cast<PathFindingLayerInterface*>(this->currentTargetLayerInterfaceP));;
    

    WaypointBase* waypoint = pathFindingLayerInterface->getWaypointBehavior()->getWaypoint();;
    

    BasicArrayList* list = waypoint->getPathsListFromCacheOnly(geographicMapCellPosition);;
    
this->setWaypointPathsList(list);
    

                        if((dynamic_cast<const void*>(this->waypointPathsListP) == dynamic_cast<const void*>(BasicArrayListUtil::getInstance()->getImmutableInstance())))
                        
                                    {
                                    this->targetWithoutCachedPathLayerInterface= this->currentTargetLayerInterfaceP;
    

                                    }
                                
                             else 
                        if(this->waypointPathsListP->size() != 0)
                        
                                    {
                                    this->setTargetPath();
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTargetPath() -> void{

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }(this->currentTargetLayerInterfaceP)))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->setTargetPath(this->associatedAdvancedRTSGameLayer);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->KILL, BasicColorFactory::getInstance()->ORANGE);
    
this->clearTarget();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) == dynamic_cast<const void*>(this->waypointPathRunnable->getTargetLayer())))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->setTargetPathIgnoreNewPath(this->associatedAdvancedRTSGameLayer, this);
    
this->insertWaypoint(int32_t(0), this->currentTargetLayerInterfaceP);
    
this->setRandomGeographicMapCellHistory(this->waypointPathsListP);
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList) -> void{
this->setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    
this->setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    
GDWaypointBehavior::setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processWaypoint() -> void{

    int32_t size = this->targetListP->size();;
    

                        if(size > 0)
                        
                                    {
                                    
    PathFindingLayerInterface* targetLayer = dynamic_cast<PathFindingLayerInterface*>(this->targetListP->get(int32_t(0)));;
    
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processWaypoint(this->associatedAdvancedRTSGameLayer, this, targetLayer, size);
    

                        if(targetLayer->isDestroyed())
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->WAYPOINT_DESTROYED_SHORT, BasicColorFactory::getInstance()->YELLOW);
    
this->removeWaypoint(targetLayer, this->unitWaypointStrings->WAYPOINT_DESTROYED);
    

                                    }
                                
                        else {
                            
    GeographicMapCellPosition* geographicMapCellPosition = this->associatedAdvancedRTSGameLayer->getCurrentGeographicMapCellPosition();;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->isTrackingWaypoint())
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processWaypointTracked(this->associatedAdvancedRTSGameLayer, this);
    

                        if(this->visitIfAtMidPoint(geographicMapCellPosition))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processWaypointTrackedVisit(this->associatedAdvancedRTSGameLayer, geographicMapCellPosition);
    

                                    }
                                

                        if(this->currentGeographicMapCellHistoryP->isAllVisited2() && (dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    
    PathFindingLayerInterface* oldWaypointLayer = dynamic_cast<PathFindingLayerInterface*>(this->currentTargetLayerInterfaceP);;
    
oldWaypointLayer->getWaypointBehavior()->getWaypoint()->visit(this->associatedAdvancedRTSGameLayer);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->ALL_VISITED_SHORT, BasicColorFactory::getInstance()->GREEN);
    
this->updatePathOnTargetMove(this->unitWaypointStrings->_ALL_VISITED_SHORT);
    

                                    }
                                

                                    }
                                
                             else 
                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) == dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())) || this->waypointOverridesAttacking)
                        
                                    {
                                    
    BasicArrayList* list = targetLayer->getWaypointBehavior()->getWaypoint()->getPathsListFromCacheOnly(geographicMapCellPosition);;
    
this->setWaypointPathsList(list);
    

                        if((dynamic_cast<const void*>(this->waypointPathsListP) == dynamic_cast<const void*>(BasicArrayListUtil::getInstance()->getImmutableInstance())))
                        
                                    {
                                    this->waitingOnWaypointPath= true;
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->THINKING, BasicColorFactory::getInstance()->GREEN);
    
this->runWaypointPathTask(targetLayer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->setWaypointPath(targetLayer);
    

                                    }
                                

                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::wander() -> void{

                        if(this->currentGeographicMapCellHistoryP->isAllVisited2())
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->wander(this->associatedAdvancedRTSGameLayer);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->WANDERING, BasicColorFactory::getInstance()->RED);
    
this->wanderPathsList->clear();
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->wanderPathsList, this->associatedAdvancedRTSGameLayer->getSurroundingGeographicMapCellPositionList()));;
    
this->setRandomGeographicMapCellHistory(this->wanderPathsList);
    

                                    }
                                
this->visitIfAtMidPoint(this->getCurrentPathGeographicMapCellPosition());
    
this->updateCurrentPathGeographicMapCellPosition();
    
this->associatedAdvancedRTSGameLayer->trackTo(this->unitWaypointStrings->NEXT_PATH_NODE);
    
}


    auto GDWaypointBehavior2::visitIfAtMidPoint(GeographicMapCellPosition* geographicMapCellPosition) -> bool{

    CollidableDestroyableDamageableLayer* unitLayer = dynamic_cast<CollidableDestroyableDamageableLayer*>(this->associatedAdvancedRTSGameLayer);;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) != dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && this->nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition)
                        
                                    {
                                    
    GPoint* point = geographicMapCellPosition->getMidPoint();;
    

    GPoint* afterNextPoint = this->afterNextUnvisitedPathGeographicMapCellPosition->getMidPoint();;
    

    bool beyondMidPoint = true;;
    

                        if(geographicMapCellPosition->getColumn() == this->afterNextUnvisitedPathGeographicMapCellPosition->getColumn())
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)) < ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(afterNextPoint)))
                        
                                    {
                                    
                        if(unitLayer->getXP() +unitLayer->getHalfWidth() < ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if(unitLayer->getXP() +unitLayer->getHalfWidth() > ([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                        }
                            

                        if(geographicMapCellPosition->getRow() == this->afterNextUnvisitedPathGeographicMapCellPosition->getRow())
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)) < ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(afterNextPoint)))
                        
                                    {
                                    
                        if(unitLayer->getYP() +unitLayer->getHalfHeight() < ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if(unitLayer->getYP() +unitLayer->getHalfHeight() > ([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                        }
                            

                        if(beyondMidPoint)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentGeographicMapCellHistoryP->visit(geographicMapCellPosition);;

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processTargetList() -> void{



        
                        for (
    int32_t index = this->getPossibleTargetList()->size() -1;index >= 0; index--)
        {

    PathFindingLayerInterface* layerInterface = dynamic_cast<PathFindingLayerInterface*>(this->getPossibleTargetList()->get(index));;
    

                        if(layerInterface->isDestroyed())
                        
                                    {
                                    this->getPossibleTargetList()->remove(layerInterface);
    

                                    }
                                
                        else {
                            this->onEnemyMovement(layerInterface);
    

                        }
                            
}


                        if((dynamic_cast<const void*>(this->targetWithoutCachedPathLayerInterface) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    this->waitingOnTargetPath= true;
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->THINKING_ABOUT_TARGET, BasicColorFactory::getInstance()->GREEN);
    
this->runWaypointPathTask(dynamic_cast<PathFindingLayerInterface*>(this->currentTargetLayerInterfaceP));
    
this->targetWithoutCachedPathLayerInterface= CollidableDestroyableDamageableLayer::getNullInstance();
    

                                    }
                                
this->getPossibleTargetList()->clear();
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processTargeting() -> void{

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())) && (this->isInSensorRange(this->currentTargetLayerInterfaceP, this->getCurrentTargetDistance()) || this->isTrackingWaypoint() || this->targetWithoutSensors))
                        
                                    {
                                    
                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }(this->currentTargetLayerInterfaceP)))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->targetDestroyed(this->associatedAdvancedRTSGameLayer);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->KILL, BasicColorFactory::getInstance()->ORANGE);
    
this->clearTarget();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t dx = 0;;
    

    int32_t dy = 0;;
    

    CollidableDestroyableDamageableLayer* associatedAdvancedRTSGameLayer2 = dynamic_cast<CollidableDestroyableDamageableLayer*>(this->associatedAdvancedRTSGameLayer);;
    

                        if(this->isTrackingWaypoint())
                        
                                    {
                                    this->updateCurrentPathGeographicMapCellPosition();
    

    GPoint* point = this->nextUnvisitedPathGeographicMapCellPositionP->getMidPoint();;
    

    GeographicMapCompositeInterface* geographicMapCompositeInterface = dynamic_cast<GeographicMapCompositeInterface*>(associatedAdvancedRTSGameLayer2->allBinaryGameLayerManagerP);;
    

    BasicGeographicMap* geographicMapInterface = geographicMapCompositeInterface->getGeographicMapInterface()[0];;
    

    AllBinaryTiledLayer* tiledLayer = geographicMapInterface->getAllBinaryTiledLayer();;
    
dx= associatedAdvancedRTSGameLayer2->getXP() +associatedAdvancedRTSGameLayer2->getHalfWidth() -([](auto* receiver, auto&&... values) -> decltype(receiver->getX(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getX(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getX(values...); return receiver->getX(values...); }(point)) +tiledLayer->getXP();
    
dy= associatedAdvancedRTSGameLayer2->getYP() +associatedAdvancedRTSGameLayer2->getHalfHeight() -([](auto* receiver, auto&&... values) -> decltype(receiver->getY(values...)) { if (auto* widget = dynamic_cast<StaticTileLayerIntoPositionViewPosition*>(receiver)) return widget->StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast<TileLayerPositionIntoViewPosition*>(receiver)) return widget->TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast<StaticViewPosition*>(receiver)) return widget->StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast<ViewPosition*>(receiver)) return widget->ViewPosition::getY(values...); if (auto* widget = dynamic_cast<CustomGPoint*>(receiver)) return widget->CustomGPoint::getY(values...); return receiver->getY(values...); }(point)) +tiledLayer->getYP();
    
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processTargeting(this->associatedAdvancedRTSGameLayer, dx, dy);
    

                                    }
                                
                        else {
                            this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->processTargetingNonWayPoint(this->associatedAdvancedRTSGameLayer, dx, dy);
    
dx= (associatedAdvancedRTSGameLayer2->getXP() +associatedAdvancedRTSGameLayer2->getHalfWidth()) -(this->currentTargetLayerInterfaceP->getXP() +this->currentTargetLayerInterfaceP->getHalfWidth());
    
dy= (associatedAdvancedRTSGameLayer2->getYP() +associatedAdvancedRTSGameLayer2->getHalfHeight()) -(this->currentTargetLayerInterfaceP->getYP() +this->currentTargetLayerInterfaceP->getHalfHeight());
    

                        }
                            
this->associatedAdvancedRTSGameLayer->trackToDXY(dx, dy);
    

                                    }
                                
                        else {
                            
                        if(this->associatedAdvancedRTSGameLayer->isShowMoreCaptionStates())
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->STOP, BasicColorFactory::getInstance()->YELLOW);
    

                                    }
                                
this->associatedAdvancedRTSGameLayer->allStop();
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::updateCurrentPathGeographicMapCellPosition() -> void{
this->setLastPathGeographicMapCellPosition(this->getCurrentPathGeographicMapCellPosition());
    
this->setCurrentPathGeographicMapCellPosition(this->associatedAdvancedRTSGameLayer->getCurrentGeographicMapCellPosition());
    
this->setNextUnvisitedPathGeographicMapCellPosition(this->currentGeographicMapCellHistoryP->getFirstUnvisited());
    
this->afterNextUnvisitedPathGeographicMapCellPosition= this->currentGeographicMapCellHistoryP->getAfterIfNotLast(this->nextUnvisitedPathGeographicMapCellPositionP);
    

                        if(this->getCurrentPathGeographicMapCellPosition() != this->nextUnvisitedPathGeographicMapCellPositionP)
                        
                                    {
                                    this->progressTimeDelayHelper->setStartTimeTNT();
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setWaypointPath(PathFindingLayerInterface* waypointLayer) -> void{

                        if(this->waypointPathsListP->size() != 0)
                        
                                    {
                                    this->setCurrentTargetLayerInterface(dynamic_cast<CollidableDestroyableDamageableLayer*>(waypointLayer));
    
this->setCurrentTargetDistance(Integer.MAX_VALUE);
    
this->setRandomGeographicMapCellHistory(this->waypointPathsListP);
    

                                    }
                                
                        else {
                            waypointLayer->getWaypointBehavior()->getWaypoint()->visit(this->associatedAdvancedRTSGameLayer);
    
this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->ALREADY_THERE_SHORT, BasicColorFactory::getInstance()->YELLOW);
    
this->updatePathOnTargetMove(this->unitWaypointStrings->_ALREADY_THERE_SHORT);
    

                        }
                            
}

auto GDWaypointBehavior2::runningWaypointPathList_owner() -> BasicArrayList* { static std::unique_ptr<BasicArrayList> value(new BasicArrayListD()); return value.get(); }
BasicArrayList* GDWaypointBehavior2::runningWaypointPathList = GDWaypointBehavior2::runningWaypointPathList_owner();

                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::runWaypointPathTask(PathFindingLayerInterface* waypointLayer) -> void{
this->setWaypointPathsList(GDWaypointBehavior2::runningWaypointPathList);
    

                        if(this->waypointPathRunnable->isRunning())
                        
                                    {
                                    


                            throw Exception("Should never be running here");
                    

                                    }
                                
this->waypointPathRunnable->setRunning(true);
    
this->waypointPathRunnable->setUnitLayer(this->associatedAdvancedRTSGameLayer);
    
this->waypointPathRunnable->setTargetLayer(waypointLayer);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->runTaskWithPriority(values...)) { if (auto* widget = dynamic_cast<PathFindingThreadPool*>(receiver)) return widget->PathFindingThreadPool::runTaskWithPriority(values...); return receiver->runTaskWithPriority(values...); }(this->pathFindingThreadPool, this->waypointPathRunnable));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::removeWaypoint(PathFindingLayerInterface* waypointLayer, std::string reason) -> void{
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->removeWaypoint(this->associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
    
this->targetListP->remove(waypointLayer);
    
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->removeWaypointList(this->associatedAdvancedRTSGameLayer, this, this->targetListP);
    

                        if(this->currentTargetLayerInterfaceP == waypointLayer)
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->removeWaypointClear(this->associatedAdvancedRTSGameLayer);
    
this->clearTarget();
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::clearTarget() -> void{
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->clearTarget(this->associatedAdvancedRTSGameLayer);
    
this->setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer::getNullInstance());
    
this->setTrackingWaypoint(false);
    
this->setCurrentTargetDistance(Integer.MAX_VALUE);
    
TrackingEventHandler::getInstance()->fireEvent(this->associatedAdvancedRTSGameLayer->getTrackingEvent());
    
}


    auto GDWaypointBehavior2::isWaypointListEmptyOrOnlyTargets() -> bool{

    BasicArrayList* list = this->targetListP;;
    

                        if(list->size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



        
                        for (
    int32_t index = list->size() -1;index >= 0; index--)
        {

    PathFindingLayerInterface* layerInterface = dynamic_cast<PathFindingLayerInterface*>(list->get(index));;
    

                        if(layerInterface->isWaypointListEmptyOrOnlyTargets())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDWaypointBehavior2::isCloseRange(CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return targetDistance < this->closeRange +layerInterface->getHalfHeight();
}


    auto GDWaypointBehavior2::isInSensorRange(CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return targetDistance < this->sensorRange +layerInterface->getHalfHeight();
}


    auto GDWaypointBehavior2::getCurrentTargetingStateString() -> std::string{

    StringMaker* stringBuffer = new StringMaker();;
    

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    stringBuffer->append(GDWaypointBehavior2::TARGET_LAYER);
    
stringBuffer->append(CommonSeps::getInstance()->SPACE);
    
stringBuffer->append(this->currentTargetLayerInterfaceP->getName());
    
stringBuffer->append(" with");
    
stringBuffer->append(CommonSeps::getInstance()->SPACE);
    
stringBuffer->append(GDWaypointBehavior2::TARGET_DISTANCE);
    
stringBuffer->append(CommonSeps::getInstance()->SPACE);
    
stringBuffer->appendint(this->getCurrentTargetDistance());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuffer);;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer) -> void{

                        if(advancedRTSGameLayer->isDestroyed())
                        
                                    {
                                    


                            throw Exception(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(advancedRTSGameLayer));
                    

                                    }
                                
this->associatedAdvancedRTSGameLayer->getWaypoint2LogHelper()->addWaypointFromUser(this->associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
    
this->targetListP->clear();
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->targetListP, advancedRTSGameLayer));;
    
this->clearTarget();
    
}


GDWaypointBehavior2::BuildingSteeringVisitor::BuildingSteeringVisitor() : positionList(new BasicArrayListD()) {
        }
        
    auto GDWaypointBehavior2::BuildingSteeringVisitor::visit(Object* anyType) -> Object*{

        try {
            
                        if(this->getList()->size() > 0)
                        
                                    {
                                    
    AllBinaryLayer* allbinaryLayer = dynamic_cast<AllBinaryLayer*>(this->getList()->get(int32_t(0)));;
    

    GeographicMapCellPosition* cellPosition = dynamic_cast<GeographicMapCellPosition*>(this->getPositionList()->get(int32_t(0)));;
    

    bool clear = outer->buildingChase(allbinaryLayer, cellPosition);;
    

                        if(clear)
                        
                                    {
                                    this->getList()->clear();
    
this->positionList->clear();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::toObject(NullUtil::getInstance()->NULL_OBJECT);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::toObject(Boolean::FALSE);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::toObject(NullUtil::getInstance()->NULL_OBJECT);

                //: 
} catch(Exception& e) 
            {

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    

    LogUtil* logUtil = LogUtil::getInstance();;
    
logUtil->put(commonStrings->EXCEPTION, this, "visit", &e);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::toObject(NullUtil::getInstance()->NULL_OBJECT);
}

}


    auto GDWaypointBehavior2::BuildingSteeringVisitor::getPositionList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->positionList;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::addBuildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) -> void{

                        if(!this->buildingSteeringVisitor->getList()->contains(allbinaryLayer))
                        
                                    {
                                    this->buildingSteeringVisitor->getList()->add(allbinaryLayer);
    
this->buildingSteeringVisitor->getPositionList()->add(cellPosition);
    

                                    }
                                

                        if(!this->getSteeringVisitorList()->contains(this->buildingSteeringVisitor))
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->getSteeringVisitorList(), this->buildingSteeringVisitor));;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::buildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->associatedAdvancedRTSGameLayer->buildingChase(allbinaryLayer, cellPosition);;
}


    auto GDWaypointBehavior2::getNextUnvisitedPathGeographicMapCellPosition() -> GeographicMapCellPosition*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->nextUnvisitedPathGeographicMapCellPositionP;
}


    auto GDWaypointBehavior2::setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPosition) -> void{
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->setNextUnvisitedPathGeographicMapCellPosition(this->associatedAdvancedRTSGameLayer, this->nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
    
this->nextUnvisitedPathGeographicMapCellPositionP= nextUnvisitedPathGeographicMapCellPosition;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP
