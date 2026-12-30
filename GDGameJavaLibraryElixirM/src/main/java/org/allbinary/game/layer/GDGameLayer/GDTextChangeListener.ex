#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.GDGameLayer

defmodule GDTextChangeListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameTextChangeListener
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :gameLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_gameLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_gameLayer)
    this
  end

  def jinit(this, p_jouter, p_gameLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GameTextChangeListener.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :gameLayer, p_gameLayer)
    end)
  end


  def jm_onMeasure(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(JR.get(this, :gameLayer), :centeredTextBox) do
            JR.call(JR.get(this, :gameLayer), :jm_onMeasure, [])
        end
    end)
  end
end


