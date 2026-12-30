# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDLayout do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :title, nil)
    JR.put(this, :standardSortMethod, false)
    JR.put(this, :stopSoundsOnStartup, false)
    JR.put(this, :disableInputWhenNotFocused, false)
    JR.put(this, :objectList, nil)
    JR.put(this, :initialInstanceList, nil)
    JR.put(this, :layerList, nil)
    JR.put(this, :variableList, nil)
    JR.put(this, :behaviorContentList, nil)
    JR.put(this, :eventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
        
        
        
        
        
        JR.rput(this, :objectList, BasicArrayListD.jnew())
        JR.rput(this, :initialInstanceList, BasicArrayListD.jnew())
        JR.rput(this, :layerList, BasicArrayListD.jnew())
        JR.rput(this, :variableList, BasicArrayListD.jnew())
        JR.rput(this, :behaviorContentList, BasicArrayListD.jnew())
        JR.rput(this, :eventList, BasicArrayListD.jnew())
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
        JR.rput(this, :basicColor, JR.call(BasicColorFactory.jm_getInstance(), :jm_createInstanceARGB, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :R)]), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :G_V)]), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :B)]), JR.get(this, :name)]))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :TITLE)]) do
            JR.rput(this, :title, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :TITLE)]))
        else
            JR.rput(this, :title, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        end
        JR.put(this, :standardSortMethod, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :STANDARD_SORT_METHOD)]))
        JR.put(this, :stopSoundsOnStartup, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :STOP_SOUNDS_ON_STARTUP)]))
        JR.put(this, :disableInputWhenNotFocused, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :DISABLE_INPUT_WHEN_NOT_FOCUSED)]))
        l_objectFactory = GDObjectFactory.jm_getInstance()
        l_objectJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :OBJECTS)])
        JR.lset(f, :size, JR.call(l_objectJSONArray, :jm_length, []))
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n68652 = fn jloop_n68652, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_objectJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :objectList), :jm_add, [JR.call(l_objectFactory, :jm_create, [JR.lget(f, :nextJSONObject)])])
            jloop_n68652.(jloop_n68652, JR.int32(l_index + 1))
          end
        end
        jloop_n68652.(jloop_n68652, 0))
        l_initialInstancesJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :INSTANCES)])
        JR.lset(f, :size, JR.call(l_initialInstancesJSONArray, :jm_length, []))
        (jloop_n68925 = fn jloop_n68925, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_initialInstancesJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :initialInstanceList), :jm_add, [GDInitialInstance.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n68925.(jloop_n68925, JR.int32(l_index + 1))
          end
        end
        jloop_n68925.(jloop_n68925, 0))
        l_variableJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :VARIABLES)])
        JR.lset(f, :size, JR.call(l_variableJSONArray, :jm_length, []))
        (jloop_n69194 = fn jloop_n69194, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(JR.get(this, :variableList), :jm_add, [GDVariable.jnew(JR.call(l_variableJSONArray, :jm_getJSONObject, [l_index]))])
            jloop_n69194.(jloop_n69194, JR.int32(l_index + 1))
          end
        end
        jloop_n69194.(jloop_n69194, 0))
        l_layersJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :LAYERS)])
        JR.lset(f, :size, JR.call(l_layersJSONArray, :jm_length, []))
        (jloop_n69438 = fn jloop_n69438, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_layersJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :layerList), :jm_add, [GDLayer.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n69438.(jloop_n69438, JR.int32(l_index + 1))
          end
        end
        jloop_n69438.(jloop_n69438, 0))
        l_behaviorsJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :BEHAVIORS_SHARED_DATA)])
        JR.lset(f, :size, JR.call(l_behaviorsJSONArray, :jm_length, []))
        (jloop_n69707 = fn jloop_n69707, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :nextJSONObject, JR.call(l_behaviorsJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :behaviorContentList), :jm_add, [GDBehavior.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n69707.(jloop_n69707, JR.int32(l_index + 1))
          end
        end
        jloop_n69707.(jloop_n69707, 0))
        l_eventFactory = GDEventFactory.jm_getInstance()
        l_eventJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :EVENTS)])
        JR.lset(f, :size, JR.call(l_eventJSONArray, :jm_length, []))
        JR.lset(f, :event, nil)
        (jloop_n70053 = fn jloop_n70053, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.lset(f, :event, JR.call(l_eventFactory, :jm_create, [JR.call(l_eventJSONArray, :jm_getJSONObject, [l_index])]))
            if (JR.lget(f, :event) != GDEvent.jstatic_NULL_GDEVENT()) do
                JR.call(JR.get(this, :eventList), :jm_add, [JR.lget(f, :event)])
            else
                l_commonStrings = CommonStrings.jm_getInstance()
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :CONSTRUCTOR), JR.exception("Exception", "")])
            end
            jloop_n70053.(jloop_n70053, JR.int32(l_index + 1))
          end
        end
        jloop_n70053.(jloop_n70053, 0))
    end)
  end
end


