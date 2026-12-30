# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDLightMap

defmodule Light do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layer, nil)
    JR.put(this, :textured, false)
    JR.put(this, :radius, 0)
    JR.put(this, :tint, nil)
    JR.put(this, :ray, nil)
    JR.put(this, :reach, nil)
    JR.put(this, :dx, nil)
    JR.put(this, :dy, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :reach, JR.anew(GDLightMap.jstatic_RAYS(), 0.0, "D"))
        JR.rput(this, :dx, JR.anew(GDLightMap.jstatic_RAYS(), 0.0, "D"))
        JR.rput(this, :dy, JR.anew(GDLightMap.jstatic_RAYS(), 0.0, "D"))
    nil
  end


  def jnew(p_layer, p_radius, p_red, p_green, p_blue, p_texture) when is_integer(p_radius) and is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and (is_binary(p_texture) or is_nil(p_texture)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layer, p_radius, p_red, p_green, p_blue, p_texture)
    this
  end

  def jinit(this, p_layer, p_radius, p_red, p_green, p_blue, p_texture) when is_integer(p_radius) and is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and (is_binary(p_texture) or is_nil(p_texture)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layer, p_layer)
        JR.put(this, :textured, !(p_texture == ""))
        JR.put(this, :radius, p_radius)
        l_side = JR.int32(p_radius * 2)
        JR.rput(this, :tint, JR.anew(JR.int32(l_side * l_side), 0, "I"))
        JR.rput(this, :ray, JR.anew(JR.int32(l_side * l_side), 0, "S"))
        JR.lset(f, :width, 1)
        JR.lset(f, :height, 1)
        JR.lset(f, :source, JR.afrom([-1]))
        if !(p_texture == "") do
            l_image = GDWorldImage.jm_load(p_texture)
            JR.lset(f, :width, JR.call(l_image, :jm_getWidth, []))
            JR.lset(f, :height, JR.call(l_image, :jm_getHeight, []))
            JR.lset(f, :source, JR.anew(JR.int32(JR.lget(f, :width) * JR.lget(f, :height)), 0, "I"))
            JR.call(l_image, :jm_getRGB, [JR.lget(f, :source), 0, JR.lget(f, :width), 0, 0, JR.lget(f, :width), JR.lget(f, :height)])
        end
        (jloop_n73924 = fn jloop_n73924, l_i ->
          if (l_i < GDLightMap.jstatic_RAYS()) do
            JR.aset(JR.get(this, :dx), l_i, :math.cos(((l_i * 1.0) * GDLightMap.jstatic_ANGLE())))
            JR.aset(JR.get(this, :dy), l_i, :math.sin(((l_i * 1.0) * GDLightMap.jstatic_ANGLE())))
            jloop_n73924.(jloop_n73924, JR.int32(l_i + 1))
          end
        end
        jloop_n73924.(jloop_n73924, 0))
        JR.lset(f, :y, 0)
        JR.jfor(fn -> (JR.lget(f, :y) < l_side) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
            JR.lset(f, :x, 0)
            JR.jfor(fn -> (JR.lget(f, :x) < l_side) end, fn -> JR.lpostinc(f, :x, 1, :int32) end, fn ->
                l_index = JR.int32(JR.int32(JR.lget(f, :y) * l_side) + JR.lget(f, :x))
                l_distance = JR.hypot(JR.int32(JR.lget(f, :x) - p_radius), JR.int32(JR.lget(f, :y) - p_radius))
                if (l_distance >= (p_radius * 1.0)) do
                    throw(:jcontinue)
                end
                l_angle = :math.atan2(JR.int32(JR.lget(f, :y) - p_radius), JR.int32(JR.lget(f, :x) - p_radius))
                JR.aset(JR.get(this, :ray), l_index, JR.int16((Bitwise.band(JR.int32(JR.jround(JR.fdiv(l_angle, GDLightMap.jstatic_ANGLE()))), (JR.int32(GDLightMap.jstatic_RAYS() - 1))))))
                l_pixel = JR.aget(JR.lget(f, :source), JR.int32(JR.int32((JR.idiv(JR.int32(JR.lget(f, :y) * JR.lget(f, :height)), l_side)) * JR.lget(f, :width)) + JR.idiv(JR.int32(JR.lget(f, :x) * JR.lget(f, :width)), l_side)))
                l_strength = (((((1.0 - JR.fdiv(l_distance, (p_radius * 1.0)))) * ((JR.ushr(l_pixel, 24)) * 1.0)) * ((Bitwise.band(l_pixel, 255)) * 1.0)) / 65025.0)
                JR.aset(JR.get(this, :tint), l_index, Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(JR.int32(JR.d2i((((p_red * 1.0) * l_strength)))), 16))), (JR.int32(Bitwise.bsl(JR.int32(JR.d2i((((p_green * 1.0) * l_strength)))), 8)))), JR.int32(JR.d2i((((p_blue * 1.0) * l_strength))))))
            end)
        end)
    end)
  end


  def jm_shadow(this, p_points) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_x = JR.call(JR.get(this, :layer), :jm_getXP, [])
        l_y = JR.call(JR.get(this, :layer), :jm_getYP, [])
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(p_points)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            l_j = rem((JR.int32(JR.lget(f, :i) + 2)), JR.alength(p_points))
            l_ax = (JR.aget(p_points, JR.lget(f, :i)) - (l_x * 1.0))
            l_ay = (JR.aget(p_points, JR.int32(JR.lget(f, :i) + 1)) - (l_y * 1.0))
            l_ex = (JR.aget(p_points, l_j) - JR.aget(p_points, JR.lget(f, :i)))
            l_ey = (JR.aget(p_points, JR.int32(l_j + 1)) - JR.aget(p_points, JR.int32(JR.lget(f, :i) + 1)))
            l_cross = ((l_ax * l_ey) - (l_ay * l_ex))
            JR.lset(f, :rayIndex, 0)
            JR.jfor(fn -> (JR.lget(f, :rayIndex) < GDLightMap.jstatic_RAYS()) end, fn -> JR.lpostinc(f, :rayIndex, 1, :int32) end, fn ->
                l_determinant = ((JR.aget(JR.get(this, :dx), JR.lget(f, :rayIndex)) * l_ey) - (JR.aget(JR.get(this, :dy), JR.lget(f, :rayIndex)) * l_ex))
                if (abs(l_determinant) < 0.000001) do
                    throw(:jcontinue)
                end
                l_distance = JR.fdiv(l_cross, l_determinant)
                if ((l_distance < 0.0) || ((l_distance * l_distance) >= JR.aget(JR.get(this, :reach), JR.lget(f, :rayIndex)))) do
                    throw(:jcontinue)
                end
                l_position = JR.fdiv((((l_ax * JR.aget(JR.get(this, :dy), JR.lget(f, :rayIndex))) - (l_ay * JR.aget(JR.get(this, :dx), JR.lget(f, :rayIndex))))), l_determinant)
                if ((l_position >= 0.0) && (l_position <= 1.0)) do
                    JR.aset(JR.get(this, :reach), JR.lget(f, :rayIndex), (l_distance * l_distance))
                end
            end)
        end)
    end)
  end
end


