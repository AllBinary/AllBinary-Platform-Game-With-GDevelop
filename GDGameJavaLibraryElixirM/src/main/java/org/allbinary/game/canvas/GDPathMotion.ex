# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Cell paths with rectangular obstacle costs, in layer coordinates. 
defmodule GDPathMotion do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_registerNavigation, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_speed), do: GDGameLayer
  def jparam_type(:jm_found), do: GDGameLayer
  def jparam_type(:jm_limit), do: GDGameLayer
  def jparam_type(:jm_containsObstacle), do: GDGameLayer
  def jparam_type(:jm_distanceSquared), do: GDGameLayer
  def jparam_type(:jm_moving), do: GDGameLayer
  def jparam_type(:jm_reached), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_GRID(), do: JR.static_get(__MODULE__, :GRID, fn -> nil end)
  def jstatic_set_GRID(value), do: JR.static_put(__MODULE__, :GRID, value)
def jstatic_factory(), do: JR.static_get(__MODULE__, :factory, fn -> nil end)
  def jstatic_set_factory(value), do: JR.static_put(__MODULE__, :factory, value)
def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :GRID, fn -> jstatic_set_GRID(GDPathMotion_Anon_GRID_1.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :factory, fn -> jstatic_set_factory(GDPathMotion_Anon_factory_1.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDPathMotion.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :provider, nil)
    JR.put(this, :obstacles, nil)
    JR.put(this, :speedLimits, nil)
    JR.put(this, :grids, nil)
    JR.put(this, :routes, nil)
    JR.put(this, :navigationCells, nil)
    JR.put(this, :originX, 0)
    JR.put(this, :originY, 0)
    JR.put(this, :columns, 0)
    JR.put(this, :rows, 0)
    JR.put(this, :cellWidth, 0)
    JR.put(this, :cellHeight, 0)
    JR.put(this, :navigationObstacles, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :provider, GDPathMotion.jstatic_GRID())
        JR.rput(this, :obstacles, J.ArrayList.jnew())
        JR.rput(this, :speedLimits, WeakHashMap.jnew())
        JR.rput(this, :grids, WeakHashMap.jnew())
        JR.rput(this, :routes, WeakHashMap.jnew())
        JR.rput(this, :navigationCells, "")
        
        
        
        
        
        
        JR.rput(this, :navigationObstacles, "")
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


  def jm_registerNavigation(p_factory) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDPathMotion.jstatic_set_factory(p_factory)
    end)
  end


  def jm_movingAround(this, p_layer, p_angle, p_tolerance) when is_number(p_angle) and is_number(p_tolerance) do
    p_angle = p_angle * 1.0
    p_tolerance = p_tolerance * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        throw({:jreturn, (((l_route != nil) && (JR.get(l_route, :speed) > 0)) && (JR.jabs(JR.ieee_remainder((JR.get(l_route, :heading) - p_angle), 360)) <= p_tolerance))})
    end)
  end


  def jm_speed(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        throw({:jreturn, (if (l_route == nil), do: 0.0, else: JR.get(l_route, :speed))})
    end)
  end


  def jm_found(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        throw({:jreturn, ((((l_route != nil) && !JR.get(l_route, :pending)) && !JR.get(l_route, :failedRefresh)) && !JR.call(JR.get(l_route, :points), :jm_isEmpty, []))})
    end)
  end


  def jm_paint(this, p_layer, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        if ((l_route == nil) || JR.get(l_route, :pending)) do
            throw({:jreturn, nil})
        end
        l_previous = JR.call(p_graphics, :jm_getColor, [])
        JR.call(p_graphics, :jm_setColor, [JR.int32(0x4a4a4a)])
        JR.lset(f, :startX, JR.add(p_x, JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2)))
        JR.lset(f, :startY, JR.add(p_y, JR.divide(JR.get(JR.get(p_layer, :gdObject), :height), 2)))
        (jloop_n80031 = fn jloop_n80031, l_index ->
          if (l_index < JR.call(JR.get(l_route, :points), :jm_size, [])) do
            l_node = JR.call(JR.get(l_route, :points), :jm_get, [l_index])
            l_nextX = JR.add(JR.int32(JR.int32(p_x + JR.aget(l_node, 0)) - JR.call(JR.get(p_layer, :gdObject), :jm_X, [])), JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2))
            l_nextY = JR.add(JR.int32(JR.int32(p_y + JR.aget(l_node, 1)) - JR.call(JR.get(p_layer, :gdObject), :jm_Y, [])), JR.divide(JR.get(JR.get(p_layer, :gdObject), :height), 2))
            JR.call(p_graphics, :jm_drawLine, [JR.lget(f, :startX), JR.lget(f, :startY), l_nextX, l_nextY])
            JR.call(p_graphics, :jm_drawLine, [JR.lget(f, :startX), JR.int32(JR.lget(f, :startY) + 1), l_nextX, JR.int32(l_nextY + 1)])
            JR.lset(f, :startX, l_nextX)
            JR.lset(f, :startY, l_nextY)
            jloop_n80031.(jloop_n80031, JR.int32(l_index + 1))
          end
        end
        jloop_n80031.(jloop_n80031, JR.get(l_route, :next)))
        JR.call(p_graphics, :jm_setColor, [l_previous])
    end)
  end


  def jm_limit(this, p_layer) do
    _ = this
    JR.call(JR.get(this, :speedLimits), :jm_getOrDefault, [p_layer, 0.0])
  end


  def jm_setSpeedLimit(this, p_layer, p_limit) when is_number(p_limit) do
    p_limit = p_limit * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :speedLimits), :jm_put, [p_layer, max(0, p_limit)])
    end)
  end


  def jm_containsObstacle(this, p_obstacle) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (!(JR.get(this, :navigationCells) == "") && JR.call(JR.get(this, :navigationObstacles), :jm_contains, ["|" <> JR.str(JR.get(JR.get(p_obstacle, :gdObject), :name)) <> "|"]))})
    end)
  end


  def jm_traversable(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    _ = this
    (__MODULE__.jm_cost(this, p_x, p_y, 0, 0) > 0.0)
  end


  def jm_setNavigation(this, p_cells, p_x, p_y, p_width, p_height, p_cellWidth, p_cellHeight, p_obstacles) when (is_binary(p_cells) or is_nil(p_cells)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) and (is_binary(p_obstacles) or is_nil(p_obstacles)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((((((JR.get(this, :columns) == p_width) && (JR.get(this, :rows) == p_height)) && (JR.get(this, :originX) == p_x)) && (JR.get(this, :originY) == p_y)) && (JR.get(this, :cellWidth) == p_cellWidth)) && (JR.get(this, :cellHeight) == p_cellHeight)) && (JR.get(this, :navigationCells) == p_cells)) && (JR.get(this, :navigationObstacles) == p_obstacles)) do
            throw({:jreturn, nil})
        end
        if (((JR.string_length(p_cells) != JR.int32(p_width * p_height)) || (p_cellWidth < 1)) || (p_cellHeight < 1)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid scene navigation dimensions")})
        end
        JR.rput(this, :provider, JR.call(GDPathMotion.jstatic_factory(), :jm_bake, [p_cells, p_width, p_height]))
        JR.rput(this, :navigationCells, p_cells)
        JR.rput(this, :navigationObstacles, p_obstacles)
        JR.put(this, :originX, p_x)
        JR.put(this, :originY, p_y)
        JR.put(this, :columns, p_width)
        JR.put(this, :rows, p_height)
        JR.put(this, :cellWidth, p_cellWidth)
        JR.put(this, :cellHeight, p_cellHeight)
    end)
  end


  def jm_distanceSquared(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        if (l_route == nil) do
            throw({:jreturn, 0})
        end
        l_dx = (JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_X, []) - JR.get(l_route, :targetX)) * 1.0)
        l_dy = (JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_Y, []) - JR.get(l_route, :targetY)) * 1.0)
        throw({:jreturn, JR.int32(JR.d2i((((l_dx * l_dx) + (l_dy * l_dy)))))})
    end)
  end


  def jm_moving(this, p_layer) do
    _ = this
    (__MODULE__.jm_found(this, p_layer) && (__MODULE__.jm_speed(this, p_layer) > 0.0))
  end


  def jm_reached(this, p_layer) do
    _ = this
    !JR.call(JR.get(this, :routes), :jm_containsKey, [p_layer])
  end


  def jm_stepNavigation(this, p_layer, p_state, p_behavior, p_elapsed, p_speed, p_acceleration, p_rotate, p_rotation, p_offset, p_prefix, p_directions, p_directionOffset) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_integer(p_elapsed) and is_number(p_speed) and is_number(p_acceleration) and is_boolean(p_rotate) and is_number(p_rotation) and is_number(p_offset) and (is_binary(p_prefix) or is_nil(p_prefix)) and is_integer(p_directions) and is_number(p_directionOffset) do
    p_speed = p_speed * 1.0
    p_acceleration = p_acceleration * 1.0
    p_rotation = p_rotation * 1.0
    p_offset = p_offset * 1.0
    p_directionOffset = p_directionOffset * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(p_state, :jm_enabled, [p_layer, p_behavior]) do
            JR.call(JR.get(this, :routes), :jm_remove, [p_layer])
            throw({:jreturn, nil})
        end
        l_width = max(1, JR.get(this, :cellWidth))
        l_height = max(1, JR.get(this, :cellHeight))
        __MODULE__.jm_step(this, p_layer, p_elapsed, l_width, l_height, true, p_speed, p_acceleration, p_rotate, p_rotation, p_offset, 0, JR.get(this, :originX), JR.get(this, :originY))
        if ((!__MODULE__.jm_moving(this, p_layer) || (p_directions <= 0)) || (p_prefix == "")) do
            throw({:jreturn, nil})
        end
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        l_angle = (JR.get(l_route, :heading) - p_directionOffset)
        l_direction = Integer.mod(JR.int32(JR.jround(((l_angle * (p_directions * 1.0)) / 360.0))), p_directions)
        l_animation = JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [JR.str(p_prefix) <> JR.str(l_direction)])
        if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [l_animation]) do
            JR.call(p_layer, :jm_resetAnimation, [])
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :provider, GDPathMotion.jstatic_GRID())
        JR.rput(this, :navigationCells, "")
        JR.call(JR.get(this, :obstacles), :jm_clear, [])
        JR.call(JR.get(this, :speedLimits), :jm_clear, [])
        JR.call(JR.get(this, :grids), :jm_clear, [])
        JR.call(JR.get(this, :routes), :jm_clear, [])
    end)
  end


  def jm_beginFrame(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :obstacles), :jm_clear, [])
    end)
  end


  def jm_obstacles(this, p_objects, p_blocked, p_cost) when is_boolean(p_blocked) and is_number(p_cost) do
    p_cost = p_cost * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :obstacles), :jm_add, [GDPathMotion_Obstacle.jnew(p_objects, (if p_blocked, do: -1, else: max(1, p_cost)))])
    end)
  end


  def jm_destination(this, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_previous = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        if (((l_previous != nil) && (JR.get(l_previous, :targetX) == p_x)) && (JR.get(l_previous, :targetY) == p_y)) do
            JR.put(l_previous, :failedRefresh, false)
            throw({:jreturn, nil})
        end
        l_route = Route.jnew(JR.get(p_layer, :gdObject), p_x, p_y)
        if (((l_previous != nil) && (JR.jround(JR.get(l_previous, :x)) == JR.call(JR.get(p_layer, :gdObject), :jm_X, []))) && (JR.jround(JR.get(l_previous, :y)) == JR.call(JR.get(p_layer, :gdObject), :jm_Y, []))) do
            JR.put(l_route, :x, JR.get(l_previous, :x))
            JR.put(l_route, :y, JR.get(l_previous, :y))
            JR.rput(l_route, :speed, JR.get(l_previous, :speed))
            JR.put(l_route, :angle, JR.get(l_previous, :angle))
            JR.put(l_route, :heading, JR.get(l_previous, :heading))
        end
        JR.call(JR.get(this, :routes), :jm_put, [p_layer, l_route])
        l_grid = JR.call(JR.get(this, :grids), :jm_get, [p_layer])
        if (l_grid != nil) do
            __MODULE__.jm_plan(this, l_route, p_layer, JR.aget(l_grid, 0), JR.aget(l_grid, 1), (JR.aget(l_grid, 2) != 0), JR.aget(l_grid, 3), JR.aget(l_grid, 4), JR.aget(l_grid, 5))
            if ((((JR.call(JR.get(l_route, :points), :jm_isEmpty, []) && (l_previous != nil)) && (JR.get(l_previous, :next) < JR.call(JR.get(l_previous, :points), :jm_size, []))) && (JR.jround(JR.get(l_previous, :x)) == JR.call(JR.get(p_layer, :gdObject), :jm_X, []))) && (JR.jround(JR.get(l_previous, :y)) == JR.call(JR.get(p_layer, :gdObject), :jm_Y, []))) do
                JR.put(l_previous, :failedRefresh, true)
                JR.call(JR.get(this, :routes), :jm_put, [p_layer, l_previous])
            end
        end
    end)
  end


  def jm_cellCost(this, p_costs, p_index, p_x, p_y, p_borderX, p_borderY) when is_integer(p_index) and is_integer(p_x) and is_integer(p_y) and is_integer(p_borderX) and is_integer(p_borderY) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(p_costs, p_index) == 0.0) do
            JR.aset(p_costs, p_index, __MODULE__.jm_cost(this, p_x, p_y, p_borderX, p_borderY))
        end
        throw({:jreturn, JR.aget(p_costs, p_index)})
    end)
  end


  def jm_cost(this, p_x, p_y, p_borderX, p_borderY) when is_integer(p_x) and is_integer(p_y) and is_integer(p_borderX) and is_integer(p_borderY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !(JR.get(this, :navigationCells) == "") do
            l_col = Integer.floor_div(JR.int32(p_x - JR.get(this, :originX)), JR.get(this, :cellWidth))
            l_row = Integer.floor_div(JR.int32(p_y - JR.get(this, :originY)), JR.get(this, :cellHeight))
            if ((((l_col < 0) || (l_row < 0)) || (l_col >= JR.get(this, :columns))) || (l_row >= JR.get(this, :rows))) do
                throw({:jreturn, (-1 * 1.0)})
            end
            throw({:jreturn, ((if (JR.char_at(JR.get(this, :navigationCells), JR.int32(JR.int32(l_row * JR.get(this, :columns)) + l_col)) == ?1), do: -1, else: 1) * 1.0)})
        end
        JR.lset(f, :rate, 1.0)
        JR.jforeach(JR.get(this, :obstacles), fn jitem -> JR.lset(f, :set, jitem) end, fn ->
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(JR.lget(f, :set), :objects), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_obstacle = JR.call(JR.get(JR.lget(f, :set), :objects), :jm_get, [JR.lget(f, :i)])
                if JR.call(l_obstacle, :jm_isDestroyed, []) do
                    throw(:jcontinue)
                end
                l_obj = JR.get(l_obstacle, :gdObject)
                if ((((p_x >= JR.int32(JR.call(l_obj, :jm_X, []) - p_borderX)) && (p_x < JR.int32(JR.int32(JR.call(l_obj, :jm_X, []) + JR.get(l_obj, :width)) + p_borderX))) && (p_y >= JR.int32(JR.call(l_obj, :jm_Y, []) - p_borderY))) && (p_y < JR.int32(JR.int32(JR.call(l_obj, :jm_Y, []) + JR.get(l_obj, :height)) + p_borderY))) do
                    if (JR.get(JR.lget(f, :set), :cost) < 0) do
                        throw({:jreturn, (-1 * 1.0)})
                    end
                    JR.lset(f, :rate, max(JR.lget(f, :rate), JR.get(JR.lget(f, :set), :cost)))
                end
            end)
        end)
        throw({:jreturn, JR.lget(f, :rate)})
    end)
  end


  def jm_plan(this, p_route, p_layer, p_width, p_height, p_diagonal, p_border, p_offsetX, p_offsetY) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_diagonal) and is_integer(p_border) and is_integer(p_offsetX) and is_integer(p_offsetY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(p_route, :pending, false)
        l_obj = JR.get(p_layer, :gdObject)
        if (JR.get(this, :provider) != GDPathMotion.jstatic_GRID()) do
            __MODULE__.jm_findRoute(this, JR.call(l_obj, :jm_X, []), JR.call(l_obj, :jm_Y, []), JR.get(p_route, :targetX), JR.get(p_route, :targetY), JR.get(p_route, :points))
            throw({:jreturn, nil})
        end
        l_halfWidth = (if (JR.call(p_layer, :jm_hasPathOrigin, []) || !(JR.get(this, :navigationCells) == "")), do: 0, else: div(JR.get(l_obj, :width), 2))
        l_halfHeight = (if (JR.call(p_layer, :jm_hasPathOrigin, []) || !(JR.get(this, :navigationCells) == "")), do: 0, else: div(JR.get(l_obj, :height), 2))
        l_borderX = JR.int32(l_halfWidth + p_border)
        l_borderY = JR.int32(l_halfHeight + p_border)
        l_sx = Integer.floor_div(JR.int32(JR.int32(JR.call(l_obj, :jm_X, []) + l_halfWidth) - p_offsetX), p_width)
        l_sy = Integer.floor_div(JR.int32(JR.int32(JR.call(l_obj, :jm_Y, []) + l_halfHeight) - p_offsetY), p_height)
        l_tx = Integer.floor_div(JR.int32(JR.int32(JR.get(p_route, :targetX) + l_halfWidth) - p_offsetX), p_width)
        l_ty = Integer.floor_div(JR.int32(JR.int32(JR.get(p_route, :targetY) + l_halfHeight) - p_offsetY), p_height)
        if ((((l_sx != l_tx) || (l_sy != l_ty))) && (__MODULE__.jm_cost(this, JR.int32(JR.int32(p_offsetX + JR.int32(l_tx * p_width)) + div(p_width, 2)), JR.int32(JR.int32(p_offsetY + JR.int32(l_ty * p_height)) + div(p_height, 2)), l_borderX, l_borderY) < 0.0)) do
            throw({:jreturn, nil})
        end
        l_left = (min(l_sx, l_tx) - 32)
        l_top = (min(l_sy, l_ty) - 32)
        l_cols = JR.add(JR.jabs(JR.int32(l_tx - l_sx)), 65)
        l_rows = JR.add(JR.jabs(JR.int32(l_ty - l_sy)), 65)
        if (((l_cols < 1) || (l_rows < 1)) || (JR.int64(l_cols * l_rows) > 1000000)) do
            throw({:jreturn, nil})
        end
        l_size = JR.int32(l_cols * l_rows)
        l_start = JR.int32(JR.int32(JR.int32((JR.int32(l_sy - l_top)) * l_cols) + l_sx) - l_left)
        l_end = JR.int32(JR.int32(JR.int32((JR.int32(l_ty - l_top)) * l_cols) + l_tx) - l_left)
        l_distances = JR.anew(l_size, 0.0, "D")
        l_costs = JR.anew(l_size, 0.0, "D")
        l_parent = JR.anew(l_size, 0, "I")
        l_visited = JR.anew(l_size, false, "Z")
        l_queue = J.PriorityQueue.jnew()
        JR.call(l_queue, :jm_add, [GDPathMotion_Node.jnew(l_start, 0)])
        JR.jwhile(fn -> !JR.call(l_queue, :jm_isEmpty, []) end, fn ->
            l_id = JR.get(JR.call(l_queue, :jm_remove, []), :id)
            if JR.aget(l_visited, l_id) do
                throw(:jcontinue)
            end
            JR.aset(l_visited, l_id, true)
            if (l_id == l_end) do
                throw(:jbreak)
            end
            l_x = rem(l_id, l_cols)
            l_y = JR.idiv(l_id, l_cols)
            JR.lset(f, :dy, -1)
            JR.jfor(fn -> (JR.lget(f, :dy) <= 1) end, fn -> JR.lpostinc(f, :dy, 1, :int32) end, fn ->
                JR.lset(f, :dx, -1)
                JR.jfor(fn -> (JR.lget(f, :dx) <= 1) end, fn -> JR.lpostinc(f, :dx, 1, :int32) end, fn ->
                    if ((((((!p_diagonal && (JR.int32(JR.lget(f, :dx) * JR.lget(f, :dy)) != 0))) || (JR.int32(l_x + JR.lget(f, :dx)) < 0)) || (JR.int32(l_x + JR.lget(f, :dx)) >= l_cols)) || (JR.int32(l_y + JR.lget(f, :dy)) < 0)) || (JR.int32(l_y + JR.lget(f, :dy)) >= l_rows)) do
                        throw(:jcontinue)
                    end
                    l_next = JR.int32(JR.int32(l_id + JR.lget(f, :dx)) + JR.int32(JR.lget(f, :dy) * l_cols))
                    if JR.aget(l_visited, l_next) do
                        throw(:jcontinue)
                    end
                    l_px = JR.int32(JR.int32(p_offsetX + JR.int32((JR.int32(JR.int32(l_x + JR.lget(f, :dx)) + l_left)) * p_width)) + div(p_width, 2))
                    l_py = JR.int32(JR.int32(p_offsetY + JR.int32((JR.int32(JR.int32(l_y + JR.lget(f, :dy)) + l_top)) * p_height)) + div(p_height, 2))
                    l_cost = __MODULE__.jm_cellCost(this, l_costs, l_next, l_px, l_py, l_borderX, l_borderY)
                    if ((l_cost < 0.0) || (((JR.int32(JR.lget(f, :dx) * JR.lget(f, :dy)) != 0) && (((__MODULE__.jm_cellCost(this, l_costs, JR.int32(l_next - JR.lget(f, :dx)), JR.int32(l_px - JR.int32(JR.lget(f, :dx) * p_width)), l_py, l_borderX, l_borderY) < 0.0) || (__MODULE__.jm_cellCost(this, l_costs, JR.int32(l_next - JR.int32(JR.lget(f, :dy) * l_cols)), l_px, JR.int32(l_py - JR.int32(JR.lget(f, :dy) * p_height)), l_borderX, l_borderY) < 0.0)))))) do
                        throw(:jcontinue)
                    end
                    l_d = (JR.aget(l_distances, l_id) + (JR.hypot(JR.int32(JR.lget(f, :dx) * p_width), JR.int32(JR.lget(f, :dy) * p_height)) * l_cost))
                    if ((JR.aget(l_distances, l_next) != 0.0) && (JR.aget(l_distances, l_next) <= l_d)) do
                        throw(:jcontinue)
                    end
                    JR.aset(l_distances, l_next, l_d)
                    JR.aset(l_parent, l_next, l_id)
                    JR.call(l_queue, :jm_add, [GDPathMotion_Node.jnew(l_next, (l_d + JR.hypot(JR.int32((JR.int32(JR.int32(JR.int32(l_tx - l_x) - JR.lget(f, :dx)) - l_left)) * p_width), JR.int32((JR.int32(JR.int32(JR.int32(l_ty - l_y) - JR.lget(f, :dy)) - l_top)) * p_height))))])
                end)
            end)
        end)
        if !JR.aget(l_visited, l_end) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(p_route, :points), :jm_add, [JR.afrom([JR.get(p_route, :targetX), JR.get(p_route, :targetY)])])
        if (l_end != l_start) do
            JR.lset(f, :v, JR.aget(l_parent, l_end))
            JR.jfor(fn -> (JR.lget(f, :v) != l_start) end, fn -> JR.lset(f, :v, JR.aget(l_parent, JR.lget(f, :v))) end, fn ->
                JR.call(JR.get(p_route, :points), :jm_add, [JR.afrom([JR.int32(JR.int32(JR.int32(p_offsetX + JR.int32((JR.int32(rem(JR.lget(f, :v), l_cols) + l_left)) * p_width)) + div(p_width, 2)) - l_halfWidth), JR.int32(JR.int32(JR.int32(p_offsetY + JR.int32((JR.int32(JR.idiv(JR.lget(f, :v), l_cols) + l_top)) * p_height)) + div(p_height, 2)) - l_halfHeight)])])
            end)
        end
        Collections.jm_reverse(JR.get(p_route, :points))
    end)
  end


  def jm_findRoute(this, p_x, p_y, p_tx, p_ty, p_points) when is_integer(p_x) and is_integer(p_y) and is_integer(p_tx) and is_integer(p_ty) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (!__MODULE__.jm_traversable(this, p_x, p_y) || !__MODULE__.jm_traversable(this, p_tx, p_ty)) do
            throw({:jreturn, nil})
        end
        l_path = JR.call(JR.get(this, :provider), :jm_findPath, [JR.add(Integer.floor_div(JR.int32(p_x - JR.get(this, :originX)), JR.get(this, :cellWidth)), 0.5), JR.add(Integer.floor_div(JR.int32(p_y - JR.get(this, :originY)), JR.get(this, :cellHeight)), 0.5), JR.add(Integer.floor_div(JR.int32(p_tx - JR.get(this, :originX)), JR.get(this, :cellWidth)), 0.5), JR.add(Integer.floor_div(JR.int32(p_ty - JR.get(this, :originY)), JR.get(this, :cellHeight)), 0.5)])
        if (JR.alength(l_path) == 0) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :i, 3)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.int32(JR.alength(l_path) - 3)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 3)) end, fn ->
            JR.call(p_points, :jm_add, [JR.afrom([JR.add(JR.get(this, :originX), JR.jroundf((JR.aget(l_path, JR.lget(f, :i)) * JR.i2f(JR.get(this, :cellWidth))))), JR.add(JR.get(this, :originY), JR.jroundf((JR.aget(l_path, JR.int32(JR.lget(f, :i) + 1)) * JR.i2f(JR.get(this, :cellHeight)))))])])
        end)
        JR.call(p_points, :jm_add, [JR.afrom([p_tx, p_ty])])
    end)
  end


  def jm_step(this, p_layer, p_milliseconds, p_cellWidth, p_cellHeight, p_diagonal, p_speed, p_acceleration, p_rotate, p_rotationSpeed, p_offset, p_border, p_offsetX, p_offsetY) when is_integer(p_milliseconds) and is_integer(p_cellWidth) and is_integer(p_cellHeight) and is_boolean(p_diagonal) and is_number(p_speed) and is_number(p_acceleration) and is_boolean(p_rotate) and is_number(p_rotationSpeed) and is_number(p_offset) and is_integer(p_border) and is_integer(p_offsetX) and is_integer(p_offsetY) do
    p_speed = p_speed * 1.0
    p_acceleration = p_acceleration * 1.0
    p_rotationSpeed = p_rotationSpeed * 1.0
    p_offset = p_offset * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_route = JR.call(JR.get(this, :routes), :jm_get, [p_layer])
        if !JR.call(JR.get(this, :grids), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :grids), :jm_put, [p_layer, JR.afrom([max(1, p_cellWidth), max(1, p_cellHeight), (if p_diagonal, do: 1, else: 0), p_border, p_offsetX, p_offsetY])])
        end
        if ((l_route == nil) || (p_milliseconds <= 0)) do
            throw({:jreturn, nil})
        end
        l_obj = JR.get(p_layer, :gdObject)
        if JR.get(l_route, :pending) do
            __MODULE__.jm_plan(this, l_route, p_layer, max(1, p_cellWidth), max(1, p_cellHeight), p_diagonal, p_border, p_offsetX, p_offsetY)
        end
        l_seconds = ((p_milliseconds * 1.0) * 0.001)
        l_limitSpeed = JR.call(JR.get(this, :speedLimits), :jm_getOrDefault, [p_layer, p_speed])
        JR.rput(l_route, :speed, (if (p_acceleration > 0.0), do: min(l_limitSpeed, JR.add(JR.get(l_route, :speed), (p_acceleration * l_seconds))), else: l_limitSpeed))
        JR.lset(f, :remaining, (JR.get(l_route, :speed) * l_seconds))
        JR.jwhile(fn -> ((JR.get(l_route, :next) < JR.call(JR.get(l_route, :points), :jm_size, [])) && (JR.lget(f, :remaining) > 0.0)) end, fn ->
            l_point = JR.call(JR.get(l_route, :points), :jm_get, [JR.get(l_route, :next)])
            l_dx = ((JR.aget(l_point, 0) * 1.0) - JR.get(l_route, :x))
            l_dy = ((JR.aget(l_point, 1) * 1.0) - JR.get(l_route, :y))
            l_distance = JR.hypot(l_dx, l_dy)
            if (l_distance > 0.0) do
                JR.put(l_route, :heading, ((:math.atan2(l_dy, l_dx)) * (180.0 / :math.pi())))
            end
            if (p_rotate && (l_distance > 0.0)) do
                l_turn = JR.ieee_remainder(((JR.get(l_route, :heading) + p_offset) - JR.get(l_route, :angle)), 360)
                l_limit = (p_rotationSpeed * l_seconds)
                JR.put(l_route, :angle, (JR.get(l_route, :angle) + max(-l_limit, min(l_turn, l_limit))))
                JR.call(l_obj, :jm_setAngle, [JR.int16(JR.jround(JR.get(l_route, :angle))), p_layer])
            end
            if (l_distance <= JR.lget(f, :remaining)) do
                JR.put(l_route, :x, (JR.aget(l_point, 0) * 1.0))
                JR.put(l_route, :y, (JR.aget(l_point, 1) * 1.0))
                JR.lset(f, :remaining, (JR.lget(f, :remaining) - l_distance))
                JR.postinc(l_route, :next, 1, :int32)
            else
                JR.put(l_route, :x, (JR.get(l_route, :x) + JR.fdiv((l_dx * JR.lget(f, :remaining)), l_distance)))
                JR.put(l_route, :y, (JR.get(l_route, :y) + JR.fdiv((l_dy * JR.lget(f, :remaining)), l_distance)))
                throw(:jbreak)
            end
        end)
        if !JR.call(JR.get(l_route, :points), :jm_isEmpty, []) do
            JR.call(l_obj, :jm_setX, [JR.int32(JR.jround(JR.get(l_route, :x)))])
            JR.call(l_obj, :jm_setY, [JR.int32(JR.jround(JR.get(l_route, :y)))])
            JR.call(p_layer, :jm_updatePosition, [])
        end
        if (JR.get(l_route, :next) >= JR.call(JR.get(l_route, :points), :jm_size, [])) do
            JR.call(JR.get(this, :routes), :jm_remove, [p_layer])
        end
    end)
  end
end


