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

defmodule GDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :runnableList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :runnableList, BasicArrayListD.jnew())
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


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :gdNode, nil)
        l_size2 = JR.call(JR.get(this, :runnableList), :jm_size, [])
        (jloop_n66223 = fn jloop_n66223, l_index ->
          if (l_index < l_size2) do
            JR.lset(f, :gdNode, JR.call(JR.get(this, :runnableList), :jm_get, [l_index]))
            JR.call(JR.get(JR.lget(f, :gdNode), :currentRunnable), :jm_run, [])
            jloop_n66223.(jloop_n66223, JR.int32(l_index + 1))
          end
        end
        jloop_n66223.(jloop_n66223, 0))
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :gdNode, nil)
        l_size2 = JR.call(JR.get(this, :runnableList), :jm_size, [])
        (jloop_n66489 = fn jloop_n66489, l_index ->
          if (l_index < l_size2) do
            JR.lset(f, :gdNode, JR.call(JR.get(this, :runnableList), :jm_get, [l_index]))
            JR.rput(JR.lget(f, :gdNode), :currentRunnable, NullRunnable.jm_getInstance())
            jloop_n66489.(jloop_n66489, JR.int32(l_index + 1))
          end
        end
        jloop_n66489.(jloop_n66489, 0))
    end)
  end
end


