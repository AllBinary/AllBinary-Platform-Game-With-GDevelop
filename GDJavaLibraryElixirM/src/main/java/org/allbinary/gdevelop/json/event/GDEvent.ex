# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

defmodule GDEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GDEVENT(), do: JR.static_get(__MODULE__, :NULL_GDEVENT, fn -> nil end)
  def jstatic_set_NULL_GDEVENT(value), do: JR.static_put(__MODULE__, :NULL_GDEVENT, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GDEVENT, fn -> jstatic_set_NULL_GDEVENT(GDEvent.jnew(JR.get(StringUtil.jm_getInstance(), :NULL_STRING), JSONObject.jstatic_NULL_JSONOBJECT())) end)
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


  def jnew(p_type, p_jsonObject) when (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type, p_jsonObject)
    this
  end

  def jinit(this, p_type, p_jsonObject) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :type, p_type)
    end)
  end
end


