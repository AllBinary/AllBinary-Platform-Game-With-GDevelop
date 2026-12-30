# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDParameterMetadata do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setLongDescription), do: String
  def jparam_type(:jm_setDefaultValue), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :type, nil)
    JR.put(this, :supplementaryInformation, nil)
    JR.put(this, :optional, false)
    JR.put(this, :description, nil)
    JR.put(this, :codeOnly, false)
    JR.put(this, :longDescription, nil)
    JR.put(this, :defaultValue, nil)
    JR.put(this, :name, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :longDescription, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :defaultValue, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_type, p_supplementaryInformation, p_optional, p_description, p_codeOnly) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_supplementaryInformation) or is_nil(p_supplementaryInformation)) and is_boolean(p_optional) and (is_binary(p_description) or is_nil(p_description)) and is_boolean(p_codeOnly) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_type, p_supplementaryInformation, p_optional, p_description, p_codeOnly)
    this
  end

  def jinit(this, p_type, p_supplementaryInformation, p_optional, p_description, p_codeOnly) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_supplementaryInformation) or is_nil(p_supplementaryInformation)) and is_boolean(p_optional) and (is_binary(p_description) or is_nil(p_description)) and is_boolean(p_codeOnly) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :type, p_type)
        JR.rput(this, :supplementaryInformation, p_supplementaryInformation)
        JR.put(this, :optional, p_optional)
        JR.rput(this, :description, p_description)
        JR.put(this, :codeOnly, p_codeOnly)
    end)
  end


  def jm_setLongDescription(this, p_longDescription) when (is_binary(p_longDescription) or is_nil(p_longDescription)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :longDescription, p_longDescription)
        throw({:jreturn, this})
    end)
  end


  def jm_setDefaultValue(this, p_defaultValue) when (is_binary(p_defaultValue) or is_nil(p_defaultValue)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :defaultValue, p_defaultValue)
        throw({:jreturn, this})
    end)
  end
end


