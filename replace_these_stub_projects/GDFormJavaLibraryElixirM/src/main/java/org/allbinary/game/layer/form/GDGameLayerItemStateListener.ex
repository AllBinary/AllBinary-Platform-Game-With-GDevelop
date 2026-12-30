# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

defmodule GDGameLayerItemStateListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_itemStateChanged), do: GDGameLayer
  def jparam_type(_), do: nil



  def jm_itemStateChanged(this, p_gameLayerAsItem) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "itemStateChanged")})
    end)
  end
end


