#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

defmodule GDGameLayerManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: AllBinaryGameLayerManager
  def jinterfaces(), do: [GeographicMapCompositeInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: AllBinaryLayer
  def jparam_type(_), do: nil

def jstatic_MAX_LEVEL(), do: JR.static_get(__MODULE__, :MAX_LEVEL, fn -> 7 end)
  def jstatic_set_MAX_LEVEL(value), do: JR.static_put(__MODULE__, :MAX_LEVEL, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :geographicMapInterfaceArray, nil)
    JR.put(this, :geographicMapCellTypeArray, nil)
    JR.put(this, :layout, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :geographicMapInterfaceArray, BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY())
        JR.rput(this, :geographicMapCellTypeArray, GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY())
        JR.put(this, :layout, 0)
    nil
  end


  def jnew(p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo)
    this
  end

  def jinit(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryGameLayerManager.jinit(this, p_backgroundBasicColor, p_foregroundBasicColor, p_gameInfo)
        GDGameLayerManager.jinitfields(this)
    end)
  end


  def jm_remove(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_layerInterface == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Remove: null", this, "remove"])
            throw({:jreturn, nil})
        end
        JR.scall(AllBinaryGameLayerManager, :jm_remove, [this, p_layerInterface])
    end)
  end


  def jm_getGeographicMapInterface(this) do
    _ = this
    JR.get(this, :geographicMapInterfaceArray)
  end


  def jm_setGeographicMapInterface(this, p_geographicMapInterfaceArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.add(JR.get(l_commonStrings, :START), this), this, JR.get(l_commonStrings, :PROCESS)])
        JR.rput(this, :geographicMapInterfaceArray, p_geographicMapInterfaceArray)
        JR.rput(this, :geographicMapCellTypeArray, JR.anew(JR.alength(JR.get(this, :geographicMapInterfaceArray)), nil))
        l_geographicMapEventHandler = GeographicMapEventHandler.jm_getInstance()
        JR.call(l_geographicMapEventHandler, :jm_fireEvent, [])
        JR.call(l_geographicMapEventHandler, :jm_removeAllListeners, [])
    end)
  end


  def jm_geographicMapCellTypeArray(this) do
    _ = this
    JR.get(this, :geographicMapCellTypeArray)
  end
end


