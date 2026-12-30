# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDEffect do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :effectType, nil)
    JR.put(this, :doubleParameterMap, nil)
    JR.put(this, :stringParameterMap, nil)
    JR.put(this, :booleanParameterMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :doubleParameterMap, ABHashMap.jnew())
        JR.rput(this, :stringParameterMap, ABHashMap.jnew())
        JR.rput(this, :booleanParameterMap, ABHashMap.jnew())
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
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        JR.rput(this, :effectType, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :EFFECT_TYPE)]))
    end)
  end
end


