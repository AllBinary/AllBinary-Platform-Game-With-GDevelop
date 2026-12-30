# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDForEachChildVariableEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDStandardEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :valueIteratorVariableName, nil)
    JR.put(this, :keyIteratorVariableName, nil)
    JR.put(this, :iterableVariableName, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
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
        GDStandardEvent.jinit(this, p_type, p_jsonObject)
        GDForEachChildVariableEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.rput(this, :valueIteratorVariableName, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :VALUE_ITERATOR_VARIABLE_NAME)]))
        JR.rput(this, :keyIteratorVariableName, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :KEY_ITERATOR_VARIABLE_NAME)]))
        JR.rput(this, :iterableVariableName, JR.call(p_jsonObject, :jm_getString, [JR.get(l_gdProjectStrings, :ITERABLE_VARIABLE_NAME)]))
    end)
  end
end


