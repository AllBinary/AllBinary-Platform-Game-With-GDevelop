# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

defmodule GDWaypointBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: WaypointBehaviorBase
  def jinterfaces(), do: [WaypointEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onWaypointEvent), do: RTSLayerEvent
  def jparam_type(:jm_addWaypointFromUser), do: PathFindingLayerInterface
  def jparam_type(:jm_addWaypointFromBuilding), do: PathFindingLayerInterface
  def jparam_type(:jm_setRandomGeographicMapCellHistory), do: BasicArrayList
  def jparam_type(:jm_setGeographicMapCellHistoryPath), do: BasicArrayList
  def jparam_type(:jm_moveAwayFromBuilding), do: PathFindingLayerInterface
  def jparam_type(:jm_setWaypointPathsList), do: BasicArrayList
  def jparam_type(:jm_setLastPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setCurrentPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setSensorAction), do: SensorAction
  def jparam_type(:jm_setCurrentTargetLayerInterface), do: CollidableDestroyableDamageableLayer
  def jparam_type(_), do: nil

def jstatic_DEFAULT(), do: JR.static_get(__MODULE__, :DEFAULT, fn -> nil end)
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DEFAULT, fn -> jstatic_set_DEFAULT(ImmutableBasicArrayList.jnew("DefaultAndImmutable", 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :unitWaypointStrings, nil)
    JR.put(this, :longWeaponRange, 0)
    JR.put(this, :sensorAction, nil)
    JR.put(this, :completeTimeDelayHelper, nil)
    JR.put(this, :currentGeographicMapCellHistoryP, nil)
    JR.put(this, :lastPathGeographicMapCellPosition, nil)
    JR.put(this, :currentPathGeographicMapCellPosition, nil)
    JR.put(this, :FAKE_WAYPOINT_LAYER, nil)
    JR.put(this, :targetListP, nil)
    JR.put(this, :moving, false)
    JR.put(this, :movingFromStopped, false)
    JR.put(this, :waypointPathsListP, nil)
    JR.put(this, :possibleTargetList, nil)
    JR.put(this, :currentTargetDistance, 0)
    JR.put(this, :currentTargetLayerInterfaceP, nil)
    JR.put(this, :currentTargetGeographicMapCellPosition, nil)
    JR.put(this, :trackingWaypoint, false)
    JR.put(this, :associatedAdvancedRTSGameLayer, nil)
    JR.put(this, :repeatedToLong, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :unitWaypointStrings, UnitWaypointStrings.jm_getInstance())
        JR.put(this, :longWeaponRange, 0)
        JR.rput(this, :sensorAction, JR.get(SensorActionFactory.jm_getInstance(), :ATTACK))
        
        
        JR.rput(this, :lastPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :currentPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        JR.put(this, :moving, false)
        JR.put(this, :movingFromStopped, false)
        JR.rput(this, :waypointPathsListP, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        
        JR.put(this, :currentTargetDistance, J.Integer.jstatic_MAX_VALUE())
        JR.rput(this, :currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.rput(this, :currentTargetGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        JR.rput(this, :repeatedToLong, TimeDelayHelper.jnew(22000))
    nil
  end


  def jnew(p_associatedAdvancedRTSGameLayer, p_fakeWaypoint) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint)
    this
  end

  def jinit(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      WaypointBehaviorBase.jinit(this)
      jinitfields(this)
        JR.rput(this, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.rput(this, :completeTimeDelayHelper, TimeDelayHelper.jnew(30000))
        JR.rput(this, :targetListP, BasicArrayListD.jnew())
        JR.rput(this, :possibleTargetList, BasicArrayListD.jnew())
        JR.call(this, :jm_setWaypointPathsList, [GDWaypointBehavior.jstatic_DEFAULT()])
        JR.rput(this, :currentGeographicMapCellHistoryP, GeographicMapCellHistory.jnew())
        JR.rput(this, :FAKE_WAYPOINT_LAYER, p_fakeWaypoint)
    end)
  end


  def jm_initRange(this, p_weaponRange) when is_integer(p_weaponRange) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :longWeaponRange, div(p_weaponRange, 2))
    end)
  end

  def jm_initRange(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_initRange, [this, a1])


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onWaypointEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_advancedRTSGameLayer = JR.call(p_event, :jm_getRtsLayer, [])
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_onWaypointEvent, [JR.get(this, :associatedAdvancedRTSGameLayer), l_advancedRTSGameLayer])
        if JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_isSelected, []) do
            JR.call(this, :jm_addWaypointFromUser, [l_advancedRTSGameLayer])
        else
            if JR.call(l_advancedRTSGameLayer, :jm_shouldAddWaypointFromBuilding, []) do
            __MODULE__.jm_addWaypointFromBuilding(this, l_advancedRTSGameLayer)
        end
        end
    end)
  end


  def jm_addWaypointFromUser(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addWaypointFromBuilding(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_advancedRTSGameLayer == JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_getWaypointLayer, [])) || (JR.call(p_advancedRTSGameLayer, :jm_getParentLayer, []) == JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getParentLayer, []))) do
            if !JR.call(JR.get(this, :targetListP), :jm_contains, [p_advancedRTSGameLayer]) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_addWaypointFromBuilding, [JR.get(this, :associatedAdvancedRTSGameLayer), p_advancedRTSGameLayer])
                if JR.call(p_advancedRTSGameLayer, :jm_isDestroyed, []) do
                    throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(p_advancedRTSGameLayer))})
                end
                JR.call(JR.get(this, :targetListP), :jm_add, [p_advancedRTSGameLayer])
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_addWaypointFromBuildingList, [JR.get(this, :associatedAdvancedRTSGameLayer), p_advancedRTSGameLayer, JR.get(this, :targetListP)])
            end
        end
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    _ = this
    false
  end


  def jm_insertWaypoint(this, p_index, p_rtsLayer) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_canInsertWaypoint, [p_index, p_rtsLayer]) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_insertWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), p_index, p_rtsLayer, JR.call(this, :jm_getName, [])])
            if JR.call(p_rtsLayer, :jm_isDestroyed, []) do
                throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(p_rtsLayer))})
            end
            JR.call(JR.get(this, :targetListP), :jm_addAt, [p_index, p_rtsLayer])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_insertWaypointList, [JR.get(this, :associatedAdvancedRTSGameLayer), p_index, p_rtsLayer, JR.call(this, :jm_getName, []), JR.get(this, :targetListP)])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_insertWaypoint(this, a1, a2), do: JR.scall(WaypointBehaviorBase, :jm_insertWaypoint, [this, a1, a2])


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isMoving, []) do
            JR.call(this, :jm_setMovingFromStopped, [false])
        else
            JR.call(this, :jm_setMovingFromStopped, [true])
        end
        JR.call(this, :jm_setMoving, [false])
    end)
  end


  def jm_setRandomGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_pathsList == JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_setRandomGeographicMapCellHistory, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            throw({:jreturn, nil})
        end
        l_size = JR.call(p_pathsList, :jm_size, [])
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_setRandomGeographicMapCellHistoryList, [JR.get(this, :associatedAdvancedRTSGameLayer), p_pathsList])
        if (l_size > 0) do
            l_geographicMapCellPositionBasicArrayList = JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getRandom, [p_pathsList])
            JR.call(this, :jm_setGeographicMapCellHistoryPath, [l_geographicMapCellPositionBasicArrayList])
        end
    end)
  end


  def jm_setGeographicMapCellHistoryPath(this, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        if JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_isShowMoreCaptionStates, []) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :PATHING), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
        end
        JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_init, [])
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_init, [JR.get(this, :currentGeographicMapCellHistoryP), p_geographicMapCellPositionBasicArrayList])
        JR.call(this, :jm_setTrackingWaypoint, [true])
        JR.call(JR.call(this, :jm_getCompleteTimeDelayHelper, []), :jm_setStartTimeTNT, [])
    end)
  end


  def jm_canInsertWaypoint(this, p_index, p_rtsLayer) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :targetListP), :jm_size, []) > 4) do
            nil
        else
            if JR.call(JR.get(this, :targetListP), :jm_contains, [p_rtsLayer]) do
            nil
        else
            throw({:jreturn, true})
        end
        end
        throw({:jreturn, false})
    end)
  end

  def jm_canInsertWaypoint(this, a1, a2), do: JR.scall(WaypointBehaviorBase, :jm_canInsertWaypoint, [this, a1, a2])


  def jm_addBuildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_moveAwayFromBuilding(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, [])
        if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, nil})
        end
        l_list = JR.call(JR.call(p_buildingLayer, :jm_getGeographicMapCellPositionArea, []), :jm_getOccupyingGeographicMapCellPositionList, [])
        if JR.call(l_list, :jm_contains, [l_geographicMapCellPosition]) do
            if JR.call(this, :jm_insertWaypoint, [0, JR.get(this, :FAKE_WAYPOINT_LAYER)]) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_moveAwayFromBuilding, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(this, :jm_setCurrentTargetLayerInterface, [JR.get(this, :FAKE_WAYPOINT_LAYER)])
                l_pathsList = JR.call(p_buildingLayer, :jm_getMoveOutOfBuildAreaPath, [l_geographicMapCellPosition])
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_setClosestGeographicMapCellHistory, [l_pathsList])
            end
        end
    end)
  end


  def jm_needToMove(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_needToMove, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
        if ((JR.call(this, :jm_isTrackingWaypoint, []) || (JR.get(this, :sensorAction) == JR.get(SensorActionFactory.jm_getInstance(), :EVADE))) || (((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.call(this, :jm_getCurrentTargetDistance, []) >= JR.add(JR.get(this, :longWeaponRange), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))))) do
            JR.call(JR.get(this, :repeatedToLong), :jm_setStartTimeTNT, [])
            throw({:jreturn, true})
        end
        if JR.call(JR.get(this, :repeatedToLong), :jm_isTimeTNT, []) do
            l_message = "Repeating too long: " <> JR.str(JR.call(this, :jm_getMovementLogicAsString, []))
            ForcedLogUtil.jm_log(l_message, JR.get(this, :associatedAdvancedRTSGameLayer))
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getMovementLogicAsString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["isTrackingWaypoint: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isTrackingWaypoint, [])])
        JR.call(l_stringBuffer, :jm_append, [" sensorAction: "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :sensorAction), :name)])
        JR.call(l_stringBuffer, :jm_append, [" getCurrentTargetLayerInterface: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :currentTargetLayerInterfaceP)])])
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(l_stringBuffer, :jm_append, [" Target Range: "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getCurrentTargetDistance, [])])
            JR.call(l_stringBuffer, :jm_append, [" >= "])
            JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.add(JR.get(this, :longWeaponRange), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_isMovingFromStopped(this) do
    _ = this
    JR.get(this, :movingFromStopped)
  end


  def jm_setMovingFromStopped(this, p_movingFromStopped) when is_boolean(p_movingFromStopped) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :movingFromStopped, p_movingFromStopped)
    end)
  end

  def jm_setMovingFromStopped(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setMovingFromStopped, [this, a1])


  def jm_setWaypointPathsList(this, p_waypointPathsList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :waypointPathsListP, p_waypointPathsList)
    end)
  end


  def jm_getWaypointPathsList(this) do
    _ = this
    JR.get(this, :waypointPathsListP)
  end


  def jm_isMoving(this) do
    _ = this
    JR.get(this, :moving)
  end


  def jm_setMoving(this, p_moving) when is_boolean(p_moving) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :moving, p_moving)
    end)
  end

  def jm_setMoving(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setMoving, [this, a1])


  def jm_isTrackingWaypoint(this) do
    _ = this
    JR.get(this, :trackingWaypoint)
  end


  def jm_getPossibleTargetList(this) do
    _ = this
    JR.get(this, :possibleTargetList)
  end


  def jm_setLastPathGeographicMapCellPosition(this, p_lastPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :lastPathGeographicMapCellPosition, p_lastPathGeographicMapCellPosition)
    end)
  end


  def jm_getLastPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :lastPathGeographicMapCellPosition)
  end


  def jm_setCurrentPathGeographicMapCellPosition(this, p_currentPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_setCurrentPathGeographicMapCellPosition, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.get(this, :currentPathGeographicMapCellPosition), p_currentPathGeographicMapCellPosition])
        JR.rput(this, :currentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition)
    end)
  end


  def jm_getCurrentPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :currentPathGeographicMapCellPosition)
  end


  def jm_setSensorAction(this, p_sensorAction) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :sensorAction, p_sensorAction)
    end)
  end


  def jm_getSensorAction(this) do
    _ = this
    JR.get(this, :sensorAction)
  end


  def jm_getTargetList(this) do
    _ = this
    JR.get(this, :targetListP)
  end


  def jm_setCurrentTargetLayerInterface(this, p_currentTargetLayerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentTargetLayerInterfaceP, p_currentTargetLayerInterface)
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.rput(this, :currentTargetGeographicMapCellPosition, JR.call((JR.get(this, :currentTargetLayerInterfaceP)), :jm_getCurrentGeographicMapCellPosition, []))
        else
            JR.rput(this, :currentTargetGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        end
    end)
  end


  def jm_getCurrentTargetLayerInterface(this) do
    _ = this
    JR.get(this, :currentTargetLayerInterfaceP)
  end


  def jm_setCurrentTargetDistance(this, p_currentTargetDistance) when is_integer(p_currentTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentTargetDistance, p_currentTargetDistance)
    end)
  end

  def jm_setCurrentTargetDistance(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setCurrentTargetDistance, [this, a1])


  def jm_getCurrentTargetDistance(this) do
    _ = this
    JR.get(this, :currentTargetDistance)
  end


  def jm_getCompleteTimeDelayHelper(this) do
    _ = this
    JR.get(this, :completeTimeDelayHelper)
  end


  def jm_getCurrentGeographicMapCellHistory(this) do
    _ = this
    JR.get(this, :currentGeographicMapCellHistoryP)
  end


  def jm_setTrackingWaypoint(this, p_trackingWaypoint) when is_boolean(p_trackingWaypoint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :trackingWaypoint, p_trackingWaypoint)
    end)
  end

  def jm_setTrackingWaypoint(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setTrackingWaypoint, [this, a1])
end


