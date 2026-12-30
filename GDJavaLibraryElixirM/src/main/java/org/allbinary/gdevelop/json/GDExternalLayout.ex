# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDExternalLayout do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :initialInstanceList, nil)
    JR.put(this, :associatedLayout, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :initialInstanceList, BasicArrayListD.jnew())
        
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
        l_initialInstancesJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :INSTANCES)])
        l_size = JR.call(l_initialInstancesJSONArray, :jm_length, [])
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n67040 = fn jloop_n67040, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextJSONObject, JR.call(l_initialInstancesJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :initialInstanceList), :jm_add, [GDInitialInstance.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n67040.(jloop_n67040, JR.int32(l_index + 1))
          end
        end
        jloop_n67040.(jloop_n67040, 0))
        JR.rput(this, :associatedLayout, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :ASSOCIATED_LAYOUT)]))
    end)
  end
end


