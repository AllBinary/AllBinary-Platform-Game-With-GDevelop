# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule GDPathMotion_Anon_factory_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [NavigationFactory]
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_bake(this, p_cells, p_columns, p_rows) when (is_binary(p_cells) or is_nil(p_cells)) and is_integer(p_columns) and is_integer(p_rows) do
    _ = this
    GDPathMotion.jstatic_GRID()
  end
end


