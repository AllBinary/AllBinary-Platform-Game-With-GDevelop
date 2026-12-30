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
# package org.allbinary.game.layer.behavior

defmodule PathFindingBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDBehavior
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(PathFindingBehavior.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    PathFindingBehavior.jstatic_instance()
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GDBehavior.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_process(this, p_gameLayerList, p_index, p_graphics) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gameLayer = JR.call(p_gameLayerList, :jm_get, [p_index])
        l_gdObject = JR.get(l_gameLayer, :gdObject)
        if (l_gdObject == nil) do
            throw({:jreturn, false})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_process(this, a1, a2, a3), do: JR.scall(GDBehavior, :jm_process, [this, a1, a2, a3])


  def jm_setTarget(this, p_sourceGameLayer, p_targetGameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_targetGameLayer, :jm_setAllBinaryGameLayerManager, [JR.get(p_sourceGameLayer, :allBinaryGameLayerManagerP)])
        l_pathFindingLayerInterface = (p_sourceGameLayer)
        JR.call(l_pathFindingLayerInterface, :jm_setTarget, [p_targetGameLayer])
    end)
  end

  def jm_setTarget(this, a1, a2, a3, a4), do: JR.scall(GDBehavior, :jm_setTarget, [this, a1, a2, a3, a4])
end


