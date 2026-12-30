# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Additive colored lights with a polar depth buffer for polygon shadows. 
defmodule GDLightMap do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_RAYS(), do: 1024
  def jstatic_set_RAYS(value), do: JR.static_put(__MODULE__, :RAYS, value)
def jstatic_ANGLE(), do: JR.static_get(__MODULE__, :ANGLE, fn -> 0.0 end)
  def jstatic_set_ANGLE(value), do: JR.static_put(__MODULE__, :ANGLE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GDLightMap.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ANGLE, fn -> jstatic_set_ANGLE(JR.fdiv((2.0 * J.Math.jstatic_PI()), (GDLightMap.jstatic_RAYS() * 1.0))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lights, nil)
    JR.put(this, :obstacles, nil)
    JR.put(this, :pixels, nil)
    JR.put(this, :colors, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :ambient, 0)
    JR.put(this, :ready, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lights, J.ArrayList.jnew())
        JR.rput(this, :obstacles, J.ArrayList.jnew())
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        JR.rput(this, :colors, JR.anew(0, 0, "I"))
        
        
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :ready, false)
        JR.call(JR.get(this, :lights), :jm_clear, [])
        JR.call(JR.get(this, :obstacles), :jm_clear, [])
        JR.put(this, :width, 0)
    end)
  end


  def jm_initialized(this) do
    _ = this
    (JR.get(this, :width) > 0)
  end


  def jm_begin(this, p_width, p_height, p_red, p_green, p_blue) when is_integer(p_width) and is_integer(p_height) and is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :ambient, Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(p_red, 16))), (JR.int32(Bitwise.bsl(p_green, 8)))), p_blue))
        JR.rput(this, :pixels, JR.anew(JR.int32(p_width * p_height), 0, "I"))
        JR.rput(this, :colors, JR.anew(JR.int32(p_width * p_height), 0, "I"))
    end)
  end


  def jm_addLight(this, p_layers, p_radius, p_red, p_green, p_blue, p_texture) when is_integer(p_radius) and is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) and (is_binary(p_texture) or is_nil(p_texture)) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n74143 = fn jloop_n74143, l_i ->
          if (l_i < JR.call(p_layers, :jm_size, [])) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            if JR.call(JR.get(this, :lights), :jm_isEmpty, []) do
                JR.rput(l_layer, :lightMap, this)
            end
            JR.call(JR.get(this, :lights), :jm_add, [Light.jnew(l_layer, p_radius, p_red, p_green, p_blue, p_texture)])
            jloop_n74143.(jloop_n74143, JR.int32(l_i + 1))
          end
        end
        jloop_n74143.(jloop_n74143, 0))
    end)
  end


  def jm_addObstacle(this, p_layers, p_width, p_height, p_points) when is_number(p_width) and is_number(p_height) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n74612 = fn jloop_n74612, l_i ->
          if (l_i < JR.call(p_layers, :jm_size, [])) do
            JR.call(JR.get(this, :obstacles), :jm_add, [GDLightMap_Obstacle.jnew(JR.call(p_layers, :jm_get, [l_i]), p_width, p_height, p_points)])
            jloop_n74612.(jloop_n74612, JR.int32(l_i + 1))
          end
        end
        jloop_n74612.(jloop_n74612, 0))
    end)
  end


  def jm_finish(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :ready, true)
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((!JR.get(this, :ready) || (JR.get(this, :width) == 0)) || !JR.call(GDCameraProjection.jm_getInstance(), :jm_readFrame, [p_graphics, JR.get(this, :pixels), JR.get(this, :width), JR.get(this, :height)])) do
            throw({:jreturn, nil})
        end
        Arrays.jm_fill(JR.get(this, :colors), JR.get(this, :ambient))
        JR.jforeach(JR.get(this, :obstacles), fn jitem -> JR.lset(f, :obstacle, jitem) end, fn ->
            JR.call(JR.lget(f, :obstacle), :jm_update, [])
        end)
        JR.jforeach(JR.get(this, :lights), fn jitem -> JR.lset(f, :light, jitem) end, fn ->
            if (!JR.call(JR.get(JR.lget(f, :light), :layer), :jm_isVisible, []) || !JR.get(JR.get(JR.lget(f, :light), :layer), :sceneLayerVisible)) do
                throw(:jcontinue)
            end
            l_radius = JR.get(JR.lget(f, :light), :radius)
            Arrays.jm_fill(JR.get(JR.lget(f, :light), :reach), JR.int32(l_radius * l_radius))
            JR.jforeach(JR.get(this, :obstacles), fn jitem -> JR.lset(f, :obstacle, jitem) end, fn ->
                if (JR.call(JR.get(JR.lget(f, :obstacle), :layer), :jm_isVisible, []) && JR.get(JR.get(JR.lget(f, :obstacle), :layer), :sceneLayerVisible)) do
                    JR.call(JR.lget(f, :light), :jm_shadow, [JR.get(JR.lget(f, :obstacle), :world)])
                end
            end)
            l_cx = JR.call(JR.get(JR.lget(f, :light), :layer), :jm_getXP, [])
            l_cy = JR.call(JR.get(JR.lget(f, :light), :layer), :jm_getYP, [])
            l_angle = (if JR.get(JR.lget(f, :light), :textured), do: JR.call(JR.get(JR.get(JR.lget(f, :light), :layer), :gdObject), :jm_Angle, []), else: 0)
            l_cos = :math.cos(((l_angle) * (:math.pi() / 180.0)))
            l_sin = :math.sin(((l_angle) * (:math.pi() / 180.0)))
            l_right = min(JR.int32(l_cx + l_radius), JR.get(this, :width))
            l_bottom = min(JR.int32(l_cy + l_radius), JR.get(this, :height))
            l_left = max(0, JR.int32(l_cx - l_radius))
            JR.lset(f, :y, max(0, JR.int32(l_cy - l_radius)))
            JR.jfor(fn -> (JR.lget(f, :y) < l_bottom) end, fn -> JR.lpostinc(f, :y, 1, :int32) end, fn ->
                l_dy = JR.int32(JR.lget(f, :y) - l_cy)
                JR.lset(f, :index, JR.int32(JR.int32(JR.lget(f, :y) * JR.get(this, :width)) + l_left))
                JR.lset(f, :sample, JR.int32(JR.int32(JR.int32(JR.int32(JR.int32((JR.int32(l_dy + l_radius)) * l_radius) * 2) + l_left) - l_cx) + l_radius))
                JR.lset(f, :x, l_left)
                JR.jfor(fn -> (JR.lget(f, :x) < l_right) end, fn -> JR.lpostinc(f, :x, 1, :int32); JR.lpostinc(f, :index, 1, :int32); JR.lpostinc(f, :sample, 1, :int32) end, fn ->
                    l_dx = JR.int32(JR.lget(f, :x) - l_cx)
                    JR.lset(f, :rgb, 0)
                    if (l_angle == 0) do
                        JR.lset(f, :rgb, JR.aget(JR.get(JR.lget(f, :light), :tint), JR.lget(f, :sample)))
                    else
                        l_u = JR.int32(l_radius + JR.int32(JR.jround((((l_dx * 1.0) * l_cos) + ((l_dy * 1.0) * l_sin)))))
                        l_v = JR.int32(l_radius + JR.int32(JR.jround((((l_dy * 1.0) * l_cos) - ((l_dx * 1.0) * l_sin)))))
                        if ((((l_u < 0) || (l_v < 0)) || (l_u >= JR.int32(l_radius * 2))) || (l_v >= JR.int32(l_radius * 2))) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :rgb, JR.aget(JR.get(JR.lget(f, :light), :tint), JR.int32(JR.int32(JR.int32(l_v * l_radius) * 2) + l_u)))
                    end
                    if ((JR.lget(f, :rgb) == 0) || (JR.int32(JR.int32(l_dx * l_dx) + JR.int32(l_dy * l_dy)) > JR.aget(JR.get(JR.lget(f, :light), :reach), JR.aget(JR.get(JR.lget(f, :light), :ray), JR.lget(f, :sample))))) do
                        throw(:jcontinue)
                    end
                    l_old = JR.aget(JR.get(this, :colors), JR.lget(f, :index))
                    JR.aset(JR.get(this, :colors), JR.lget(f, :index), JR.bit_or(JR.bit_or((JR.int32(Bitwise.bsl(min(255, JR.int32((Bitwise.bsr(l_old, 16)) + (Bitwise.bsr(JR.lget(f, :rgb), 16)))), 16))), (JR.int32(Bitwise.bsl(min(255, JR.int32((Bitwise.band((Bitwise.bsr(l_old, 8)), 255)) + (Bitwise.band((Bitwise.bsr(JR.lget(f, :rgb), 8)), 255)))), 8)))), min(255, JR.int32((Bitwise.band(l_old, 255)) + (Bitwise.band(JR.lget(f, :rgb), 255))))))
                end)
            end)
        end)
        (jloop_n77722 = fn jloop_n77722, l_index ->
          if (l_index < JR.alength(JR.get(this, :pixels))) do
            l_pixel = JR.aget(JR.get(this, :pixels), l_index)
            l_color = JR.aget(JR.get(this, :colors), l_index)
            JR.aset(JR.get(this, :pixels), l_index, Bitwise.bor(Bitwise.bor(Bitwise.bor(JR.int32(0xff000000), (JR.int32(Bitwise.bsl((div(JR.int32((Bitwise.band(Bitwise.bsr(l_pixel, 16), 255)) * (Bitwise.bsr(l_color, 16))), 255)), 16)))), (JR.int32(Bitwise.bsl((div(JR.int32((Bitwise.band(Bitwise.bsr(l_pixel, 8), 255)) * (Bitwise.band(Bitwise.bsr(l_color, 8), 255))), 255)), 8)))), div(JR.int32((Bitwise.band(l_pixel, 255)) * (Bitwise.band(l_color, 255))), 255)))
            jloop_n77722.(jloop_n77722, JR.int32(l_index + 1))
          end
        end
        jloop_n77722.(jloop_n77722, 0))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height), false])
    end)
  end
end


