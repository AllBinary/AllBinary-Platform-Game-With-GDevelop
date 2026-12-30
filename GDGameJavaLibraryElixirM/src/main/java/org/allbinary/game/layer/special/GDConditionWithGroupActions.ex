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
# package org.allbinary.game.layer.special

defmodule GDConditionWithGroupActions do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_append), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(), do: JR.static_get(__MODULE__, :NULL_GD_CONDITION_WITH_GROUP_ACTIONS, fn -> nil end)
  def jstatic_set_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(value), do: JR.static_put(__MODULE__, :NULL_GD_CONDITION_WITH_GROUP_ACTIONS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GD_CONDITION_WITH_GROUP_ACTIONS, fn -> jstatic_set_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(GDConditionWithGroupActions.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :groupWithActionsList, nil)
    JR.put(this, :actionForGroupsList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :groupWithActionsList, BasicArrayListD.jnew())
        JR.rput(this, :actionForGroupsList, BasicArrayListD.jnew())
    nil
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_append(this, p_stringBuilder) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_stringBuilder, :jm_append, ["GDConditionWithGroupActions: "])
        l_size = JR.call(JR.get(this, :groupWithActionsList), :jm_size, [])
        JR.call(p_stringBuilder, :jm_appendint, [l_size])
        JR.call(p_stringBuilder, :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)])
        (jloop_n66053 = fn jloop_n66053, l_index ->
          if (l_index < l_size) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(JR.call(JR.get(this, :groupWithActionsList), :jm_get, [l_index]), :jm_toString, [])])
            jloop_n66053.(jloop_n66053, JR.int32(l_index + 1))
          end
        end
        jloop_n66053.(jloop_n66053, 0))
    end)
  end
end


