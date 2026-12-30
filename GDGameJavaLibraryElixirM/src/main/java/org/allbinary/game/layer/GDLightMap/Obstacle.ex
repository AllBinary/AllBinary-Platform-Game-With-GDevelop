# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDLightMap

defmodule GDLightMap_Obstacle do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    JR.put(this, :vertices, nil)
    JR.put(this, :world, nil)
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_layer, p_width, p_height, p_vertices) when is_number(p_width) and is_number(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_width, p_height, p_vertices)
    this
  end

  def jinit(this, p_layer, p_width, p_height, p_vertices) when is_number(p_width) and is_number(p_height) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layer, p_layer)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.rput(this, :vertices, p_vertices)
        JR.rput(this, :world, JR.anew(JR.alength(p_vertices), 0.0, "D"))
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_angle = ((JR.call(JR.get(JR.get(this, :layer), :gdObject), :jm_Angle, [])) * (:math.pi() / 180.0))
        l_cos = :math.cos(l_angle)
        l_sin = :math.sin(l_angle)
        l_w = JR.get(JR.get(JR.get(this, :layer), :gdObject), :width)
        l_h = JR.get(JR.get(JR.get(this, :layer), :gdObject), :height)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(this, :vertices))) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            l_x = (((JR.fdiv(JR.aget(JR.get(this, :vertices), JR.lget(f, :i)), JR.get(this, :width)) - 0.5)) * (l_w * 1.0))
            l_y = (((JR.fdiv(JR.aget(JR.get(this, :vertices), JR.int32(JR.lget(f, :i) + 1)), JR.get(this, :height)) - 0.5)) * (l_h * 1.0))
            JR.aset(JR.get(this, :world), JR.lget(f, :i), (JR.add(JR.add(JR.call(JR.get(this, :layer), :jm_getXP, []), ((l_w * 1.0) * 0.5)), (l_cos * l_x)) - (l_sin * l_y)))
            JR.aset(JR.get(this, :world), JR.int32(JR.lget(f, :i) + 1), JR.add(JR.add(JR.add(JR.call(JR.get(this, :layer), :jm_getYP, []), ((l_h * 1.0) * 0.5)), (l_sin * l_x)), (l_cos * l_y)))
        end)
    end)
  end
end


