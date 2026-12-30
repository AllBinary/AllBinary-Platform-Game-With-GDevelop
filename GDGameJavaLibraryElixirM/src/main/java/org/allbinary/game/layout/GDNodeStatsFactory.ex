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
# package org.allbinary.game.layout

defmodule GDNodeStatsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseGDNodeStats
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(BaseGDNodeStats.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :callCountGDNodeStats, nil)
    JR.put(this, :callStackGDNodeStats, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :callCountGDNodeStats, CallCountGDNodeStats.jnew())
        JR.rput(this, :callStackGDNodeStats, CallStackGDNodeStats.jnew())
    nil
  end

  def jinit(this) do
    BaseGDNodeStats.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDNodeStatsFactory.jstatic_instance()
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :callCountGDNodeStats), :jm_reset, [])
        JR.call(JR.get(this, :callStackGDNodeStats), :jm_reset, [])
    end)
  end


  def jm_push(this, p_index, p_name) when is_integer(p_index) and is_integer(p_name) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :callCountGDNodeStats), :jm_push, [p_index, p_name])
        JR.call(JR.get(this, :callStackGDNodeStats), :jm_push, [p_index, p_name])
    end)
  end

  def jm_push(this, a1, a2), do: JR.scall(BaseGDNodeStats, :jm_push, [this, a1, a2])


  def jm_log(this, p_stringBuilder, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :callCountGDNodeStats), :jm_log, [p_stringBuilder])
        JR.call(JR.get(this, :callStackGDNodeStats), :jm_log, [p_stringBuilder, p_anyType])
    end)
  end
end


