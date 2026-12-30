# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDBehaviorMetadata do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_RETURN_(), do: "Return "
  def jstatic_set_RETURN_(value), do: JR.static_put(__MODULE__, :RETURN_, value)
def jstatic_COMPARE_(), do: "Compare "
  def jstatic_set_COMPARE_(value), do: JR.static_put(__MODULE__, :COMPARE_, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :parameterFactory, nil)
    JR.put(this, :extensionNamespace, nil)
    JR.put(this, :aname, nil)
    JR.put(this, :fullname, nil)
    JR.put(this, :defaultName, nil)
    JR.put(this, :description, nil)
    JR.put(this, :group, nil)
    JR.put(this, :icon24x24, nil)
    JR.put(this, :className, nil)
    JR.put(this, :behavior, nil)
    JR.put(this, :behaviorsSharedData, nil)
    JR.put(this, :conditionInstructionMetadataList, nil)
    JR.put(this, :actionInstructionMetadataList, nil)
    JR.put(this, :nameToConditionInstructionMetadataMap, nil)
    JR.put(this, :nameToActionInstructionMetadataMap, nil)
    JR.put(this, :nameToExpressionMetadataMap, nil)
    JR.put(this, :nameToStrExpressionMetadataMap, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :parameterFactory, GDParameterFactory.jm_getInstance())
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :conditionInstructionMetadataList, BasicArrayListD.jnew())
        JR.rput(this, :actionInstructionMetadataList, BasicArrayListD.jnew())
        JR.rput(this, :nameToConditionInstructionMetadataMap, ABHashMap.jnew())
        JR.rput(this, :nameToActionInstructionMetadataMap, ABHashMap.jnew())
        JR.rput(this, :nameToExpressionMetadataMap, ABHashMap.jnew())
        JR.rput(this, :nameToStrExpressionMetadataMap, ABHashMap.jnew())
    nil
  end


  def jnew(p_extensionNamespace, p_name, p_fullname, p_defaultName, p_description, p_group, p_icon24x24, p_className, p_behavior, p_behaviorsSharedData) when (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_defaultName) or is_nil(p_defaultName)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon24x24) or is_nil(p_icon24x24)) and (is_binary(p_className) or is_nil(p_className)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_extensionNamespace, p_name, p_fullname, p_defaultName, p_description, p_group, p_icon24x24, p_className, p_behavior, p_behaviorsSharedData)
    this
  end

  def jinit(this, p_extensionNamespace, p_name, p_fullname, p_defaultName, p_description, p_group, p_icon24x24, p_className, p_behavior, p_behaviorsSharedData) when (is_binary(p_extensionNamespace) or is_nil(p_extensionNamespace)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_defaultName) or is_nil(p_defaultName)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon24x24) or is_nil(p_icon24x24)) and (is_binary(p_className) or is_nil(p_className)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :extensionNamespace, p_extensionNamespace)
        JR.rput(this, :aname, p_name)
        JR.rput(this, :fullname, p_fullname)
        JR.rput(this, :defaultName, p_defaultName)
        JR.rput(this, :description, p_description)
        JR.rput(this, :group, p_group)
        JR.rput(this, :icon24x24, p_icon24x24)
        JR.rput(this, :className, p_className)
        JR.rput(this, :behavior, p_behavior)
        JR.rput(this, :behaviorsSharedData, p_behaviorsSharedData)
    end)
  end


  def jm_addCondition(this, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nameWithNamespace = (if (JR.get(this, :extensionNamespace) == ""), do: p_name, else: JR.str(JR.get(this, :extensionNamespace)) <> JR.str(p_name))
        l_instructionMetadata = GDInstructionMetadata.jnew(JR.get(this, :extensionNamespace), l_nameWithNamespace, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon)
        JR.call(JR.get(this, :conditionInstructionMetadataList), :jm_add, [l_instructionMetadata])
        throw({:jreturn, l_instructionMetadata})
    end)
  end


  def jm_addAction(this, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nameWithNamespace = (if (JR.get(this, :extensionNamespace) == ""), do: p_name, else: JR.str(JR.get(this, :extensionNamespace)) <> JR.str(p_name))
        l_instructionMetadata = GDInstructionMetadata.jnew(JR.get(this, :extensionNamespace), l_nameWithNamespace, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon)
        JR.call(JR.get(this, :actionInstructionMetadataList), :jm_add, [l_instructionMetadata])
        throw({:jreturn, l_instructionMetadata})
    end)
  end


  def jm_addScopedCondition(this, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nameWithNamespace = JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [__MODULE__.jm_getName(this)]), :jm_append, [JR.get(GDPlatformExtension.jm_getInstance(), :NAMESPACE_SEP)]), :jm_append, [p_name]), :jm_toString, [])
        l_instructionMetadata = GDInstructionMetadata.jnew(JR.get(this, :extensionNamespace), l_nameWithNamespace, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon)
        JR.call(JR.get(this, :nameToConditionInstructionMetadataMap), :jm_put, [l_nameWithNamespace, l_instructionMetadata])
        throw({:jreturn, l_instructionMetadata})
    end)
  end


  def jm_addScopedAction(this, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_sentence) or is_nil(p_sentence)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_nameWithNamespace = JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [__MODULE__.jm_getName(this)]), :jm_append, [JR.get(GDPlatformExtension.jm_getInstance(), :NAMESPACE_SEP)]), :jm_append, [p_name]), :jm_toString, [])
        l_instructionMetadata = GDInstructionMetadata.jnew(JR.get(this, :extensionNamespace), l_nameWithNamespace, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallicon)
        JR.call(JR.get(this, :nameToActionInstructionMetadataMap), :jm_put, [l_nameWithNamespace, l_instructionMetadata])
        throw({:jreturn, l_instructionMetadata})
    end)
  end


  def jm_addExpression(this, p_name, p_fullname, p_description, p_group, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expressionMetadata = GDExpressionMetadata.jnew(JR.get(JR.get(this, :parameterFactory), :NUMBER), JR.get(this, :extensionNamespace), p_name, p_fullname, p_description, p_group, p_smallicon)
        JR.call(JR.get(this, :nameToExpressionMetadataMap), :jm_put, [p_name, l_expressionMetadata])
        throw({:jreturn, l_expressionMetadata})
    end)
  end


  def jm_addStrExpression(this, p_name, p_fullname, p_description, p_group, p_smallicon) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_description) or is_nil(p_description)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_smallicon) or is_nil(p_smallicon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expressionMetadata = GDExpressionMetadata.jnew(JR.get(JR.get(this, :parameterFactory), :STRING), JR.get(this, :extensionNamespace), p_name, p_fullname, p_description, p_group, p_smallicon)
        JR.call(JR.get(this, :nameToStrExpressionMetadataMap), :jm_put, [p_name, l_expressionMetadata])
        throw({:jreturn, l_expressionMetadata})
    end)
  end


  def jm_addExpressionAndConditionAndAction(this, p_type, p_name, p_fullname, p_descriptionSubject, p_sentenceName, p_group, p_icon) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_fullname) or is_nil(p_fullname)) and (is_binary(p_descriptionSubject) or is_nil(p_descriptionSubject)) and (is_binary(p_sentenceName) or is_nil(p_sentenceName)) and (is_binary(p_group) or is_nil(p_group)) and (is_binary(p_icon) or is_nil(p_icon)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expression = (if ((p_type == JR.get(JR.get(this, :parameterFactory), :NUMBER))), do: JR.call(this, :jm_addExpression, [p_name, p_fullname, JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [GDBehaviorMetadata.jstatic_RETURN_()]), :jm_append, [p_descriptionSubject]), :jm_append, [JR.get(JR.get(this, :commonSeps), :PERIOD)]), :jm_toString, []), p_group, p_icon]), else: JR.call(this, :jm_addStrExpression, [p_name, p_fullname, JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [GDBehaviorMetadata.jstatic_RETURN_()]), :jm_append, [p_descriptionSubject]), :jm_append, [JR.get(JR.get(this, :commonSeps), :PERIOD)]), :jm_toString, []), p_group, p_icon]))
        l_conditionInstructionMetadata = JR.call(this, :jm_addScopedCondition, [p_name, p_fullname, JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [GDBehaviorMetadata.jstatic_COMPARE_()]), :jm_append, [p_descriptionSubject]), :jm_append, [JR.get(JR.get(this, :commonSeps), :PERIOD)]), :jm_toString, []), p_sentenceName, p_group, p_icon, p_icon])
        l_actionInstructionMetadata = JR.call(this, :jm_addScopedAction, ["Set" <> JR.str(p_name), p_fullname, JR.call(JR.call(JR.call(JR.call(StringBuilder.jnew(), :jm_append, [GDBehaviorMetadata.jstatic_COMPARE_()]), :jm_append, [p_descriptionSubject]), :jm_append, [JR.get(JR.get(this, :commonSeps), :PERIOD)]), :jm_toString, []), p_sentenceName, p_group, p_icon, p_icon])
        throw({:jreturn, GDMultipleInstructionMetadata.jnew(l_expression, l_conditionInstructionMetadata, l_actionInstructionMetadata)})
    end)
  end


  def jm_getName(this) do
    _ = this
    JR.get(JR.get(this, :behavior), :type)
  end
end


