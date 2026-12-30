# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

defmodule GDResource do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :kind, nil)
    JR.put(this, :name, nil)
    JR.put(this, :metadata, nil)
    JR.put(this, :originName, nil)
    JR.put(this, :originIdentifier, nil)
    JR.put(this, :userAdded, false)
    JR.put(this, :fileAsString, nil)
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
      JObject.jinit(this)
      jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :kind, p_kind)
        JR.rput(this, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        JR.rput(this, :metadata, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :METADATA)]))
        JR.put(this, :userAdded, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :USER_ADDED)]))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :ORIGIN)]) do
            l_originJSONObject = JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :ORIGIN)])
            JR.rput(this, :originName, JR.call(l_originJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
            JR.rput(this, :originIdentifier, JR.call(l_originJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :IDENTIFIER)]))
        else
            JR.rput(this, :originName, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))
            JR.rput(this, :originIdentifier, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))
        end
        JR.rput(this, :fileAsString, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :FILE)]))
    end)
  end
end


