# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :useMultipleDirections, false)
    JR.put(this, :directionList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :directionList, BasicArrayListD.jnew())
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
        l_projectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :NAME)]))
        JR.put(this, :useMultipleDirections, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_projectStrings, :USE_MULTIPLE_DIRECTIONS)]))
        l_jsonArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_projectStrings, :DIRECTIONS)])
        l_size = JR.call(l_jsonArray, :jm_length, [])
        (jloop_n67040 = fn jloop_n67040, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :directionList), :jm_add, [GDDirection.jnew(JR.call(l_jsonArray, :jm_getJSONObject, [l_index]))])
            jloop_n67040.(jloop_n67040, JR.int32(l_index + 1))
          end
        end
        jloop_n67040.(jloop_n67040, 0))
    end)
  end
end


