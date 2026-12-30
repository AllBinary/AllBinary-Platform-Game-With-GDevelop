# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDInstructionMetadata do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_useStandardRelationalOperatorParameters), do: String
  def jparam_type(:jm_setParameterLongDescription), do: String
  def jparam_type(:jm_setDefaultValue), do: String
  def jparam_type(:jm_useStandardOperatorParameters), do: String
  def jparam_type(_), do: nil

def jstatic__PARAM(), do: "_PARAM"
  def jstatic_set__PARAM(value), do: JR.static_put(__MODULE__, :_PARAM, value)
def jstatic__OF_PARAM0_(), do: " of _PARAM0_ "
  def jstatic_set__OF_PARAM0_(value), do: JR.static_put(__MODULE__, :_OF_PARAM0_, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :parameterFactory, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :name, nil)
    JR.put(this, :fullname, nil)
    JR.put(this, :description, nil)
    JR.put(this, :sentence, nil)
    JR.put(this, :group, nil)
    JR.put(this, :icon, nil)
    JR.put(this, :smallIcon, nil)
    JR.put(this, :extensionNamespace, nil)
    JR.put(this, :helpPath, nil)
    JR.put(this, :canHaveSubInstructions, false)
    JR.put(this, :isPrivate, false)
    JR.put(this, :objectInstruction, false)
    JR.put(this, :behaviorInstruction, false)
    JR.put(this, :codeExtraInformation, nil)
    JR.put(this, :parameterList, nil)
    JR.put(this, :hidden, false)
    JR.put(this, :usageComplexity, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :parameterFactory, GDParameterFactory.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :codeExtraInformation, GDExtraInformation.jnew())
        JR.rput(this, :parameterList, BasicArrayListD.jnew())
        
        JR.put(this, :usageComplexity, 5)
    nil
  end


  def jnew(p_extensionNamespace, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallIcon) when (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallIcon) or is_nil(p_smallIcon)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_extensionNamespace, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallIcon)
    this
  end

  def jinit(this, p_extensionNamespace, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallIcon) when (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallIcon) or is_nil(p_smallIcon)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :extensionNamespace, p_extensionNamespace)
        JR.rput(this, :name, p_name)
        JR.rput(this, :fullname, p_fullname)
        JR.rput(this, :description, p_description)
        JR.rput(this, :sentence, p_sentence)
        JR.rput(this, :group, p_group)
        JR.rput(this, :icon, p_icon)
        JR.rput(this, :smallIcon, p_smallIcon)
        JR.rput(this, :helpPath, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.put(this, :canHaveSubInstructions, false)
        JR.put(this, :hidden, false)
        JR.put(this, :isPrivate, false)
        JR.put(this, :objectInstruction, false)
        JR.put(this, :behaviorInstruction, false)
    end)
  end


  def jm_addParameter(this, p_type, p_description, p_optionalObjectType, p_parameterIsOptional) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_optionalObjectType) or is_nil(p_optionalObjectType)) and is_boolean(p_parameterIsOptional) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_supplementaryInformation = (if ((JR.call(JR.get(this, :parameterFactory), :jm_isObject, [p_type]) || JR.call(JR.get(this, :parameterFactory), :jm_isBehavior, [p_type]))), do: ((if (p_optionalObjectType == ""), do: JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), else: JR.str(JR.get(this, :extensionNamespace)) <> JR.str(p_optionalObjectType))), else: p_optionalObjectType)
        l_parameterMetadata = GDParameterMetadata.jnew(p_type, l_supplementaryInformation, p_parameterIsOptional, p_description, false)
        JR.call(JR.get(this, :parameterList), :jm_add, [l_parameterMetadata])
        throw({:jreturn, this})
    end)
  end


  def jm_addCodeOnlyParameter(this, p_type, p_supplementaryInformation) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_supplementaryInformation) or is_nil(p_supplementaryInformation)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_parameterMetadata = GDParameterMetadata.jnew(p_type, p_supplementaryInformation, false, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), false)
        JR.call(JR.get(this, :parameterList), :jm_add, [l_parameterMetadata])
        throw({:jreturn, this})
    end)
  end


  def jm_useStandardRelationalOperatorParameters(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :codeExtraInformation), :jm_setManipulatedType, [p_type])
        JR.call(this, :jm_addParameter, [JR.get(JR.get(this, :parameterFactory), :RELATIONAL_OPERATOR), "Sign of the test", JR.get(StringUtil.jm_getInstance(), :NULL_STRING), false])
        JR.call(this, :jm_addParameter, [(if (p_type == JR.get(JR.get(this, :parameterFactory), :NUMBER)), do: JR.get(JR.get(this, :parameterFactory), :EXPRESSION), else: p_type), "Value to compare", JR.get(StringUtil.jm_getInstance(), :NULL_STRING), false])
        l_operatorParamIndex = JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 2)
        l_valueParamIndex = JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 1)
        if (JR.get(this, :objectInstruction) || JR.get(this, :behaviorInstruction)) do
            JR.lset(f, :stringBuilder, StringBuilder.jnew())
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(this, :sentence)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__OF_PARAM0_()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_operatorParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_valueParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.rput(this, :sentence, JR.call(JR.lget(f, :stringBuilder), :jm_toString, []))
        else
            JR.lset(f, :stringBuilder, StringBuilder.jnew())
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(this, :sentence)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_operatorParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_valueParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.rput(this, :sentence, JR.call(JR.lget(f, :stringBuilder), :jm_toString, []))
        end
        throw({:jreturn, this})
    end)
  end


  def jm_setParameterLongDescription(this, p_longDescription) when (is_binary(p_longDescription) or is_nil(p_longDescription)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :parameterList), :jm_size, []) > 0) do
            l_gdParameterMetadata = JR.call(JR.get(this, :parameterList), :jm_get, [JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 1)])
            JR.call(l_gdParameterMetadata, :jm_setLongDescription, [p_longDescription])
        end
        throw({:jreturn, this})
    end)
  end


  def jm_setDefaultValue(this, p_defaultValue) when (is_binary(p_defaultValue) or is_nil(p_defaultValue)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :parameterList), :jm_size, []) > 0) do
            l_gdParameterMetadata = JR.call(JR.get(this, :parameterList), :jm_get, [JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 1)])
            JR.call(l_gdParameterMetadata, :jm_setDefaultValue, [p_defaultValue])
        end
        throw({:jreturn, this})
    end)
  end


  def jm_setHidden(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hidden, true)
        throw({:jreturn, this})
    end)
  end


  def jm_useStandardOperatorParameters(this, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :codeExtraInformation), :jm_setManipulatedType, [p_type])
        JR.call(this, :jm_addParameter, [JR.get(JR.get(this, :parameterFactory), :OPERATOR), "Modification's sign", JR.get(StringUtil.jm_getInstance(), :NULL_STRING), false])
        JR.call(this, :jm_addParameter, [(if (p_type == JR.get(JR.get(this, :parameterFactory), :NUMBER)), do: JR.get(JR.get(this, :parameterFactory), :EXPRESSION), else: p_type), "Value", JR.get(StringUtil.jm_getInstance(), :NULL_STRING), false])
        l_operatorParamIndex = JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 2)
        l_valueParamIndex = JR.int32(JR.call(JR.get(this, :parameterList), :jm_size, []) - 1)
        if (JR.get(this, :objectInstruction) || JR.get(this, :behaviorInstruction)) do
            JR.lset(f, :stringBuilder, StringBuilder.jnew())
            JR.call(JR.lget(f, :stringBuilder), :jm_append, ["Change "])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(this, :sentence)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [" of _PARAM0_: "])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_operatorParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_valueParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.rput(this, :sentence, JR.call(JR.lget(f, :stringBuilder), :jm_toString, []))
        else
            JR.lset(f, :stringBuilder, StringBuilder.jnew())
            JR.call(JR.lget(f, :stringBuilder), :jm_append, ["Change "])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(this, :sentence)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [": "])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_operatorParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [GDInstructionMetadata.jstatic__PARAM()])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [l_valueParamIndex])
            JR.call(JR.lget(f, :stringBuilder), :jm_append, [JR.get(JR.get(this, :commonSeps), :UNDERSCORE)])
            JR.rput(this, :sentence, JR.call(JR.lget(f, :stringBuilder), :jm_toString, []))
        end
        throw({:jreturn, this})
    end)
  end


  def jm_markAsSimple(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :usageComplexity, 2)
        throw({:jreturn, this})
    end)
  end


  def jm_markAsAdvanced(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :usageComplexity, 7)
        throw({:jreturn, this})
    end)
  end


  def jm_markAsComplex(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :usageComplexity, 9)
        throw({:jreturn, this})
    end)
  end
end


