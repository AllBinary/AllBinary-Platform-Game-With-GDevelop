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

defmodule GDBehaviorUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDBehaviorUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :PATHFINDING_BEHAVIOR_INDEX, 0)
    JR.put(this, :DRAGGABLE_BEHAVIOR_INDEX, 0)
    JR.put(this, :PHYSICS2_BEHAVIOR_INDEX, 0)
    JR.put(this, :TOPDOWNMOVEMENT_BEHAVIOR_INDEX, 0)
    JR.put(this, :SPRITEPROJECTION_BEHAVIOR_INDEX, 0)
    JR.put(this, :MAX, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :PATHFINDING_BEHAVIOR_INDEX, 0)
        JR.put(this, :DRAGGABLE_BEHAVIOR_INDEX, 1)
        JR.put(this, :PHYSICS2_BEHAVIOR_INDEX, 2)
        JR.put(this, :TOPDOWNMOVEMENT_BEHAVIOR_INDEX, JR.int32(JR.get(this, :PHYSICS2_BEHAVIOR_INDEX) + 1))
        JR.put(this, :SPRITEPROJECTION_BEHAVIOR_INDEX, JR.int32(JR.get(this, :TOPDOWNMOVEMENT_BEHAVIOR_INDEX) + 1))
        JR.put(this, :MAX, JR.int32(JR.get(this, :SPRITEPROJECTION_BEHAVIOR_INDEX) + 1))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDBehaviorUtil.jstatic_instance()
  end


  def jm_getInstance(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_index == JR.get(this, :PATHFINDING_BEHAVIOR_INDEX)) do
            throw({:jreturn, PathFindingBehavior.jm_getInstance()})
        else
            if (p_index == JR.get(this, :DRAGGABLE_BEHAVIOR_INDEX)) do
            throw({:jreturn, DraggableBehavior.jm_getInstance()})
        else
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        end
    end)
  end
end


