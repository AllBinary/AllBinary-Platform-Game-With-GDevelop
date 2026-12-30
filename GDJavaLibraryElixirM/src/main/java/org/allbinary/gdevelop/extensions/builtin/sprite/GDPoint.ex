# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDPoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :automatic, false)
    JR.put(this, :x, 0)
    JR.put(this, :y, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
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
        JR.lset(f, :automatic, false)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_projectStrings, :AUTOMATIC)]) do
            JR.lset(f, :automatic, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_projectStrings, :AUTOMATIC)]))
        end
        JR.put(this, :automatic, JR.lget(f, :automatic))
        JR.put(this, :x, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_projectStrings, :X)]))
        JR.put(this, :y, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_projectStrings, :Y)]))
    end)
  end
end


