# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDVariable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :type, nil)
    JR.put(this, :string, nil)
    JR.put(this, :value, 0.0)
    JR.put(this, :boolValue, false)
    JR.put(this, :childVariableMap, nil)
    JR.put(this, :childVariableList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :childVariableMap, ABHashMap.jnew())
        JR.rput(this, :childVariableList, BasicArrayListD.jnew())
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
        l_typeFactory = GDTypeFactory.jm_getInstance()
        JR.rput(this, :type, JR.call(l_typeFactory, :jm_get, [JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TYPE)])]))
        JR.lset(f, :string, nil)
        JR.lset(f, :value, 0.0)
        JR.lset(f, :boolValue, false)
        if JR.call(l_typeFactory, :jm_isPrimitive, [JR.get(this, :type)]) do
            if (JR.get(this, :type) == JR.get(l_typeFactory, :STRING)) do
                JR.lset(f, :string, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :VALUE)]))
                JR.lset(f, :value, 0.0)
                JR.lset(f, :boolValue, false)
            else
                if (JR.get(this, :type) == JR.get(l_typeFactory, :NUMBER)) do
                JR.lset(f, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.lset(f, :value, JR.call(p_jsonObject, :jm_getDouble, [JR.get(l_gdProjectStrings, :VALUE)]))
                JR.lset(f, :boolValue, false)
            else
                if (JR.get(this, :type) == JR.get(l_typeFactory, :BOOLEAN)) do
                JR.lset(f, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.lset(f, :value, 0.0)
                JR.lset(f, :boolValue, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :VALUE)]))
            else
                JR.lset(f, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
                JR.lset(f, :value, 0.0)
                JR.lset(f, :boolValue, false)
            end
            end
            end
        else
            JR.lset(f, :string, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
            JR.lset(f, :value, 0.0)
            JR.lset(f, :boolValue, false)
            if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :CHILDREN)]) do
                l_variableJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :CHILDREN)])
                l_size = JR.call(l_variableJSONArray, :jm_length, [])
                JR.lset(f, :childJSONObject, nil)
                (jloop_n67544 = fn jloop_n67544, l_index ->
                  if (l_index < l_size) do
                    JR.lset(f, :childJSONObject, JR.call(l_variableJSONArray, :jm_getJSONObject, [l_index]))
                    if (JR.get(this, :type) == JR.get(l_typeFactory, :STRUCTURE)) do
                        JR.call(JR.get(this, :childVariableMap), :jm_put, [JR.call(JR.lget(f, :childJSONObject), :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]), GDVariable.jnew(JR.lget(f, :childJSONObject))])
                    else
                        if (JR.get(this, :type) == JR.get(l_typeFactory, :ARRAY)) do
                        JR.call(JR.get(this, :childVariableList), :jm_add, [GDVariable.jnew(JR.lget(f, :childJSONObject))])
                    end
                    end
                    jloop_n67544.(jloop_n67544, JR.int32(l_index + 1))
                  end
                end
                jloop_n67544.(jloop_n67544, 0))
            end
        end
        JR.rput(this, :string, JR.lget(f, :string))
        JR.put(this, :value, JR.lget(f, :value))
        JR.put(this, :boolValue, JR.lget(f, :boolValue))
    end)
  end
end


