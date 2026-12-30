# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDContent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tilemapJsonFile, nil)
    JR.put(this, :tilesetJsonFile, nil)
    JR.put(this, :tilemapAtlasImage, nil)
    JR.put(this, :displayMode, nil)
    JR.put(this, :layerIndex, 0)
    JR.put(this, :levelIndex, 0)
    JR.put(this, :animationSpeedScale, nil)
    JR.put(this, :animationFps, nil)
    JR.put(this, :directionList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        JR.rput(this, :directionList, BasicArrayListD.jnew())
    nil
  end


  def jnew(p_jsonObject) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jsonObject)
    this
  end

  def jinit(this, p_jsonObject) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_projectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :tilemapJsonFile, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :TILEMAP_JSON_FILE)]))
        JR.rput(this, :tilesetJsonFile, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :TILESET_JSON_FILE)]))
        JR.rput(this, :tilemapAtlasImage, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :TILEMAP_ATLAS_IMAGE)]))
        JR.rput(this, :displayMode, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :DISPLAY_MODE)]))
        JR.put(this, :layerIndex, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_projectStrings, :LAYER_INDEX)]))
        JR.lset(f, :levelIndex, 0)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_projectStrings, :LEVEL_INDEX)]) do
            JR.lset(f, :levelIndex, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_projectStrings, :LEVEL_INDEX)]))
        end
        JR.put(this, :levelIndex, JR.lget(f, :levelIndex))
        JR.rput(this, :animationSpeedScale, JR.box_double(JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_projectStrings, :ANIMATION_SPEED_SCALE)])))
        JR.rput(this, :animationFps, JR.box_double(JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_projectStrings, :ANIMATION_FPS)])))
    end)
  end
end


