# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule NavigationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_bake(this, p_cells, p_columns, p_rows) when (is_binary(p_cells) or is_nil(p_cells)) and is_integer(p_columns) and is_integer(p_rows) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "bake")})
    end)
  end
end


