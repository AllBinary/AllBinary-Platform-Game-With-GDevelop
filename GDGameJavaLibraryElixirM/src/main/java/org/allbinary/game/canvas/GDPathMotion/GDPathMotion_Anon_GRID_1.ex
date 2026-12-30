# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPathMotion

defmodule GDPathMotion_Anon_GRID_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [Navigation]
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


  def jm_findPath(this, p_x, p_y, p_tx, p_ty) when is_number(p_x) and is_number(p_y) and is_number(p_tx) and is_number(p_ty) do
    p_x = JR.f32(p_x)
    p_y = JR.f32(p_y)
    p_tx = JR.f32(p_tx)
    p_ty = JR.f32(p_ty)
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.anew(0, 0.0, "F")})
    end)
  end
end


