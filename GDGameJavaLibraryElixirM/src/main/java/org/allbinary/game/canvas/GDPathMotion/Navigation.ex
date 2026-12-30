# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

# Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
defmodule Navigation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil



  def jm_findPath(this, p_startX, p_startY, p_endX, p_endY) when is_number(p_startX) and is_number(p_startY) and is_number(p_endX) and is_number(p_endY) do
    p_startX = JR.f32(p_startX)
    p_startY = JR.f32(p_startY)
    p_endX = JR.f32(p_endX)
    p_endY = JR.f32(p_endY)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      throw({:jexception, JR.exception("AbstractMethodError", "findPath")})
    end)
  end
end


