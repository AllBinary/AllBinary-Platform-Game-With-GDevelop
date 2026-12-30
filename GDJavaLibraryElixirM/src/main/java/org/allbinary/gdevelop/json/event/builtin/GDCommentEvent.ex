# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDCommentEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :r, 0)
    JR.put(this, :g, 0)
    JR.put(this, :b, 0)
    JR.put(this, :textR, 0)
    JR.put(this, :textG, 0)
    JR.put(this, :textB, 0)
    JR.put(this, :comment1, nil)
    JR.put(this, :comment2, nil)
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
        GDEvent.jinit(this, p_type, p_jsonObject)
        GDCommentEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_colorJSONObject = JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :COLOR)])
        JR.put(this, :r, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :R)]))
        JR.put(this, :g, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :G)]))
        JR.put(this, :b, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :B)]))
        JR.put(this, :textR, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :TEXT_R)]))
        JR.put(this, :textG, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :TEXT_G)]))
        JR.put(this, :textB, JR.call(l_colorJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :TEXT_B)]))
        JR.rput(this, :comment1, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :COMMENT)]))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :COMMENT2)]) do
            JR.rput(this, :comment2, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :COMMENT2)]))
        else
            JR.rput(this, :comment2, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))
        end
    end)
  end
end


