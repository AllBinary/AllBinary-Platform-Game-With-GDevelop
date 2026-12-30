# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

defmodule GDTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_isPrimitive), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :STRING, nil)
    JR.put(this, :NUMBER, nil)
    JR.put(this, :BOOLEAN, nil)
    JR.put(this, :STRUCTURE, nil)
    JR.put(this, :ARRAY, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :STRING, "String")
        JR.rput(this, :NUMBER, "Number")
        JR.rput(this, :BOOLEAN, "Boolean")
        JR.rput(this, :STRUCTURE, "Structure")
        JR.rput(this, :ARRAY, "Array")
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDTypeFactory.jstatic_instance()
  end


  def jm_get(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :STRING), :jm_compareTo, [p_type]) == 0) do
            throw({:jreturn, JR.get(this, :STRING)})
        else
            if (JR.call(JR.get(this, :NUMBER), :jm_compareTo, [p_type]) == 0) do
            throw({:jreturn, JR.get(this, :NUMBER)})
        else
            if (JR.call(JR.get(this, :BOOLEAN), :jm_compareTo, [p_type]) == 0) do
            throw({:jreturn, JR.get(this, :BOOLEAN)})
        else
            if (JR.call(JR.get(this, :STRUCTURE), :jm_compareTo, [p_type]) == 0) do
            throw({:jreturn, JR.get(this, :STRUCTURE)})
        else
            if (JR.call(JR.get(this, :ARRAY), :jm_compareTo, [p_type]) == 0) do
            throw({:jreturn, JR.get(this, :ARRAY)})
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
    end)
  end


  def jm_isPrimitive(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :STRING) == p_type) do
            throw({:jreturn, true})
        else
            if (JR.get(this, :NUMBER) == p_type) do
            throw({:jreturn, true})
        else
            if (JR.get(this, :BOOLEAN) == p_type) do
            throw({:jreturn, true})
        end
        end
        end
        throw({:jreturn, false})
    end)
  end
end


