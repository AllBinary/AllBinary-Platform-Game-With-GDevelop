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
# package org.allbinary.game.layer

defmodule PlacementAllBinaryJ2METiledLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryJ2METiledLayer
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintPlacementDebug), do: Graphics
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :colorArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :colorArray, JR.afrom([JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, []), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :GREEN), :jm_intValue, []), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :YELLOW), :jm_intValue, []), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :BLUE), :jm_intValue, [])]))
    nil
  end


  def jnew(p_dataId, p_tiledLayer, p_i_Map2DArray, p_debugColor) when is_integer(p_debugColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_dataId, p_tiledLayer, p_i_Map2DArray, p_debugColor)
    this
  end

  def jinit(this, p_dataId, p_tiledLayer, p_i_Map2DArray, p_debugColor) when is_integer(p_debugColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryJ2METiledLayer.jinit(this, p_dataId, p_tiledLayer, p_i_Map2DArray, p_debugColor)
        PlacementAllBinaryJ2METiledLayer.jinitfields(this)
    end)
  end


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryJ2METiledLayer, :jm_setPosition, [this, p_x, p_y, p_z])
    end)
  end

  def jm_setPosition(this, a1, a2, a3), do: JR.scall(AllBinaryJ2METiledLayer, :jm_setPosition, [this, a1, a2, a3])


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(AllBinaryJ2METiledLayer, :jm_paint, [this, p_graphics])
    end)
  end


  def jm_paintPlacementDebug(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


