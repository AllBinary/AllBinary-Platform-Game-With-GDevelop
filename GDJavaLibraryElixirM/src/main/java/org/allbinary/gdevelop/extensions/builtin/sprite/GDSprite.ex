# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDSprite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :hasCustomCollisionMask, false)
    JR.put(this, :imageAsString, nil)
    JR.put(this, :pointList, nil)
    JR.put(this, :originPoint, nil)
    JR.put(this, :centerPoint, nil)
    JR.put(this, :polygon2dList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :pointList, BasicArrayListD.jnew())
        
        
        JR.rput(this, :polygon2dList, BasicArrayListD.jnew())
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
        l_projectStrings = GDProjectStrings.jm_getInstance()
        JR.put(this, :hasCustomCollisionMask, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_projectStrings, :HAS_CUSTOM_COLLISION_MASK)]))
        JR.rput(this, :imageAsString, JR.call(p_jsonObject, :jm_getString, [JR.get(l_projectStrings, :IMAGE)]))
        l_jsonArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_projectStrings, :POINTS)])
        l_size = JR.call(l_jsonArray, :jm_length, [])
        (jloop_n67226 = fn jloop_n67226, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :pointList), :jm_add, [GDPoint.jnew(JR.call(l_jsonArray, :jm_getJSONObject, [l_index]))])
            jloop_n67226.(jloop_n67226, JR.int32(l_index + 1))
          end
        end
        jloop_n67226.(jloop_n67226, 0))
        JR.rput(this, :originPoint, GDPoint.jnew(JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_projectStrings, :ORIGIN_POINTS)])))
        JR.rput(this, :centerPoint, GDPoint.jnew(JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_projectStrings, :CENTER_POINTS)])))
        l_polygon2dJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_projectStrings, :CUSTOM_COLLISION_MASK)])
        l_size2 = JR.call(l_polygon2dJSONArray, :jm_length, [])
        (jloop_n67623 = fn jloop_n67623, l_index ->
          if (l_index < l_size2) do
            JR.call(JR.get(this, :polygon2dList), :jm_add, [GDPolygon2d.jnew(JR.call(l_polygon2dJSONArray, :jm_getJSONArray, [l_index]))])
            jloop_n67623.(jloop_n67623, JR.int32(l_index + 1))
          end
        end
        jloop_n67623.(jloop_n67623, 0))
    end)
  end
end


