# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project

defmodule GDProjectBehaviorsSharedData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GDBEHAVIORSHAREDDATA(), do: JR.static_get(__MODULE__, :NULL_GDBEHAVIORSHAREDDATA, fn -> nil end)
  def jstatic_set_NULL_GDBEHAVIORSHAREDDATA(value), do: JR.static_put(__MODULE__, :NULL_GDBEHAVIORSHAREDDATA, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GDBEHAVIORSHAREDDATA, fn -> jstatic_set_NULL_GDBEHAVIORSHAREDDATA(GDProjectBehaviorsSharedData.jnew(JR.get(StringUtil.jm_getInstance(), :NULL_STRING))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :type, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_type) when (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type)
    this
  end

  def jinit(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :type, p_type)
    end)
  end
end


