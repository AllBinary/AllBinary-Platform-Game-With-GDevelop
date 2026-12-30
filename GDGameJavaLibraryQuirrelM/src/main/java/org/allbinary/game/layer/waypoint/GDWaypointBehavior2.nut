// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

::GDWaypointBehavior2 <- class(::GDWaypointBehavior) {
    static jclassname = "GDWaypointBehavior2";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDWaypointBehavior2"];
    unitWaypointStrings_pGDWaypointBehavior2 = null;
    layerDistanceUtil = null;
    pathFindingThreadPool = null;
    targetWithoutSensors = false;
    sensorRange = 0;
    closeRange = 0;
    progressTimeDelayHelper = null;
    nextUnvisitedPathGeographicMapCellPositionP = null;
    afterNextUnvisitedPathGeographicMapCellPosition = null;
    wanderPathsList = null;
    waypointPathRunnable = null;
    waitingOnTargetPath = false;
    waitingOnWaypointPath = false;
    targetWithoutCachedPathLayerInterface = null;
    buildingSteeringVisitor = null;

    function initFields_GDWaypointBehavior2() {
        this.unitWaypointStrings_pGDWaypointBehavior2 = ::UnitWaypointStrings.getInstance_0();
        this.layerDistanceUtil = ::LayerDistanceUtil.getInstance_0();
        this.pathFindingThreadPool = ::PathFindingThreadPool.getInstance_0();
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        ;
        this.nextUnvisitedPathGeographicMapCellPositionP = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.afterNextUnvisitedPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        ;
        ;
        ;
        ;
        this.targetWithoutCachedPathLayerInterface = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        this.buildingSteeringVisitor = ::GDWaypointBehavior2_BuildingSteeringVisitor().jinit_GDWaypointBehavior2_BuildingSteeringVisitor_1(this);
    }
    function staticGet_TARGET_DISTANCE() {
        if (!("GDWaypointBehavior2.TARGET_DISTANCE" in ::jstatic)) ::jstatic["GDWaypointBehavior2.TARGET_DISTANCE"] <- "Target Distance";
        return ::jstatic["GDWaypointBehavior2.TARGET_DISTANCE"];
    }
    function staticSet_TARGET_DISTANCE(value) {
        if (::GDWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::GDWaypointBehavior2);
        ::jstatic["GDWaypointBehavior2.TARGET_DISTANCE"] <- value;
        return value;
    };
    function staticGet_TARGET_LAYER() {
        if (!("GDWaypointBehavior2.TARGET_LAYER" in ::jstatic)) ::jstatic["GDWaypointBehavior2.TARGET_LAYER"] <- "Target Layer";
        return ::jstatic["GDWaypointBehavior2.TARGET_LAYER"];
    }
    function staticSet_TARGET_LAYER(value) {
        if (::GDWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::GDWaypointBehavior2);
        ::jstatic["GDWaypointBehavior2.TARGET_LAYER"] <- value;
        return value;
    };
    function staticGet_runningWaypointPathList() {
        if (::GDWaypointBehavior2.jclinitstate[0] != 3) {
            ::jclinit(::GDWaypointBehavior2);
            if (!("GDWaypointBehavior2.runningWaypointPathList" in ::jstatic)) {
                ::jstatic["GDWaypointBehavior2.runningWaypointPathList"] <- null;
                ::jstatic["GDWaypointBehavior2.runningWaypointPathList"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["GDWaypointBehavior2.runningWaypointPathList"];
    }
    function staticSet_runningWaypointPathList(value) {
        if (::GDWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::GDWaypointBehavior2);
        ::jstatic["GDWaypointBehavior2.runningWaypointPathList"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDWaypointBehavior2, ["TARGET_DISTANCE", "TARGET_LAYER", "runningWaypointPathList"]);
    }
    

    function jinit_GDWaypointBehavior2_2(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        if (::GDWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::GDWaypointBehavior2);
        ::GDWaypointBehavior.jinit_GDWaypointBehavior_2.call(this, ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.initFields_GDWaypointBehavior2();
        this.progressTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(5000);
        this.wanderPathsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.waypointPathRunnable = ::WaypointPathRunnable().jinit_WaypointPathRunnable_0();
        return this;
    }
    

    function initRange_1(weaponRange) {
        ::GDWaypointBehavior.initRange_1.call(this, weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = ::jint(weaponRange * 4);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().initRange_3(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    function isRunning_0() {
        if (this.waypointPathRunnable.isRunning_0()) {
            return true;
        } else {
            return false;
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
        if ((this.waypointPathsListP == ::GDWaypointBehavior.staticGet_DEFAULT())) {
            return;
        }
        if (((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && (this.getCurrentGeographicMapCellHistory_0().getTotalVisited_0() > this.getCurrentGeographicMapCellHistory_0().getTotalNotVisited_0()))) {
            this.updatePathOnTargetMove_1(this.unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable.isRunning_0()) {
            if ((this.waypointPathsListP != ::GDWaypointBehavior2.staticGet_runningWaypointPathList())) {
                this.waypointPathRunnable.setRunning_1(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath_0();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath_1(this.waypointPathRunnable.getTargetLayer_0());
                } else {
                    throw ::Exception().jinit_Exception_1("Should not happen");
                }
            } else {
                this.updatePathOnTargetMove_1(this.unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST);
                return;
            }
        }
        this.processTargetList_0();
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.processWaypoint_0();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.processTargeting_0();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.teleportIfNoProgress_0();
        } else {
            return;
        }
    }
    

    function onEnemyMovement_1(layerInterface) {
        local anotherTargetDistance = this.layerDistanceUtil.getDistance_2(this.associatedAdvancedRTSGameLayer, layerInterface);
        if ((layerInterface == this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance_1(anotherTargetDistance);
        } else {
            this.processPossibleTarget_2(layerInterface, anotherTargetDistance);
        }
    }
    

    function processPossibleTarget_2(layerInterface, anotherTargetDistance) {
        local isShorterThanCurrentTargetDistance = (this.getCurrentTargetDistance_0() > anotherTargetDistance);
        local isCurrentTargetDestroyed = ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && this.currentTargetLayerInterfaceP.isDestroyed_0());
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processPossibleTarget_6(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (((this.isWaypointListEmptyOrOnlyTargets_0() && this.isInSensorRange_2(layerInterface, anotherTargetDistance)) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processSetTarget_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance_2(layerInterface, anotherTargetDistance);
        } else if ((this.isCloseRange_2(layerInterface, anotherTargetDistance) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processPossibleTargetCloser_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance_2(layerInterface, anotherTargetDistance);
        }
    }
    

    function teleportIfNoProgress_0() {
        if (this.isTrackingWaypoint_0()) {
            if ((this.progressTimeDelayHelper.isTimeTNT_0() && (this.nextUnvisitedPathGeographicMapCellPositionP != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()))) {
                this.associatedAdvancedRTSGameLayer.teleportTo_1(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper_0().isTimeTNT_0()) {
                local geographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked_0().get_1(::jint(this.currentGeographicMapCellHistoryP.getSize_0() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo_1(geographicMapCellPosition);
            }
        }
    }
    

    function updatePathOnTargetMove_1(reason) {
        local currentTargetLayerInterface = this.currentTargetLayerInterfaceP;
        if ((currentTargetLayerInterface != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            local geographicMapCellPosition = (currentTargetLayerInterface).getCurrentGeographicMapCellPosition_0();
            if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                return;
            }
            if ((this.currentTargetGeographicMapCellPosition != geographicMapCellPosition)) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().targetMovedSoRetarget_1(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList_1(::GDWaypointBehavior.staticGet_DEFAULT());
                this.setTarget_1(currentTargetLayerInterface);
            } else {
            }
        } else {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
    }
    

    function setTarget_1(layerInterface) {
        local anotherTargetDistance = this.layerDistanceUtil.getDistance_2(this.associatedAdvancedRTSGameLayer, layerInterface);
        this.setTargetWithDistance_2(layerInterface, anotherTargetDistance);
    }
    

    function setTargetWithDistance_2(layerInterface, anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTarget_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.TARGET, ::BasicColorFactory.getInstance_0().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad_1(0);
        this.setCurrentTargetDistance_1(anotherTargetDistance);
        this.setCurrentTargetLayerInterface_1(layerInterface);
        this.setTrackingWaypoint_1(false);
        this.targetListP.clear_0();
        if ((!this.isCloseRange_2(layerInterface, anotherTargetDistance) && this.canInsertWaypoint_2(0, this.currentTargetLayerInterfaceP))) {
            local geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
            if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                return;
            }
            local pathFindingLayerInterface = (this.currentTargetLayerInterfaceP);
            local waypoint = pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0();
            local list = waypoint.getPathsListFromCacheOnly_1(geographicMapCellPosition);
            this.setWaypointPathsList_1(list);
            if ((this.waypointPathsListP == ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0())) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if ((this.waypointPathsListP.size_0() != 0)) {
                this.setTargetPath_0();
            }
        }
    }
    

    function setTargetPath_0() {
        if ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTargetPath_1(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.KILL, ::BasicColorFactory.getInstance_0().ORANGE);
                this.clearTarget_0();
                return;
            }
            if ((this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer_0())) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTargetPathIgnoreNewPath_2(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint_2(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory_1(this.waypointPathsListP);
            }
        }
    }
    

    function setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition_1(::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        this.setNextUnvisitedPathGeographicMapCellPosition_1(::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        ::GDWaypointBehavior.setGeographicMapCellHistoryPath_1.call(this, geographicMapCellPositionBasicArrayList);
    }
    

    function processWaypoint_0() {
        local size = this.targetListP.size_0();
        if ((size > 0)) {
            local targetLayer = this.targetListP.get_1(0);
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypoint_4(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, ::BasicColorFactory.getInstance_0().YELLOW);
                this.removeWaypoint_2(targetLayer, this.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED);
            } else {
                local geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
                if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                    return;
                }
                if (this.isTrackingWaypoint_0()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypointTracked_2(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint_1(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypointTrackedVisit_2(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if ((this.currentGeographicMapCellHistoryP.isAllVisited2_0() && (this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
                        local oldWaypointLayer = this.currentTargetLayerInterfaceP;
                        oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, ::BasicColorFactory.getInstance_0().GREEN);
                        this.updatePathOnTargetMove_1(this.unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT);
                    }
                } else if (((this.currentTargetLayerInterfaceP == ::CollidableDestroyableDamageableLayer.getNullInstance_0()) || this.waypointOverridesAttacking)) {
                    local list = targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1(geographicMapCellPosition);
                    this.setWaypointPathsList_1(list);
                    if ((this.waypointPathsListP == ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0())) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.THINKING, ::BasicColorFactory.getInstance_0().GREEN);
                        this.runWaypointPathTask_1(targetLayer);
                        return;
                    }
                    this.setWaypointPath_1(targetLayer);
                }
            }
        }
    }
    

    function wander_0() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2_0()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().wander_1(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.WANDERING, ::BasicColorFactory.getInstance_0().RED);
            this.wanderPathsList.clear_0();
            this.wanderPathsList.add_1(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0());
            this.setRandomGeographicMapCellHistory_1(this.wanderPathsList);
        }
        this.visitIfAtMidPoint_1(this.getCurrentPathGeographicMapCellPosition_0());
        this.updateCurrentPathGeographicMapCellPosition_0();
        this.associatedAdvancedRTSGameLayer.trackTo_1(this.unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE);
    }
    

    function visitIfAtMidPoint_1(geographicMapCellPosition) {
        local unitLayer = this.associatedAdvancedRTSGameLayer;
        if (((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (this.nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition))) {
            local point = geographicMapCellPosition.getMidPoint_0();
            local afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
            local beyondMidPoint = true;
            if ((geographicMapCellPosition.getColumn_0() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn_0())) {
            } else if ((point.getX_0() < afterNextPoint.getX_0())) {
                if ((::jint(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) < point.getX_0())) {
                    beyondMidPoint = false;
                }
            } else {
                if ((::jint(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) > point.getX_0())) {
                    beyondMidPoint = false;
                }
            }
            if ((geographicMapCellPosition.getRow_0() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow_0())) {
            } else if ((point.getY_0() < afterNextPoint.getY_0())) {
                if ((::jint(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) < point.getY_0())) {
                    beyondMidPoint = false;
                }
            } else {
                if ((::jint(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) > point.getY_0())) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit_1(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    function processTargetList_0() {
        for (local index = ::jint(this.getPossibleTargetList_0().size_0() - 1); (index >= 0); index--) {
            local layerInterface = this.getPossibleTargetList_0().get_1(index);
            if (layerInterface.isDestroyed_0()) {
                this.getPossibleTargetList_0().remove_1(layerInterface);
            } else {
                this.onEnemyMovement_1(layerInterface);
            }
        }
        if ((this.targetWithoutCachedPathLayerInterface != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, ::BasicColorFactory.getInstance_0().GREEN);
            this.runWaypointPathTask_1(this.currentTargetLayerInterfaceP);
            this.targetWithoutCachedPathLayerInterface = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        }
        this.getPossibleTargetList_0().clear_0();
    }
    

    function processTargeting_0() {
        if (((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && (((this.isInSensorRange_2(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance_0()) || this.isTrackingWaypoint_0()) || this.targetWithoutSensors)))) {
            if (this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().targetDestroyed_1(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.KILL, ::BasicColorFactory.getInstance_0().ORANGE);
                this.clearTarget_0();
                return;
            }
            local dx = 0;
            local dy = 0;
            local associatedAdvancedRTSGameLayer2 = this.associatedAdvancedRTSGameLayer;
            if (this.isTrackingWaypoint_0()) {
                this.updateCurrentPathGeographicMapCellPosition_0();
                local point = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint_0();
                local geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP;
                local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
                dx = ::jint(::jint(::jint(associatedAdvancedRTSGameLayer2.getXP_0() + associatedAdvancedRTSGameLayer2.getHalfWidth_0()) - point.getX_0()) + tiledLayer.getXP_0());
                dy = ::jint(::jint(::jint(associatedAdvancedRTSGameLayer2.getYP_0() + associatedAdvancedRTSGameLayer2.getHalfHeight_0()) - point.getY_0()) + tiledLayer.getYP_0());
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processTargeting_3(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processTargetingNonWayPoint_3(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = ::jint((::jint(associatedAdvancedRTSGameLayer2.getXP_0() + associatedAdvancedRTSGameLayer2.getHalfWidth_0())) - (::jint(this.currentTargetLayerInterfaceP.getXP_0() + this.currentTargetLayerInterfaceP.getHalfWidth_0())));
                dy = ::jint((::jint(associatedAdvancedRTSGameLayer2.getYP_0() + associatedAdvancedRTSGameLayer2.getHalfHeight_0())) - (::jint(this.currentTargetLayerInterfaceP.getYP_0() + this.currentTargetLayerInterfaceP.getHalfHeight_0())));
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY_2(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates_0()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.STOP, ::BasicColorFactory.getInstance_0().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop_0();
        }
    }
    

    function updateCurrentPathGeographicMapCellPosition_0() {
        this.setLastPathGeographicMapCellPosition_1(this.getCurrentPathGeographicMapCellPosition_0());
        this.setCurrentPathGeographicMapCellPosition_1(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0());
        this.setNextUnvisitedPathGeographicMapCellPosition_1(this.currentGeographicMapCellHistoryP.getFirstUnvisited_0());
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast_1(this.nextUnvisitedPathGeographicMapCellPositionP);
        if ((this.getCurrentPathGeographicMapCellPosition_0() != this.nextUnvisitedPathGeographicMapCellPositionP)) {
            this.progressTimeDelayHelper.setStartTimeTNT_0();
        }
    }
    

    function setWaypointPath_1(waypointLayer) {
        if ((this.waypointPathsListP.size_0() != 0)) {
            this.setCurrentTargetLayerInterface_1(waypointLayer);
            this.setCurrentTargetDistance_1(::Integer.staticGet_MAX_VALUE());
            this.setRandomGeographicMapCellHistory_1(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, ::BasicColorFactory.getInstance_0().YELLOW);
            this.updatePathOnTargetMove_1(this.unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT);
        }
    }
    

    function runWaypointPathTask_1(waypointLayer) {
        this.setWaypointPathsList_1(::GDWaypointBehavior2.staticGet_runningWaypointPathList());
        if (this.waypointPathRunnable.isRunning_0()) {
            throw ::Exception().jinit_Exception_1("Should never be running here");
        }
        this.waypointPathRunnable.setRunning_1(true);
        this.waypointPathRunnable.setUnitLayer_1(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer_1(waypointLayer);
        this.pathFindingThreadPool.runTaskWithPriority_1(this.waypointPathRunnable);
    }
    

    function removeWaypoint_2(waypointLayer, reason) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypoint_4(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove_1(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypointList_3(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if ((this.currentTargetLayerInterfaceP == waypointLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypointClear_1(this.associatedAdvancedRTSGameLayer);
            this.clearTarget_0();
        }
    }
    

    function clearTarget_0() {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().clearTarget_1(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
        this.setTrackingWaypoint_1(false);
        this.setCurrentTargetDistance_1(::Integer.staticGet_MAX_VALUE());
        ::TrackingEventHandler.getInstance_0().fireEvent_1(this.associatedAdvancedRTSGameLayer.getTrackingEvent_0());
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        local list = this.targetListP;
        if ((list.size_0() == 0)) {
            return true;
        }
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local layerInterface = list.get_1(index);
            if (layerInterface.isWaypointListEmptyOrOnlyTargets_0()) {
                return false;
            }
        }
        return true;
    }
    

    function isCloseRange_2(layerInterface, targetDistance) {
        return (targetDistance < ::jint(this.closeRange + layerInterface.getHalfHeight_0()));
    }
    

    function isInSensorRange_2(layerInterface, targetDistance) {
        return (targetDistance < ::jint(this.sensorRange + layerInterface.getHalfHeight_0()));
    }
    

    function getCurrentTargetingStateString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            stringBuffer.append_1(::GDWaypointBehavior2.staticGet_TARGET_LAYER());
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(::jcall(this.currentTargetLayerInterfaceP, "getName_0"));
            stringBuffer.append_1(" with");
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(::GDWaypointBehavior2.staticGet_TARGET_DISTANCE());
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.appendint_1(this.getCurrentTargetDistance_0());
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function addWaypointFromUser_1(advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed_0()) {
            throw ::Exception().jinit_Exception_1(("Trying to add a dead: " + ::jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().addWaypointFromUser_2(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear_0();
        this.targetListP.add_1(advancedRTSGameLayer);
        this.clearTarget_0();
    }
    

    function addBuildingChase_2(allbinaryLayer, cellPosition) {
        if (!::jcall(this.buildingSteeringVisitor.getList_0(), "contains_1", allbinaryLayer)) {
            this.buildingSteeringVisitor.getList_0().add_1(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList_0().add_1(cellPosition);
        }
        if (!::jcall(this.getSteeringVisitorList_0(), "contains_1", this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList_0().add_1(this.buildingSteeringVisitor);
        }
    }
    

    function buildingChase_2(allbinaryLayer, cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase_2(allbinaryLayer, cellPosition);
    }
    

    function getNextUnvisitedPathGeographicMapCellPosition_0() {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    

    function setNextUnvisitedPathGeographicMapCellPosition_1(nextUnvisitedPathGeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().setNextUnvisitedPathGeographicMapCellPosition_3(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
}

::GDWaypointBehavior2_BuildingSteeringVisitor <- class(::SteeringVisitor) {
    static jclassname = "GDWaypointBehavior2_BuildingSteeringVisitor";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    jouter = null;
    positionList = null;

    function initFields_GDWaypointBehavior2_BuildingSteeringVisitor() {
            ;
            this.positionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
        

        function visit_1(anyType) {
            try {
                if ((this.getList_0().size_0() > 0)) {
                    local allbinaryLayer = this.getList_0().get_1(0);
                    local cellPosition = this.getPositionList_0().get_1(0);
                    local clear = this.jouter.buildingChase_2(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList_0().clear_0();
                        this.positionList.clear_0();
                        return ::NullUtil.getInstance_0().NULL_OBJECT;
                    }
                    return false;
                }
                return ::NullUtil.getInstance_0().NULL_OBJECT;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, "visit", e);
                return ::NullUtil.getInstance_0().NULL_OBJECT;
                } else {
                    throw jcaught0;
                }
            }
        }
        

        function getPositionList_0() {
            return this.positionList;
        }
        

        function jinit_GDWaypointBehavior2_BuildingSteeringVisitor_1(jouter) {
            ::SteeringVisitor.jinit_SteeringVisitor_0.call(this);
            this.initFields_GDWaypointBehavior2_BuildingSteeringVisitor();
            this.jouter = jouter;
            return this;
        }
}


