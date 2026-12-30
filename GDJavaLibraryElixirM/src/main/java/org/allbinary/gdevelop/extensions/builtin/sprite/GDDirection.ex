# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDDirection do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :looping, false)
    JR.put(this, :timeBetweenFrames, 0)
    JR.put(this, :spriteList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        JR.rput(this, :spriteList, BasicArrayListD.jnew())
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
        JR.put(this, :looping, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_projectStrings, :LOOPING)]))
        JR.put(this, :timeBetweenFrames, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_projectStrings, :TIME_BETWEEN_FRAMES)]))
        l_jsonArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_projectStrings, :SPRITES)])
        l_size = JR.call(l_jsonArray, :jm_length, [])
        (jloop_n67177 = fn jloop_n67177, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :spriteList), :jm_add, [GDSprite.jnew(JR.call(l_jsonArray, :jm_getJSONObject, [l_index]))])
            jloop_n67177.(jloop_n67177, JR.int32(l_index + 1))
          end
        end
        jloop_n67177.(jloop_n67177, 0))
    end)
  end
end


