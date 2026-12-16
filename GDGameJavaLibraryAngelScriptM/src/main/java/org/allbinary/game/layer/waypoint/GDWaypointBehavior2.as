// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

class GDWaypointBehavior2 : GDWaypointBehavior
{
    UnitWaypointStrings@ unitWaypointStrings_GDWaypointBehavior2;
    LayerDistanceUtil@ layerDistanceUtil_GDWaypointBehavior2;
    ThreadPool@ pathFindingThreadPool_GDWaypointBehavior2;
    bool targetWithoutSensors_GDWaypointBehavior2;
    int sensorRange_GDWaypointBehavior2;
    int closeRange_GDWaypointBehavior2;
    TimeDelayHelper@ progressTimeDelayHelper_GDWaypointBehavior2;
    GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPositionP;
    GeographicMapCellPosition@ afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2;
    BasicArrayList@ wanderPathsList_GDWaypointBehavior2;
    WaypointPathRunnableBase@ waypointPathRunnable_GDWaypointBehavior2;
    bool waitingOnTargetPath_GDWaypointBehavior2;
    bool waitingOnWaypointPath_GDWaypointBehavior2;
    CollidableDestroyableDamageableLayer@ targetWithoutCachedPathLayerInterface_GDWaypointBehavior2;
    GDWaypointBehavior2_BuildingSteeringVisitor@ buildingSteeringVisitor_GDWaypointBehavior2;

    // Java field initializers run after the super constructor
    void jfields_GDWaypointBehavior2()
    {
    @this.unitWaypointStrings_GDWaypointBehavior2 = UnitWaypointStrings::getInstance();
    @this.layerDistanceUtil_GDWaypointBehavior2 = LayerDistanceUtil::getInstance();
    @this.pathFindingThreadPool_GDWaypointBehavior2 = PathFindingThreadPool::getInstance();
    this.targetWithoutSensors_GDWaypointBehavior2 = true;
    this.sensorRange_GDWaypointBehavior2 = 0;
    this.closeRange_GDWaypointBehavior2 = 0;
    
    @this.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    
    
    @this.targetWithoutCachedPathLayerInterface_GDWaypointBehavior2 = CollidableDestroyableDamageableLayer::getNullInstance();
    @this.buildingSteeringVisitor_GDWaypointBehavior2 = GDWaypointBehavior2_BuildingSteeringVisitor().jinit_GDWaypointBehavior2_BuildingSteeringVisitor(this);
    }
    

    GDWaypointBehavior2@ jinit_GDWaypointBehavior2(PathFindingLayerInterface@ ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer@ fakeWaypoint)
    {
        this.jinit_GDWaypointBehavior(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.jfields_GDWaypointBehavior2();
        @this.progressTimeDelayHelper_GDWaypointBehavior2 = TimeDelayHelper().jinit_TimeDelayHelper(5000);
        @this.wanderPathsList_GDWaypointBehavior2 = BasicArrayListD().jinit_BasicArrayListD();
        @this.waypointPathRunnable_GDWaypointBehavior2 = WaypointPathRunnable().jinit_WaypointPathRunnable();
        return this;
    }
    

    void initRange(int weaponRange)
    {
        GDWaypointBehavior::initRange(weaponRange);
        this.closeRange_GDWaypointBehavior2 = weaponRange;
        this.sensorRange_GDWaypointBehavior2 = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange_GDWaypointBehavior2, this.sensorRange_GDWaypointBehavior2);
    }
    

    bool isRunning()
    {
        if (this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        if (this.waypointPathsListP is GDWaypointBehavior::DEFAULT) {
            return;
        }
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            if (this.waypointPathsListP !is GDWaypointBehavior2::runningWaypointPathList) {
                this.waypointPathRunnable_GDWaypointBehavior2.setRunning(false);
                if (this.waitingOnTargetPath_GDWaypointBehavior2) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath_GDWaypointBehavior2) {
                    this.setWaypointPath(this.waypointPathRunnable_GDWaypointBehavior2.getTargetLayer());
                } else {
                    jthrow(Exception().jinit_Exception("Should not happen"));
                }
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST);
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
    }
    

    void onEnemyMovement(PathFindingLayerInterface@ layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil_GDWaypointBehavior2.getDistance(cast<CollidableDestroyableDamageableLayer>(this.associatedAdvancedRTSGameLayer), cast<CollidableDestroyableDamageableLayer>(layerInterface));
        if (layerInterface is cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void processPossibleTarget(PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(cast<CollidableDestroyableDamageableLayer>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(cast<CollidableDestroyableDamageableLayer>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
    }
    

    void teleportIfNoProgress()
    {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper_GDWaypointBehavior2.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    void updatePathOnTargetMove(string reason)
    {
        CollidableDestroyableDamageableLayer@ currentTargetLayerInterface = this.currentTargetLayerInterfaceP;
        if (currentTargetLayerInterface !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            GeographicMapCellPosition@ geographicMapCellPosition = (cast<PathFindingLayerInterface>(currentTargetLayerInterface)).getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            if (this.currentTargetGeographicMapCellPosition !is geographicMapCellPosition) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList(GDWaypointBehavior::DEFAULT);
                this.setTarget(cast<PathFindingLayerInterface>(currentTargetLayerInterface));
            } else {
            }
        } else {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
    }
    

    void setTarget(PathFindingLayerInterface@ layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil_GDWaypointBehavior2.getDistance(cast<AllBinaryLayer>(this.associatedAdvancedRTSGameLayer), cast<AllBinaryLayer>(layerInterface));
        this.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }
    

    void setTargetWithDistance(PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.TARGET, BasicColorFactory::getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(cast<CollidableDestroyableDamageableLayer>(layerInterface));
        this.setTrackingWaypoint(false);
        this.targetListP.clear();
        if (!this.isCloseRange(cast<CollidableDestroyableDamageableLayer>(layerInterface), anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            PathFindingLayerInterface@ pathFindingLayerInterface = (cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP));
            WaypointBase@ waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            BasicArrayList@ list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP is BasicArrayListUtil::getInstance().getImmutableInstance()) {
                @this.targetWithoutCachedPathLayerInterface_GDWaypointBehavior2 = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    void setTargetPath()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.KILL, BasicColorFactory::getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            if (cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP) is this.waypointPathRunnable_GDWaypointBehavior2.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        GDWaypointBehavior::setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    void processWaypoint()
    {
        int size = this.targetListP.size();
        if (size > 0) {
            PathFindingLayerInterface@ targetLayer = cast<PathFindingLayerInterface>(this.targetListP.get(0));
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, BasicColorFactory::getInstance().YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_GDWaypointBehavior2.WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return;
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
                        PathFindingLayerInterface@ oldWaypointLayer = cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.ALL_VISITED_SHORT, BasicColorFactory::getInstance().GREEN);
                        this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2._ALL_VISITED_SHORT);
                    }
                } else if (this.currentTargetLayerInterfaceP is CollidableDestroyableDamageableLayer::getNullInstance() || this.waypointOverridesAttacking) {
                    BasicArrayList@ list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP is BasicArrayListUtil::getInstance().getImmutableInstance()) {
                        this.waitingOnWaypointPath_GDWaypointBehavior2 = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.THINKING, BasicColorFactory::getInstance().GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    void wander()
    {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.WANDERING, BasicColorFactory::getInstance().RED);
            this.wanderPathsList_GDWaypointBehavior2.clear();
            this.wanderPathsList_GDWaypointBehavior2.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList_GDWaypointBehavior2);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings_GDWaypointBehavior2.NEXT_PATH_NODE);
    }
    

    bool visitIfAtMidPoint(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        CollidableDestroyableDamageableLayer@ unitLayer = cast<CollidableDestroyableDamageableLayer>(this.associatedAdvancedRTSGameLayer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP is geographicMapCellPosition) {
            GPoint@ point = geographicMapCellPosition.getMidPoint();
            GPoint@ afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    void processTargetList()
    {
        for (int index = this.getPossibleTargetList().size() - 1; index >= 0; index--) {
            PathFindingLayerInterface@ layerInterface = cast<PathFindingLayerInterface>(this.getPossibleTargetList().get(index));
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface_GDWaypointBehavior2 !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            this.waitingOnTargetPath_GDWaypointBehavior2 = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.THINKING_ABOUT_TARGET, BasicColorFactory::getInstance().GREEN);
            this.runWaypointPathTask(cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP));
            @this.targetWithoutCachedPathLayerInterface_GDWaypointBehavior2 = CollidableDestroyableDamageableLayer::getNullInstance();
        }
        this.getPossibleTargetList().clear();
    }
    

    void processTargeting()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors_GDWaypointBehavior2)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.KILL, BasicColorFactory::getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            CollidableDestroyableDamageableLayer@ associatedAdvancedRTSGameLayer2 = cast<CollidableDestroyableDamageableLayer>(this.associatedAdvancedRTSGameLayer);
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                GPoint@ point = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint();
                GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP);
                BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP();
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP();
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.STOP, BasicColorFactory::getInstance().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop();
        }
    }
    

    void updateCurrentPathGeographicMapCellPosition()
    {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition());
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited());
        @this.afterNextUnvisitedPathGeographicMapCellPosition_GDWaypointBehavior2 = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP);
        if (this.getCurrentPathGeographicMapCellPosition() !is this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper_GDWaypointBehavior2.setStartTimeTNT();
        }
    }
    

    void setWaypointPath(PathFindingLayerInterface@ waypointLayer)
    {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(cast<CollidableDestroyableDamageableLayer>(waypointLayer));
            this.setCurrentTargetDistance(Integer::MAX_VALUE);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.ALREADY_THERE_SHORT, BasicColorFactory::getInstance().YELLOW);
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2._ALREADY_THERE_SHORT);
        }
    }
    

    void runWaypointPathTask(PathFindingLayerInterface@ waypointLayer)
    {
        this.setWaypointPathsList(GDWaypointBehavior2::runningWaypointPathList);
        if (this.waypointPathRunnable_GDWaypointBehavior2.isRunning()) {
            jthrow(Exception().jinit_Exception("Should never be running here"));
        }
        this.waypointPathRunnable_GDWaypointBehavior2.setRunning(true);
        this.waypointPathRunnable_GDWaypointBehavior2.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable_GDWaypointBehavior2.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool_GDWaypointBehavior2.runTaskWithPriority(this.waypointPathRunnable_GDWaypointBehavior2);
    }
    

    void removeWaypoint(PathFindingLayerInterface@ waypointLayer, string reason)
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if (cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP) is waypointLayer) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    void clearTarget()
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer::getNullInstance());
        this.setTrackingWaypoint(false);
        this.setCurrentTargetDistance(Integer::MAX_VALUE);
        TrackingEventHandler::getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        BasicArrayList@ list = this.targetListP;
        if (list.size() == 0) {
            return true;
        }
        for (int index = list.size() - 1; index >= 0; index--) {
            PathFindingLayerInterface@ layerInterface = cast<PathFindingLayerInterface>(list.get(index));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    bool isCloseRange(CollidableDestroyableDamageableLayer@ layerInterface, int targetDistance)
    {
        return targetDistance < this.closeRange_GDWaypointBehavior2 + layerInterface.getHalfHeight();
    }
    

    bool isInSensorRange(CollidableDestroyableDamageableLayer@ layerInterface, int targetDistance)
    {
        return targetDistance < this.sensorRange_GDWaypointBehavior2 + layerInterface.getHalfHeight();
    }
    

    string getCurrentTargetingStateString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            stringBuffer.append(GDWaypointBehavior2::TARGET_LAYER);
            stringBuffer.append(CommonSeps::getInstance().SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with");
            stringBuffer.append(CommonSeps::getInstance().SPACE);
            stringBuffer.append(GDWaypointBehavior2::TARGET_DISTANCE);
            stringBuffer.append(CommonSeps::getInstance().SPACE);
            stringBuffer.appendint(int(this.getCurrentTargetDistance()));
        }
        return stringBuffer.toString();
    }
    

    void addWaypointFromUser(PathFindingLayerInterface@ advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer.isDestroyed()) {
            jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear();
        this.targetListP.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    void addBuildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        if (!this.buildingSteeringVisitor_GDWaypointBehavior2.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor_GDWaypointBehavior2.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor_GDWaypointBehavior2.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor_GDWaypointBehavior2)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor_GDWaypointBehavior2);
        }
    }
    

    bool buildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }
    

    GeographicMapCellPosition@ getNextUnvisitedPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    

    void setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition)
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        @this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
}

namespace GDWaypointBehavior2
{
    const string TARGET_DISTANCE = "Target Distance";
    const string TARGET_LAYER = "Target Layer";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        
        @jcell_runningWaypointPathList = BasicArrayListD().jinit_BasicArrayListD();
    }

    BasicArrayList@ jcell_runningWaypointPathList;
    BasicArrayList@ get_runningWaypointPathList() property { jclinit(); return jcell_runningWaypointPathList; }
    void set_runningWaypointPathList(BasicArrayList@ value) property { jclinit(); @jcell_runningWaypointPathList = value; }
}

class GDWaypointBehavior2_BuildingSteeringVisitor : SteeringVisitor
{
    GDWaypointBehavior2@ jouter_GDWaypointBehavior2_BuildingSteeringVisitor;
    BasicArrayList@ positionList_BuildingSteeringVisitor;

    // Java field initializers run after the super constructor
    void jfields_GDWaypointBehavior2_BuildingSteeringVisitor()
    {
        @this.positionList_BuildingSteeringVisitor = BasicArrayListD().jinit_BasicArrayListD();
    }

    GDWaypointBehavior2_BuildingSteeringVisitor@ jinit_GDWaypointBehavior2_BuildingSteeringVisitor(GDWaypointBehavior2@ jouter)
    {
        @this.jouter_GDWaypointBehavior2_BuildingSteeringVisitor = jouter;
        this.jinit_SteeringVisitor();
        this.jfields_GDWaypointBehavior2_BuildingSteeringVisitor();
        return this;
    }
        

        JObject@ visit(JObject@ anyType)
        {
            try {
                if (this.getList().size() > 0) {
                    AllBinaryLayer@ allbinaryLayer = cast<AllBinaryLayer>(this.getList().get(0));
                    GeographicMapCellPosition@ cellPosition = cast<GeographicMapCellPosition>(this.getPositionList().get(0));
                    bool clear = this.jouter_GDWaypointBehavior2_BuildingSteeringVisitor.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList_BuildingSteeringVisitor.clear();
                        return NullUtil::getInstance().NULL_OBJECT;
                    }
                    return Boolean::FALSE;
                }
                return NullUtil::getInstance().NULL_OBJECT;
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                LogUtil@ logUtil = LogUtil::getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil::getInstance().NULL_OBJECT;
                }
                else { jthrow(jex0); }
            }
            return null;
        }
        

        BasicArrayList@ getPositionList()
        {
            return this.positionList_BuildingSteeringVisitor;
        }
}

