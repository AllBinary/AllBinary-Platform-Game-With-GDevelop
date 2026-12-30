# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

defmodule GeographicMapTopViewMaskGameLayerBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GeographicMapTopViewLayerBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gravityUtil, nil)
    JR.put(this, :geographicMapBehavior, nil)
    JR.put(this, :unsafeGeographicMapCellPositionList, nil)
    JR.put(this, :unsafePossibleGeographicMapCellPositionList, nil)
    JR.put(this, :autoStepBlocks, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gravityUtil, GravityUtil.jm_getInstance())
        JR.rput(this, :geographicMapBehavior, MultiGeographicMapBehavior.jnew())
        JR.rput(this, :unsafeGeographicMapCellPositionList, BasicArrayListD.jnew())
        JR.rput(this, :unsafePossibleGeographicMapCellPositionList, BasicArrayListD.jnew())
        
    nil
  end


  def jnew(p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY) when is_integer(p_maxGravityActionIndex) and is_boolean(p_autoStepBlocks) and is_integer(p_offsetY) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY)
    this
  end

  def jinit(this, p_maxGravityActionIndex, p_autoStepBlocks, p_offsetY) when is_integer(p_maxGravityActionIndex) and is_boolean(p_autoStepBlocks) and is_integer(p_offsetY) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GeographicMapTopViewLayerBehavior.jinit(this, p_maxGravityActionIndex)
        GeographicMapTopViewMaskGameLayerBehavior.jinitfields(this)
        JR.put(this, :autoStepBlocks, p_autoStepBlocks)
    end)
  end


  def jm_gravity(this, p_velocityProperties, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            if !l_hasSolidBlock do
                JR.call(JR.get(this, :gravityUtil), :jm_process, [p_velocityProperties, JR.get(JR.get(this, :gravityUtil), :GAME_GRAVITY_VELOCITY)])
                JR.call(p_velocityProperties, :jm_limitXYToForwardAndReverseMaxVelocity, [])
                JR.call(this, :jm_gravity, [])
            else
                nil
            end
        end
    end)
  end


  def jm_get(this, p_geographicMapInterfaceArray, p_geographicMapCellPositionList, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_customGameLayer = p_layer
        l_frame = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
        l_maskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame)
        l_maskPoint = JR.call(l_maskRectangle, :jm_getPoint, [])
        l_viewPosition = JR.call(l_customGameLayer, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        l_xCellPosition = JR.add(JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.int32(-p_x))
        l_yCellPosition = JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.int32(-p_y))
        l_x2CellPosition = JR.add(JR.add(JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.int32(-p_x)), JR.call(l_maskRectangle, :jm_getWidth, []))
        l_y2CellPosition = JR.add(JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.int32(-p_y)), JR.call(l_maskRectangle, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtNoThrow, [l_xCellPosition, l_yCellPosition, l_x2CellPosition, l_y2CellPosition, p_geographicMapCellPositionList])})
    end)
  end

  def jm_get(this, a1, a2, a3, a4, a5), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_get, [this, a1, a2, a3, a4, a5])


  def jm_getLeftPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_customGameLayer = p_layer
        l_frame = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
        l_maskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame)
        l_maskPoint = JR.call(l_maskRectangle, :jm_getPoint, [])
        l_viewPosition = JR.call(l_customGameLayer, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        l_xCellPosition = JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, []))
        l_yCellPosition = JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.call(l_maskRectangle, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end


  def jm_getRightPosition(this, p_geographicMapInterfaceArray, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_customGameLayer = p_layer
        l_frame = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
        l_maskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame)
        l_maskPoint = JR.call(l_maskRectangle, :jm_getPoint, [])
        l_viewPosition = JR.call(l_customGameLayer, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        l_xCellPosition = JR.add(JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.call(l_maskRectangle, :jm_getWidth, []))
        l_yCellPosition = JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.call(l_maskRectangle, :jm_getHeight, []))
        throw({:jreturn, JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getCellPositionAtXYNoThrow, [l_xCellPosition, l_yCellPosition])})
    end)
  end


  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPositionList = JR.get(this, :unsafeGeographicMapCellPositionList)
        __MODULE__.jm_get(this, p_geographicMapInterfaceArray, l_geographicMapCellPositionList, p_layer, p_x, p_y)
        l_geographicMapCellPosition = JR.call(this, :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_geographicMapCellPositionList, p_velocityProperties, p_layer])
        if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
        else
            nil
        end
        throw({:jreturn, l_geographicMapCellPosition})
    end)
  end

  def jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [this, a1, a2, a3, a4, a5, a6])


  def jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPositionList, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :unsafePossibleGeographicMapCellPositionList), :jm_clear, [])
        if (JR.call(p_geographicMapCellPositionList, :jm_size, []) > 0) do
            l_size = JR.call(p_geographicMapCellPositionList, :jm_size, [])
            (jloop_n82227 = fn jloop_n82227, l_index ->
              if (l_index < l_size) do
                l_possibleStepGeographicMapCellPosition = JR.call(p_geographicMapCellPositionList, :jm_get, [l_index])
                l_tiledLayer = JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getAllBinaryTiledLayer, [])
                if ((((JR.call(l_possibleStepGeographicMapCellPosition, :jm_getColumn, []) > 0) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getRow, []) > 0)) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getColumn, []) < JR.call(l_tiledLayer, :jm_getColumns, []))) && (JR.call(l_possibleStepGeographicMapCellPosition, :jm_getRow, []) < JR.call(l_tiledLayer, :jm_getRows, []))) do
                    JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
                    l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
                    l_hasOffMap = JR.call(this, :jm_isOffMap, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
                    if (l_hasSolidBlock || l_hasOffMap) do
                        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
                    else
                        JR.call(JR.get(this, :unsafePossibleGeographicMapCellPositionList), :jm_add, [l_possibleStepGeographicMapCellPosition])
                    end
                end
                jloop_n82227.(jloop_n82227, JR.int32(l_index + 1))
              end
            end
            jloop_n82227.(jloop_n82227, 0))
            if (JR.call(JR.get(this, :unsafePossibleGeographicMapCellPositionList), :jm_size, []) > 0) do
                throw({:jreturn, JR.call(JR.get(this, :unsafePossibleGeographicMapCellPositionList), :jm_get, [0])})
            end
        else
            nil
        end
        throw({:jreturn, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()})
    end)
  end


  def jm_moveAndLand(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_topViewCharacterInterface = (p_layer)
            JR.call(l_topViewCharacterInterface, :jm_terrainMove, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_x, p_y])
        else
            nil
        end
    end)
  end

  def jm_moveAndLand(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_moveAndLand, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_move(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = JR.call(this, :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer, p_x, p_y])
        JR.call(this, :jm_moveAndLand, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_geographicMapCellPosition, p_velocityProperties, p_layer, p_x, p_y])
        if (l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_move(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GeographicMapTopViewLayerBehavior, :jm_move, [this, a1, a2, a3, a4, a5, a6])


  def jm_left(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = __MODULE__.jm_getLeftPosition(this, p_geographicMapInterfaceArray, p_layer)
        if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_possibleStepGeographicMapCellPosition = JR.call(JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(l_geographicMapCellPosition, :jm_getColumn, []), (JR.call(l_geographicMapCellPosition, :jm_getRow, []) - 1)])
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            l_topViewCharacterInterface = (p_layer)
            if l_hasSolidBlock do
                if JR.get(this, :autoStepBlocks) do
                    JR.call(l_topViewCharacterInterface, :jm_leftp, [])
                else
                    JR.call(JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.call(l_topViewCharacterInterface, :jm_leftp, [])
            end
        end
    end)
  end


  def jm_right(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_velocityProperties, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_geographicMapCellPosition = __MODULE__.jm_getRightPosition(this, p_geographicMapInterfaceArray, p_layer)
        if (l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) do
            l_possibleStepGeographicMapCellPosition = JR.call(JR.call(JR.aget(p_geographicMapInterfaceArray, 0), :jm_getGeographicMapCellPositionFactory, []), :jm_getAt, [JR.call(l_geographicMapCellPosition, :jm_getColumn, []), (JR.call(l_geographicMapCellPosition, :jm_getRow, []) - 1)])
            JR.call(JR.get(this, :geographicMapBehavior), :jm_getCellTypeAt, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
            l_hasSolidBlock = JR.call(this, :jm_hasSolidBlock, [p_geographicMapInterfaceArray, p_geographicMapCellTypeArray])
            l_topViewCharacterInterface = (p_layer)
            if l_hasSolidBlock do
                if JR.get(this, :autoStepBlocks) do
                    JR.call(l_topViewCharacterInterface, :jm_rightp, [])
                else
                    JR.call(JR.call(p_velocityProperties, :jm_getVelocityXBasicDecimalP, []), :jm_setint, [0])
                end
            else
                JR.call(l_topViewCharacterInterface, :jm_rightp, [])
            end
        end
    end)
  end
end


