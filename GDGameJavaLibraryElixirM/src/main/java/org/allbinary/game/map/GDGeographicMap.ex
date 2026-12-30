# 
#Copyright (c) 2006 All Binary 
#All Rights Reserved. 
#Don't Duplicate or Distributed. 
#Trade Secret Information 
#For Internal Use Only 
#Confidential 
#Unpublished 
# 
#Created By: Travis Berthelot 
#Date: August 6, 2006 
# 
# 
#Modified By         When       ? 
#  
# Generated Code Do Not Modify
# package org.allbinary.game.map

defmodule GDGeographicMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: RaceTrackGeographicMap
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createAnimationTiles), do: BasicArrayList
  def jparam_type(:jm_setAnimations), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :map, nil)
    JR.put(this, :animationTileIndexArray, nil)
    JR.put(this, :startTimeFrameArray, nil)
    JR.put(this, :currentFrameArray, nil)
    JR.put(this, :animationArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_tiledLayerFactoryInterface, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_geographicMapCellTypeFactory, p_foregroundColor, p_backgroundColor, p_debugColor, p_customMapGeneratorBaseFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tiledLayerFactoryInterface, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_geographicMapCellTypeFactory, p_foregroundColor, p_backgroundColor, p_debugColor, p_customMapGeneratorBaseFactory)
    this
  end

  def jinit(this, p_tiledLayerFactoryInterface, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_geographicMapCellTypeFactory, p_foregroundColor, p_backgroundColor, p_debugColor, p_customMapGeneratorBaseFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        RaceTrackGeographicMap.jinit(this, RaceTrackInfo.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.call(p_tileLayer, :jm_getId, [])]), JR.call(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [JR.call(p_tileLayer, :jm_getId, [])]), :jm_toString, []), RaceTrackFrictionProperties.jnew(0, 0), p_foregroundColor, p_backgroundColor, 0, 0, 0), RaceTrackData.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]), JR.call(p_map, :jm_getTileWidth, []), JR.call(p_map, :jm_getTileHeight, []), JR.divide(JR.call(p_map, :jm_getTileWidth, []), 4), JR.divide(JR.call(p_map, :jm_getTileHeight, []), 4), p_cellTypeIdToGeographicMapCellType, JR.call(p_tileLayer, :jm_getMapArray, [])), p_tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory.jnew(), GeographicMapCellPositionBaseFactory.jnew(), p_geographicMapCellTypeFactory, p_customMapGeneratorBaseFactory)
        GDGeographicMap.jinitfields(this)
        JR.rput(this, :map, p_map)
        l_tileList = BasicArrayListD.jnew()
        JR.call(this, :jm_createAnimationTiles, [l_tileList])
        l_size = JR.call(l_tileList, :jm_size, [])
        JR.rput(this, :animationTileIndexArray, JR.anew(l_size, 0, "I"))
        JR.rput(this, :startTimeFrameArray, JR.anew(l_size, 0, "J"))
        JR.rput(this, :currentFrameArray, JR.anew(l_size, 0, "I"))
        JR.rput(this, :animationArray, JR.anew(l_size, nil))
        JR.call(this, :jm_setAnimations, [l_tileList])
    end)
  end


  def jm_getMap(this) do
    _ = this
    JR.get(this, :map)
  end


  def jm_createAnimationTiles(this, p_tileList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_tileSetList = JR.call(JR.get(this, :map), :jm_getTileSets, [])
        l_size = JR.call(l_tileSetList, :jm_size, [])
        if (l_size > 0) do
            JR.lset(f, :tileSet, nil)
            JR.lset(f, :tile, nil)
            JR.lset(f, :animation, nil)
            JR.lset(f, :tileCount, 0)
            (jloop_n73687 = fn jloop_n73687, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :tileSet, JR.call(l_tileSetList, :jm_get, [l_index]))
                JR.lset(f, :tileCount, JR.call(JR.lget(f, :tileSet), :jm_getTilecount, []))
                (jloop_n73784 = fn jloop_n73784, l_index2 ->
                  if (l_index2 < JR.lget(f, :tileCount)) do
                    JR.lset(f, :tile, JR.call(JR.lget(f, :tileSet), :jm_getTile, [l_index2]))
                    JR.lset(f, :animation, JR.call(JR.lget(f, :tile), :jm_getAnimation, []))
                    if (JR.lget(f, :animation) != Animation.jstatic_NULL_ANIMATION()) do
                        JR.call(p_tileList, :jm_add, [JR.lget(f, :tile)])
                    end
                    jloop_n73784.(jloop_n73784, JR.int32(l_index2 + 1))
                  end
                end
                jloop_n73784.(jloop_n73784, 0))
                jloop_n73687.(jloop_n73687, JR.int32(l_index + 1))
              end
            end
            jloop_n73687.(jloop_n73687, 0))
        end
    end)
  end


  def jm_setAnimations(this, p_tileList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) do
            throw({:jreturn, nil})
        end
        l_size = JR.call(p_tileList, :jm_size, [])
        JR.lset(f, :animationTileIndex, 0)
        l_CREATING_ANIMATION_TILE = "Creating AnimationTile: "
        JR.lset(f, :tile, nil)
        JR.lset(f, :animation, nil)
        l_allBinaryJ2METiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_tiledLayer = JR.call(l_allBinaryJ2METiledLayer, :jm_getTiledLayer, [])
        (jloop_n74584 = fn jloop_n74584, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :tile, JR.call(p_tileList, :jm_get, [l_index]))
            JR.lset(f, :animationTileIndex, JR.call(l_tiledLayer, :jm_createAnimatedTile, [JR.call(JR.lget(f, :tile), :jm_getId, [])]))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(l_CREATING_ANIMATION_TILE) <> JR.str(JR.lget(f, :animationTileIndex)), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            JR.aset(JR.get(this, :animationArray), l_index, JR.lset(f, :animation, JR.call(JR.lget(f, :tile), :jm_getAnimation, [])))
            JR.aset(JR.get(this, :animationTileIndexArray), l_index, JR.lget(f, :animationTileIndex))
            JR.call(l_allBinaryJ2METiledLayer, :jm_updateCells, [JR.call((JR.call(JR.get(this, :map), :jm_getLayer, [0])), :jm_getMapArray, []), JR.call((JR.call(JR.call(JR.lget(f, :animation), :jm_getFrame, []), :jm_get, [0])), :jm_getTileid, []), JR.lget(f, :animationTileIndex)])
            jloop_n74584.(jloop_n74584, JR.int32(l_index + 1))
          end
        end
        jloop_n74584.(jloop_n74584, 0))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) do
            throw({:jreturn, nil})
        end
        l_startTime = JR.get(GameTickTimeDelayHelperFactory.jm_getInstance(), :startTime)
        l_size = JR.alength(JR.get(this, :animationArray))
        JR.lset(f, :animation, nil)
        JR.lset(f, :frame, nil)
        l_tiledLayer = JR.call((JR.call(this, :jm_getAllBinaryTiledLayer, [])), :jm_getTiledLayer, [])
        (jloop_n75539 = fn jloop_n75539, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :animation, JR.aget(JR.get(this, :animationArray), l_index))
            JR.lset(f, :frame, JR.call(JR.call(JR.lget(f, :animation), :jm_getFrame, []), :jm_get, [JR.aget(JR.get(this, :currentFrameArray), l_index)]))
            if (JR.int64(l_startTime - JR.aget(JR.get(this, :startTimeFrameArray), l_index)) > JR.call(JR.lget(f, :frame), :jm_getDuration, [])) do
                JR.aset(JR.get(this, :startTimeFrameArray), l_index, l_startTime)
                JR.call(l_tiledLayer, :jm_setAnimatedTile, [JR.aget(JR.get(this, :animationTileIndexArray), l_index), JR.call(JR.lget(f, :frame), :jm_getTileid, [])])
                if (JR.int32(JR.aget(JR.get(this, :currentFrameArray), l_index) + 1) < JR.call(JR.call(JR.lget(f, :animation), :jm_getFrame, []), :jm_size, [])) do
                    JR.apostinc(JR.get(this, :currentFrameArray), l_index, 1, :int32)
                else
                    JR.aset(JR.get(this, :currentFrameArray), l_index, 0)
                end
            end
            jloop_n75539.(jloop_n75539, JR.int32(l_index + 1))
          end
        end
        jloop_n75539.(jloop_n75539, 0))
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        l_lastHeight = JR.call(GameTickDisplayInfoSingleton.jm_getInstance(), :jm_getLastHeight, [])
        l_y = JR.add(JR.int32(-l_lastHeight), JR.call(l_allBinaryTiledLayer, :jm_getHeight, []))
        JR.call(l_allBinaryTiledLayer, :jm_setPosition, [0, JR.int32(-l_y), JR.call(l_allBinaryTiledLayer, :jm_getZP, [])])
    end)
  end


  def jm_getCellPositionAtXY(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        throw({:jreturn, JR.scall(RaceTrackGeographicMap, :jm_getCellPositionAtXY, [this, JR.add(p_x, JR.call(l_allBinaryTiledLayer, :jm_getXP, [])), JR.add(p_y, JR.call(l_allBinaryTiledLayer, :jm_getYP, []))])})
    end)
  end

  def jm_getCellPositionAtXY(this, a1, a2), do: JR.scall(RaceTrackGeographicMap, :jm_getCellPositionAtXY, [this, a1, a2])


  def jm_getCellPositionAtXYNoThrow(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_allBinaryTiledLayer = JR.call(this, :jm_getAllBinaryTiledLayer, [])
        throw({:jreturn, JR.scall(RaceTrackGeographicMap, :jm_getCellPositionAtXYNoThrow, [this, JR.add(p_x, JR.call(l_allBinaryTiledLayer, :jm_getXP, [])), JR.add(p_y, JR.call(l_allBinaryTiledLayer, :jm_getYP, []))])})
    end)
  end

  def jm_getCellPositionAtXYNoThrow(this, a1, a2), do: JR.scall(RaceTrackGeographicMap, :jm_getCellPositionAtXYNoThrow, [this, a1, a2])
end


