
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/waypoint/GDWaypointBehavior.h"
        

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
        

GDWaypointBehavior::GDWaypointBehavior(JavaBlank javaBlank) : WaypointBehaviorBase(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDWaypointBehavior::DEFAULT) GDWaypointBehavior::DEFAULT = (JavaTemps(), JavaNew<ImmutableBasicArrayList>(javaOrdered("DefaultAndImmutable"), int32_t(0)).get());

GDWaypointBehavior::GDWaypointBehavior(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) : GDWaypointBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(associatedAdvancedRTSGameLayer, fakeWaypoint));
        }
        
auto GDWaypointBehavior::javaConstruct(PathFindingLayerInterface* associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) -> void
            {
        (JavaTemps(), JavaSuper<WaypointBehaviorBase>{this});
        (JavaTemps(), this->javaFields());
this->associatedAdvancedRTSGameLayer= associatedAdvancedRTSGameLayer;
    
(JavaTemps(), this->completeTimeDelayHelper= javaFresh(JavaNew<TimeDelayHelper>(30000).get()));
    
(JavaTemps(), this->targetListP= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->possibleTargetList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->setWaypointPathsList(javaRaw(GDWaypointBehavior::DEFAULT)));
    
(JavaTemps(), this->currentGeographicMapCellHistoryP= javaFresh(JavaNew<GeographicMapCellHistory>().get()));
    
this->FAKE_WAYPOINT_LAYER= fakeWaypoint;
    
}


    auto GDWaypointBehavior::initRange(int32_t weaponRange) -> void{
this->longWeaponRange= weaponRange /2;
    
}


    auto GDWaypointBehavior::onEvent(AllBinaryEventObject* eventObject) -> void{
(JavaTemps(), ForcedLogUtil::log(JavaTemps().keep(javaHere(JavaTemps().keep(EventStrings::getInstance()))->PERFORMANCE_MESSAGE), this));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::onWaypointEvent(RTSLayerEvent* event) -> void{

    JavaFin<PathFindingLayerInterface*> advancedRTSGameLayer = (JavaTemps(), javaFresh(javaCast<PathFindingLayerInterface*>(JavaTemps().keep(javaHere(event)->getRtsLayer()))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->onWaypointEvent(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(advancedRTSGameLayer)));
    

                        if((JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->isSelected()))
                        
                                    {
                                    (JavaTemps(), this->addWaypointFromUser(javaRaw(advancedRTSGameLayer)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(advancedRTSGameLayer)->shouldAddWaypointFromBuilding()))
                        
                                    {
                                    (JavaTemps(), this->addWaypointFromBuilding(javaRaw(advancedRTSGameLayer)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::addWaypointFromBuilding(PathFindingLayerInterface* advancedRTSGameLayer) -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(advancedRTSGameLayer)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(PrimaryWaypointHelper::getInstance()))->getWaypointLayer()))) || javaHere(advancedRTSGameLayer)->getParentLayer() == javaHere(this->associatedAdvancedRTSGameLayer)->getParentLayer()))
                        
                                    {
                                    
                        if((JavaTemps(), !javaHere(this->targetListP)->contains(javaRaw(advancedRTSGameLayer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->addWaypointFromBuilding(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(advancedRTSGameLayer)));
    

                        if((JavaTemps(), javaHere(advancedRTSGameLayer)->isDestroyed()))
                        
                                    {
                                    throw (JavaTemps(), Exception(JavaTemps().keep(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(javaRaw(advancedRTSGameLayer)))));

                                    }
                                
(JavaTemps(), javaHere(this->targetListP)->add(javaRaw(advancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->addWaypointFromBuildingList(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(advancedRTSGameLayer), javaRaw(this->targetListP)));
    

                                    }
                                

                                    }
                                
}


    auto GDWaypointBehavior::isWaypointListEmptyOrOnlyTargets() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::insertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) -> bool{

                        if((JavaTemps(), this->canInsertWaypoint(index, rtsLayer)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->insertWaypoint(javaRaw(this->associatedAdvancedRTSGameLayer), index, rtsLayer, JavaTemps().keep(this->getName())));
    

                        if((JavaTemps(), javaHere(rtsLayer)->isDestroyed()))
                        
                                    {
                                    throw (JavaTemps(), Exception(JavaTemps().keep(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(rtsLayer))));

                                    }
                                
(JavaTemps(), javaHere(this->targetListP)->addAt(index, rtsLayer));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->insertWaypointList(javaRaw(this->associatedAdvancedRTSGameLayer), index, rtsLayer, JavaTemps().keep(this->getName()), javaRaw(this->targetListP)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDWaypointBehavior::move() -> void{

                        if((JavaTemps(), this->isMoving()))
                        
                                    {
                                    (JavaTemps(), this->setMovingFromStopped(false));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->setMovingFromStopped(true));
    

                        }
                            
(JavaTemps(), this->setMoving(false));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::setRandomGeographicMapCellHistory(BasicArrayList* pathsList) -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(pathsList)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance())))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->setRandomGeographicMapCellHistory(javaRaw(this->associatedAdvancedRTSGameLayer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t size = (JavaTemps(), javaHere(pathsList)->size());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->setRandomGeographicMapCellHistoryList(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(pathsList)));
    

                        if(size > 0)
                        
                                    {
                                    
    JavaFin<BasicArrayList*> geographicMapCellPositionBasicArrayList = (JavaTemps(), javaFresh(javaCast<BasicArrayList*>(JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getRandom(javaRaw(pathsList))))));;
    
(JavaTemps(), this->setGeographicMapCellHistoryPath(javaRaw(geographicMapCellPositionBasicArrayList)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior::setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList) -> void{
this->lastPathGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    

                        if((JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->isShowMoreCaptionStates()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->PATHING), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN)));
    

                                    }
                                
(JavaTemps(), javaHere(this->currentGeographicMapCellHistoryP)->init());
    
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->init(javaRaw(this->currentGeographicMapCellHistoryP), javaRaw(geographicMapCellPositionBasicArrayList)));
    
(JavaTemps(), this->setTrackingWaypoint(true));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->getCompleteTimeDelayHelper()))->setStartTimeTNT());
    
}


    auto GDWaypointBehavior::canInsertWaypoint(int32_t index, CollidableDestroyableDamageableLayer* rtsLayer) -> bool{

                        if((JavaTemps(), javaHere(this->targetListP)->size() > 4))
                        
                                    {
                                    
                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->targetListP)->contains(rtsLayer)))
                        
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

    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(this->associatedAdvancedRTSGameLayer)->getCurrentGeographicMapCellPosition()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(buildingLayer)->getGeographicMapCellPositionArea()))->getOccupyingGeographicMapCellPositionList()));;
    

                        if((JavaTemps(), list->contains(javaRaw(geographicMapCellPosition))))
                        
                                    {
                                    
                        if((JavaTemps(), this->insertWaypoint(int32_t(0), javaRaw(this->FAKE_WAYPOINT_LAYER))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->moveAwayFromBuilding(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), this->setCurrentTargetLayerInterface(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(this->FAKE_WAYPOINT_LAYER)))));
    

    JavaFin<BasicArrayList*> pathsList = (JavaTemps(), javaFresh(javaHere(buildingLayer)->getMoveOutOfBuildAreaPath(javaRaw(geographicMapCellPosition))));;
    
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->setClosestGeographicMapCellHistory(javaRaw(pathsList)));
    

                                    }
                                

                                    }
                                
}


    auto GDWaypointBehavior::needToMove() -> bool{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->needToMove(javaRaw(this->associatedAdvancedRTSGameLayer), this));
    

                        if((JavaTemps(), this->isTrackingWaypoint() || this->sensorAction == javaHere(JavaTemps().keep(SensorActionFactory::getInstance()))->EVADE || ((dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance()))) && this->getCurrentTargetDistance() >= this->longWeaponRange +javaHere(this->currentTargetLayerInterfaceP)->getHalfHeight())))
                        
                                    {
                                    (JavaTemps(), javaHere(this->repeatedToLong)->setStartTimeTNT());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), javaHere(this->repeatedToLong)->isTimeTNT()))
                        
                                    {
                                    
    std::string message = (JavaTemps(), JavaString::valueOf("Repeating too long: ") +JavaString::valueOf(JavaTemps().keep(this->getMovementLogicAsString())));;
    
(JavaTemps(), ForcedLogUtil::log(message, javaRaw(this->associatedAdvancedRTSGameLayer)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDWaypointBehavior::getMovementLogicAsString() -> std::string{

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    
(JavaTemps(), stringBuffer->append("isTrackingWaypoint: "));
    
(JavaTemps(), stringBuffer->appendboolean(JavaTemps().keep(this->isTrackingWaypoint())));
    
(JavaTemps(), stringBuffer->append(" sensorAction: "));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(this->sensorAction)->name)));
    
(JavaTemps(), stringBuffer->append(" getCurrentTargetLayerInterface: "));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->toString(javaRaw(this->currentTargetLayerInterfaceP)))));
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    (JavaTemps(), stringBuffer->append(" Target Range: "));
    
(JavaTemps(), stringBuffer->appendint(JavaTemps().keep(this->getCurrentTargetDistance())));
    
(JavaTemps(), stringBuffer->append(" >= "));
    
(JavaTemps(), stringBuffer->appendint(JavaTemps().keep(this->longWeaponRange +javaHere(this->currentTargetLayerInterfaceP)->getHalfHeight())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(stringBuffer)));;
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
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->setCurrentPathGeographicMapCellPosition(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(this->currentPathGeographicMapCellPosition), currentPathGeographicMapCellPosition));
    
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
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    (JavaTemps(), this->currentTargetGeographicMapCellPosition= javaFresh(javaHere(JavaTemps().keep((javaCast<PathFindingLayerInterface*>(javaRaw(this->currentTargetLayerInterfaceP)))))->getCurrentGeographicMapCellPosition()));
    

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


    auto GDWaypointBehavior::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->unitWaypointStrings= javaFresh(UnitWaypointStrings::getInstance()));
    
this->longWeaponRange= 0;
    
(JavaTemps(), this->sensorAction= javaFresh(javaHere(JavaTemps().keep(SensorActionFactory::getInstance()))->ATTACK));
    
this->lastPathGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
this->currentPathGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
this->moving= false;
    
this->movingFromStopped= false;
    
(JavaTemps(), this->waypointPathsListP= javaFresh(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance()));
    
this->currentTargetDistance= Integer.MAX_VALUE;
    
(JavaTemps(), this->currentTargetLayerInterfaceP= javaFresh(CollidableDestroyableDamageableLayer::getNullInstance()));
    
this->currentTargetGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
(JavaTemps(), this->repeatedToLong= javaFresh(JavaNew<TimeDelayHelper>(22000).get()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR_CPP
