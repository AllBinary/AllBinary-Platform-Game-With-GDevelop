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
# package org.allbinary.game.canvas

defmodule GDVariableNameUtil do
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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDVariableNameUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :NOT_FOUND, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NOT_FOUND, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDVariableNameUtil.jstatic_instance()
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


  def jm_convert(this, p_old, p_value) when is_integer(p_old) do
    cond do
      true -> jm_convert__JLAny_2(this, p_old, p_value)
    end
  end

  # Java overload convert(LONG old, Any value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_convert(this, p_old, p_value) when is_number(p_old) do
    cond do
      true -> jm_convert__DLAny_2(this, p_old, p_value)
    end
  end

  # Java overload convert(DOUBLE old, Any value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_convert(this, p_old, p_value) when is_boolean(p_old) do
    _ = this
    (if JR.instance_of(p_value, J.Boolean), do: JR.call((p_value), :jm_booleanValue, []), else: p_old)
  end

  def jm_convert(this, p_old, p_value) when (is_binary(p_old) or is_nil(p_old)) do
    _ = this
    JR.call(p_value, :jm_toString, [])
  end

  def jm_convert__ILAny_2(this, p_old, p_value) when is_integer(p_old) do
    _ = this
    (if JR.instance_of(p_value, Number), do: JR.call((p_value), :jm_intValue, []), else: p_old)
  end

  def jm_convert__JLAny_2(this, p_old, p_value) when is_integer(p_old) do
    _ = this
    (if JR.instance_of(p_value, Number), do: JR.call((p_value), :jm_longValue, []), else: p_old)
  end

  def jm_convert__FLAny_2(this, p_old, p_value) when is_number(p_old) do
    p_old = JR.f32(p_old)
    _ = this
    JR.f32((if JR.instance_of(p_value, Number), do: JR.call((p_value), :jm_floatValue, []), else: p_old))
  end

  def jm_convert__DLAny_2(this, p_old, p_value) when is_number(p_old) do
    p_old = p_old * 1.0
    _ = this
    (if JR.instance_of(p_value, Number), do: JR.call((p_value), :jm_doubleValue, []), else: p_old)
  end

  def jm_convert__ZLAny_2(this, p_old, p_value) when is_boolean(p_old) do
    _ = this
    (if JR.instance_of(p_value, J.Boolean), do: JR.call((p_value), :jm_booleanValue, []), else: p_old)
  end

  def jm_convert__LString_2LAny_2(this, p_old, p_value) when (is_binary(p_old) or is_nil(p_old)) do
    _ = this
    JR.call(p_value, :jm_toString, [])
  end






  def jm_arrayValue(this, p_current, p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_value != nil) && (JR.class_name(p_current) == JR.class_name(p_value))) do
            throw({:jreturn, p_value})
        end
        throw({:jreturn, p_current})
    end)
  end

end


