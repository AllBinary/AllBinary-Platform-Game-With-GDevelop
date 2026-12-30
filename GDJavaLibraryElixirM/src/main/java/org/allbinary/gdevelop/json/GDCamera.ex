# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDCamera do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :defaultSize, false)
    JR.put(this, :defaultViewport, false)
    JR.put(this, :x1, 0.0)
    JR.put(this, :y1, 0.0)
    JR.put(this, :x2, 0.0)
    JR.put(this, :y2, 0.0)
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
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
        JR.put(this, :defaultSize, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :DEFAULT_SIZE)]))
        JR.put(this, :defaultViewport, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :DEFAULT_VIEWPORT)]))
        JR.put(this, :width, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :WIDTH)]))
        JR.put(this, :height, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :HEIGHT)]))
        JR.put(this, :x1, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :VIEWPORT_LEFT)]))
        JR.put(this, :y1, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :VIEWPORT_TOP)]))
        JR.put(this, :x2, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :VIEWPORT_RIGHT)]))
        JR.put(this, :y2, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :VIEWPORT_BOTTOM)]))
    end)
  end
end


