# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDMultipleInstructionMetadata do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_useStandardParameters), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :expression, nil)
    JR.put(this, :conditionInstructionMetadata, nil)
    JR.put(this, :actionInstructionMetadata, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_expression, p_conditionInstructionMetadata, p_actionInstructionMetadata) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_expression, p_conditionInstructionMetadata, p_actionInstructionMetadata)
    this
  end

  def jinit(this, p_expression, p_conditionInstructionMetadata, p_actionInstructionMetadata) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :expression, p_expression)
        JR.rput(this, :conditionInstructionMetadata, p_conditionInstructionMetadata)
        JR.rput(this, :actionInstructionMetadata, p_actionInstructionMetadata)
    end)
  end


  def jm_addParameter(this, p_type, p_label, p_optionalObjectType, p_parameterIsOptional) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_label) or is_nil(p_label)) and (is_binary(p_optionalObjectType) or is_nil(p_optionalObjectType)) and is_boolean(p_parameterIsOptional) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :expression), :jm_addParameter, [p_type, p_label, p_optionalObjectType, p_parameterIsOptional])
        JR.call(JR.get(this, :conditionInstructionMetadata), :jm_addParameter, [p_type, p_label, p_optionalObjectType, p_parameterIsOptional])
        JR.call(JR.get(this, :actionInstructionMetadata), :jm_addParameter, [p_type, p_label, p_optionalObjectType, p_parameterIsOptional])
        throw({:jreturn, this})
    end)
  end


  def jm_useStandardParameters(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :conditionInstructionMetadata), :jm_useStandardRelationalOperatorParameters, [p_type])
        JR.call(JR.get(this, :actionInstructionMetadata), :jm_useStandardOperatorParameters, [p_type])
        throw({:jreturn, this})
    end)
  end
end


