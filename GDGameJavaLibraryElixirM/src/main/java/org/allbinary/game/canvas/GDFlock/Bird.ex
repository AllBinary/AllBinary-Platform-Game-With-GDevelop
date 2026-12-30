# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDFlock

defmodule Bird do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :x, 0.0)
    JR.put(this, :y, 0.0)
    JR.put(this, :vx, 0.0)
    JR.put(this, :vy, 0.0)
    JR.put(this, :ax, 0.0)
    JR.put(this, :ay, 0.0)
    JR.put(this, :requestX, 0.0)
    JR.put(this, :requestY, 0.0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :acceleration, 0.0)
    JR.put(this, :cohesion, 0.0)
    JR.put(this, :separation, 0.0)
    JR.put(this, :alignment, 0.0)
    JR.put(this, :cohesionRadius, 0.0)
    JR.put(this, :separationRadius, 0.0)
    JR.put(this, :alignmentRadius, 0.0)
    JR.put(this, :rotate, false)
    JR.put(this, :configured, false)
    JR.put(this, :changed, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        JR.put(this, :speed, 360.0)
        JR.put(this, :acceleration, 360.0)
        JR.put(this, :cohesion, 1.0)
        JR.put(this, :separation, 10.0)
        JR.put(this, :alignment, 1.0)
        JR.put(this, :cohesionRadius, 64.0)
        JR.put(this, :separationRadius, 32.0)
        JR.put(this, :alignmentRadius, 48.0)
        JR.put(this, :rotate, true)
        
        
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


  def jm_point(this, p_dx, p_dy, p_weight) when is_number(p_dx) and is_number(p_dy) and is_number(p_weight) do
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    p_weight = p_weight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_length = JR.hypot(p_dx, p_dy)
        if (l_length > 0.0) do
            JR.put(this, :requestX, (JR.get(this, :requestX) + JR.fdiv((p_weight * p_dx), l_length)))
            JR.put(this, :requestY, (JR.get(this, :requestY) + JR.fdiv((p_weight * p_dy), l_length)))
        end
    end)
  end


  def jm_steer(this, p_neighbors, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :separateX, 0.0)
        JR.lset(f, :separateY, 0.0)
        JR.lset(f, :alignX, 0.0)
        JR.lset(f, :alignY, 0.0)
        JR.lset(f, :gatherX, 0.0)
        JR.lset(f, :gatherY, 0.0)
        l_close = (JR.get(this, :separationRadius) * JR.get(this, :separationRadius))
        l_parallel = (JR.get(this, :alignmentRadius) * JR.get(this, :alignmentRadius))
        l_gather = (JR.get(this, :cohesionRadius) * JR.get(this, :cohesionRadius))
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < p_size) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_other = JR.aget(p_neighbors, JR.lget(f, :i))
            if (l_other == this) do
                throw(:jcontinue)
            end
            l_dx = (JR.get(l_other, :x) - JR.get(this, :x))
            l_dy = (JR.get(l_other, :y) - JR.get(this, :y))
            l_distance = ((l_dx * l_dx) + (l_dy * l_dy))
            if ((l_distance < l_close) && (l_distance > 0.0)) do
                JR.lset(f, :separateX, (JR.lget(f, :separateX) - JR.fdiv(l_dx, l_distance)))
                JR.lset(f, :separateY, (JR.lget(f, :separateY) - JR.fdiv(l_dy, l_distance)))
            end
            if (l_distance < l_parallel) do
                JR.lset(f, :alignX, (JR.lget(f, :alignX) + JR.get(l_other, :vx)))
                JR.lset(f, :alignY, (JR.lget(f, :alignY) + JR.get(l_other, :vy)))
            end
            if (l_distance < l_gather) do
                JR.lset(f, :gatherX, (JR.lget(f, :gatherX) + l_dx))
                JR.lset(f, :gatherY, (JR.lget(f, :gatherY) + l_dy))
            end
        end)
        __MODULE__.jm_point(this, JR.lget(f, :separateX), JR.lget(f, :separateY), JR.get(this, :separation))
        __MODULE__.jm_point(this, JR.lget(f, :alignX), JR.lget(f, :alignY), JR.get(this, :alignment))
        __MODULE__.jm_point(this, JR.lget(f, :gatherX), JR.lget(f, :gatherY), JR.get(this, :cohesion))
        l_desired = JR.hypot(JR.get(this, :requestX), JR.get(this, :requestY))
        l_factor = (if (l_desired > 0.0), do: JR.fdiv(JR.get(this, :speed), l_desired), else: (0 * 1.0))
        JR.put(this, :ax, ((JR.get(this, :requestX) * l_factor) - JR.get(this, :vx)))
        JR.put(this, :ay, ((JR.get(this, :requestY) * l_factor) - JR.get(this, :vy)))
        l_length = JR.hypot(JR.get(this, :ax), JR.get(this, :ay))
        if (l_length > JR.get(this, :acceleration)) do
            JR.put(this, :ax, (JR.get(this, :ax) * JR.fdiv(JR.get(this, :acceleration), l_length)))
            JR.put(this, :ay, (JR.get(this, :ay) * JR.fdiv(JR.get(this, :acceleration), l_length)))
        end
        JR.put(this, :requestX, 0.0)
        JR.put(this, :requestY, 0.0)
    end)
  end


  def jm_move(this, p_layer, p_seconds) when is_number(p_seconds) do
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_oldX = JR.get(this, :vx)
        l_oldY = JR.get(this, :vy)
        JR.put(this, :vx, (JR.get(this, :vx) + (JR.get(this, :ax) * p_seconds)))
        JR.put(this, :vy, (JR.get(this, :vy) + (JR.get(this, :ay) * p_seconds)))
        l_length = JR.hypot(JR.get(this, :vx), JR.get(this, :vy))
        if (l_length > JR.get(this, :speed)) do
            JR.put(this, :vx, (JR.get(this, :vx) * JR.fdiv(JR.get(this, :speed), l_length)))
            JR.put(this, :vy, (JR.get(this, :vy) * JR.fdiv(JR.get(this, :speed), l_length)))
        end
        JR.put(this, :x, (JR.get(this, :x) + ((((l_oldX + JR.get(this, :vx))) * p_seconds) * 0.5)))
        JR.put(this, :y, (JR.get(this, :y) + ((((l_oldY + JR.get(this, :vy))) * p_seconds) * 0.5)))
        l_anyType = JR.get(p_layer, :gdObject)
        JR.call(l_anyType, :jm_setX, [JR.int32(JR.jround(JR.get(this, :x)))])
        JR.call(l_anyType, :jm_setY, [JR.int32(JR.jround(JR.get(this, :y)))])
        if (JR.get(this, :rotate) && (l_length > 0.0)) do
            l_heading = JR.int16(Integer.mod(JR.int32(JR.jround(((:math.atan2(JR.get(this, :vy), JR.get(this, :vx))) * (180.0 / :math.pi())))), 360))
            if (JR.alength(JR.get(p_layer, :worldImage)) > 0) do
                JR.call(l_anyType, :jm_setAngle, [l_heading])
            else
                JR.call(l_anyType, :jm_setAngle, [l_heading, p_layer])
            end
        end
        JR.call(p_layer, :jm_updatePosition, [])
    end)
  end
end


