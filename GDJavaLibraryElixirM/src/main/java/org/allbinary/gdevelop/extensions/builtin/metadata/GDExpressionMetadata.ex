# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDExpressionMetadata do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :parameterFactory, nil)
    JR.put(this, :returnType, nil)
    JR.put(this, :fullname, nil)
    JR.put(this, :description, nil)
    JR.put(this, :group, nil)
    JR.put(this, :smallIconFilename, nil)
    JR.put(this, :extensionNamespace, nil)
    JR.put(this, :isPrivate, false)
    JR.put(this, :parameterMetadataList, nil)
    JR.put(this, :shown, false)
    JR.put(this, :helpPath, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :parameterFactory, GDParameterFactory.jm_getInstance())
        
        
        
        
        
        
        
        JR.rput(this, :parameterMetadataList, BasicArrayListD.jnew())
        
        JR.rput(this, :helpPath, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
    nil
  end


  def jnew(p_returnType, p_extensionNamespace, p_name, p_fullname, p_description, p_group, p_smallicon) when (is_binary(p_returnType) or is_nil(p_returnType)) and (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_returnType, p_extensionNamespace, p_name, p_fullname, p_description, p_group, p_smallicon)
    this
  end

  def jinit(this, p_returnType, p_extensionNamespace, p_name, p_fullname, p_description, p_group, p_smallicon) when (is_binary(p_returnType) or is_nil(p_returnType)) and (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :returnType, p_returnType)
        JR.rput(this, :extensionNamespace, p_extensionNamespace)
        JR.rput(this, :fullname, p_fullname)
        JR.rput(this, :description, p_description)
        JR.rput(this, :group, p_group)
        JR.put(this, :shown, true)
        JR.rput(this, :smallIconFilename, p_smallicon)
        JR.put(this, :isPrivate, false)
    end)
  end


  def jm_addParameter(this, p_type, p_description, p_optionalObjectType, p_parameterIsOptional) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_optionalObjectType) or is_nil(p_optionalObjectType)) and is_boolean(p_parameterIsOptional) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_supplementaryInformation = (if ((JR.call(JR.get(this, :parameterFactory), :jm_isObject, [p_type]) || JR.call(JR.get(this, :parameterFactory), :jm_isBehavior, [p_type]))), do: ((if (p_optionalObjectType == ""), do: JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), else: JR.str(JR.get(this, :extensionNamespace)) <> JR.str(p_optionalObjectType))), else: p_optionalObjectType)
        l_parameterMetadata = GDParameterMetadata.jnew(p_type, l_supplementaryInformation, p_parameterIsOptional, p_description, false)
        JR.call(JR.get(this, :parameterMetadataList), :jm_add, [l_parameterMetadata])
        throw({:jreturn, this})
    end)
  end


  def jm_addCodeOnlyParameter(this, p_type, p_supplementaryInformation) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_supplementaryInformation) or is_nil(p_supplementaryInformation)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_parameterMetadata = GDParameterMetadata.jnew(p_type, p_supplementaryInformation, false, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), true)
        JR.call(JR.get(this, :parameterMetadataList), :jm_add, [l_parameterMetadata])
        throw({:jreturn, this})
    end)
  end


  def jm_setHidden(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :shown, false)
        throw({:jreturn, this})
    end)
  end
end


