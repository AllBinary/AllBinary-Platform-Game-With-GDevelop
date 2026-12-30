# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Software particles in scene coordinates. Active particles occupy the start of the array. 
defmodule GDParticleEmitter do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :particles, nil)
    JR.put(this, :random, nil)
    JR.put(this, :count, 0)
    JR.put(this, :remaining, 0)
    JR.put(this, :credit, 0.0)
    JR.put(this, :flow, 0.0)
    JR.put(this, :autoDestroy, false)
    JR.put(this, :radius, 0.0)
    JR.put(this, :angle, 0.0)
    JR.put(this, :arc, 0.0)
    JR.put(this, :force, 0.0)
    JR.put(this, :forceRange, 0.0)
    JR.put(this, :lifetime, 0.0)
    JR.put(this, :lifeRange, 0.0)
    JR.put(this, :gravityX, 0.0)
    JR.put(this, :gravityY, 0.0)
    JR.put(this, :start, nil)
    JR.put(this, :end, nil)
    JR.put(this, :additive, false)
    JR.put(this, :line, false)
    JR.put(this, :width, 0.0)
    JR.put(this, :height, 0.0)
    JR.put(this, :initialSize, 0.0)
    JR.put(this, :sizeChange, 0.0)
    JR.put(this, :texture, nil)
    JR.put(this, :textureWidth, 0)
    JR.put(this, :textureHeight, 0)
    JR.put(this, :pixels, nil)
    JR.put(this, :disk, false)
    JR.put(this, :minSpin, 0.0)
    JR.put(this, :spinRange, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :random, J.Random.jnew())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :texture, JR.afrom([-1]))
        JR.put(this, :textureWidth, 1)
        JR.put(this, :textureHeight, 1)
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        
        
        
    nil
  end


  def jnew(p_capacity, p_tank, p_flow, p_autoDestroy, p_radius, p_fromAngle, p_toAngle, p_minForce, p_maxForce, p_minLife, p_maxLife, p_gravityX, p_gravityY, p_start, p_end, p_additive, p_line, p_width, p_height, p_initialSize, p_finalSize, p_resource) when is_integer(p_capacity) and is_integer(p_tank) and is_number(p_flow) and is_boolean(p_autoDestroy) and is_number(p_radius) and is_number(p_fromAngle) and is_number(p_toAngle) and is_number(p_minForce) and is_number(p_maxForce) and is_number(p_minLife) and is_number(p_maxLife) and is_number(p_gravityX) and is_number(p_gravityY) and is_boolean(p_additive) and is_boolean(p_line) and is_number(p_width) and is_number(p_height) and is_number(p_initialSize) and is_number(p_finalSize) and (is_binary(p_resource) or is_nil(p_resource)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_capacity, p_tank, p_flow, p_autoDestroy, p_radius, p_fromAngle, p_toAngle, p_minForce, p_maxForce, p_minLife, p_maxLife, p_gravityX, p_gravityY, p_start, p_end, p_additive, p_line, p_width, p_height, p_initialSize, p_finalSize, p_resource)
    this
  end

  def jinit(this, p_capacity, p_tank, p_flow, p_autoDestroy, p_radius, p_fromAngle, p_toAngle, p_minForce, p_maxForce, p_minLife, p_maxLife, p_gravityX, p_gravityY, p_start, p_end, p_additive, p_line, p_width, p_height, p_initialSize, p_finalSize, p_resource) when is_integer(p_capacity) and is_integer(p_tank) and is_number(p_flow) and is_boolean(p_autoDestroy) and is_number(p_radius) and is_number(p_fromAngle) and is_number(p_toAngle) and is_number(p_minForce) and is_number(p_maxForce) and is_number(p_minLife) and is_number(p_maxLife) and is_number(p_gravityX) and is_number(p_gravityY) and is_boolean(p_additive) and is_boolean(p_line) and is_number(p_width) and is_number(p_height) and is_number(p_initialSize) and is_number(p_finalSize) and (is_binary(p_resource) or is_nil(p_resource)) do
    p_flow = p_flow * 1.0
    p_radius = p_radius * 1.0
    p_fromAngle = p_fromAngle * 1.0
    p_toAngle = p_toAngle * 1.0
    p_minForce = p_minForce * 1.0
    p_maxForce = p_maxForce * 1.0
    p_minLife = p_minLife * 1.0
    p_maxLife = p_maxLife * 1.0
    p_gravityX = p_gravityX * 1.0
    p_gravityY = p_gravityY * 1.0
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_initialSize = p_initialSize * 1.0
    p_finalSize = p_finalSize * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :particles, JR.anew(max(1, p_capacity), nil))
        JR.put(this, :flow, p_flow)
        JR.put(this, :autoDestroy, p_autoDestroy)
        JR.put(this, :radius, p_radius)
        JR.put(this, :angle, p_fromAngle)
        JR.put(this, :arc, (p_toAngle - p_fromAngle))
        JR.put(this, :force, p_minForce)
        JR.put(this, :forceRange, (p_maxForce - p_minForce))
        JR.put(this, :lifetime, p_minLife)
        JR.put(this, :lifeRange, (p_maxLife - p_minLife))
        JR.put(this, :gravityX, p_gravityX)
        JR.put(this, :gravityY, p_gravityY)
        JR.rput(this, :start, p_start)
        JR.rput(this, :end, p_end)
        JR.put(this, :additive, p_additive)
        JR.put(this, :line, p_line)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :initialSize, (p_initialSize * 0.01))
        JR.put(this, :sizeChange, (((p_finalSize - p_initialSize)) * 0.01))
        if (!p_line && !(p_resource == "")) do
            l_image = GDWorldImage.jm_load(p_resource)
            JR.put(this, :textureWidth, JR.call(l_image, :jm_getWidth, []))
            JR.put(this, :textureHeight, JR.call(l_image, :jm_getHeight, []))
            JR.rput(this, :texture, JR.anew(JR.int32(JR.get(this, :textureWidth) * JR.get(this, :textureHeight)), 0, "I"))
            JR.call(l_image, :jm_getRGB, [JR.get(this, :texture), 0, JR.get(this, :textureWidth), 0, 0, JR.get(this, :textureWidth), JR.get(this, :textureHeight)])
        end
        JR.put(this, :remaining, p_tank)
    end)
  end


  def jm_configureRendering(this, p_disk, p_minSpin, p_maxSpin) when is_boolean(p_disk) and is_number(p_minSpin) and is_number(p_maxSpin) do
    p_minSpin = p_minSpin * 1.0
    p_maxSpin = p_maxSpin * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :disk, p_disk)
        JR.put(this, :minSpin, ((p_minSpin) * (:math.pi() / 180.0)))
        JR.put(this, :spinRange, (((p_maxSpin - p_minSpin)) * (:math.pi() / 180.0)))
    end)
  end


  def jm_size(this) do
    _ = this
    JR.get(this, :count)
  end


  def jm_emit(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.get(this, :particles), JR.get(this, :count)) == nil) do
            JR.aset(JR.get(this, :particles), JR.get(this, :count), Particle.jnew())
        end
        l_particle = JR.aget(JR.get(this, :particles), JR.postinc(this, :count, 1, :int32))
        l_direction = (((JR.get(this, :angle) + (JR.get(this, :arc) * JR.call(JR.get(this, :random), :jm_nextDouble, [])))) * (:math.pi() / 180.0))
        l_speed = (JR.get(this, :force) + (JR.get(this, :forceRange) * JR.call(JR.get(this, :random), :jm_nextDouble, [])))
        l_distance = (JR.get(this, :radius) * :math.sqrt(JR.call(JR.get(this, :random), :jm_nextDouble, [])))
        l_bearing = ((JR.call(JR.get(this, :random), :jm_nextDouble, []) * 2.0) * J.Math.jstatic_PI())
        JR.put(l_particle, :x, (l_distance * :math.cos(l_bearing)))
        JR.put(l_particle, :y, (l_distance * :math.sin(l_bearing)))
        JR.put(l_particle, :vx, (l_speed * :math.cos(l_direction)))
        JR.put(l_particle, :vy, (l_speed * :math.sin(l_direction)))
        JR.put(l_particle, :age, 0.0)
        JR.put(l_particle, :spin, (JR.get(this, :minSpin) + (JR.get(this, :spinRange) * JR.call(JR.get(this, :random), :jm_nextDouble, []))))
        JR.put(l_particle, :bearing, l_direction)
        JR.put(l_particle, :life, max(0.001, (JR.get(this, :lifetime) + (JR.get(this, :lifeRange) * JR.call(JR.get(this, :random), :jm_nextDouble, [])))))
        if (JR.get(this, :remaining) > 0) do
            JR.postinc(this, :remaining, -1, :int32)
        end
    end)
  end


  def jm_step(this, p_elapsed) when is_integer(p_elapsed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_seconds = ((p_elapsed * 1.0) * 0.001)
        JR.lset(f, :i, JR.int32(JR.get(this, :count) - 1))
        JR.jfor(fn -> (JR.lget(f, :i) >= 0) end, fn -> JR.lpostinc(f, :i, -1, :int32) end, fn ->
            l_particle = JR.aget(JR.get(this, :particles), JR.lget(f, :i))
            JR.put(l_particle, :age, (JR.get(l_particle, :age) + l_seconds))
            if (JR.get(l_particle, :age) >= JR.get(l_particle, :life)) do
                JR.aset(JR.get(this, :particles), JR.lget(f, :i), JR.aget(JR.get(this, :particles), JR.preinc(this, :count, -1, :int32)))
                JR.aset(JR.get(this, :particles), JR.get(this, :count), l_particle)
                throw(:jcontinue)
            end
            JR.put(l_particle, :x, (JR.get(l_particle, :x) + (((JR.get(l_particle, :vx) + ((JR.get(this, :gravityX) * l_seconds) * 0.5))) * l_seconds)))
            JR.put(l_particle, :y, (JR.get(l_particle, :y) + (((JR.get(l_particle, :vy) + ((JR.get(this, :gravityY) * l_seconds) * 0.5))) * l_seconds)))
            JR.put(l_particle, :vx, (JR.get(l_particle, :vx) + (JR.get(this, :gravityX) * l_seconds)))
            JR.put(l_particle, :vy, (JR.get(l_particle, :vy) + (JR.get(this, :gravityY) * l_seconds)))
        end)
        JR.put(this, :credit, (JR.get(this, :credit) + (if (JR.get(this, :flow) < 0.0), do: (JR.alength(JR.get(this, :particles)) * 1.0), else: (JR.get(this, :flow) * l_seconds))))
        l_requested = JR.int32(JR.d2i(JR.get(this, :credit)))
        JR.put(this, :credit, (JR.get(this, :credit) - (l_requested * 1.0)))
        (jloop_n70874 = fn jloop_n70874, l_i ->
          if (((l_i < l_requested) && (JR.get(this, :remaining) != 0)) && (JR.get(this, :count) < JR.alength(JR.get(this, :particles)))) do
            __MODULE__.jm_emit(this)
            jloop_n70874.(jloop_n70874, JR.int32(l_i + 1))
          end
        end
        jloop_n70874.(jloop_n70874, 0))
        throw({:jreturn, ((JR.get(this, :autoDestroy) && (JR.get(this, :remaining) == 0)) && (JR.get(this, :count) == 0))})
    end)
  end


  def jm_channel(this, p_index, p_t) when is_integer(p_index) and is_number(p_t) do
    p_t = p_t * 1.0
    _ = this
    max(0, min(255, JR.int32(JR.d2i((((JR.aget(JR.get(this, :start), p_index) * 1.0) + (((JR.int32(JR.aget(JR.get(this, :end), p_index) - JR.aget(JR.get(this, :start), p_index))) * 1.0) * p_t)))))))
  end


  def jm_blend(this, p_index, p_alpha, p_red, p_green, p_blue) when is_integer(p_index) and is_integer(p_alpha) and is_integer(p_red) and is_integer(p_green) and is_integer(p_blue) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_alpha == 0) do
            throw({:jreturn, nil})
        end
        l_previous = JR.aget(JR.get(this, :pixels), p_index)
        l_weight = (if JR.get(this, :additive), do: 255, else: JR.int32(255 - p_alpha))
        l_a = min(255, JR.int32(p_alpha + div(JR.int32((JR.ushr(l_previous, 24)) * l_weight), 255)))
        l_r = min(255, div((JR.int32(JR.int32(p_red * p_alpha) + JR.int32((Bitwise.band((JR.ushr(l_previous, 16)), 255)) * l_weight))), 255))
        l_g = min(255, div((JR.int32(JR.int32(p_green * p_alpha) + JR.int32((Bitwise.band((JR.ushr(l_previous, 8)), 255)) * l_weight))), 255))
        l_b = min(255, div((JR.int32(JR.int32(p_blue * p_alpha) + JR.int32((Bitwise.band(l_previous, 255)) * l_weight))), 255))
        JR.aset(JR.get(this, :pixels), p_index, Bitwise.bor(Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(l_a, 24))), (JR.int32(Bitwise.bsl(l_r, 16)))), (JR.int32(Bitwise.bsl(l_g, 8)))), l_b))
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :count) == 0) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :left, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :top, J.Integer.jstatic_MAX_VALUE())
        JR.lset(f, :right, J.Integer.jstatic_MIN_VALUE())
        JR.lset(f, :bottom, J.Integer.jstatic_MIN_VALUE())
        l_pad = JR.int32(2 + JR.int32(JR.d2i(:math.ceil((((JR.get(this, :width) + JR.get(this, :height))) * max(JR.get(this, :initialSize), (JR.get(this, :initialSize) + JR.get(this, :sizeChange))))))))
        (jloop_n72627 = fn jloop_n72627, l_i ->
          if (l_i < JR.get(this, :count)) do
            JR.lset(f, :p, JR.aget(JR.get(this, :particles), l_i))
            JR.lset(f, :left, min(JR.lget(f, :left), JR.int32(JR.int32(JR.d2i(JR.get(JR.lget(f, :p), :x))) - l_pad)))
            JR.lset(f, :right, max(JR.lget(f, :right), JR.int32(JR.int32(JR.d2i(JR.get(JR.lget(f, :p), :x))) + l_pad)))
            JR.lset(f, :top, min(JR.lget(f, :top), JR.int32(JR.int32(JR.d2i(JR.get(JR.lget(f, :p), :y))) - l_pad)))
            JR.lset(f, :bottom, max(JR.lget(f, :bottom), JR.int32(JR.int32(JR.d2i(JR.get(JR.lget(f, :p), :y))) + l_pad)))
            jloop_n72627.(jloop_n72627, JR.int32(l_i + 1))
          end
        end
        jloop_n72627.(jloop_n72627, 0))
        JR.lset(f, :left, max(JR.lget(f, :left), (JR.call(p_graphics, :jm_getClipX, []) - p_x)))
        JR.lset(f, :top, max(JR.lget(f, :top), (JR.call(p_graphics, :jm_getClipY, []) - p_y)))
        JR.lset(f, :right, min(JR.lget(f, :right), (JR.add(JR.call(p_graphics, :jm_getClipX, []), JR.call(p_graphics, :jm_getClipWidth, [])) - p_x)))
        JR.lset(f, :bottom, min(JR.lget(f, :bottom), (JR.add(JR.call(p_graphics, :jm_getClipY, []), JR.call(p_graphics, :jm_getClipHeight, [])) - p_y)))
        l_stride = JR.int32(JR.lget(f, :right) - JR.lget(f, :left))
        l_rows = JR.int32(JR.lget(f, :bottom) - JR.lget(f, :top))
        if ((l_stride <= 0) || (l_rows <= 0)) do
            throw({:jreturn, nil})
        end
        l_length = JR.int32(l_stride * l_rows)
        if (JR.alength(JR.get(this, :pixels)) < l_length) do
            JR.rput(this, :pixels, JR.anew(JR.int32(l_length + div(l_length, 4)), 0, "I"))
        end
        Arrays.jm_fill(JR.get(this, :pixels), 0, l_length, 0)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.get(this, :count)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            JR.lset(f, :p, JR.aget(JR.get(this, :particles), JR.lget(f, :i)))
            l_t = JR.fdiv(JR.get(JR.lget(f, :p), :age), JR.get(JR.lget(f, :p), :life))
            JR.lset(f, :alpha, __MODULE__.jm_channel(this, 3, l_t))
            l_red = __MODULE__.jm_channel(this, 0, l_t)
            l_green = __MODULE__.jm_channel(this, 1, l_t)
            l_blue = __MODULE__.jm_channel(this, 2, l_t)
            l_scale = (JR.get(this, :initialSize) + (l_t * JR.get(this, :sizeChange)))
            l_w = max(1, JR.int32(JR.jround((JR.get(this, :width) * l_scale))))
            l_h = max(1, JR.int32(JR.jround((JR.get(this, :height) * l_scale))))
            l_cx = JR.int32(JR.int32(JR.jround(JR.get(JR.lget(f, :p), :x))) - JR.lget(f, :left))
            l_cy = JR.int32(JR.int32(JR.jround(JR.get(JR.lget(f, :p), :y))) - JR.lget(f, :top))
            if JR.get(this, :disk) do
                (jloop_n77975 = fn jloop_n77975, l_dy ->
                  if (l_dy <= min(l_w, JR.int32(JR.int32(l_rows - 1) - l_cy))) do
                    l_extent = JR.int32(JR.d2i(:math.sqrt((((l_w * 1.0) * (l_w * 1.0)) - (l_dy * l_dy)))))
                    (jloop_n78103 = fn jloop_n78103, l_dx ->
                      if (l_dx <= min(l_extent, JR.int32(JR.int32(l_stride - 1) - l_cx))) do
                        __MODULE__.jm_blend(this, ((((((l_cy * 1.0) + l_dy)) * (l_stride * 1.0)) + (l_cx * 1.0)) + l_dx), JR.lget(f, :alpha), l_red, l_green, l_blue)
                        jloop_n78103.(jloop_n78103, JR.int32(l_dx + 1))
                      end
                    end
                    jloop_n78103.(jloop_n78103, max(JR.int32(-l_extent), JR.int32(-l_cx))))
                    jloop_n77975.(jloop_n77975, JR.int32(l_dy + 1))
                  end
                end
                jloop_n77975.(jloop_n77975, max(JR.int32(-l_w), JR.int32(-l_cy))))
            else
                if JR.get(this, :line) do
                l_direction = (if ((JR.get(JR.lget(f, :p), :spin) == 0.0) && (((JR.get(JR.lget(f, :p), :vx) != 0.0) || (JR.get(JR.lget(f, :p), :vy) != 0.0)))), do: :math.atan2(JR.get(JR.lget(f, :p), :vy), JR.get(JR.lget(f, :p), :vx)), else: (JR.get(JR.lget(f, :p), :bearing) + (JR.get(JR.lget(f, :p), :age) * JR.get(JR.lget(f, :p), :spin))))
                JR.lset(f, :cos, :math.cos(l_direction))
                JR.lset(f, :sin, :math.sin(l_direction))
                (jloop_n77319 = fn jloop_n77319, l_j ->
                  if (l_j < JR.int32(l_w - div(l_w, 2))) do
                    (jloop_n77327 = fn jloop_n77327, l_k ->
                      if (l_k < JR.int32(l_h - div(l_h, 2))) do
                        JR.lset(f, :px, JR.int32(l_cx + JR.int32(JR.jround(((JR.lget(f, :cos) * (l_j * 1.0)) - (JR.lget(f, :sin) * (l_k * 1.0)))))))
                        JR.lset(f, :py, JR.int32(l_cy + JR.int32(JR.jround(((JR.lget(f, :sin) * (l_j * 1.0)) + (JR.lget(f, :cos) * (l_k * 1.0)))))))
                        if ((((JR.lget(f, :px) >= 0) && (JR.lget(f, :py) >= 0)) && (JR.lget(f, :px) < l_stride)) && (JR.lget(f, :py) < l_rows)) do
                            __MODULE__.jm_blend(this, JR.int32(JR.int32(JR.lget(f, :py) * l_stride) + JR.lget(f, :px)), JR.lget(f, :alpha), l_red, l_green, l_blue)
                        end
                        jloop_n77327.(jloop_n77327, JR.int32(l_k + 1))
                      end
                    end
                    jloop_n77327.(jloop_n77327, div(JR.int32(-l_h), 2)))
                    jloop_n77319.(jloop_n77319, JR.int32(l_j + 1))
                  end
                end
                jloop_n77319.(jloop_n77319, div(JR.int32(-l_w), 2)))
            else
                if (JR.get(JR.lget(f, :p), :spin) != 0.0) do
                JR.lset(f, :cos, :math.cos((JR.get(JR.lget(f, :p), :age) * JR.get(JR.lget(f, :p), :spin))))
                JR.lset(f, :sin, :math.sin((JR.get(JR.lget(f, :p), :age) * JR.get(JR.lget(f, :p), :spin))))
                l_radius = JR.int32(JR.d2i(:math.ceil((JR.hypot(l_w, l_h) / 2.0))))
                JR.lset(f, :py, max(0, JR.int32(l_cy - l_radius)))
                JR.jfor(fn -> (JR.lget(f, :py) < min(l_rows, JR.int32(l_cy + l_radius))) end, fn -> JR.lpostinc(f, :py, 1, :int32) end, fn ->
                    JR.lset(f, :px, max(0, JR.int32(l_cx - l_radius)))
                    JR.jfor(fn -> (JR.lget(f, :px) < min(l_stride, JR.int32(l_cx + l_radius))) end, fn -> JR.lpostinc(f, :px, 1, :int32) end, fn ->
                        JR.lset(f, :dx, ((JR.int32(JR.lget(f, :px) - l_cx) * 1.0) + 0.5))
                        JR.lset(f, :dy, ((JR.int32(JR.lget(f, :py) - l_cy) * 1.0) + 0.5))
                        l_sx = JR.int32(JR.d2i(:math.floor((((0.5 + JR.fdiv((((JR.lget(f, :dx) * JR.lget(f, :cos)) + (JR.lget(f, :dy) * JR.lget(f, :sin)))), (l_w * 1.0)))) * (JR.get(this, :textureWidth) * 1.0)))))
                        JR.lset(f, :sy, JR.int32(JR.d2i(:math.floor((((0.5 + JR.fdiv((((JR.lget(f, :dy) * JR.lget(f, :cos)) - (JR.lget(f, :dx) * JR.lget(f, :sin)))), (l_h * 1.0)))) * (JR.get(this, :textureHeight) * 1.0))))))
                        if ((((l_sx < 0) || (JR.lget(f, :sy) < 0)) || (l_sx >= JR.get(this, :textureWidth))) || (JR.lget(f, :sy) >= JR.get(this, :textureHeight))) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :sample, JR.aget(JR.get(this, :texture), JR.int32(JR.int32(JR.lget(f, :sy) * JR.get(this, :textureWidth)) + l_sx)))
                        __MODULE__.jm_blend(this, JR.int32(JR.int32(JR.lget(f, :py) * l_stride) + JR.lget(f, :px)), div(JR.int32(JR.lget(f, :alpha) * (JR.ushr(JR.lget(f, :sample), 24))), 255), div(JR.int32(l_red * (Bitwise.band((JR.ushr(JR.lget(f, :sample), 16)), 255))), 255), div(JR.int32(l_green * (Bitwise.band((JR.ushr(JR.lget(f, :sample), 8)), 255))), 255), div(JR.int32(l_blue * (Bitwise.band(JR.lget(f, :sample), 255))), 255))
                    end)
                end)
            else
                l_ox = JR.int32(l_cx - div(l_w, 2))
                l_oy = JR.int32(l_cy - div(l_h, 2))
                (jloop_n74770 = fn jloop_n74770, l_py ->
                  if (l_py < min(l_rows, JR.int32(l_oy + l_h))) do
                    JR.lset(f, :sy, JR.idiv(JR.int32((JR.int32(l_py - l_oy)) * JR.get(this, :textureHeight)), l_h))
                    (jloop_n74862 = fn jloop_n74862, l_px ->
                      if (l_px < min(l_stride, JR.int32(l_ox + l_w))) do
                        JR.lset(f, :sample, JR.aget(JR.get(this, :texture), JR.int32(JR.int32(JR.lget(f, :sy) * JR.get(this, :textureWidth)) + JR.idiv(JR.int32((JR.int32(l_px - l_ox)) * JR.get(this, :textureWidth)), l_w))))
                        __MODULE__.jm_blend(this, JR.int32(JR.int32(l_py * l_stride) + l_px), div(JR.int32(JR.lget(f, :alpha) * (JR.ushr(JR.lget(f, :sample), 24))), 255), div(JR.int32(l_red * (Bitwise.band((JR.ushr(JR.lget(f, :sample), 16)), 255))), 255), div(JR.int32(l_green * (Bitwise.band((JR.ushr(JR.lget(f, :sample), 8)), 255))), 255), div(JR.int32(l_blue * (Bitwise.band(JR.lget(f, :sample), 255))), 255))
                        jloop_n74862.(jloop_n74862, JR.int32(l_px + 1))
                      end
                    end
                    jloop_n74862.(jloop_n74862, max(0, l_ox)))
                    jloop_n74770.(jloop_n74770, JR.int32(l_py + 1))
                  end
                end
                jloop_n74770.(jloop_n74770, max(0, l_oy)))
            end
            end
            end
        end)
        (jloop_n78609 = fn jloop_n78609, l_i ->
          if (l_i < l_length) do
            l_pixel = JR.aget(JR.get(this, :pixels), l_i)
            JR.lset(f, :alpha, JR.ushr(l_pixel, 24))
            if ((JR.lget(f, :alpha) > 0) && (JR.lget(f, :alpha) < 255)) do
                JR.aset(JR.get(this, :pixels), l_i, Bitwise.bor(Bitwise.bor(Bitwise.bor((JR.int32(Bitwise.bsl(JR.lget(f, :alpha), 24))), (JR.int32(Bitwise.bsl((JR.idiv(JR.int32((Bitwise.band((JR.ushr(l_pixel, 16)), 255)) * 255), JR.lget(f, :alpha))), 16)))), (JR.int32(Bitwise.bsl((JR.idiv(JR.int32((Bitwise.band((JR.ushr(l_pixel, 8)), 255)) * 255), JR.lget(f, :alpha))), 8)))), (JR.idiv(JR.int32((Bitwise.band(l_pixel, 255)) * 255), JR.lget(f, :alpha)))))
            end
            jloop_n78609.(jloop_n78609, JR.int32(l_i + 1))
          end
        end
        jloop_n78609.(jloop_n78609, 0))
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), 0, l_stride, JR.int32(p_x + JR.lget(f, :left)), JR.int32(p_y + JR.lget(f, :top)), l_stride, l_rows, true])
    end)
  end
end


