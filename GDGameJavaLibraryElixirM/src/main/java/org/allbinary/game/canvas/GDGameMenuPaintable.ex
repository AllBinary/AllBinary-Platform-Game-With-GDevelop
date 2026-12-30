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
# package org.allbinary.game.canvas

defmodule GDGameMenuPaintable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameScrollMenuPaintable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_paintable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_paintable)
    this
  end

  def jinit(this, p_paintable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameScrollMenuPaintable.jinit(this, MainGameDemoStatePaintable.jnew(OwnershipPaintable.jm_getInstance(), p_paintable), OwnershipPaintable.jm_getInstance(), GDGameHelpPaintable.jm_getInstance(), JR.get(BasicColorFactory.jm_getInstance(), :YELLOW))
        GDGameMenuPaintable.jinitfields(this)
    end)
  end
end


