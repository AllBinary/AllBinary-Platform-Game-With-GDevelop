# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

defmodule GDWaypointBehavior2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDWaypointBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_onEnemyMovement), do: PathFindingLayerInterface
  def jparam_type(:jm_updatePathOnTargetMove), do: String
  def jparam_type(:jm_setTarget), do: PathFindingLayerInterface
  def jparam_type(:jm_setGeographicMapCellHistoryPath), do: BasicArrayList
  def jparam_type(:jm_visitIfAtMidPoint), do: GeographicMapCellPosition
  def jparam_type(:jm_setWaypointPath), do: PathFindingLayerInterface
  def jparam_type(:jm_runWaypointPathTask), do: PathFindingLayerInterface
  def jparam_type(:jm_addWaypointFromUser), do: PathFindingLayerInterface
  def jparam_type(:jm_setNextUnvisitedPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(_), do: nil

def jstatic_TARGET_DISTANCE(), do: "Target Distance"
  def jstatic_set_TARGET_DISTANCE(value), do: JR.static_put(__MODULE__, :TARGET_DISTANCE, value)
def jstatic_TARGET_LAYER(), do: "Target Layer"
  def jstatic_set_TARGET_LAYER(value), do: JR.static_put(__MODULE__, :TARGET_LAYER, value)
def jstatic_runningWaypointPathList(), do: JR.static_get(__MODULE__, :runningWaypointPathList, fn -> nil end)
  def jstatic_set_runningWaypointPathList(value), do: JR.static_put(__MODULE__, :runningWaypointPathList, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :runningWaypointPathList, fn -> jstatic_set_runningWaypointPathList(BasicArrayListD.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :unitWaypointStrings_pGDWaypointBehavior2, nil)
    JR.put(this, :layerDistanceUtil, nil)
    JR.put(this, :pathFindingThreadPool, nil)
    JR.put(this, :targetWithoutSensors, false)
    JR.put(this, :sensorRange, 0)
    JR.put(this, :closeRange, 0)
    JR.put(this, :progressTimeDelayHelper, nil)
    JR.put(this, :nextUnvisitedPathGeographicMapCellPositionP, nil)
    JR.put(this, :afterNextUnvisitedPathGeographicMapCellPosition, nil)
    JR.put(this, :wanderPathsList, nil)
    JR.put(this, :waypointPathRunnable, nil)
    JR.put(this, :waitingOnTargetPath, false)
    JR.put(this, :waitingOnWaypointPath, false)
    JR.put(this, :targetWithoutCachedPathLayerInterface, nil)
    JR.put(this, :buildingSteeringVisitor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :unitWaypointStrings_pGDWaypointBehavior2, UnitWaypointStrings.jm_getInstance())
        JR.rput(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.rput(this, :pathFindingThreadPool, PathFindingThreadPool.jm_getInstance())
        JR.put(this, :targetWithoutSensors, true)
        JR.put(this, :sensorRange, 0)
        JR.put(this, :closeRange, 0)
        
        JR.rput(this, :nextUnvisitedPathGeographicMapCellPositionP, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.rput(this, :afterNextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        
        
        JR.rput(this, :targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.rput(this, :buildingSteeringVisitor, BuildingSteeringVisitor.jnew(this))
    nil
  end


  def jnew(p_ownerAdvancedRTSGameLayer, p_fakeWaypoint) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint)
    this
  end

  def jinit(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDWaypointBehavior.jinit(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint)
        GDWaypointBehavior2.jinitfields(this)
        JR.rput(this, :progressTimeDelayHelper, TimeDelayHelper.jnew(5000))
        JR.rput(this, :wanderPathsList, BasicArrayListD.jnew())
        JR.rput(this, :waypointPathRunnable, WaypointPathRunnable.jnew())
    end)
  end


  def jm_initRange(this, p_weaponRange) when is_integer(p_weaponRange) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(GDWaypointBehavior, :jm_initRange, [this, p_weaponRange])
        JR.put(this, :closeRange, p_weaponRange)
        JR.put(this, :sensorRange, JR.int32(p_weaponRange * 4))
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_initRange, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.get(this, :closeRange), JR.get(this, :sensorRange)])
    end)
  end

  def jm_initRange(this, a1), do: JR.scall(GDWaypointBehavior, :jm_initRange, [this, a1])


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :waypointPathsListP) == GDWaypointBehavior.jstatic_DEFAULT()) do
            throw({:jreturn, nil})
        end
        if ((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.call(JR.call(this, :jm_getCurrentGeographicMapCellHistory, []), :jm_getTotalVisited, []) > JR.call(JR.call(this, :jm_getCurrentGeographicMapCellHistory, []), :jm_getTotalNotVisited, []))) do
            JR.call(this, :jm_updatePathOnTargetMove, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :VISITED_MOST_OF_THE_PATH)])
        end
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            if (JR.get(this, :waypointPathsListP) != GDWaypointBehavior2.jstatic_runningWaypointPathList()) do
                JR.call(JR.get(this, :waypointPathRunnable), :jm_setRunning, [false])
                if JR.get(this, :waitingOnTargetPath) do
                    __MODULE__.jm_setTargetPath(this)
                else
                    if JR.get(this, :waitingOnWaypointPath) do
                    __MODULE__.jm_setWaypointPath(this, JR.call(JR.get(this, :waypointPathRunnable), :jm_getTargetLayer, []))
                else
                    throw({:jexception, JR.exception("Exception", "Should not happen")})
                end
                end
            else
                JR.call(this, :jm_updatePathOnTargetMove, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :RETURNING_AS_WAYPOINT_PATH_LIST)])
                throw({:jreturn, nil})
            end
        end
        __MODULE__.jm_processTargetList(this)
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            __MODULE__.jm_processWaypoint(this)
        else
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            __MODULE__.jm_processTargeting(this)
        else
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            __MODULE__.jm_teleportIfNoProgress(this)
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_onEnemyMovement(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anotherTargetDistance = JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [JR.get(this, :associatedAdvancedRTSGameLayer), p_layerInterface])
        if (p_layerInterface == JR.get(this, :currentTargetLayerInterfaceP)) do
            JR.call(this, :jm_setCurrentTargetDistance, [l_anotherTargetDistance])
        else
            __MODULE__.jm_processPossibleTarget(this, p_layerInterface, l_anotherTargetDistance)
        end
    end)
  end


  def jm_processPossibleTarget(this, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_isShorterThanCurrentTargetDistance = (JR.call(this, :jm_getCurrentTargetDistance, []) > p_anotherTargetDistance)
        l_isCurrentTargetDestroyed = ((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, []))
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processPossibleTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, p_layerInterface, p_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed])
        if ((JR.call(this, :jm_isWaypointListEmptyOrOnlyTargets, []) && JR.call(this, :jm_isInSensorRange, [p_layerInterface, p_anotherTargetDistance])) && ((l_isShorterThanCurrentTargetDistance || l_isCurrentTargetDestroyed))) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processSetTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, p_layerInterface, p_anotherTargetDistance])
            JR.call(this, :jm_setTargetWithDistance, [p_layerInterface, p_anotherTargetDistance])
        else
            if (__MODULE__.jm_isCloseRange(this, p_layerInterface, p_anotherTargetDistance) && ((l_isShorterThanCurrentTargetDistance || l_isCurrentTargetDestroyed))) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processPossibleTargetCloser, [JR.get(this, :associatedAdvancedRTSGameLayer), this, p_layerInterface, p_anotherTargetDistance])
            JR.call(this, :jm_setTargetWithDistance, [p_layerInterface, p_anotherTargetDistance])
        end
        end
    end)
  end

  def jm_processPossibleTarget(this, a1, a2), do: JR.scall(GDWaypointBehavior, :jm_processPossibleTarget, [this, a1, a2])


  def jm_teleportIfNoProgress(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(this, :jm_isTrackingWaypoint, []) do
            if (JR.call(JR.get(this, :progressTimeDelayHelper), :jm_isTimeTNT, []) && (JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) do
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_teleportTo, [JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP)])
            end
            if JR.call(JR.call(this, :jm_getCompleteTimeDelayHelper, []), :jm_isTimeTNT, []) do
                l_geographicMapCellPosition = JR.call(JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getTracked, []), :jm_get, [(JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getSize, []) - 1)])
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_teleportTo, [l_geographicMapCellPosition])
            end
        end
    end)
  end


  def jm_updatePathOnTargetMove(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_currentTargetLayerInterface = JR.get(this, :currentTargetLayerInterfaceP)
        if (l_currentTargetLayerInterface != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            l_geographicMapCellPosition = JR.call((l_currentTargetLayerInterface), :jm_getCurrentGeographicMapCellPosition, [])
            if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
                throw({:jreturn, nil})
            end
            if (JR.get(this, :currentTargetGeographicMapCellPosition) != l_geographicMapCellPosition) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_targetMovedSoRetarget, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(this, :jm_setWaypointPathsList, [GDWaypointBehavior.jstatic_DEFAULT()])
                JR.call(this, :jm_setTarget, [l_currentTargetLayerInterface])
            else
                nil
            end
        else
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
    end)
  end

  def jm_updatePathOnTargetMove(this, a1), do: JR.scall(GDWaypointBehavior, :jm_updatePathOnTargetMove, [this, a1])


  def jm_setTarget(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anotherTargetDistance = JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [JR.get(this, :associatedAdvancedRTSGameLayer), p_layerInterface])
        JR.call(this, :jm_setTargetWithDistance, [p_layerInterface, l_anotherTargetDistance])
    end)
  end


  def jm_setTargetWithDistance(this, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_setTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, p_layerInterface, p_anotherTargetDistance])
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :TARGET), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_setLoad, [0])
        JR.call(this, :jm_setCurrentTargetDistance, [p_anotherTargetDistance])
        JR.call(this, :jm_setCurrentTargetLayerInterface, [p_layerInterface])
        JR.call(this, :jm_setTrackingWaypoint, [false])
        JR.call(JR.get(this, :targetListP), :jm_clear, [])
        if (!__MODULE__.jm_isCloseRange(this, p_layerInterface, p_anotherTargetDistance) && JR.call(this, :jm_canInsertWaypoint, [0, JR.get(this, :currentTargetLayerInterfaceP)])) do
            l_geographicMapCellPosition = JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, [])
            if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
                throw({:jreturn, nil})
            end
            l_pathFindingLayerInterface = (JR.get(this, :currentTargetLayerInterfaceP))
            l_waypoint = JR.call(JR.call(l_pathFindingLayerInterface, :jm_getWaypointBehavior, []), :jm_getWaypoint, [])
            l_list = JR.call(l_waypoint, :jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition])
            JR.call(this, :jm_setWaypointPathsList, [l_list])
            if (JR.get(this, :waypointPathsListP) == JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])) do
                JR.rput(this, :targetWithoutCachedPathLayerInterface, JR.get(this, :currentTargetLayerInterfaceP))
            else
                if (JR.call(JR.get(this, :waypointPathsListP), :jm_size, []) != 0) do
                __MODULE__.jm_setTargetPath(this)
            end
            end
        end
    end)
  end

  def jm_setTargetWithDistance(this, a1, a2), do: JR.scall(GDWaypointBehavior, :jm_setTargetWithDistance, [this, a1, a2])


  def jm_setTargetPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            if JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, []) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_setTargetPath, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :KILL), JR.get(BasicColorFactory.jm_getInstance(), :ORANGE)])
                JR.call(this, :jm_clearTarget, [])
                throw({:jreturn, nil})
            end
            if (JR.get(this, :currentTargetLayerInterfaceP) == JR.call(JR.get(this, :waypointPathRunnable), :jm_getTargetLayer, [])) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_setTargetPathIgnoreNewPath, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
                JR.call(this, :jm_insertWaypoint, [0, JR.get(this, :currentTargetLayerInterfaceP)])
                JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :waypointPathsListP)])
            end
        end
    end)
  end


  def jm_setGeographicMapCellHistoryPath(this, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setCurrentPathGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()])
        JR.call(this, :jm_setNextUnvisitedPathGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()])
        JR.scall(GDWaypointBehavior, :jm_setGeographicMapCellHistoryPath, [this, p_geographicMapCellPositionBasicArrayList])
    end)
  end


  def jm_processWaypoint(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :targetListP), :jm_size, [])
        if (l_size > 0) do
            l_targetLayer = JR.call(JR.get(this, :targetListP), :jm_get, [0])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), this, l_targetLayer, l_size])
            if JR.call(l_targetLayer, :jm_isDestroyed, []) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :WAYPOINT_DESTROYED_SHORT), JR.get(BasicColorFactory.jm_getInstance(), :YELLOW)])
                __MODULE__.jm_removeWaypoint(this, l_targetLayer, JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :WAYPOINT_DESTROYED))
            else
                l_geographicMapCellPosition = JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, [])
                if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
                    throw({:jreturn, nil})
                end
                if JR.call(this, :jm_isTrackingWaypoint, []) do
                    JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processWaypointTracked, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
                    if __MODULE__.jm_visitIfAtMidPoint(this, l_geographicMapCellPosition) do
                        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processWaypointTrackedVisit, [JR.get(this, :associatedAdvancedRTSGameLayer), l_geographicMapCellPosition])
                    end
                    if (JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_isAllVisited2, []) && (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
                        l_oldWaypointLayer = JR.get(this, :currentTargetLayerInterfaceP)
                        JR.call(JR.call(JR.call(l_oldWaypointLayer, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_visit, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :ALL_VISITED_SHORT), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
                        JR.call(this, :jm_updatePathOnTargetMove, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :_ALL_VISITED_SHORT)])
                    end
                else
                    if ((JR.get(this, :currentTargetLayerInterfaceP) == CollidableDestroyableDamageableLayer.jm_getNullInstance()) || JR.get(this, :waypointOverridesAttacking)) do
                    l_list = JR.call(JR.call(JR.call(l_targetLayer, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsListFromCacheOnly, [l_geographicMapCellPosition])
                    JR.call(this, :jm_setWaypointPathsList, [l_list])
                    if (JR.get(this, :waypointPathsListP) == JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])) do
                        JR.put(this, :waitingOnWaypointPath, true)
                        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :THINKING), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
                        __MODULE__.jm_runWaypointPathTask(this, l_targetLayer)
                        throw({:jreturn, nil})
                    end
                    __MODULE__.jm_setWaypointPath(this, l_targetLayer)
                end
                end
            end
        end
    end)
  end


  def jm_wander(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_isAllVisited2, []) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_wander, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :WANDERING), JR.get(BasicColorFactory.jm_getInstance(), :RED)])
            JR.call(JR.get(this, :wanderPathsList), :jm_clear, [])
            JR.call(JR.get(this, :wanderPathsList), :jm_add, [JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getSurroundingGeographicMapCellPositionList, [])])
            JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :wanderPathsList)])
        end
        __MODULE__.jm_visitIfAtMidPoint(this, JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, []))
        __MODULE__.jm_updateCurrentPathGeographicMapCellPosition(this)
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_trackTo, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :NEXT_PATH_NODE)])
    end)
  end


  def jm_visitIfAtMidPoint(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_unitLayer = JR.get(this, :associatedAdvancedRTSGameLayer)
        if ((p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP) == p_geographicMapCellPosition)) do
            l_point = JR.call(p_geographicMapCellPosition, :jm_getMidPoint, [])
            l_afterNextPoint = JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getMidPoint, [])
            JR.lset(f, :beyondMidPoint, true)
            if (JR.call(p_geographicMapCellPosition, :jm_getColumn, []) == JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getColumn, [])) do
                nil
            else
                if (JR.call(l_point, :jm_getX, []) < JR.call(l_afterNextPoint, :jm_getX, [])) do
                if (JR.add(JR.call(l_unitLayer, :jm_getXP, []), JR.call(l_unitLayer, :jm_getHalfWidth, [])) < JR.call(l_point, :jm_getX, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            else
                if (JR.add(JR.call(l_unitLayer, :jm_getXP, []), JR.call(l_unitLayer, :jm_getHalfWidth, [])) > JR.call(l_point, :jm_getX, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            end
            end
            if (JR.call(p_geographicMapCellPosition, :jm_getRow, []) == JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getRow, [])) do
                nil
            else
                if (JR.call(l_point, :jm_getY, []) < JR.call(l_afterNextPoint, :jm_getY, [])) do
                if (JR.add(JR.call(l_unitLayer, :jm_getYP, []), JR.call(l_unitLayer, :jm_getHalfHeight, [])) < JR.call(l_point, :jm_getY, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            else
                if (JR.add(JR.call(l_unitLayer, :jm_getYP, []), JR.call(l_unitLayer, :jm_getHalfHeight, [])) > JR.call(l_point, :jm_getY, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            end
            end
            if JR.lget(f, :beyondMidPoint) do
                throw({:jreturn, JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_visit, [p_geographicMapCellPosition])})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processTargetList(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n75128 = fn jloop_n75128, l_index ->
          if (l_index >= 0) do
            l_layerInterface = JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_get, [l_index])
            if JR.call(l_layerInterface, :jm_isDestroyed, []) do
                JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_remove, [l_layerInterface])
            else
                __MODULE__.jm_onEnemyMovement(this, l_layerInterface)
            end
            jloop_n75128.(jloop_n75128, JR.int32(l_index - 1))
          end
        end
        jloop_n75128.(jloop_n75128, JR.int32(JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_size, []) - 1)))
        if (JR.get(this, :targetWithoutCachedPathLayerInterface) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.put(this, :waitingOnTargetPath, true)
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :THINKING_ABOUT_TARGET), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
            __MODULE__.jm_runWaypointPathTask(this, JR.get(this, :currentTargetLayerInterfaceP))
            JR.rput(this, :targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        end
        JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_clear, [])
    end)
  end


  def jm_processTargeting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (((JR.call(this, :jm_isInSensorRange, [JR.get(this, :currentTargetLayerInterfaceP), JR.call(this, :jm_getCurrentTargetDistance, [])]) || JR.call(this, :jm_isTrackingWaypoint, [])) || JR.get(this, :targetWithoutSensors)))) do
            if JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, []) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_targetDestroyed, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :KILL), JR.get(BasicColorFactory.jm_getInstance(), :ORANGE)])
                JR.call(this, :jm_clearTarget, [])
                throw({:jreturn, nil})
            end
            JR.lset(f, :dx, 0)
            JR.lset(f, :dy, 0)
            l_associatedAdvancedRTSGameLayer2 = JR.get(this, :associatedAdvancedRTSGameLayer)
            if JR.call(this, :jm_isTrackingWaypoint, []) do
                __MODULE__.jm_updateCurrentPathGeographicMapCellPosition(this)
                l_point = JR.call(JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP), :jm_getMidPoint, [])
                l_geographicMapCompositeInterface = JR.get(l_associatedAdvancedRTSGameLayer2, :allBinaryGameLayerManagerP)
                l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
                l_tiledLayer = JR.call(l_geographicMapInterface, :jm_getAllBinaryTiledLayer, [])
                JR.lset(f, :dx, JR.add((JR.add(JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getXP, []), JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getHalfWidth, [])) - JR.call(l_point, :jm_getX, [])), JR.call(l_tiledLayer, :jm_getXP, [])))
                JR.lset(f, :dy, JR.add((JR.add(JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getYP, []), JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getHalfHeight, [])) - JR.call(l_point, :jm_getY, [])), JR.call(l_tiledLayer, :jm_getYP, [])))
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processTargeting, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :dx), JR.lget(f, :dy)])
            else
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_processTargetingNonWayPoint, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :dx), JR.lget(f, :dy)])
                JR.lset(f, :dx, ((JR.add(JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getXP, []), JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getHalfWidth, []))) - (JR.add(JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getXP, []), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfWidth, [])))))
                JR.lset(f, :dy, ((JR.add(JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getYP, []), JR.call(l_associatedAdvancedRTSGameLayer2, :jm_getHalfHeight, []))) - (JR.add(JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getYP, []), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))))
            end
            JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_trackToDXY, [JR.lget(f, :dx), JR.lget(f, :dy)])
        else
            if JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_isShowMoreCaptionStates, []) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :STOP), JR.get(BasicColorFactory.jm_getInstance(), :YELLOW)])
            end
            JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_allStop, [])
        end
    end)
  end


  def jm_updateCurrentPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setLastPathGeographicMapCellPosition, [JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, [])])
        JR.call(this, :jm_setCurrentPathGeographicMapCellPosition, [JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, [])])
        JR.call(this, :jm_setNextUnvisitedPathGeographicMapCellPosition, [JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getFirstUnvisited, [])])
        JR.rput(this, :afterNextUnvisitedPathGeographicMapCellPosition, JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getAfterIfNotLast, [JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP)]))
        if (JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, []) != JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP)) do
            JR.call(JR.get(this, :progressTimeDelayHelper), :jm_setStartTimeTNT, [])
        end
    end)
  end


  def jm_setWaypointPath(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :waypointPathsListP), :jm_size, []) != 0) do
            JR.call(this, :jm_setCurrentTargetLayerInterface, [p_waypointLayer])
            JR.call(this, :jm_setCurrentTargetDistance, [J.Integer.jstatic_MAX_VALUE()])
            JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :waypointPathsListP)])
        else
            JR.call(JR.call(JR.call(p_waypointLayer, :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_visit, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :ALREADY_THERE_SHORT), JR.get(BasicColorFactory.jm_getInstance(), :YELLOW)])
            JR.call(this, :jm_updatePathOnTargetMove, [JR.get(JR.get(this, :unitWaypointStrings_pGDWaypointBehavior2), :_ALREADY_THERE_SHORT)])
        end
    end)
  end


  def jm_runWaypointPathTask(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setWaypointPathsList, [GDWaypointBehavior2.jstatic_runningWaypointPathList()])
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            throw({:jexception, JR.exception("Exception", "Should never be running here")})
        end
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setRunning, [true])
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setUnitLayer, [JR.get(this, :associatedAdvancedRTSGameLayer)])
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setTargetLayer, [p_waypointLayer])
        JR.call(JR.get(this, :pathFindingThreadPool), :jm_runTaskWithPriority, [JR.get(this, :waypointPathRunnable)])
    end)
  end


  def jm_removeWaypoint(this, p_waypointLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_removeWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), this, p_waypointLayer, p_reason])
        JR.call(JR.get(this, :targetListP), :jm_remove, [p_waypointLayer])
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_removeWaypointList, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.get(this, :targetListP)])
        if (JR.get(this, :currentTargetLayerInterfaceP) == p_waypointLayer) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_removeWaypointClear, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(this, :jm_clearTarget, [])
        end
    end)
  end

  def jm_removeWaypoint(this, a1, a2), do: JR.scall(GDWaypointBehavior, :jm_removeWaypoint, [this, a1, a2])


  def jm_clearTarget(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_clearTarget, [JR.get(this, :associatedAdvancedRTSGameLayer)])
        JR.call(this, :jm_setCurrentTargetLayerInterface, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
        JR.call(this, :jm_setTrackingWaypoint, [false])
        JR.call(this, :jm_setCurrentTargetDistance, [J.Integer.jstatic_MAX_VALUE()])
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getTrackingEvent, [])])
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.get(this, :targetListP)
        if (JR.call(l_list, :jm_size, []) == 0) do
            throw({:jreturn, true})
        end
        (jloop_n78778 = fn jloop_n78778, l_index ->
          if (l_index >= 0) do
            l_layerInterface = JR.call(l_list, :jm_get, [l_index])
            if JR.call(l_layerInterface, :jm_isWaypointListEmptyOrOnlyTargets, []) do
                throw({:jreturn, false})
            end
            jloop_n78778.(jloop_n78778, JR.int32(l_index - 1))
          end
        end
        jloop_n78778.(jloop_n78778, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
        throw({:jreturn, true})
    end)
  end


  def jm_isCloseRange(this, p_layerInterface, p_targetDistance) when is_integer(p_targetDistance) do
    _ = this
    (p_targetDistance < JR.add(JR.get(this, :closeRange), JR.call(p_layerInterface, :jm_getHalfHeight, [])))
  end

  def jm_isCloseRange(this, a1, a2), do: JR.scall(GDWaypointBehavior, :jm_isCloseRange, [this, a1, a2])


  def jm_isInSensorRange(this, p_layerInterface, p_targetDistance) when is_integer(p_targetDistance) do
    _ = this
    (p_targetDistance < JR.add(JR.get(this, :sensorRange), JR.call(p_layerInterface, :jm_getHalfHeight, [])))
  end

  def jm_isInSensorRange(this, a1, a2), do: JR.scall(GDWaypointBehavior, :jm_isInSensorRange, [this, a1, a2])


  def jm_getCurrentTargetingStateString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(l_stringBuffer, :jm_append, [GDWaypointBehavior2.jstatic_TARGET_LAYER()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [" with"])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_append, [GDWaypointBehavior2.jstatic_TARGET_DISTANCE()])
            JR.call(l_stringBuffer, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
            JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getCurrentTargetDistance, [])])
        end
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_addWaypointFromUser(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_advancedRTSGameLayer, :jm_isDestroyed, []) do
            throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(p_advancedRTSGameLayer))})
        end
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypoint2LogHelper, []), :jm_addWaypointFromUser, [JR.get(this, :associatedAdvancedRTSGameLayer), p_advancedRTSGameLayer])
        JR.call(JR.get(this, :targetListP), :jm_clear, [])
        JR.call(JR.get(this, :targetListP), :jm_add, [p_advancedRTSGameLayer])
        JR.call(this, :jm_clearTarget, [])
    end)
  end


  def jm_addBuildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getList, []), :jm_contains, [p_allbinaryLayer]) do
            JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getList, []), :jm_add, [p_allbinaryLayer])
            JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getPositionList, []), :jm_add, [p_cellPosition])
        end
        if !JR.call(JR.call(this, :jm_getSteeringVisitorList, []), :jm_contains, [JR.get(this, :buildingSteeringVisitor)]) do
            JR.call(JR.call(this, :jm_getSteeringVisitorList, []), :jm_add, [JR.get(this, :buildingSteeringVisitor)])
        end
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    _ = this
    JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_buildingChase, [p_allbinaryLayer, p_cellPosition])
  end


  def jm_getNextUnvisitedPathGeographicMapCellPosition(this) do
    _ = this
    JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP)
  end


  def jm_setNextUnvisitedPathGeographicMapCellPosition(this, p_nextUnvisitedPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getWaypointLogHelper, []), :jm_setNextUnvisitedPathGeographicMapCellPosition, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.get(this, :nextUnvisitedPathGeographicMapCellPositionP), p_nextUnvisitedPathGeographicMapCellPosition])
        JR.rput(this, :nextUnvisitedPathGeographicMapCellPositionP, p_nextUnvisitedPathGeographicMapCellPosition)
    end)
  end
end


