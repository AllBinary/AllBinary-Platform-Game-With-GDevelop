# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

defmodule GDPolygon2d do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pointList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pointList, BasicArrayListD.jnew())
    nil
  end


  def jnew(p_jsonArray) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jsonArray)
    this
  end

  def jinit(this, p_jsonArray) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_pointFactory = PointFactory.jm_getInstance()
        l_projectStrings = GDProjectStrings.jm_getInstance()
        l_size = JR.call(p_jsonArray, :jm_length, [])
        JR.lset(f, :jsonObject, nil)
        (jloop_n66822 = fn jloop_n66822, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :jsonObject, JR.call(p_jsonArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :pointList), :jm_add, [JR.call(l_pointFactory, :jm_createXY, [JR.call(JR.lget(f, :jsonObject), :jm_getInt, [JR.get(l_projectStrings, :X)]), JR.call(JR.lget(f, :jsonObject), :jm_getInt, [JR.get(l_projectStrings, :Y)])])])
            jloop_n66822.(jloop_n66822, JR.int32(l_index + 1))
          end
        end
        jloop_n66822.(jloop_n66822, 0))
    end)
  end
end


