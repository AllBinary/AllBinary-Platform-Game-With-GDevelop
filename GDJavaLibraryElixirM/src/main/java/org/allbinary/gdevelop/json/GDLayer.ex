# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :isVisible, false)
    JR.put(this, :isLightingLayer, false)
    JR.put(this, :followBaseLayerCamera, false)
    JR.put(this, :ambientLightBasicColor, nil)
    JR.put(this, :cameraList, nil)
    JR.put(this, :effectsList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :cameraList, BasicArrayListD.jnew())
        JR.rput(this, :effectsList, BasicArrayListD.jnew())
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
        JR.lset(f, :name, nil)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :NAME)]) do
            JR.lset(f, :name, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :NAME)]))
        else
            JR.lset(f, :name, J.Integer.jm_toHexString(JR.call(this, :jm_hashCode, [])))
        end
        JR.rput(this, :name, JR.lget(f, :name))
        JR.lset(f, :isVisible, false)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :VISIBILITY)]) do
            JR.lset(f, :isVisible, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :VISIBILITY)]))
        else
            JR.lset(f, :isVisible, false)
        end
        JR.put(this, :isVisible, JR.lget(f, :isVisible))
        JR.lset(f, :isLightingLayer, false)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :IS_LIGHTING_LAYER)]) do
            JR.lset(f, :isLightingLayer, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :IS_LIGHTING_LAYER)]))
        else
            JR.lset(f, :isLightingLayer, false)
        end
        JR.put(this, :isLightingLayer, JR.lget(f, :isLightingLayer))
        JR.lset(f, :followBaseLayerCamera, false)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :FOLLOW_BASE_LAYER_CAMERA)]) do
            JR.lset(f, :followBaseLayerCamera, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :FOLLOW_BASE_LAYER_CAMERA)]))
        else
            JR.lset(f, :followBaseLayerCamera, false)
        end
        JR.put(this, :followBaseLayerCamera, JR.lget(f, :followBaseLayerCamera))
        JR.lset(f, :ambientLightBasicColor, nil)
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :AMBIENT_LIGHT_COLOR_R)]) do
            JR.lset(f, :ambientLightBasicColor, JR.call(BasicColorFactory.jm_getInstance(), :jm_createInstanceARGB, [JR.get(BasicColorUtil.jm_getInstance(), :ALPHA), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :AMBIENT_LIGHT_COLOR_R)]), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :AMBIENT_LIGHT_COLOR_G)]), JR.call(p_jsonObject, :jm_getInt, [JR.get(l_gdProjectStrings, :AMBIENT_LIGHT_COLOR_B)]), JR.get(this, :name)]))
        else
            JR.lset(f, :ambientLightBasicColor, JR.get(BasicColorFactory.jm_getInstance(), :BLACK))
        end
        JR.rput(this, :ambientLightBasicColor, JR.lget(f, :ambientLightBasicColor))
        if JR.call(p_jsonObject, :jm_has, [JR.get(l_gdProjectStrings, :CAMERAS)]) do
            l_camerasJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :CAMERAS)])
            l_size = JR.call(l_camerasJSONArray, :jm_length, [])
            JR.lset(f, :nextJSONObject, nil)
            (jloop_n68239 = fn jloop_n68239, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :nextJSONObject, JR.call(l_camerasJSONArray, :jm_getJSONObject, [l_index]))
                JR.call(JR.get(this, :cameraList), :jm_add, [GDLayer.jnew(JR.lget(f, :nextJSONObject))])
                jloop_n68239.(jloop_n68239, JR.int32(l_index + 1))
              end
            end
            jloop_n68239.(jloop_n68239, 0))
        end
    end)
  end
end


