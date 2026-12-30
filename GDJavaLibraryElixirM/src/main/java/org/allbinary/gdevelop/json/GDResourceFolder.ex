# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDResourceFolder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_RESOURCES(), do: "Resources: "
  def jstatic_set_RESOURCES(value), do: JR.static_put(__MODULE__, :RESOURCES, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :resourceList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        JR.rput(this, :resourceList, BasicArrayListD.jnew())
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
        l_jsonArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :RESOURCES)])
        l_size = JR.call(l_jsonArray, :jm_length, [])
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n67057 = fn jloop_n67057, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextJSONObject, JR.call(l_jsonArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :resourceList), :jm_add, [JR.call(JR.lget(f, :nextJSONObject), :jm_getString, [JR.get(l_gdProjectStrings, :NAME)])])
            jloop_n67057.(jloop_n67057, JR.int32(l_index + 1))
          end
        end
        jloop_n67057.(jloop_n67057, 0))
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(GDResourceFolder.jstatic_RESOURCES()) <> JR.str(JR.call(JR.get(this, :resourceList), :jm_size, [])), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
    end)
  end
end


