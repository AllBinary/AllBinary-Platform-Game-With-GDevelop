
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/pickup/PickupLayer.h>
#include <org/allbinary/game/layer/weapon/WeaponLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/game/layer/geographic/map/ImageMiniMapLayer.h>
#include <org/allbinary/game/resource/GDGameJ2MEResourceInitialization.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelper.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h>
#include <org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h>
#include <org/allbinary/game/init/GDGameResourceInitialization.h>
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h>
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h>
#include <org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h>
#include <org/allbinary/game/configuration/InGameFeatures.h>
#include <org/allbinary/game/displayable/canvas/BaseGameBehavior.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/KeyFactoryInitializer.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/GDRotationBehavior.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h>
#include <org/allbinary/game/layer/waypoint/GDWaypointBehavior.h>
#include <org/allbinary/game/layout/GDNodeStatsFactory.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/AbeClientInformation.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/CompositeSound.h>
#include <org/allbinary/media/audio/GDGameSounds.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/allbinary/media/graphics/geography/map/drop/AnyRandomDropCellPositionGenerator.h>
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgress.h>
#include <org/allbinary/time/NoTimeDelayHelper.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/form/PrimaryWaypointHelper.h>

      
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>

      
#include <org/allbinary/game/layer/RTSLayerEvent.h>

      
#include <org/allbinary/game/layer/SensorAction.h>

      
#include <org/allbinary/game/layer/SensorActionFactory.h>

      
#include <org/allbinary/game/layer/WaypointBehaviorBase.h>

      
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>

      
#include <org/allbinary/game/layer/unit/UnitWaypointStrings.h>

      
#include <org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/communication/log/ForcedLogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>

      
#include <org/allbinary/logic/util/event/EventStrings.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>

      
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>

      
#include <org/allbinary/time/TimeDelayHelper.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/util/BasicArrayListUtil.h>

      
#include <org/allbinary/util/ImmutableBasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
decltype(GDWaypointBehavior::DEFAULT) GDWaypointBehavior::DEFAULT = new ImmutableBasicArrayList("DefaultAndImmutable", int32_t(0));

GDWaypointBehavior::GDWaypointBehavior(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) : logUtil(LogUtil::getInstance()), unitWaypointStrings(UnitWaypointStrings::getInstance()), sensorAction(SensorActionFactory::getInstance()->ATTACK), lastPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION), currentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION), waypointPathsListP(BasicArrayListUtil::getInstance()->getImmutableInstance()), currentTargetDistance(Integer.MAX_VALUE), currentTargetLayerInterfaceP(CollidableDestroyableDamageableLayer::getNullInstance()), currentTargetGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION), repeatedToLong(new TimeDelayHelper(22000)){
this->associatedAdvancedRTSGameLayer= associatedAdvancedRTSGameLayer;
    
this->completeTimeDelayHelper= new TimeDelayHelper(30000);
    
this->targetListP= new BasicArrayListD();
    
this->possibleTargetList= new BasicArrayListD();
    
this->setWaypointPathsList(GDWaypointBehavior::DEFAULT);
    
this->currentGeographicMapCellHistoryP= new GeographicMapCellHistory();
    
this->FAKE_WAYPOINT_LAYER= fakeWaypoint;
    
}


    auto GDWaypointBehavior::initRange(int32_t weaponRange) -> void{
this->longWeaponRange= weaponRange /2;
    
}


    auto GDWaypointBehavior::onEvent(AllBinaryEventObject* eventObject) -> void{
ForcedLogUtil::log(EventStrings::getInstance()->PERFORMANCE_MESSAGE, this);
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::onWaypointEvent(RTSLayerEvent* event) -> void{

    PathFindingLayerInterface* advancedRTSGameLayer = dynamic_cast<PathFindingLayerInterface*>(event->getRtsLayer());;
    
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->onWaypointEvent(this->associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
    

                        if(this->associatedAdvancedRTSGameLayer->isSelected())
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->addWaypointFromUser(values...)) { if (auto* widget = dynamic_cast<GDWaypointBehavior2*>(receiver)) return widget->GDWaypointBehavior2::addWaypointFromUser(values...); return receiver->addWaypointFromUser(values...); }(this, advancedRTSGameLayer));;
    

                                    }
                                
                             else 
                        if(advancedRTSGameLayer->shouldAddWaypointFromBuilding())
                        
                                    {
                                    this->addWaypointFromBuilding(advancedRTSGameLayer);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::addWaypointFromBuilding(PathFindingLayerInterface* advancedRTSGameLayer) -> void{

                        if((dynamic_cast<const void*>(advancedRTSGameLayer) == dynamic_cast<const void*>(PrimaryWaypointHelper::getInstance()->getWaypointLayer())) || advancedRTSGameLayer->getParentLayer() == this->associatedAdvancedRTSGameLayer->getParentLayer())
                        
                                    {
                                    
                        if(!this->targetListP->contains(advancedRTSGameLayer))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->addWaypointFromBuilding(this->associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
    

                        if(advancedRTSGameLayer->isDestroyed())
                        
                                    {
                                    


                            throw Exception(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(advancedRTSGameLayer));
                    

                                    }
                                
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->targetListP, advancedRTSGameLayer));;
    
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->addWaypointFromBuildingList(this->associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this->targetListP);
    

                                    }
                                

                                    }
                                
}


    auto GDWaypointBehavior::isWaypointListEmptyOrOnlyTargets() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::insertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) -> bool{

                        if(this->canInsertWaypoint(index, rtsLayer))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->insertWaypoint(this->associatedAdvancedRTSGameLayer, index, rtsLayer, this->getName());
    

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isDestroyed(values...)) { if (auto* widget = dynamic_cast<GDGameLayer*>(receiver)) return widget->GDGameLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<PickupLayer*>(receiver)) return widget->PickupLayer::isDestroyed(values...); if (auto* widget = dynamic_cast<WeaponLayer*>(receiver)) return widget->WeaponLayer::isDestroyed(values...); return receiver->isDestroyed(values...); }(rtsLayer)))
                        
                                    {
                                    


                            throw Exception(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(rtsLayer));
                    

                                    }
                                
([](auto* receiver, auto&&... values) -> decltype(receiver->addAt(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::addAt(values...); return receiver->addAt(values...); }(this->targetListP, index, rtsLayer));;
    
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->insertWaypointList(this->associatedAdvancedRTSGameLayer, index, rtsLayer, this->getName(), this->targetListP);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDWaypointBehavior::move() -> void{

                        if(this->isMoving())
                        
                                    {
                                    this->setMovingFromStopped(false);
    

                                    }
                                
                        else {
                            this->setMovingFromStopped(true);
    

                        }
                            
this->setMoving(false);
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::setRandomGeographicMapCellHistory(BasicArrayList* pathsList) -> void{

                        if((dynamic_cast<const void*>(pathsList) == dynamic_cast<const void*>(BasicArrayListUtil::getInstance()->getImmutableInstance())))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->setRandomGeographicMapCellHistory(this->associatedAdvancedRTSGameLayer);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = pathsList->size();;
    
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->setRandomGeographicMapCellHistoryList(this->associatedAdvancedRTSGameLayer, pathsList);
    

                        if(size > 0)
                        
                                    {
                                    
    BasicArrayList* geographicMapCellPositionBasicArrayList = dynamic_cast<BasicArrayList*>(BasicArrayListUtil::getInstance()->getRandom(pathsList));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setGeographicMapCellHistoryPath(values...)) { if (auto* widget = dynamic_cast<GDWaypointBehavior2*>(receiver)) return widget->GDWaypointBehavior2::setGeographicMapCellHistoryPath(values...); return receiver->setGeographicMapCellHistoryPath(values...); }(this, geographicMapCellPositionBasicArrayList));;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList) -> void{
this->lastPathGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    

                        if(this->associatedAdvancedRTSGameLayer->isShowMoreCaptionStates())
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getCaptionAnimationHelper()->update(this->unitWaypointStrings->PATHING, BasicColorFactory::getInstance()->GREEN);
    

                                    }
                                
this->currentGeographicMapCellHistoryP->init();
    
this->associatedAdvancedRTSGameLayer->init(this->currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
    
this->setTrackingWaypoint(true);
    
this->getCompleteTimeDelayHelper()->setStartTimeTNT();
    
}


    auto GDWaypointBehavior::canInsertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) -> bool{

                        if(this->targetListP->size() > 4)
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(this->targetListP->contains(rtsLayer))
                        
                                    {
                                    
                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::addBuildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::moveAwayFromBuilding(PathFindingLayerInterface* buildingLayer) -> void{

    GeographicMapCellPosition* geographicMapCellPosition = this->associatedAdvancedRTSGameLayer->getCurrentGeographicMapCellPosition();;
    

                        if((dynamic_cast<const void*>(geographicMapCellPosition) == dynamic_cast<const void*>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    BasicArrayList* list = buildingLayer->getGeographicMapCellPositionArea()->getOccupyingGeographicMapCellPositionList();;
    

                        if(list->contains(geographicMapCellPosition))
                        
                                    {
                                    
                        if(this->insertWaypoint(int32_t(0), this->FAKE_WAYPOINT_LAYER))
                        
                                    {
                                    this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->moveAwayFromBuilding(this->associatedAdvancedRTSGameLayer);
    
this->setCurrentTargetLayerInterface(dynamic_cast<CollidableDestroyableDamageableLayer*>(this->FAKE_WAYPOINT_LAYER));
    

    BasicArrayList* pathsList = buildingLayer->getMoveOutOfBuildAreaPath(geographicMapCellPosition);;
    
this->associatedAdvancedRTSGameLayer->setClosestGeographicMapCellHistory(pathsList);
    

                                    }
                                

                                    }
                                
}


    auto GDWaypointBehavior::needToMove() -> bool{
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->needToMove(this->associatedAdvancedRTSGameLayer, this);
    

                        if(this->isTrackingWaypoint() || this->sensorAction == SensorActionFactory::getInstance()->EVADE || ((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())) && this->getCurrentTargetDistance() >= this->longWeaponRange +this->currentTargetLayerInterfaceP->getHalfHeight()))
                        
                                    {
                                    this->repeatedToLong->setStartTimeTNT();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(([](auto* receiver, auto&&... values) -> decltype(receiver->isTimeTNT(values...)) { if (auto* widget = dynamic_cast<NoTimeDelayHelper*>(receiver)) return widget->NoTimeDelayHelper::isTimeTNT(values...); return receiver->isTimeTNT(values...); }(this->repeatedToLong)))
                        
                                    {
                                    
    std::string message = JavaString::valueOf("Repeating too long: ") +JavaString::valueOf(this->getMovementLogicAsString());;
    
ForcedLogUtil::log(message, this->associatedAdvancedRTSGameLayer);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDWaypointBehavior::getMovementLogicAsString() -> std::string{

    StringMaker* stringBuffer = new StringMaker();;
    
stringBuffer->append("isTrackingWaypoint: ");
    
stringBuffer->appendboolean(this->isTrackingWaypoint());
    
stringBuffer->append(" sensorAction: ");
    
stringBuffer->append(this->sensorAction->name);
    
stringBuffer->append(" getCurrentTargetLayerInterface: ");
    
stringBuffer->append(StringUtil::getInstance()->toString(this->currentTargetLayerInterfaceP));
    

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    stringBuffer->append(" Target Range: ");
    
stringBuffer->appendint(this->getCurrentTargetDistance());
    
stringBuffer->append(" >= ");
    
stringBuffer->appendint(this->longWeaponRange +this->currentTargetLayerInterfaceP->getHalfHeight());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(stringBuffer);;
}


    auto GDWaypointBehavior::isMovingFromStopped() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->movingFromStopped;
}


    auto GDWaypointBehavior::setMovingFromStopped(bool movingFromStopped) -> void{
this->movingFromStopped= movingFromStopped;
    
}


    auto GDWaypointBehavior::setWaypointPathsList(BasicArrayList* waypointPathsList) -> void{
this->waypointPathsListP= waypointPathsList;
    
}


    auto GDWaypointBehavior::getWaypointPathsList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->waypointPathsListP;
}


    auto GDWaypointBehavior::isMoving() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->moving;
}


    auto GDWaypointBehavior::setMoving(bool moving) -> void{
this->moving= moving;
    
}


    auto GDWaypointBehavior::isTrackingWaypoint() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->trackingWaypoint;
}


    auto GDWaypointBehavior::getPossibleTargetList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->possibleTargetList;
}


    auto GDWaypointBehavior::setLastPathGeographicMapCellPosition(GeographicMapCellPosition* lastPathGeographicMapCellPosition) -> void{
this->lastPathGeographicMapCellPosition= lastPathGeographicMapCellPosition;
    
}


    auto GDWaypointBehavior::getLastPathGeographicMapCellPosition() -> GeographicMapCellPosition*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->lastPathGeographicMapCellPosition;
}


    auto GDWaypointBehavior::setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition* currentPathGeographicMapCellPosition) -> void{
this->associatedAdvancedRTSGameLayer->getWaypointLogHelper()->setCurrentPathGeographicMapCellPosition(this->associatedAdvancedRTSGameLayer, this->currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition);
    
this->currentPathGeographicMapCellPosition= currentPathGeographicMapCellPosition;
    
}


    auto GDWaypointBehavior::getCurrentPathGeographicMapCellPosition() -> GeographicMapCellPosition*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentPathGeographicMapCellPosition;
}


    auto GDWaypointBehavior::setSensorAction(SensorAction* sensorAction) -> void{
this->sensorAction= sensorAction;
    
}


    auto GDWaypointBehavior::getSensorAction() -> SensorAction*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->sensorAction;
}


    auto GDWaypointBehavior::getTargetList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->targetListP;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer* currentTargetLayerInterface) -> void{
this->currentTargetLayerInterfaceP= currentTargetLayerInterface;
    

                        if((dynamic_cast<const void*>(this->currentTargetLayerInterfaceP) != dynamic_cast<const void*>(CollidableDestroyableDamageableLayer::getNullInstance())))
                        
                                    {
                                    this->currentTargetGeographicMapCellPosition= (dynamic_cast<PathFindingLayerInterface*>(this->currentTargetLayerInterfaceP))->getCurrentGeographicMapCellPosition();
    

                                    }
                                
                        else {
                            this->currentTargetGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    

                        }
                            
}


    auto GDWaypointBehavior::getCurrentTargetLayerInterface() -> CollidableDestroyableDamageableLayer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentTargetLayerInterfaceP;
}


    auto GDWaypointBehavior::setCurrentTargetDistance(int32_t currentTargetDistance) -> void{
this->currentTargetDistance= currentTargetDistance;
    
}


    auto GDWaypointBehavior::getCurrentTargetDistance() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentTargetDistance;
}


    auto GDWaypointBehavior::getCompleteTimeDelayHelper() -> TimeDelayHelper*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->completeTimeDelayHelper;
}


    auto GDWaypointBehavior::getCurrentGeographicMapCellHistory() -> GeographicMapCellHistory*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->currentGeographicMapCellHistoryP;
}


    auto GDWaypointBehavior::setTrackingWaypoint(bool trackingWaypoint) -> void{
this->trackingWaypoint= trackingWaypoint;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP
