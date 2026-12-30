# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDResourcesManager do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_GDRESOURCEMANAGER(), do: JR.static_get(__MODULE__, :NULL_GDRESOURCEMANAGER, fn -> nil end)
  def jstatic_set_NULL_GDRESOURCEMANAGER(value), do: JR.static_put(__MODULE__, :NULL_GDRESOURCEMANAGER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GDRESOURCEMANAGER, fn -> jstatic_set_NULL_GDRESOURCEMANAGER(GDResourcesManager.jnew(JSONObject.jstatic_NULL_JSONOBJECT())) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :RESOURCES, nil)
    JR.put(this, :resourceList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :RESOURCES, "GDResources: ")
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
        if (p_jsonObject == JSONObject.jstatic_NULL_JSONOBJECT()) do
            nil
        else
            l_commonStrings = CommonStrings.jm_getInstance()
            l_gdProjectStrings = GDProjectStrings.jm_getInstance()
            l_resourceFactory = GDResourceFactory.jm_getInstance()
            l_conditionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :RESOURCES)])
            l_size = JR.call(l_conditionJSONArray, :jm_length, [])
            JR.lset(f, :nextJSONObject, nil)
            (jloop_n67346 = fn jloop_n67346, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextJSONObject, JR.call(l_conditionJSONArray, :jm_getJSONObject, [l_index]))
                JR.call(JR.get(this, :resourceList), :jm_add, [JR.call(l_resourceFactory, :jm_create, [JR.lget(f, :nextJSONObject)])])
                jloop_n67346.(jloop_n67346, JR.int32(l_index + 1))
              end
            end
            jloop_n67346.(jloop_n67346, 0))
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :RESOURCES)) <> JR.str(JR.call(JR.get(this, :resourceList), :jm_size, [])), this, JR.get(l_commonStrings, :CONSTRUCTOR)])
        end
    end)
  end
end


