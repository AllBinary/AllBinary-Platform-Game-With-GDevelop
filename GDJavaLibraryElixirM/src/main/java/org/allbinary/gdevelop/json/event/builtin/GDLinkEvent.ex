# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDLinkEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :target, nil)
    JR.put(this, :includeConfig, 0)
    JR.put(this, :eventsGroupName, nil)
    JR.put(this, :includeStart, 0)
    JR.put(this, :includeEnd, 0)
    JR.put(this, :linkWasInvalid, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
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
        GDLinkEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_includeConfigFactory = GDIncludeConfigFactory.jm_getInstance()
        l_includeJSONObject = JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :INCLUDE)])
        JR.put(this, :includeConfig, JR.call(l_includeJSONObject, :jm_getInt, [JR.get(l_gdProjectStrings, :INCLUDE_CONFIG)]))
        JR.rput(this, :target, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TARGET)]))
        if (JR.get(this, :includeConfig) == JR.get(l_includeConfigFactory, :INCLUDE_ALL)) do
            JR.rput(this, :eventsGroupName, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))
        else
            if (JR.get(this, :includeConfig) == JR.get(l_includeConfigFactory, :INCLUDE_EVENTS_GROUP)) do
            JR.rput(this, :eventsGroupName, JR.call(l_includeJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :EVENTS_GROUP)]))
        else
            JR.rput(this, :eventsGroupName, JR.get(StringUtil.jm_getInstance(), :NULL_STRING))
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.exception("Exception", "")])
        end
        end
        JR.put(this, :includeStart, 0)
        JR.put(this, :includeEnd, 0)
        JR.put(this, :linkWasInvalid, false)
    end)
  end
end


