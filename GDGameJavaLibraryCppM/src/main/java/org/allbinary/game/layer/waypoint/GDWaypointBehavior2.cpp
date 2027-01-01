
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP
        #define ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/waypoint/GDWaypointBehavior2.h"
        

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


GDWaypointBehavior2::GDWaypointBehavior2(JavaBlank javaBlank) : GDWaypointBehavior(javaBlank) {
            (void) javaBlank;
        }

        
GDWaypointBehavior2::GDWaypointBehavior2(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) : GDWaypointBehavior2(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(ownerAdvancedRTSGameLayer, fakeWaypoint));
        }
        
auto GDWaypointBehavior2::javaConstruct(PathFindingLayerInterface* ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer* fakeWaypoint) -> void
            {
        (JavaTemps(), JavaSuper<GDWaypointBehavior>{this, ownerAdvancedRTSGameLayer, fakeWaypoint});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
(JavaTemps(), this->progressTimeDelayHelper= javaFresh(JavaNew<TimeDelayHelper>(5000).get()));
    
(JavaTemps(), this->wanderPathsList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->waypointPathRunnable= javaFresh(JavaNew<WaypointPathRunnable>().get()));
    
}


    auto GDWaypointBehavior2::initRange(int32_t weaponRange) -> void{
(JavaTemps(), GDWaypointBehavior::initRange(weaponRange));
    
this->closeRange= weaponRange;
    
this->sensorRange= weaponRange *4;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->initRange(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(this->closeRange), javaRaw(this->sensorRange)));
    
}


    auto GDWaypointBehavior2::isRunning() -> bool{

                        if((JavaTemps(), javaHere(this->waypointPathRunnable)->isRunning()))
                        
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
                                

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance()))) && javaHere(JavaTemps().keep(this->getCurrentGeographicMapCellHistory()))->getTotalVisited() > javaHere(JavaTemps().keep(this->getCurrentGeographicMapCellHistory()))->getTotalNotVisited()))
                        
                                    {
                                    (JavaTemps(), this->updatePathOnTargetMove(JavaTemps().keep(javaHere(this->unitWaypointStrings)->VISITED_MOST_OF_THE_PATH)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(this->waypointPathRunnable)->isRunning()))
                        
                                    {
                                    
                        if(this->waypointPathsListP != GDWaypointBehavior2::runningWaypointPathList)
                        
                                    {
                                    (JavaTemps(), javaHere(this->waypointPathRunnable)->setRunning(false));
    

                        if(this->waitingOnTargetPath)
                        
                                    {
                                    (JavaTemps(), this->setTargetPath());
    

                                    }
                                
                             else 
                        if(this->waitingOnWaypointPath)
                        
                                    {
                                    (JavaTemps(), this->setWaypointPath(JavaTemps().keep(javaHere(this->waypointPathRunnable)->getTargetLayer())));
    

                                    }
                                
                        else {
                            throw (JavaTemps(), Exception("Should not happen"));

                        }
                            

                                    }
                                
                        else {
                            (JavaTemps(), this->updatePathOnTargetMove(JavaTemps().keep(javaHere(this->unitWaypointStrings)->RETURNING_AS_WAYPOINT_PATH_LIST)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                                    }
                                
(JavaTemps(), this->processTargetList());
    

                        if((JavaTemps(), !javaHere(this->waypointPathRunnable)->isRunning()))
                        
                                    {
                                    (JavaTemps(), this->processWaypoint());
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                        if((JavaTemps(), !javaHere(this->waypointPathRunnable)->isRunning()))
                        
                                    {
                                    (JavaTemps(), this->processTargeting());
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            

                        if((JavaTemps(), !javaHere(this->waypointPathRunnable)->isRunning()))
                        
                                    {
                                    (JavaTemps(), this->teleportIfNoProgress());
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::onEnemyMovement(PathFindingLayerInterface* layerInterface) -> void{

    int32_t anotherTargetDistance = (JavaTemps(), javaHere(this->layerDistanceUtil)->getDistance(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(this->associatedAdvancedRTSGameLayer))), JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(layerInterface)))));;
    

                        if(layerInterface == this->currentTargetLayerInterfaceP)
                        
                                    {
                                    (JavaTemps(), this->setCurrentTargetDistance(anotherTargetDistance));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->processPossibleTarget(javaRaw(layerInterface), anotherTargetDistance));
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processPossibleTarget(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) -> void{

    bool isShorterThanCurrentTargetDistance = (JavaTemps(), this->getCurrentTargetDistance() > anotherTargetDistance);;
    

    bool isCurrentTargetDestroyed = (JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance()))) && javaHere(this->currentTargetLayerInterfaceP)->isDestroyed());;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processPossibleTarget(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(layerInterface), anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed));
    

                        if((JavaTemps(), this->isWaypointListEmptyOrOnlyTargets() && this->isInSensorRange(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(layerInterface))), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processSetTarget(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(layerInterface), anotherTargetDistance));
    
(JavaTemps(), this->setTargetWithDistance(javaRaw(layerInterface), anotherTargetDistance));
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->isCloseRange(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(layerInterface))), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processPossibleTargetCloser(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(layerInterface), anotherTargetDistance));
    
(JavaTemps(), this->setTargetWithDistance(javaRaw(layerInterface), anotherTargetDistance));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::teleportIfNoProgress() -> void{

                        if((JavaTemps(), this->isTrackingWaypoint()))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->progressTimeDelayHelper)->isTimeTNT() && this->nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                        
                                    {
                                    (JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->teleportTo(javaRaw(this->nextUnvisitedPathGeographicMapCellPositionP)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(JavaTemps().keep(this->getCompleteTimeDelayHelper()))->isTimeTNT()))
                        
                                    {
                                    
    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(javaCast<GeographicMapCellPosition*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->currentGeographicMapCellHistoryP)->getTracked()))->get(JavaTemps().keep(javaHere(this->currentGeographicMapCellHistoryP)->getSize() -1))))));;
    
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->teleportTo(javaRaw(geographicMapCellPosition)));
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::updatePathOnTargetMove(std::string reason) -> void{

    JavaFin<CollidableDestroyableDamageableLayer*> currentTargetLayerInterface = this->currentTargetLayerInterfaceP;;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(currentTargetLayerInterface)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    
    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((javaCast<PathFindingLayerInterface*>(javaRaw(currentTargetLayerInterface)))))->getCurrentGeographicMapCellPosition()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->currentTargetGeographicMapCellPosition != geographicMapCellPosition)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->targetMovedSoRetarget(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), this->setWaypointPathsList(javaRaw(GDWaypointBehavior::DEFAULT)));
    
(JavaTemps(), this->setTarget(JavaTemps().keep(javaCast<PathFindingLayerInterface*>(javaRaw(currentTargetLayerInterface)))));
    

                                    }
                                
                        else {
                            
                        }
                            

                                    }
                                
                        else {
                            throw (JavaTemps(), RuntimeException());

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTarget(PathFindingLayerInterface* layerInterface) -> void{

    int32_t anotherTargetDistance = (JavaTemps(), javaHere(this->layerDistanceUtil)->getDistance(JavaTemps().keep(javaCast<AllBinaryLayer*>(javaRaw(this->associatedAdvancedRTSGameLayer))), JavaTemps().keep(javaCast<AllBinaryLayer*>(javaRaw(layerInterface)))));;
    
(JavaTemps(), this->setTargetWithDistance(javaRaw(layerInterface), anotherTargetDistance));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTargetWithDistance(PathFindingLayerInterface* layerInterface, int32_t anotherTargetDistance) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->setTarget(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(layerInterface), anotherTargetDistance));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->TARGET), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN)));
    
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->setLoad(int32_t(0)));
    
(JavaTemps(), this->setCurrentTargetDistance(anotherTargetDistance));
    
(JavaTemps(), this->setCurrentTargetLayerInterface(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(layerInterface)))));
    
(JavaTemps(), this->setTrackingWaypoint(false));
    
(JavaTemps(), javaHere(this->targetListP)->clear());
    

                        if((JavaTemps(), !this->isCloseRange(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(layerInterface))), anotherTargetDistance) && this->canInsertWaypoint(int32_t(0), javaRaw(this->currentTargetLayerInterfaceP))))
                        
                                    {
                                    
    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(this->associatedAdvancedRTSGameLayer)->getCurrentGeographicMapCellPosition()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<PathFindingLayerInterface*> pathFindingLayerInterface = (JavaTemps(), javaFresh((javaCast<PathFindingLayerInterface*>(javaRaw(this->currentTargetLayerInterfaceP)))));;
    

    JavaFin<WaypointBase*> waypoint = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(pathFindingLayerInterface->getWaypointBehavior()))->getWaypoint()));;
    

    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(waypoint->getPathsListFromCacheOnly(javaRaw(geographicMapCellPosition))));;
    
(JavaTemps(), this->setWaypointPathsList(javaRaw(list)));
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->waypointPathsListP)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance())))))
                        
                                    {
                                    this->targetWithoutCachedPathLayerInterface= this->currentTargetLayerInterfaceP;
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->waypointPathsListP)->size() != 0))
                        
                                    {
                                    (JavaTemps(), this->setTargetPath());
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setTargetPath() -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->currentTargetLayerInterfaceP)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->setTargetPath(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->KILL), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->ORANGE)));
    
(JavaTemps(), this->clearTarget());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(this->waypointPathRunnable)->getTargetLayer())))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->setTargetPathIgnoreNewPath(javaRaw(this->associatedAdvancedRTSGameLayer), this));
    
(JavaTemps(), this->insertWaypoint(int32_t(0), javaRaw(this->currentTargetLayerInterfaceP)));
    
(JavaTemps(), this->setRandomGeographicMapCellHistory(javaRaw(this->waypointPathsListP)));
    

                                    }
                                

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setGeographicMapCellHistoryPath(BasicArrayList* geographicMapCellPositionBasicArrayList) -> void{
(JavaTemps(), this->setCurrentPathGeographicMapCellPosition(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    
(JavaTemps(), this->setNextUnvisitedPathGeographicMapCellPosition(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)));
    
(JavaTemps(), GDWaypointBehavior::setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processWaypoint() -> void{

    int32_t size = (JavaTemps(), javaHere(this->targetListP)->size());;
    

                        if(size > 0)
                        
                                    {
                                    
    JavaFin<PathFindingLayerInterface*> targetLayer = (JavaTemps(), javaFresh(javaCast<PathFindingLayerInterface*>(JavaTemps().keep(javaHere(this->targetListP)->get(int32_t(0))))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processWaypoint(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(targetLayer), size));
    

                        if((JavaTemps(), targetLayer->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->WAYPOINT_DESTROYED_SHORT), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->YELLOW)));
    
(JavaTemps(), this->removeWaypoint(javaRaw(targetLayer), JavaTemps().keep(javaHere(this->unitWaypointStrings)->WAYPOINT_DESTROYED)));
    

                                    }
                                
                        else {
                            
    JavaFin<GeographicMapCellPosition*> geographicMapCellPosition = (JavaTemps(), javaFresh(javaHere(this->associatedAdvancedRTSGameLayer)->getCurrentGeographicMapCellPosition()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) == dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->isTrackingWaypoint()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processWaypointTracked(javaRaw(this->associatedAdvancedRTSGameLayer), this));
    

                        if((JavaTemps(), this->visitIfAtMidPoint(javaRaw(geographicMapCellPosition))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processWaypointTrackedVisit(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(geographicMapCellPosition)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(this->currentGeographicMapCellHistoryP)->isAllVisited2() && (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    
    JavaFin<PathFindingLayerInterface*> oldWaypointLayer = (JavaTemps(), javaFresh(javaCast<PathFindingLayerInterface*>(javaRaw(this->currentTargetLayerInterfaceP))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(oldWaypointLayer->getWaypointBehavior()))->getWaypoint()))->visit(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->ALL_VISITED_SHORT), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN)));
    
(JavaTemps(), this->updatePathOnTargetMove(JavaTemps().keep(javaHere(this->unitWaypointStrings)->_ALL_VISITED_SHORT)));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) == dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance()))) || this->waypointOverridesAttacking))
                        
                                    {
                                    
    JavaFin<BasicArrayList*> list = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(targetLayer->getWaypointBehavior()))->getWaypoint()))->getPathsListFromCacheOnly(javaRaw(geographicMapCellPosition))));;
    
(JavaTemps(), this->setWaypointPathsList(javaRaw(list)));
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->waypointPathsListP)) == dynamic_cast<const void*>(JavaTemps().keep(javaHere(JavaTemps().keep(BasicArrayListUtil::getInstance()))->getImmutableInstance())))))
                        
                                    {
                                    this->waitingOnWaypointPath= true;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->THINKING), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN)));
    
(JavaTemps(), this->runWaypointPathTask(javaRaw(targetLayer)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->setWaypointPath(javaRaw(targetLayer)));
    

                                    }
                                

                        }
                            

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::wander() -> void{

                        if((JavaTemps(), javaHere(this->currentGeographicMapCellHistoryP)->isAllVisited2()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->wander(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->WANDERING), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->RED)));
    
(JavaTemps(), javaHere(this->wanderPathsList)->clear());
    
(JavaTemps(), javaHere(this->wanderPathsList)->add(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getSurroundingGeographicMapCellPositionList())));
    
(JavaTemps(), this->setRandomGeographicMapCellHistory(javaRaw(this->wanderPathsList)));
    

                                    }
                                
(JavaTemps(), this->visitIfAtMidPoint(JavaTemps().keep(this->getCurrentPathGeographicMapCellPosition())));
    
(JavaTemps(), this->updateCurrentPathGeographicMapCellPosition());
    
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->trackTo(JavaTemps().keep(javaHere(this->unitWaypointStrings)->NEXT_PATH_NODE)));
    
}


    auto GDWaypointBehavior2::visitIfAtMidPoint(GeographicMapCellPosition* geographicMapCellPosition) -> bool{

    JavaFin<CollidableDestroyableDamageableLayer*> unitLayer = (JavaTemps(), javaFresh(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(this->associatedAdvancedRTSGameLayer))));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(geographicMapCellPosition)) != dynamic_cast<const void*>(javaRaw(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) && this->nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition))
                        
                                    {
                                    
    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(geographicMapCellPosition)->getMidPoint()));;
    

    JavaFin<GPoint*> afterNextPoint = (JavaTemps(), javaFresh(javaHere(this->afterNextUnvisitedPathGeographicMapCellPosition)->getMidPoint()));;
    

    bool beyondMidPoint = true;;
    

                        if((JavaTemps(), javaHere(geographicMapCellPosition)->getColumn() == javaHere(this->afterNextUnvisitedPathGeographicMapCellPosition)->getColumn()))
                        
                                    {
                                    
                                    }
                                
                             else 
                        if((JavaTemps(), point->getX() < afterNextPoint->getX()))
                        
                                    {
                                    
                        if((JavaTemps(), unitLayer->getXP() +unitLayer->getHalfWidth() < point->getX()))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if((JavaTemps(), unitLayer->getXP() +unitLayer->getHalfWidth() > point->getX()))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                        }
                            

                        if((JavaTemps(), javaHere(geographicMapCellPosition)->getRow() == javaHere(this->afterNextUnvisitedPathGeographicMapCellPosition)->getRow()))
                        
                                    {
                                    
                                    }
                                
                             else 
                        if((JavaTemps(), point->getY() < afterNextPoint->getY()))
                        
                                    {
                                    
                        if((JavaTemps(), unitLayer->getYP() +unitLayer->getHalfHeight() < point->getY()))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                                    }
                                
                        else {
                            
                        if((JavaTemps(), unitLayer->getYP() +unitLayer->getHalfHeight() > point->getY()))
                        
                                    {
                                    beyondMidPoint= false;
    

                                    }
                                

                        }
                            

                        if(beyondMidPoint)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->currentGeographicMapCellHistoryP)->visit(javaRaw(geographicMapCellPosition)));;

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processTargetList() -> void{



        
                        for (
    int32_t index = (JavaTemps(), javaHere(JavaTemps().keep(this->getPossibleTargetList()))->size() -1);index >= 0; index--)
        {

    JavaFin<PathFindingLayerInterface*> layerInterface = (JavaTemps(), javaFresh(javaCast<PathFindingLayerInterface*>(JavaTemps().keep(javaHere(JavaTemps().keep(this->getPossibleTargetList()))->get(index)))));;
    

                        if((JavaTemps(), javaHere(layerInterface)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->getPossibleTargetList()))->remove(javaRaw(layerInterface)));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->onEnemyMovement(javaRaw(layerInterface)));
    

                        }
                            
}


                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->targetWithoutCachedPathLayerInterface)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    this->waitingOnTargetPath= true;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->THINKING_ABOUT_TARGET), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->GREEN)));
    
(JavaTemps(), this->runWaypointPathTask(JavaTemps().keep(javaCast<PathFindingLayerInterface*>(javaRaw(this->currentTargetLayerInterfaceP)))));
    
(JavaTemps(), this->targetWithoutCachedPathLayerInterface= javaFresh(CollidableDestroyableDamageableLayer::getNullInstance()));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(this->getPossibleTargetList()))->clear());
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::processTargeting() -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance()))) && (this->isInSensorRange(javaRaw(this->currentTargetLayerInterfaceP), JavaTemps().keep(this->getCurrentTargetDistance())) || this->isTrackingWaypoint() || this->targetWithoutSensors)))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(this->currentTargetLayerInterfaceP)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->targetDestroyed(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->KILL), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->ORANGE)));
    
(JavaTemps(), this->clearTarget());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t dx = 0;;
    

    int32_t dy = 0;;
    

    JavaFin<CollidableDestroyableDamageableLayer*> associatedAdvancedRTSGameLayer2 = (JavaTemps(), javaFresh(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(this->associatedAdvancedRTSGameLayer))));;
    

                        if((JavaTemps(), this->isTrackingWaypoint()))
                        
                                    {
                                    (JavaTemps(), this->updateCurrentPathGeographicMapCellPosition());
    

    JavaFin<GPoint*> point = (JavaTemps(), javaFresh(javaHere(this->nextUnvisitedPathGeographicMapCellPositionP)->getMidPoint()));;
    

    JavaFin<GeographicMapCompositeInterface*> geographicMapCompositeInterface = (JavaTemps(), javaFresh(javaCast<GeographicMapCompositeInterface*>(JavaTemps().keep(associatedAdvancedRTSGameLayer2->allBinaryGameLayerManagerP))));;
    

    JavaFin<BasicGeographicMap*> geographicMapInterface = (JavaTemps(), javaFresh(geographicMapCompositeInterface->getGeographicMapInterface()[0]));;
    

    JavaFin<AllBinaryTiledLayer*> tiledLayer = (JavaTemps(), javaFresh(geographicMapInterface->getAllBinaryTiledLayer()));;
    
(JavaTemps(), dx= associatedAdvancedRTSGameLayer2->getXP() +associatedAdvancedRTSGameLayer2->getHalfWidth() -point->getX() +tiledLayer->getXP());
    
(JavaTemps(), dy= associatedAdvancedRTSGameLayer2->getYP() +associatedAdvancedRTSGameLayer2->getHalfHeight() -point->getY() +tiledLayer->getYP());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processTargeting(javaRaw(this->associatedAdvancedRTSGameLayer), dx, dy));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->processTargetingNonWayPoint(javaRaw(this->associatedAdvancedRTSGameLayer), dx, dy));
    
(JavaTemps(), dx= (associatedAdvancedRTSGameLayer2->getXP() +associatedAdvancedRTSGameLayer2->getHalfWidth()) -(javaHere(this->currentTargetLayerInterfaceP)->getXP() +javaHere(this->currentTargetLayerInterfaceP)->getHalfWidth()));
    
(JavaTemps(), dy= (associatedAdvancedRTSGameLayer2->getYP() +associatedAdvancedRTSGameLayer2->getHalfHeight()) -(javaHere(this->currentTargetLayerInterfaceP)->getYP() +javaHere(this->currentTargetLayerInterfaceP)->getHalfHeight()));
    

                        }
                            
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->trackToDXY(dx, dy));
    

                                    }
                                
                        else {
                            
                        if((JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->isShowMoreCaptionStates()))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->STOP), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->YELLOW)));
    

                                    }
                                
(JavaTemps(), javaHere(this->associatedAdvancedRTSGameLayer)->allStop());
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::updateCurrentPathGeographicMapCellPosition() -> void{
(JavaTemps(), this->setLastPathGeographicMapCellPosition(JavaTemps().keep(this->getCurrentPathGeographicMapCellPosition())));
    
(JavaTemps(), this->setCurrentPathGeographicMapCellPosition(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCurrentGeographicMapCellPosition())));
    
(JavaTemps(), this->setNextUnvisitedPathGeographicMapCellPosition(JavaTemps().keep(javaHere(this->currentGeographicMapCellHistoryP)->getFirstUnvisited())));
    
(JavaTemps(), this->afterNextUnvisitedPathGeographicMapCellPosition= javaFresh(javaHere(this->currentGeographicMapCellHistoryP)->getAfterIfNotLast(javaRaw(this->nextUnvisitedPathGeographicMapCellPositionP))));
    

                        if((JavaTemps(), this->getCurrentPathGeographicMapCellPosition() != this->nextUnvisitedPathGeographicMapCellPositionP))
                        
                                    {
                                    (JavaTemps(), javaHere(this->progressTimeDelayHelper)->setStartTimeTNT());
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::setWaypointPath(PathFindingLayerInterface* waypointLayer) -> void{

                        if((JavaTemps(), javaHere(this->waypointPathsListP)->size() != 0))
                        
                                    {
                                    (JavaTemps(), this->setCurrentTargetLayerInterface(JavaTemps().keep(javaCast<CollidableDestroyableDamageableLayer*>(javaRaw(waypointLayer)))));
    
(JavaTemps(), this->setCurrentTargetDistance(javaRaw(Integer.MAX_VALUE)));
    
(JavaTemps(), this->setRandomGeographicMapCellHistory(javaRaw(this->waypointPathsListP)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(waypointLayer)->getWaypointBehavior()))->getWaypoint()))->visit(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getCaptionAnimationHelper()))->update(JavaTemps().keep(javaHere(this->unitWaypointStrings)->ALREADY_THERE_SHORT), JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->YELLOW)));
    
(JavaTemps(), this->updatePathOnTargetMove(JavaTemps().keep(javaHere(this->unitWaypointStrings)->_ALREADY_THERE_SHORT)));
    

                        }
                            
}

decltype(GDWaypointBehavior2::runningWaypointPathList) GDWaypointBehavior2::runningWaypointPathList = (JavaTemps(), JavaNew<BasicArrayListD>().get());

                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::runWaypointPathTask(PathFindingLayerInterface* waypointLayer) -> void{
(JavaTemps(), this->setWaypointPathsList(javaRaw(GDWaypointBehavior2::runningWaypointPathList)));
    

                        if((JavaTemps(), javaHere(this->waypointPathRunnable)->isRunning()))
                        
                                    {
                                    throw (JavaTemps(), Exception("Should never be running here"));

                                    }
                                
(JavaTemps(), javaHere(this->waypointPathRunnable)->setRunning(true));
    
(JavaTemps(), javaHere(this->waypointPathRunnable)->setUnitLayer(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), javaHere(this->waypointPathRunnable)->setTargetLayer(waypointLayer));
    
(JavaTemps(), javaHere(this->pathFindingThreadPool)->runTaskWithPriority(javaRaw(this->waypointPathRunnable)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::removeWaypoint(PathFindingLayerInterface* waypointLayer, std::string reason) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->removeWaypoint(javaRaw(this->associatedAdvancedRTSGameLayer), this, waypointLayer, reason));
    
(JavaTemps(), javaHere(this->targetListP)->remove(waypointLayer));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->removeWaypointList(javaRaw(this->associatedAdvancedRTSGameLayer), this, javaRaw(this->targetListP)));
    

                        if(this->currentTargetLayerInterfaceP == waypointLayer)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->removeWaypointClear(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), this->clearTarget());
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::clearTarget() -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->clearTarget(javaRaw(this->associatedAdvancedRTSGameLayer)));
    
(JavaTemps(), this->setCurrentTargetLayerInterface(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())));
    
(JavaTemps(), this->setTrackingWaypoint(false));
    
(JavaTemps(), this->setCurrentTargetDistance(javaRaw(Integer.MAX_VALUE)));
    
(JavaTemps(), javaHere(JavaTemps().keep(TrackingEventHandler::getInstance()))->fireEvent(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getTrackingEvent())));
    
}


    auto GDWaypointBehavior2::isWaypointListEmptyOrOnlyTargets() -> bool{

    JavaFin<BasicArrayList*> list = this->targetListP;;
    

                        if((JavaTemps(), list->size() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



        
                        for (
    int32_t index = (JavaTemps(), list->size() -1);index >= 0; index--)
        {

    JavaFin<PathFindingLayerInterface*> layerInterface = (JavaTemps(), javaFresh(javaCast<PathFindingLayerInterface*>(JavaTemps().keep(list->get(index)))));;
    

                        if((JavaTemps(), javaHere(layerInterface)->isWaypointListEmptyOrOnlyTargets()))
                        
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
                        
                        
                        return JavaTemps().keep(targetDistance < this->closeRange +javaHere(layerInterface)->getHalfHeight());
}


    auto GDWaypointBehavior2::isInSensorRange(CollidableDestroyableDamageableLayer* layerInterface, int32_t targetDistance) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(targetDistance < this->sensorRange +javaHere(layerInterface)->getHalfHeight());
}


    auto GDWaypointBehavior2::getCurrentTargetingStateString() -> std::string{

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(this->currentTargetLayerInterfaceP)) != dynamic_cast<const void*>(JavaTemps().keep(CollidableDestroyableDamageableLayer::getNullInstance())))))
                        
                                    {
                                    (JavaTemps(), stringBuffer->append(javaRaw(GDWaypointBehavior2::TARGET_LAYER)));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->SPACE)));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(this->currentTargetLayerInterfaceP)->getName())));
    
(JavaTemps(), stringBuffer->append(" with"));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->SPACE)));
    
(JavaTemps(), stringBuffer->append(javaRaw(GDWaypointBehavior2::TARGET_DISTANCE)));
    
(JavaTemps(), stringBuffer->append(JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->SPACE)));
    
(JavaTemps(), stringBuffer->appendint(JavaTemps().keep(this->getCurrentTargetDistance())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(stringBuffer)));;
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::addWaypointFromUser(PathFindingLayerInterface* advancedRTSGameLayer) -> void{

                        if((JavaTemps(), javaHere(advancedRTSGameLayer)->isDestroyed()))
                        
                                    {
                                    throw (JavaTemps(), Exception(JavaTemps().keep(JavaString::valueOf("Trying to add a dead: ") +JavaString::valueOf(advancedRTSGameLayer))));

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypoint2LogHelper()))->addWaypointFromUser(javaRaw(this->associatedAdvancedRTSGameLayer), advancedRTSGameLayer));
    
(JavaTemps(), javaHere(this->targetListP)->clear());
    
(JavaTemps(), javaHere(this->targetListP)->add(advancedRTSGameLayer));
    
(JavaTemps(), this->clearTarget());
    
}


GDWaypointBehavior2::BuildingSteeringVisitor::BuildingSteeringVisitor() : BuildingSteeringVisitor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDWaypointBehavior2::BuildingSteeringVisitor::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<SteeringVisitor>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDWaypointBehavior2::BuildingSteeringVisitor::BuildingSteeringVisitor(JavaBlank javaBlank) : SteeringVisitor(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDWaypointBehavior2::BuildingSteeringVisitor::visit(Object* anyType) -> Object*{

        try {
            
                        if((JavaTemps(), javaHere(JavaTemps().keep(this->getList()))->size() > 0))
                        
                                    {
                                    
    JavaFin<AllBinaryLayer*> allbinaryLayer = (JavaTemps(), javaFresh(javaCast<AllBinaryLayer*>(JavaTemps().keep(javaHere(JavaTemps().keep(this->getList()))->get(int32_t(0))))));;
    

    JavaFin<GeographicMapCellPosition*> cellPosition = (JavaTemps(), javaFresh(javaCast<GeographicMapCellPosition*>(JavaTemps().keep(javaHere(JavaTemps().keep(this->getPositionList()))->get(int32_t(0))))));;
    

    bool clear = (JavaTemps(), javaHere(outer)->buildingChase(javaRaw(allbinaryLayer), javaRaw(cellPosition)));;
    

                        if(clear)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->getList()))->clear());
    
(JavaTemps(), javaHere(this->positionList)->clear());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(javaRaw(Boolean::FALSE)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT)));

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    

    JavaFin<LogUtil*> logUtil = (JavaTemps(), javaFresh(LogUtil::getInstance()));;
    
(JavaTemps(), logUtil->put(JavaTemps().keep(commonStrings->EXCEPTION), this, "visit", &e));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::toObject(JavaTemps().keep(javaHere(JavaTemps().keep(NullUtil::getInstance()))->NULL_OBJECT)));
}

}


    auto GDWaypointBehavior2::BuildingSteeringVisitor::getPositionList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->positionList;
}


    auto GDWaypointBehavior2::BuildingSteeringVisitor::javaFields() -> void{
(JavaTemps(), this->positionList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::addBuildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) -> void{

                        if((JavaTemps(), !JavaString::contains(JavaTemps().keep(javaHere(this->buildingSteeringVisitor)->getList()), javaRaw(allbinaryLayer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->buildingSteeringVisitor)->getList()))->add(javaRaw(allbinaryLayer)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->buildingSteeringVisitor)->getPositionList()))->add(javaRaw(cellPosition)));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::contains(JavaTemps().keep(this->getSteeringVisitorList()), javaRaw(this->buildingSteeringVisitor))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(this->getSteeringVisitorList()))->add(javaRaw(this->buildingSteeringVisitor)));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDWaypointBehavior2::buildingChase(AllBinaryLayer* allbinaryLayer, GeographicMapCellPosition* cellPosition) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->buildingChase(javaRaw(allbinaryLayer), javaRaw(cellPosition)));;
}


    auto GDWaypointBehavior2::getNextUnvisitedPathGeographicMapCellPosition() -> GeographicMapCellPosition*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->nextUnvisitedPathGeographicMapCellPositionP;
}


    auto GDWaypointBehavior2::setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition* nextUnvisitedPathGeographicMapCellPosition) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->associatedAdvancedRTSGameLayer)->getWaypointLogHelper()))->setNextUnvisitedPathGeographicMapCellPosition(javaRaw(this->associatedAdvancedRTSGameLayer), javaRaw(this->nextUnvisitedPathGeographicMapCellPositionP), nextUnvisitedPathGeographicMapCellPosition));
    
this->nextUnvisitedPathGeographicMapCellPositionP= nextUnvisitedPathGeographicMapCellPosition;
    
}


    auto GDWaypointBehavior2::javaFields() -> void{
(JavaTemps(), this->unitWaypointStrings= javaFresh(UnitWaypointStrings::getInstance()));
    
(JavaTemps(), this->layerDistanceUtil= javaFresh(LayerDistanceUtil::getInstance()));
    
(JavaTemps(), this->pathFindingThreadPool= javaFresh(PathFindingThreadPool::getInstance()));
    
this->sensorRange= 0;
    
this->closeRange= 0;
    
this->nextUnvisitedPathGeographicMapCellPositionP= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
this->afterNextUnvisitedPathGeographicMapCellPosition= SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
(JavaTemps(), this->targetWithoutCachedPathLayerInterface= javaFresh(CollidableDestroyableDamageableLayer::getNullInstance()));
    
(JavaTemps(), this->buildingSteeringVisitor= javaFresh(javaConstructInner([&]() { return JavaNew<BuildingSteeringVisitor>().get(); }, this)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_WAYPOINT_GDWAYPOINTBEHAVIOR2_CPP
