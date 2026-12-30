# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

defmodule GDExpression do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :plainString, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_plainString) when (is_binary(p_plainString) or is_nil(p_plainString)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_plainString)
    this
  end

  def jinit(this, p_plainString) when (is_binary(p_plainString) or is_nil(p_plainString)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :plainString, p_plainString)
    end)
  end


  def jm_toString(this) do
    _ = this
    JR.get(this, :plainString)
  end
end


