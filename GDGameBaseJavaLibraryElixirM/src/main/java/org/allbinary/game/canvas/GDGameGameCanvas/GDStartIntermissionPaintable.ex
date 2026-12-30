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
# package org.allbinary.game.canvas.GDGameGameCanvas

defmodule GDStartIntermissionPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: StartIntermissionPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jouter, p_combatGameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_combatGameCanvas)
    this
  end

  def jinit(this, p_jouter, p_combatGameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        StartIntermissionPaintable.jinit(this, p_combatGameCanvas, JR.afrom([JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)]), JR.get(BasicColorFactory.jm_getInstance(), :RED), MidpFont.jm_getDefaultFont())
        GDStartIntermissionPaintable.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :lineYOffsetArray, JR.afrom([0]))
    end)
  end
end


