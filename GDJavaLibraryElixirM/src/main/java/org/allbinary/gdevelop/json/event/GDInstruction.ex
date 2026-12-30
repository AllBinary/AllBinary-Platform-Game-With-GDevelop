# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

defmodule GDInstruction do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :typeValue, nil)
    JR.put(this, :parametersExpressionList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :parametersExpressionList, BasicArrayListD.jnew())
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
        l_typeJSONObject = JR.call(p_jsonObject, :jm_getJSONObject, [JR.get(l_gdProjectStrings, :TYPE)])
        JR.rput(this, :typeValue, JR.call(l_typeJSONObject, :jm_getString, [JR.get(l_gdProjectStrings, :VALUE)]))
        l_expressionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :PARAMETERS)])
        l_size = JR.call(l_expressionJSONArray, :jm_length, [])
        (jloop_n72736 = fn jloop_n72736, l_index ->
          if (l_index < l_size) do
            JR.call(JR.get(this, :parametersExpressionList), :jm_add, [GDExpression.jnew(JR.call(l_expressionJSONArray, :jm_getString, [l_index]))])
            jloop_n72736.(jloop_n72736, JR.int32(l_index + 1))
          end
        end
        jloop_n72736.(jloop_n72736, 0))
    end)
  end
end


