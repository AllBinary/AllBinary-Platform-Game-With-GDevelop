# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDInitialInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :numberPropertiesMap, nil)
    JR.put(this, :stringPropertiesMap, nil)
    JR.put(this, :name, nil)
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :zOrder, 0)
    JR.put(this, :layer, nil)
    JR.put(this, :personalizedSize, false)
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    JR.put(this, :initialVariableList, nil)
    JR.put(this, :persistentUuid, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :numberPropertiesMap, ABHashMap.jnew())
        JR.rput(this, :stringPropertiesMap, ABHashMap.jnew())
        
        
        
        
        
        
        
        
        
        JR.rput(this, :initialVariableList, BasicArrayListD.jnew())
        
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
        JR.put(this, :x, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :X)]))
        JR.put(this, :y, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :Y)]))
        JR.put(this, :angle, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :ANGLE)]))
        JR.put(this, :zOrder, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :Z_ORDER)]))
        JR.put(this, :personalizedSize, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :CUSTOM_SIZE)]))
        JR.rput(this, :layer, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :LAYER)]))
        JR.put(this, :width, (if (JR.get(this, :personalizedSize) || JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :WIDTH)])), do: JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :WIDTH)]), else: 0))
        JR.put(this, :height, (if (JR.get(this, :personalizedSize) || JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :HEIGHT)])), do: JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :HEIGHT)]), else: 0))
        JR.rput(this, :persistentUuid, (if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :PERSISTED_UUID)]), do: JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :PERSISTED_UUID)]), else: ""))
        l_numberPropertiesJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :NUMBER_PROPERTIES)])
        JR.lset(f, :size, JR.call(l_numberPropertiesJSONArray, :jm_length, []))
        JR.lset(f, :nextJSONObject, nil)
        JR.lset(f, :name, nil)
        JR.lset(f, :valueAsDouble, nil)
        (jloop_n68203 = fn jloop_n68203, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_numberPropertiesJSONArray, :jm_getJSONObject, [l_index]))
            JR.lset(f, :name, JR.call(JR.lget(f, :nextJSONObject), :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
            JR.lset(f, :valueAsDouble, JR.call(JR.lget(f, :nextJSONObject), :jm_getDouble, [JR.get(l_gdProjectStrings, :VALUE)]))
            JR.call(JR.get(this, :numberPropertiesMap), :jm_put, [JR.lget(f, :name), JR.lget(f, :valueAsDouble)])
            jloop_n68203.(jloop_n68203, JR.int32(l_index + 1))
          end
        end
        jloop_n68203.(jloop_n68203, 0))
        l_stringPropertiesJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :STRING_PROPERTIES)])
        JR.lset(f, :size, JR.call(l_stringPropertiesJSONArray, :jm_length, []))
        JR.lset(f, :value, nil)
        (jloop_n68596 = fn jloop_n68596, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_stringPropertiesJSONArray, :jm_getJSONObject, [l_index]))
            JR.lset(f, :name, JR.call(JR.lget(f, :nextJSONObject), :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
            JR.lset(f, :value, JR.call(JR.lget(f, :nextJSONObject), :jm_getString, [JR.get(l_gdProjectStrings, :VALUE)]))
            JR.call(JR.get(this, :stringPropertiesMap), :jm_put, [JR.lget(f, :name), JR.lget(f, :value)])
            jloop_n68596.(jloop_n68596, JR.int32(l_index + 1))
          end
        end
        jloop_n68596.(jloop_n68596, 0))
        l_variableJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :INITIAL_VARIABLE)])
        JR.lset(f, :size, JR.call(l_variableJSONArray, :jm_length, []))
        (jloop_n68962 = fn jloop_n68962, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :initialVariableList), :jm_add, [GDVariable.jnew(JR.call(l_variableJSONArray, :jm_getJSONObject, [l_index]))])
            jloop_n68962.(jloop_n68962, JR.int32(l_index + 1))
          end
        end
        jloop_n68962.(jloop_n68962, 0))
    end)
  end
end


