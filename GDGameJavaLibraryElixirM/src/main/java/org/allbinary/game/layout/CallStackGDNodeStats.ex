# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layout

defmodule CallStackGDNodeStats do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :SIZE, 0)
    JR.put(this, :callStack, nil)
    JR.put(this, :total, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :SIZE, 16)
        JR.rput(this, :callStack, JR.anew_of(JR.get(this, :SIZE), fn -> JR.anew(6000, 0) end))
        JR.put(this, :total, 0)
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


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n65946 = fn jloop_n65946, l_index2 ->
          if (l_index2 < JR.get(this, :SIZE)) do
            (jloop_n65954 = fn jloop_n65954, l_index ->
              if (l_index < JR.get(this, :total)) do
                JR.aset(JR.aget(JR.get(this, :callStack), l_index2), l_index, 0)
                jloop_n65954.(jloop_n65954, JR.int32(l_index + 1))
              end
            end
            jloop_n65954.(jloop_n65954, 0))
            jloop_n65946.(jloop_n65946, JR.int32(l_index2 + 1))
          end
        end
        jloop_n65946.(jloop_n65946, 0))
        JR.put(this, :total, 0)
    end)
  end


  def jm_push(this, p_index, p_name) when is_integer(p_index) and is_integer(p_name) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.aget(JR.get(this, :callStack), p_index), JR.postinc(this, :total, 1, :int32), p_name)
    end)
  end


  def jm_log(this, p_stringBuilder, p_anyType) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonStrings = CommonStrings.jm_getInstance()
        l_commonSeps = CommonSeps.jm_getInstance()
        JR.call(p_stringBuilder, :jm_delete, [0, JR.call(p_stringBuilder, :jm_length, [])])
        (jloop_n66454 = fn jloop_n66454, l_index2 ->
          if (l_index2 < JR.get(this, :total)) do
            (jloop_n66462 = fn jloop_n66462, l_index ->
              if (l_index < JR.get(this, :SIZE)) do
                if (JR.aget(JR.aget(JR.get(this, :callStack), l_index), l_index2) != 0) do
                    JR.call(p_stringBuilder, :jm_appendint, [l_index2])
                    JR.call(p_stringBuilder, :jm_append, [JR.get(l_commonSeps, :COLON)])
                    JR.call(p_stringBuilder, :jm_appendint, [l_index])
                    JR.call(p_stringBuilder, :jm_append, [JR.get(l_commonSeps, :COLON)])
                    JR.call(p_stringBuilder, :jm_appendint, [JR.int32(JR.aget(JR.aget(JR.get(this, :callStack), l_index), l_index2))])
                    JR.call(p_stringBuilder, :jm_append, [JR.get(l_commonSeps, :SEMICOLON)])
                    if (JR.call(p_stringBuilder, :jm_length, []) > 256) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_stringBuilder, :jm_toString, []), p_anyType, JR.get(l_commonStrings, :PROCESS)])
                        JR.call(p_stringBuilder, :jm_delete, [0, JR.call(p_stringBuilder, :jm_length, [])])
                    end
                end
                jloop_n66462.(jloop_n66462, JR.int32(l_index + 1))
              end
            end
            jloop_n66462.(jloop_n66462, 0))
            jloop_n66454.(jloop_n66454, JR.int32(l_index2 + 1))
          end
        end
        jloop_n66454.(jloop_n66454, 0))
        if (JR.call(p_stringBuilder, :jm_length, []) > 0) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_stringBuilder, :jm_toString, []), p_anyType, JR.get(l_commonStrings, :PROCESS)])
        end
    end)
  end
end


