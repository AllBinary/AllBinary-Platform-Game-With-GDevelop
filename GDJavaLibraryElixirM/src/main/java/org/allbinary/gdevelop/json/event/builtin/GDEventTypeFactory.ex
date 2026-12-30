# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDEventTypeFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDEventTypeFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :COMMENT, nil)
    JR.put(this, :FOR_EACH, nil)
    JR.put(this, :FOR_EACH_CHILD, nil)
    JR.put(this, :GROUP, nil)
    JR.put(this, :LINK, nil)
    JR.put(this, :REPEAT, nil)
    JR.put(this, :STANDARD, nil)
    JR.put(this, :WHILE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :COMMENT, "BuiltinCommonInstructions::Comment")
        JR.rput(this, :FOR_EACH, "BuiltinCommonInstructions::ForEach")
        JR.rput(this, :FOR_EACH_CHILD, "BuiltinCommonInstructions::ForEachChild")
        JR.rput(this, :GROUP, "BuiltinCommonInstructions::Group")
        JR.rput(this, :LINK, "BuiltinCommonInstructions::Link")
        JR.rput(this, :REPEAT, "BuiltinCommonInstructions::Repeat")
        JR.rput(this, :STANDARD, "BuiltinCommonInstructions::Standard")
        JR.rput(this, :WHILE, "BuiltinCommonInstructions::While")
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
    GDEventTypeFactory.jstatic_instance()
  end


  def jm_get(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_type, :jm_compareTo, [JR.get(this, :COMMENT)]) == 0) do
            throw({:jreturn, JR.get(this, :COMMENT)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :FOR_EACH)]) == 0) do
            throw({:jreturn, JR.get(this, :FOR_EACH)})
        else
            if ((JR.get(this, :FOR_EACH_CHILD) == p_type) || ("BuiltinCommonInstructions::ForEachChildVariable" == p_type)) do
            throw({:jreturn, JR.get(this, :FOR_EACH_CHILD)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :GROUP)]) == 0) do
            throw({:jreturn, JR.get(this, :GROUP)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :LINK)]) == 0) do
            throw({:jreturn, JR.get(this, :LINK)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :REPEAT)]) == 0) do
            throw({:jreturn, JR.get(this, :REPEAT)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :STANDARD)]) == 0) do
            throw({:jreturn, JR.get(this, :STANDARD)})
        else
            if (JR.call(p_type, :jm_compareTo, [JR.get(this, :WHILE)]) == 0) do
            throw({:jreturn, JR.get(this, :WHILE)})
        end
        end
        end
        end
        end
        end
        end
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :NULL_STRING)})
    end)
  end
end


