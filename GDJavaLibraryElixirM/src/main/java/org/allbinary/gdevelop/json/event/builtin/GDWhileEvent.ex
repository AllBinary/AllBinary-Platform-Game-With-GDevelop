# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

defmodule GDWhileEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDStandardEvent
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :whileConditionInstructionList, nil)
    JR.put(this, :infiniteLoopWarning, false)
    JR.put(this, :justCreatedByTheUser, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :whileConditionInstructionList, BasicArrayListD.jnew())
        
        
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
        GDWhileEvent.jinitfields(this)
        l_gdProjectStrings = GDProjectStrings.jm_getInstance()
        JR.put(this, :justCreatedByTheUser, false)
        JR.put(this, :infiniteLoopWarning, JR.call(p_jsonObject, :jm_getBoolean, [JR.get(l_gdProjectStrings, :INFINITE_LOOP_WARNING)]))
        l_whileConditionJSONArray = JR.call(p_jsonObject, :jm_getJSONArray, [JR.get(l_gdProjectStrings, :WHILE_CONDITIONS)])
        l_size = JR.call(l_whileConditionJSONArray, :jm_length, [])
        JR.lset(f, :nextJSONObject, nil)
        (jloop_n72927 = fn jloop_n72927, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :nextJSONObject, JR.call(l_whileConditionJSONArray, :jm_getJSONObject, [l_index]))
            JR.call(JR.get(this, :whileConditionInstructionList), :jm_add, [GDInstruction.jnew(JR.lget(f, :nextJSONObject))])
            jloop_n72927.(jloop_n72927, JR.int32(l_index + 1))
          end
        end
        jloop_n72927.(jloop_n72927, 0))
    end)
  end
end


