# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.map

defmodule GDTiledLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AllBinaryTiledLayerFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getMiniInstance), do: RaceTrackData
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tileLayer, nil)
    JR.put(this, :map, nil)
    JR.put(this, :tileSetImage, nil)
    JR.put(this, :debugColor, nil)
    JR.put(this, :useAsMiniAllBinaryTiledLayerLateInit, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_debugColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_debugColor)
    this
  end

  def jinit(this, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_debugColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :tileLayer, p_tileLayer)
        JR.rput(this, :map, p_map)
        JR.rput(this, :tileSetImage, p_tileSetImage)
        JR.rput(this, :debugColor, p_debugColor)
    end)
  end


  def jm_getInstance(this, p_raceTrackInfo, p_raceTrackData) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :useAsMiniAllBinaryTiledLayerLateInit, PlacementAllBinaryJ2METiledLayer.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [-1]), TiledLayer.jnew(JR.call(JR.get(this, :map), :jm_getWidth, []), JR.call(JR.get(this, :map), :jm_getHeight, []), JR.get(this, :tileSetImage), JR.int32((JR.call(JR.get(this, :map), :jm_getTileWidth, []))), JR.int32((JR.call(JR.get(this, :map), :jm_getTileHeight, [])))), JR.call(JR.get(this, :tileLayer), :jm_getMapArray, []), JR.call(JR.get(this, :debugColor), :jm_intValue, [])))
        throw({:jreturn, JR.get(this, :useAsMiniAllBinaryTiledLayerLateInit)})
    end)
  end


  def jm_getMiniInstance(this, p_raceTrackData) do
    _ = this
    JR.get(this, :useAsMiniAllBinaryTiledLayerLateInit)
  end
end


