# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDSpriteObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :animationList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :animationList, BasicArrayListD.jnew())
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
        GDObject.jinit(this, p_type, p_jsonObject)
        GDSpriteObject.jinitfields(this)
        l_projectStrings = GDProjectStrings.jm_getInstance()
        l_jsonArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_projectStrings, :ANIMATIONS)])
        l_size = JR.call(l_jsonArray, :jm_length, [])
        (jloop_n67566 = fn jloop_n67566, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :animationList), :jm_add, [GDAnimation.jnew(JR.call(l_jsonArray, :jm_getJSONObject, [l_index]))])
            jloop_n67566.(jloop_n67566, JR.int32(l_index + 1))
          end
        end
        jloop_n67566.(jloop_n67566, 0))
    end)
  end
end


