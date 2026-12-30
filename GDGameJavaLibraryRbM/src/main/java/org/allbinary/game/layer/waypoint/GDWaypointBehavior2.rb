# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.waypoint

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/SteeringVisitor"
require "org/allbinary/game/layer/waypoint/GDWaypointBehavior"

module ::Org; module Allbinary; module Game; module Layer; module Waypoint

class GDWaypointBehavior2 < GDWaypointBehavior
    attr_accessor :unitWaypointStrings_pGDWaypointBehavior2, :layerDistanceUtil, :pathFindingThreadPool, :targetWithoutSensors, :sensorRange, :closeRange, :progressTimeDelayHelper, :nextUnvisitedPathGeographicMapCellPositionP, :afterNextUnvisitedPathGeographicMapCellPosition, :wanderPathsList, :waypointPathRunnable, :waitingOnTargetPath, :waitingOnWaypointPath, :targetWithoutCachedPathLayerInterface, :buildingSteeringVisitor
    class BuildingSteeringVisitor < ::Org::Allbinary::Game::Layer::SteeringVisitor
        attr_accessor :positionList

        def jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_BuildingSteeringVisitor
            @positionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        end

        def initialize
            super()
            jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_BuildingSteeringVisitor
        end
        

        def visit(anyType)
            begin
                if self.getList().size() > 0
                    allbinaryLayer = self.getList().get(0)
                    cellPosition = self.getPositionList().get(0)
                    clear = @java_enclosing_instance.buildingChase(allbinaryLayer, cellPosition)
                    if clear
                        self.getList().clear()
                        @positionList.clear()
                        return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
                    end
                    return false
                end
                return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            rescue StandardError => e
                commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                logUtil.put(commonStrings.EXCEPTION, self, "visit", e)
                return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            end
        end
        java_overload :visit, 1, -> { [nil] } do |java_overload_args| true end
        

        def getPositionList()
            return @positionList
        end
        java_overload :getPositionList, 0
    end

    def jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2
        @unitWaypointStrings_pGDWaypointBehavior2 = ::Org::Allbinary::Game::Layer::Unit::UnitWaypointStrings.getInstance()
        @layerDistanceUtil = ::Org::Allbinary::MathPackage::LayerDistanceUtil.getInstance()
        @pathFindingThreadPool = ::Org::Allbinary::ThreadPackage::PathFindingThreadPool.getInstance()
        @targetWithoutSensors = true
        @sensorRange = 0
        @closeRange = 0
        @progressTimeDelayHelper = nil unless instance_variable_defined?(:@progressTimeDelayHelper)
        @nextUnvisitedPathGeographicMapCellPositionP = ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        @afterNextUnvisitedPathGeographicMapCellPosition = ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        @wanderPathsList = nil unless instance_variable_defined?(:@wanderPathsList)
        @waypointPathRunnable = nil unless instance_variable_defined?(:@waypointPathRunnable)
        @waitingOnTargetPath = false unless instance_variable_defined?(:@waitingOnTargetPath)
        @waitingOnWaypointPath = false unless instance_variable_defined?(:@waitingOnWaypointPath)
        @targetWithoutCachedPathLayerInterface = ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
        @buildingSteeringVisitor = BuildingSteeringVisitor.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def initialize(ownerAdvancedRTSGameLayer, fakeWaypoint)
        super(ownerAdvancedRTSGameLayer, fakeWaypoint)
        jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2
        @progressTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new(5000)
        @wanderPathsList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @waypointPathRunnable = ::Org::Allbinary::Game::Layer::WaypointPathRunnable.new()
    end
    

    def initRange(weaponRange)
        GDWaypointBehavior2.superclass.java_super_method(:initRange, 1).bind(self).call(weaponRange)
        @closeRange = weaponRange
        @sensorRange = ((((weaponRange * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(@associatedAdvancedRTSGameLayer, @closeRange, @sensorRange)
    end
    java_overload :initRange, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def isRunning()
        if @waypointPathRunnable.isRunning()
            return true
        else
            return false
        end
    end
    java_overload :isRunning, 0
    

    # throws Exception
    def processTick(allBinaryLayerManager)
        if @waypointPathsListP == GDWaypointBehavior::DEFAULT
            return
        end
        if @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance() && self.getCurrentGeographicMapCellHistory().getTotalVisited() > self.getCurrentGeographicMapCellHistory().getTotalNotVisited()
            self.updatePathOnTargetMove(@unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH)
        end
        if @waypointPathRunnable.isRunning()
            if @waypointPathsListP != @@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList
                @waypointPathRunnable.setRunning(false)
                if @waitingOnTargetPath
                    self.setTargetPath()
                elsif @waitingOnWaypointPath
                    self.setWaypointPath(@waypointPathRunnable.getTargetLayer())
                else
                    raise StandardError.new("Should not happen")
                end
            else
                self.updatePathOnTargetMove(@unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            end
        end
        self.processTargetList()
        if !(@waypointPathRunnable.isRunning())
            self.processWaypoint()
        else
            return
        end
        if !(@waypointPathRunnable.isRunning())
            self.processTargeting()
        else
            return
        end
        if !(@waypointPathRunnable.isRunning())
            self.teleportIfNoProgress()
        else
            return
        end
    end
    java_overload :processTick, 1, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) end
    

    # throws Exception
    def onEnemyMovement(layerInterface)
        anotherTargetDistance = @layerDistanceUtil.getDistance(@associatedAdvancedRTSGameLayer, layerInterface)
        if layerInterface == @currentTargetLayerInterfaceP
            self.setCurrentTargetDistance(anotherTargetDistance)
        else
            self.processPossibleTarget(layerInterface, anotherTargetDistance)
        end
    end
    java_overload :onEnemyMovement, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
    

    # throws Exception
    def processPossibleTarget(layerInterface, anotherTargetDistance)
        isShorterThanCurrentTargetDistance = self.getCurrentTargetDistance() > anotherTargetDistance
        isCurrentTargetDestroyed = @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance() && @currentTargetLayerInterfaceP.isDestroyed()
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(@associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if self.isWaypointListEmptyOrOnlyTargets() && self.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(@associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self.setTargetWithDistance(layerInterface, anotherTargetDistance)
        elsif self.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(@associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self.setTargetWithDistance(layerInterface, anotherTargetDistance)
        end
    end
    java_overload :processPossibleTarget, 2, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def teleportIfNoProgress()
        if self.isTrackingWaypoint()
            if @progressTimeDelayHelper.isTimeTNT() && @nextUnvisitedPathGeographicMapCellPositionP != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                @associatedAdvancedRTSGameLayer.teleportTo(@nextUnvisitedPathGeographicMapCellPositionP)
            end
            if self.getCompleteTimeDelayHelper().isTimeTNT()
                geographicMapCellPosition = @currentGeographicMapCellHistoryP.getTracked().get(@currentGeographicMapCellHistoryP.getSize() - 1)
                @associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
            end
        end
    end
    java_overload :teleportIfNoProgress, 0
    

    # throws Exception
    def updatePathOnTargetMove(reason)
        currentTargetLayerInterface = @currentTargetLayerInterfaceP
        if currentTargetLayerInterface != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
            geographicMapCellPosition = (currentTargetLayerInterface).getCurrentGeographicMapCellPosition()
            if geographicMapCellPosition == ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                return
            end
            if @currentTargetGeographicMapCellPosition != geographicMapCellPosition
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(@associatedAdvancedRTSGameLayer)
                self.setWaypointPathsList(GDWaypointBehavior::DEFAULT)
                self.setTarget(currentTargetLayerInterface)
            else
            end
        else
            raise RuntimeError.new()
        end
    end
    java_overload :updatePathOnTargetMove, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setTarget(layerInterface)
        anotherTargetDistance = @layerDistanceUtil.getDistance(@associatedAdvancedRTSGameLayer, layerInterface)
        self.setTargetWithDistance(layerInterface, anotherTargetDistance)
    end
    java_overload :setTarget, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
    

    # throws Exception
    def setTargetWithDistance(layerInterface, anotherTargetDistance)
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(@associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.TARGET, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().GREEN)
        @associatedAdvancedRTSGameLayer.setLoad(0)
        self.setCurrentTargetDistance(anotherTargetDistance)
        self.setCurrentTargetLayerInterface(layerInterface)
        self.setTrackingWaypoint(false)
        @targetListP.clear()
        if !(self.isCloseRange(layerInterface, anotherTargetDistance)) && self.canInsertWaypoint(0, @currentTargetLayerInterfaceP)
            geographicMapCellPosition = @associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if geographicMapCellPosition == ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                return
            end
            pathFindingLayerInterface = (@currentTargetLayerInterfaceP)
            waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            self.setWaypointPathsList(list)
            if @waypointPathsListP == ::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance()
                @targetWithoutCachedPathLayerInterface = @currentTargetLayerInterfaceP
            elsif @waypointPathsListP.size() != 0
                self.setTargetPath()
            end
        end
    end
    java_overload :setTargetWithDistance, 2, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def setTargetPath()
        if @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
            if @currentTargetLayerInterfaceP.isDestroyed()
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(@associatedAdvancedRTSGameLayer)
                @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.KILL, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().ORANGE)
                self.clearTarget()
                return
            end
            if @currentTargetLayerInterfaceP == @waypointPathRunnable.getTargetLayer()
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(@associatedAdvancedRTSGameLayer, self)
                self.insertWaypoint(0, @currentTargetLayerInterfaceP)
                self.setRandomGeographicMapCellHistory(@waypointPathsListP)
            end
        end
    end
    java_overload :setTargetPath, 0
    

    # throws Exception
    def setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        self.setCurrentPathGeographicMapCellPosition(::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        self.setNextUnvisitedPathGeographicMapCellPosition(::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        GDWaypointBehavior2.superclass.java_super_method(:setGeographicMapCellHistoryPath, 1).bind(self).call(geographicMapCellPositionBasicArrayList)
    end
    java_overload :setGeographicMapCellHistoryPath, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    

    # throws Exception
    def processWaypoint()
        size = @targetListP.size()
        if size > 0
            targetLayer = @targetListP.get(0)
            @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(@associatedAdvancedRTSGameLayer, self, targetLayer, size)
            if targetLayer.isDestroyed()
                @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW)
                self.removeWaypoint(targetLayer, @unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED)
            else
                geographicMapCellPosition = @associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if geographicMapCellPosition == ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    return
                end
                if self.isTrackingWaypoint()
                    @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(@associatedAdvancedRTSGameLayer, self)
                    if self.visitIfAtMidPoint(geographicMapCellPosition)
                        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(@associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    end
                    if @currentGeographicMapCellHistoryP.isAllVisited2() && @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
                        oldWaypointLayer = @currentTargetLayerInterfaceP
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(@associatedAdvancedRTSGameLayer)
                        @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().GREEN)
                        self.updatePathOnTargetMove(@unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT)
                    end
                elsif @currentTargetLayerInterfaceP == ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance() || @waypointOverridesAttacking
                    list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    self.setWaypointPathsList(list)
                    if @waypointPathsListP == ::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance()
                        @waitingOnWaypointPath = true
                        @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.THINKING, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().GREEN)
                        self.runWaypointPathTask(targetLayer)
                        return
                    end
                    self.setWaypointPath(targetLayer)
                end
            end
        end
    end
    java_overload :processWaypoint, 0
    

    # throws Exception
    def wander()
        if @currentGeographicMapCellHistoryP.isAllVisited2()
            @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(@associatedAdvancedRTSGameLayer)
            @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.WANDERING, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED)
            @wanderPathsList.clear()
            @wanderPathsList.add(@associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            self.setRandomGeographicMapCellHistory(@wanderPathsList)
        end
        self.visitIfAtMidPoint(self.getCurrentPathGeographicMapCellPosition())
        self.updateCurrentPathGeographicMapCellPosition()
        @associatedAdvancedRTSGameLayer.trackTo(@unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE)
    end
    java_overload :wander, 0
    

    def visitIfAtMidPoint(geographicMapCellPosition)
        unitLayer = @associatedAdvancedRTSGameLayer
        if geographicMapCellPosition != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION && @nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition
            point = geographicMapCellPosition.getMidPoint()
            afterNextPoint = @afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            beyondMidPoint = true
            if geographicMapCellPosition.getColumn() == @afterNextUnvisitedPathGeographicMapCellPosition.getColumn()
            elsif point.getX() < afterNextPoint.getX()
                if unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()
                    beyondMidPoint = false
                end
            else
                if unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()
                    beyondMidPoint = false
                end
            end
            if geographicMapCellPosition.getRow() == @afterNextUnvisitedPathGeographicMapCellPosition.getRow()
            elsif point.getY() < afterNextPoint.getY()
                if unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()
                    beyondMidPoint = false
                end
            else
                if unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()
                    beyondMidPoint = false
                end
            end
            if beyondMidPoint
                return @currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
            end
        end
        return false
    end
    java_overload :visitIfAtMidPoint, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def processTargetList()
        index = ((((self.getPossibleTargetList().size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            layerInterface = self.getPossibleTargetList().get(index)
            if layerInterface.isDestroyed()
                self.getPossibleTargetList().remove(layerInterface)
            else
                self.onEnemyMovement(layerInterface)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if @targetWithoutCachedPathLayerInterface != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
            @waitingOnTargetPath = true
            @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().GREEN)
            self.runWaypointPathTask(@currentTargetLayerInterfaceP)
            @targetWithoutCachedPathLayerInterface = ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
        end
        self.getPossibleTargetList().clear()
    end
    java_overload :processTargetList, 0
    

    # throws Exception
    def processTargeting()
        if @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance() && (self.isInSensorRange(@currentTargetLayerInterfaceP, self.getCurrentTargetDistance()) || self.isTrackingWaypoint() || @targetWithoutSensors)
            if @currentTargetLayerInterfaceP.isDestroyed()
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(@associatedAdvancedRTSGameLayer)
                @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.KILL, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().ORANGE)
                self.clearTarget()
                return
            end
            dx = 0
            dy = 0
            associatedAdvancedRTSGameLayer2 = @associatedAdvancedRTSGameLayer
            if self.isTrackingWaypoint()
                self.updateCurrentPathGeographicMapCellPosition()
                point = @nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP
                geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP()
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP()
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(@associatedAdvancedRTSGameLayer, dx, dy)
            else
                @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(@associatedAdvancedRTSGameLayer, dx, dy)
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (@currentTargetLayerInterfaceP.getXP() + @currentTargetLayerInterfaceP.getHalfWidth())
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (@currentTargetLayerInterfaceP.getYP() + @currentTargetLayerInterfaceP.getHalfHeight())
            end
            @associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        else
            if @associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()
                @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.STOP, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW)
            end
            @associatedAdvancedRTSGameLayer.allStop()
        end
    end
    java_overload :processTargeting, 0
    

    # throws Exception
    def updateCurrentPathGeographicMapCellPosition()
        self.setLastPathGeographicMapCellPosition(self.getCurrentPathGeographicMapCellPosition())
        self.setCurrentPathGeographicMapCellPosition(@associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        self.setNextUnvisitedPathGeographicMapCellPosition(@currentGeographicMapCellHistoryP.getFirstUnvisited())
        @afterNextUnvisitedPathGeographicMapCellPosition = @currentGeographicMapCellHistoryP.getAfterIfNotLast(@nextUnvisitedPathGeographicMapCellPositionP)
        if self.getCurrentPathGeographicMapCellPosition() != @nextUnvisitedPathGeographicMapCellPositionP
            @progressTimeDelayHelper.setStartTimeTNT()
        end
    end
    java_overload :updateCurrentPathGeographicMapCellPosition, 0
    

    # throws Exception
    def setWaypointPath(waypointLayer)
        if @waypointPathsListP.size() != 0
            self.setCurrentTargetLayerInterface(waypointLayer)
            self.setCurrentTargetDistance(2147483647)
            self.setRandomGeographicMapCellHistory(@waypointPathsListP)
        else
            waypointLayer.getWaypointBehavior().getWaypoint().visit(@associatedAdvancedRTSGameLayer)
            @associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(@unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW)
            self.updatePathOnTargetMove(@unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT)
        end
    end
    java_overload :setWaypointPath, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
    

    # throws Exception
    def runWaypointPathTask(waypointLayer)
        self.setWaypointPathsList(@@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList)
        if @waypointPathRunnable.isRunning()
            raise StandardError.new("Should never be running here")
        end
        @waypointPathRunnable.setRunning(true)
        @waypointPathRunnable.setUnitLayer(@associatedAdvancedRTSGameLayer)
        @waypointPathRunnable.setTargetLayer(waypointLayer)
        @pathFindingThreadPool.runTaskWithPriority(@waypointPathRunnable)
    end
    java_overload :runWaypointPathTask, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
    

    # throws Exception
    def removeWaypoint(waypointLayer, reason)
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(@associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
        @targetListP.remove(waypointLayer)
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(@associatedAdvancedRTSGameLayer, self, @targetListP)
        if @currentTargetLayerInterfaceP == waypointLayer
            @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(@associatedAdvancedRTSGameLayer)
            self.clearTarget()
        end
    end
    java_overload :removeWaypoint, 2, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    # throws Exception
    def clearTarget()
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(@associatedAdvancedRTSGameLayer)
        self.setCurrentTargetLayerInterface(::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance())
        self.setTrackingWaypoint(false)
        self.setCurrentTargetDistance(2147483647)
        ::Org::Allbinary::Game::Tracking::TrackingEventHandler.getInstance().fireEvent(@associatedAdvancedRTSGameLayer.getTrackingEvent())
    end
    java_overload :clearTarget, 0
    

    def isWaypointListEmptyOrOnlyTargets()
        list = @targetListP
        if list.size() == 0
            return true
        end
        index = ((((list.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            layerInterface = list.get(index)
            if layerInterface.isWaypointListEmptyOrOnlyTargets()
                return false
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return true
    end
    java_overload :isWaypointListEmptyOrOnlyTargets, 0
    

    def isCloseRange(layerInterface, targetDistance)
        return targetDistance < @closeRange + layerInterface.getHalfHeight()
    end
    java_overload :isCloseRange, 2, -> { [::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer)) && java_overload_args[1].is_a?(::Integer) end
    

    def isInSensorRange(layerInterface, targetDistance)
        return targetDistance < @sensorRange + layerInterface.getHalfHeight()
    end
    java_overload :isInSensorRange, 2, -> { [::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer)) && java_overload_args[1].is_a?(::Integer) end
    

    def getCurrentTargetingStateString()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        if @currentTargetLayerInterfaceP != ::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer.getNullInstance()
            stringBuffer.append(TARGET_LAYER)
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE)
            stringBuffer.append(@currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with")
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE)
            stringBuffer.append(TARGET_DISTANCE)
            stringBuffer.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE)
            stringBuffer.appendint(((self.getCurrentTargetDistance()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        end
        return stringBuffer.to_s
    end
    java_overload :getCurrentTargetingStateString, 0
    

    # throws Exception
    def addWaypointFromUser(advancedRTSGameLayer)
        if advancedRTSGameLayer.isDestroyed()
            raise StandardError.new("Trying to add a dead: " + (advancedRTSGameLayer).java_text)
        end
        @associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(@associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        @targetListP.clear()
        @targetListP.add(advancedRTSGameLayer)
        self.clearTarget()
    end
    java_overload :addWaypointFromUser, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
    

    # throws Exception
    def addBuildingChase(allbinaryLayer, cellPosition)
        if !(@buildingSteeringVisitor.getList().contains(allbinaryLayer))
            @buildingSteeringVisitor.getList().add(allbinaryLayer)
            @buildingSteeringVisitor.getPositionList().add(cellPosition)
        end
        if !(self.getSteeringVisitorList().contains(@buildingSteeringVisitor))
            self.getSteeringVisitorList().add(@buildingSteeringVisitor)
        end
    end
    java_overload :addBuildingChase, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayer, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def buildingChase(allbinaryLayer, cellPosition)
        return @associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    end
    java_overload :buildingChase, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayer, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    def getNextUnvisitedPathGeographicMapCellPosition()
        return @nextUnvisitedPathGeographicMapCellPositionP
    end
    java_overload :getNextUnvisitedPathGeographicMapCellPosition, 0
    

    def setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition)
        @associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(@associatedAdvancedRTSGameLayer, @nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        @nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
    end
    java_overload :setNextUnvisitedPathGeographicMapCellPosition, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end

    def self.runningWaypointPathList()
        GDWaypointBehavior2.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList) ? @@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList : nil
    end

    def self.runningWaypointPathList=(value)
        GDWaypointBehavior2.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:TARGET_DISTANCE, "Target Distance")
        const_set(:TARGET_LAYER, "Target Layer")
        begin
            @@jfields_org_allbinary_game_layer_waypoint_GDWaypointBehavior2_runningWaypointPathList = ::Org::Allbinary::Util::BasicArrayListD.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:TARGET_DISTANCE, :TARGET_LAYER].include?(name)
            GDWaypointBehavior2.java_static_fields
            return GDWaypointBehavior2.const_get(name, false) if GDWaypointBehavior2.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PathFindingLayerInterface, "org/allbinary/game/layer/PathFindingLayerInterface" unless const_defined?(:PathFindingLayerInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :WaypointPathRunnable, "org/allbinary/game/layer/WaypointPathRunnable" unless const_defined?(:WaypointPathRunnable, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :WaypointPathRunnableBase, "org/allbinary/game/layer/WaypointPathRunnableBase" unless const_defined?(:WaypointPathRunnableBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Unit; autoload :UnitWaypointStrings, "org/allbinary/game/layer/unit/UnitWaypointStrings" unless const_defined?(:UnitWaypointStrings, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Tracking; autoload :TrackingEventHandler, "org/allbinary/game/tracking/TrackingEventHandler" unless const_defined?(:TrackingEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :LayerDistanceUtil, "org/allbinary/math/LayerDistanceUtil" unless const_defined?(:LayerDistanceUtil, false); end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :ThreadPool, "org/allbinary/thread/ThreadPool" unless const_defined?(:ThreadPool, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListUtil, "org/allbinary/util/BasicArrayListUtil" unless const_defined?(:BasicArrayListUtil, false); end; end; end
autoload :WaypointBase, "org/allbinary/game/layer/waypoint/WaypointBase" unless const_defined?(:WaypointBase, false)

begin
    GDWaypointBehavior2.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

