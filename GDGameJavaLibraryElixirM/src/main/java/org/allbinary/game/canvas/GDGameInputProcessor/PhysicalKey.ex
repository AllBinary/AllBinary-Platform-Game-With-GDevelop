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
# package org.allbinary.game.canvas.GDGameInputProcessor

# Deliver physical keys to the active scene, one edge per game tick.
defmodule PhysicalKey do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :code, 0)
    JR.put(this, :edges, nil)
    JR.put(this, :bound, false)
    JR.put(this, :held, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :edges, ConcurrentLinkedQueue.jnew())
        
        
    nil
  end


  def jnew(p_code) when is_integer(p_code) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_code)
    this
  end

  def jinit(this, p_code) when is_integer(p_code) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :code, p_code)
    end)
  end


  def jm_enqueue(this, p_down) when is_boolean(p_down) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :bound) do
            throw({:jreturn, false})
        end
        JR.call(JR.get(this, :edges), :jm_offer, [p_down])
        throw({:jreturn, true})
    end)
  end


  def jm_process(this, p_globals, p_manager, p_key) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hasHandler = JR.instance_of(JR.aget(JR.get(p_globals, :inputProcessorArray), JR.get(this, :code)), GDRGameInputProcessor)
        if (!l_hasHandler && !JR.call(JR.get(p_globals, :instructions), :jm_pollsPhysicalKey, [JR.get(this, :code)])) do
            if JR.get(this, :bound) do
                JR.put(this, :bound, false)
                JR.call(JR.get(this, :edges), :jm_clear, [])
            end
            JR.put(this, :held, false)
            throw({:jreturn, nil})
        end
        JR.put(this, :bound, true)
        l_edge = JR.call(JR.get(this, :edges), :jm_poll, [])
        if (l_edge != nil) do
            JR.put(this, :held, l_edge)
            JR.call(JR.get(p_globals, :instructions), :jm_key, [JR.get(this, :code), JR.get(this, :held)])
            if (!JR.get(this, :held) && l_hasHandler) do
                JR.call(JR.aget(JR.get(p_globals, :inputProcessorArray), JR.get(this, :code)), :jm_processReleasedEvent, [p_manager, p_key])
            end
        end
        if (JR.get(this, :held) && l_hasHandler) do
            JR.call(JR.aget(JR.get(p_globals, :inputProcessorArray), JR.get(this, :code)), :jm_processEvent, [p_manager, p_key])
        end
    end)
  end
end


