# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

defmodule GDJsonResource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDResource
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :disablePreload, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_kind, p_jsonObject) when (is_binary(p_kind) or is_nil(p_kind)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_kind, p_jsonObject)
    this
  end

  def jinit(this, p_kind, p_jsonObject) when (is_binary(p_kind) or is_nil(p_kind)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDResource.jinit(this, p_kind, p_jsonObject)
        GDJsonResource.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.put(this, :disablePreload, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :DISABLE_PRELOAD)]))
    end)
  end
end


