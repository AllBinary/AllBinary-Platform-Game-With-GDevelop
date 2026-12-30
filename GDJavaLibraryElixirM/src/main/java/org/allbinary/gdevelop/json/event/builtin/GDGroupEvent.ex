# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDGroupEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :source, nil)
    JR.put(this, :creationTime, 0)
    JR.put(this, :colorR, 0)
    JR.put(this, :colorG, 0)
    JR.put(this, :colorB, 0)
    JR.put(this, :parametersExpressionList, nil)
    JR.put(this, :eventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :parametersExpressionList, BasicArrayListD.jnew())
        JR.rput(this, :eventList, BasicArrayListD.jnew())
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
        GDGroupEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_eventFactory = GDEventFactory.jm_getInstance()
        JR.rput(this, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        JR.rput(this, :source, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :SOURCE)]))
        JR.put(this, :creationTime, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :CREATION_TIME)]))
        JR.put(this, :colorR, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :COLOR_R)]))
        JR.put(this, :colorG, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :COLOR_G)]))
        JR.put(this, :colorB, JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :COLOR_B)]))
        l_expressionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :PARAMETERS)])
        JR.lset(f, :size, JR.call(l_expressionJSONArray, :jm_length, []))
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n67685 = fn jloop_n67685, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :parametersExpressionList), :jm_add, [GDExpression.jnew(JR.call(l_expressionJSONArray, :jm_getString, [l_index]))])
            jloop_n67685.(jloop_n67685, JR.int32(l_index + 1))
          end
        end
        jloop_n67685.(jloop_n67685, 0))
        l_eventJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EVENTS)])
        JR.lset(f, :size, JR.call(l_eventJSONArray, :jm_length, []))
        (jloop_n67929 = fn jloop_n67929, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_eventJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :eventList), :jm_add, [JR.call(l_eventFactory, :jm_create, [JR.lget(f, :nextJSONObject)])])
            jloop_n67929.(jloop_n67929, JR.int32(l_index + 1))
          end
        end
        jloop_n67929.(jloop_n67929, 0))
    end)
  end
end


