# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jsonObject, nil)
    JR.put(this, :type, nil)
    JR.put(this, :name, nil)
    JR.put(this, :tags, nil)
    JR.put(this, :variableList, nil)
    JR.put(this, :effectsList, nil)
    JR.put(this, :behaviorContentList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :variableList, BasicArrayListD.jnew())
        JR.rput(this, :effectsList, BasicArrayListD.jnew())
        JR.rput(this, :behaviorContentList, BasicArrayListD.jnew())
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jsonObject, p_jsonObject)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :type, p_type)
        JR.rput(this, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :TAGS)]) do
            JR.rput(this, :tags, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TAGS)]))
        else
            JR.rput(this, :tags, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        end
        l_variableJSONArray = (if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :VARIABLES)]), do: JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :VARIABLES)]), else: JSONArray.jnew())
        JR.lset(f, :size, JR.call(l_variableJSONArray, :jm_length, []))
        (jloop_n68120 = fn jloop_n68120, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :variableList), :jm_add, [GDVariable.jnew(JR.call(l_variableJSONArray, :jm_getJSONObject, [l_index]))])
            jloop_n68120.(jloop_n68120, JR.int32(l_index + 1))
          end
        end
        jloop_n68120.(jloop_n68120, 0))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :EFFECTS)]) do
            l_effectsJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EFFECTS)])
            JR.lset(f, :size, JR.call(l_effectsJSONArray, :jm_length, []))
            (jloop_n68407 = fn jloop_n68407, l_index ->
              if (l_index < JR.lget(f, :size)) do
                JR.call(JR.get(this, :effectsList), :jm_add, [GDEffect.jnew(JR.call(l_effectsJSONArray, :jm_getJSONObject, [l_index]))])
                jloop_n68407.(jloop_n68407, JR.int32(l_index + 1))
              end
            end
            jloop_n68407.(jloop_n68407, 0))
        end
        l_behaviorsJSONArray = (if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :BEHAVIORS)]), do: JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :BEHAVIORS)]), else: JSONArray.jnew())
        JR.lset(f, :size, JR.call(l_behaviorsJSONArray, :jm_length, []))
        (jloop_n68705 = fn jloop_n68705, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :behaviorContentList), :jm_add, [GDBehavior.jnew(JR.call(l_behaviorsJSONArray, :jm_getJSONObject, [l_index]))])
            jloop_n68705.(jloop_n68705, JR.int32(l_index + 1))
          end
        end
        jloop_n68705.(jloop_n68705, 0))
    end)
  end
end


