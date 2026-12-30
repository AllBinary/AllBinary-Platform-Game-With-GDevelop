# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDStandardEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :conditionList, nil)
    JR.put(this, :actionList, nil)
    JR.put(this, :eventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :conditionList, BasicArrayListD.jnew())
        JR.rput(this, :actionList, BasicArrayListD.jnew())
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
        GDStandardEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        l_eventFactory = GDEventFactory.jm_getInstance()
        l_conditionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :CONDITIIONS)])
        JR.lset(f, :size, JR.call(l_conditionJSONArray, :jm_length, []))
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n72966 = fn jloop_n72966, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_conditionJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :conditionList), :jm_add, [GDInstruction.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n72966.(jloop_n72966, JR.int32(l_index + 1))
          end
        end
        jloop_n72966.(jloop_n72966, 0))
        l_actionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :ACTIONS)])
        JR.lset(f, :size, JR.call(l_actionJSONArray, :jm_length, []))
        (jloop_n73235 = fn jloop_n73235, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_actionJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :actionList), :jm_add, [GDInstruction.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n73235.(jloop_n73235, JR.int32(l_index + 1))
          end
        end
        jloop_n73235.(jloop_n73235, 0))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :EVENTS)]) do
            l_eventJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EVENTS)])
            JR.lset(f, :size, JR.call(l_eventJSONArray, :jm_length, []))
            (jloop_n73547 = fn jloop_n73547, l_index ->
              if (l_index < JR.lget(f, :size)) do
                JR.lset(f, :nextJSONObject, JR.call(l_eventJSONArray, :jm_getJSONObject, [l_index]))
                JR.call(JR.get(this, :eventList), :jm_add, [JR.call(l_eventFactory, :jm_create, [JR.lget(f, :nextJSONObject)])])
                jloop_n73547.(jloop_n73547, JR.int32(l_index + 1))
              end
            end
            jloop_n73547.(jloop_n73547, 0))
        end
    end)
  end
end


