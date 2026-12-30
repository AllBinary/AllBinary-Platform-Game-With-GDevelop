# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
defmodule GDDungeonGenerator do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_enabled, 1), do: true
  def jstatic_method?(:jm_generate, 4), do: true
  def jstatic_method?(:jm_place, 8), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_CORRIDOR(), do: -1
  def jstatic_set_CORRIDOR(value), do: JR.static_put(__MODULE__, :CORRIDOR, value)
def jstatic_FLOOR(), do: -2
  def jstatic_set_FLOOR(value), do: JR.static_put(__MODULE__, :FLOOR, value)
def jstatic_MAX_CELLS(), do: 65536
  def jstatic_set_MAX_CELLS(value), do: JR.static_put(__MODULE__, :MAX_CELLS, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :random, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :tiles, nil)
    JR.put(this, :rooms, nil)
    JR.put(this, :steps, 0)
    JR.put(this, :restarts, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :rooms, J.ArrayList.jnew())
        
        
    nil
  end


  def jnew(p_width, p_height, p_random) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_random)
    this
  end

  def jinit(this, p_width, p_height, p_random) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        if (((p_width < 3) || (p_height < 3)) || (p_width > JR.idiv(GDDungeonGenerator.jstatic_MAX_CELLS(), p_height))) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Invalid dungeon grid")})
        end
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.rput(this, :tiles, JR.anew(JR.int32(p_width * p_height), 0, "I"))
        JR.rput(this, :random, p_random)
    end)
  end


  def jm_range(this, p_min, p_max) when is_integer(p_min) and is_integer(p_max) do
    _ = this
    JR.int32(p_min + JR.call(JR.get(this, :random), :jm_nextInt, [max(1, JR.int32(JR.int32(p_max - p_min) + 1))]))
  end


  def jm_free(this, p_x, p_y, p_w, p_h) when is_integer(p_x) and is_integer(p_y) and is_integer(p_w) and is_integer(p_h) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n82876 = fn jloop_n82876, l_row ->
          if (l_row <= JR.int32(p_y + p_h)) do
            (jloop_n82884 = fn jloop_n82884, l_col ->
              if (l_col <= JR.int32(p_x + p_w)) do
                if (JR.aget(JR.get(this, :tiles), JR.int32(JR.int32(l_row * JR.get(this, :width)) + l_col)) != 0) do
                    throw({:jreturn, false})
                end
                jloop_n82884.(jloop_n82884, JR.int32(l_col + 1))
              end
            end
            jloop_n82884.(jloop_n82884, JR.int32(p_x - 1)))
            jloop_n82876.(jloop_n82876, JR.int32(l_row + 1))
          end
        end
        jloop_n82876.(jloop_n82876, JR.int32(p_y - 1)))
        throw({:jreturn, true})
    end)
  end


  def jm_rooms(this, p_count, p_minW, p_maxW, p_minH, p_maxH, p_attempts, p_thickness, p_loop, p_extra) when is_integer(p_count) and is_integer(p_minW) and is_integer(p_maxW) and is_integer(p_minH) and is_integer(p_maxH) and is_integer(p_attempts) and is_integer(p_thickness) and is_boolean(p_loop) and is_integer(p_extra) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((p_minW > JR.int32(JR.get(this, :width) - 2)) || (p_minH > JR.int32(JR.get(this, :height) - 2))) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :attempt, 0)
        JR.jfor(fn -> ((JR.lget(f, :attempt) < p_attempts) && (JR.call(JR.get(this, :rooms), :jm_size, []) < p_count)) end, fn -> JR.lpostinc(f, :attempt, 1, :int32) end, fn ->
            l_w = __MODULE__.jm_range(this, max(1, p_minW), min(JR.int32(JR.get(this, :width) - 2), p_maxW))
            l_h = __MODULE__.jm_range(this, max(1, p_minH), min(JR.int32(JR.get(this, :height) - 2), p_maxH))
            l_x = __MODULE__.jm_range(this, 1, JR.int32(JR.int32(JR.get(this, :width) - l_w) - 1))
            l_y = __MODULE__.jm_range(this, 1, JR.int32(JR.int32(JR.get(this, :height) - l_h) - 1))
            if !__MODULE__.jm_free(this, l_x, l_y, l_w, l_h) do
                throw(:jcontinue)
            end
            JR.call(JR.get(this, :rooms), :jm_add, [JR.afrom([l_x, l_y, l_w, l_h])])
            (jloop_n83916 = fn jloop_n83916, l_row ->
              if (l_row < JR.int32(l_y + l_h)) do
                (jloop_n83924 = fn jloop_n83924, l_col ->
                  if (l_col < JR.int32(l_x + l_w)) do
                    JR.aset(JR.get(this, :tiles), JR.int32(JR.int32(l_row * JR.get(this, :width)) + l_col), JR.call(JR.get(this, :rooms), :jm_size, []))
                    jloop_n83924.(jloop_n83924, JR.int32(l_col + 1))
                  end
                end
                jloop_n83924.(jloop_n83924, l_x))
                jloop_n83916.(jloop_n83916, JR.int32(l_row + 1))
              end
            end
            jloop_n83916.(jloop_n83916, l_y))
        end)
        l_size = JR.call(JR.get(this, :rooms), :jm_size, [])
        if (l_size < 2) do
            throw({:jreturn, nil})
        end
        (jloop_n84361 = fn jloop_n84361, l_i ->
          if (l_i < l_size) do
            __MODULE__.jm_join(this, JR.int32(l_i - 1), l_i, p_thickness)
            jloop_n84361.(jloop_n84361, JR.int32(l_i + 1))
          end
        end
        jloop_n84361.(jloop_n84361, 1))
        if (p_loop && (l_size > 2)) do
            __MODULE__.jm_join(this, JR.int32(l_size - 1), 0, p_thickness)
        end
        (jloop_n84574 = fn jloop_n84574, l_i ->
          if (l_i < p_extra) do
            l_start = JR.call(JR.get(this, :random), :jm_nextInt, [l_size])
            __MODULE__.jm_join(this, l_start, rem((JR.int32(l_start + __MODULE__.jm_range(this, 1, JR.int32(l_size - 1)))), l_size), p_thickness)
            jloop_n84574.(jloop_n84574, JR.int32(l_i + 1))
          end
        end
        jloop_n84574.(jloop_n84574, 0))
    end)
  end


  def jm_join(this, p_from, p_to, p_thickness) when is_integer(p_from) and is_integer(p_to) and is_integer(p_thickness) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_a = JR.call(JR.get(this, :rooms), :jm_get, [p_from])
        l_b = JR.call(JR.get(this, :rooms), :jm_get, [p_to])
        JR.lset(f, :x, JR.int32(JR.aget(l_a, 0) + div(JR.aget(l_a, 2), 2)))
        JR.lset(f, :y, JR.int32(JR.aget(l_a, 1) + div(JR.aget(l_a, 3), 2)))
        l_targetX = JR.int32(JR.aget(l_b, 0) + div(JR.aget(l_b, 2), 2))
        l_targetY = JR.int32(JR.aget(l_b, 1) + div(JR.aget(l_b, 3), 2))
        l_horizontal = JR.call(JR.get(this, :random), :jm_nextBoolean, [])
        l_size = max(1, min(p_thickness, min(JR.get(this, :width), JR.get(this, :height))))
        JR.jwhile(fn -> ((JR.lget(f, :x) != l_targetX) || (JR.lget(f, :y) != l_targetY)) end, fn ->
            if ((JR.lget(f, :x) != l_targetX) && ((l_horizontal || (JR.lget(f, :y) == l_targetY)))) do
                JR.lset(f, :x, JR.int32(JR.lget(f, :x) + (if (JR.lget(f, :x) < l_targetX), do: 1, else: -1)))
            else
                JR.lset(f, :y, JR.int32(JR.lget(f, :y) + (if (JR.lget(f, :y) < l_targetY), do: 1, else: -1)))
            end
            (jloop_n85798 = fn jloop_n85798, l_row ->
              if (l_row < min(JR.int32(JR.get(this, :height) - 1), JR.int32(JR.lget(f, :y) + div((JR.int32(l_size + 1)), 2)))) do
                (jloop_n85806 = fn jloop_n85806, l_col ->
                  if (l_col < min(JR.int32(JR.get(this, :width) - 1), JR.int32(JR.lget(f, :x) + div((JR.int32(l_size + 1)), 2)))) do
                    l_cell = JR.int32(JR.int32(l_row * JR.get(this, :width)) + l_col)
                    if (JR.aget(JR.get(this, :tiles), l_cell) == 0) do
                        JR.aset(JR.get(this, :tiles), l_cell, GDDungeonGenerator.jstatic_CORRIDOR())
                    end
                    jloop_n85806.(jloop_n85806, JR.int32(l_col + 1))
                  end
                end
                jloop_n85806.(jloop_n85806, max(1, JR.int32(JR.lget(f, :x) - div(l_size, 2)))))
                jloop_n85798.(jloop_n85798, JR.int32(l_row + 1))
              end
            end
            jloop_n85798.(jloop_n85798, max(1, JR.int32(JR.lget(f, :y) - div(l_size, 2)))))
            JR.postinc(this, :steps, 1, :int32)
        end)
    end)
  end


  def jm_cave(this, p_fraction, p_brush, p_border) when is_number(p_fraction) and is_integer(p_brush) and is_integer(p_border) do
    p_fraction = p_fraction * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_margin = max(1, p_border)
        if (l_margin > JR.divide(((min(JR.get(this, :width), JR.get(this, :height)) - 1)), 2)) do
            throw({:jreturn, nil})
        end
        l_target = min(JR.int32((JR.int32(JR.get(this, :width) - JR.int32(2 * l_margin))) * (JR.int32(JR.get(this, :height) - JR.int32(2 * l_margin)))), JR.int32(JR.jround((min(1, p_fraction) * JR.alength(JR.get(this, :tiles))))))
        l_frontier = JR.anew(JR.alength(JR.get(this, :tiles)), 0, "I")
        l_queued = JR.anew(JR.alength(JR.get(this, :tiles)), false, "Z")
        l_center = JR.int32(JR.int32(div(JR.get(this, :height), 2) * JR.get(this, :width)) + div(JR.get(this, :width), 2))
        JR.lset(f, :head, l_center)
        JR.aset(l_frontier, 0, JR.lget(f, :head))
        JR.aset(l_queued, JR.lget(f, :head), true)
        JR.lset(f, :active, 1)
        JR.lset(f, :carved, 0)
        JR.lset(f, :retraced, 0)
        l_directions = JR.afrom([1, -1, JR.get(this, :width), JR.int32(-JR.get(this, :width))])
        l_size = max(1, min(p_brush, min(JR.get(this, :width), JR.get(this, :height))))
        JR.jwhile(fn -> ((JR.lget(f, :carved) < l_target) && (JR.lget(f, :active) > 0)) end, fn ->
            if (JR.lget(f, :retraced) >= JR.int32(l_size * 4)) do
                l_index = JR.call(JR.get(this, :random), :jm_nextInt, [JR.lget(f, :active)])
                JR.lset(f, :head, JR.aget(l_frontier, l_index))
                JR.aset(l_frontier, l_index, JR.aget(l_frontier, JR.lpreinc(f, :active, -1, :int32)))
                if (JR.aget(JR.get(this, :tiles), JR.lget(f, :head)) != 0) do
                    throw(:jcontinue)
                end
                JR.postinc(this, :restarts, 1, :int32)
            end
            l_previous = JR.lget(f, :carved)
            l_x = rem(JR.lget(f, :head), JR.get(this, :width))
            l_y = JR.idiv(JR.lget(f, :head), JR.get(this, :width))
            JR.lset(f, :row, max(l_margin, JR.int32(l_y - div(l_size, 2))))
            JR.jfor(fn -> (JR.lget(f, :row) < min(JR.int32(JR.get(this, :height) - l_margin), JR.int32(l_y + div((JR.int32(l_size + 1)), 2)))) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
                JR.lset(f, :col, max(l_margin, JR.int32(l_x - div(l_size, 2))))
                JR.jfor(fn -> (JR.lget(f, :col) < min(JR.int32(JR.get(this, :width) - l_margin), JR.int32(l_x + div((JR.int32(l_size + 1)), 2)))) end, fn -> JR.lpostinc(f, :col, 1, :int32) end, fn ->
                    l_cell = JR.int32(JR.int32(JR.lget(f, :row) * JR.get(this, :width)) + JR.lget(f, :col))
                    if (JR.aget(JR.get(this, :tiles), l_cell) != 0) do
                        throw(:jcontinue)
                    end
                    JR.aset(JR.get(this, :tiles), l_cell, GDDungeonGenerator.jstatic_FLOOR())
                    JR.lpostinc(f, :carved, 1, :int32)
                    JR.jforeach(l_directions, fn jitem -> JR.lset(f, :delta, jitem) end, fn ->
                        JR.lset(f, :next, JR.int32(l_cell + JR.lget(f, :delta)))
                        l_nx = rem(JR.lget(f, :next), JR.get(this, :width))
                        l_ny = JR.idiv(JR.lget(f, :next), JR.get(this, :width))
                        if (((((!JR.aget(l_queued, JR.lget(f, :next)) && (JR.aget(JR.get(this, :tiles), JR.lget(f, :next)) == 0)) && (l_nx >= l_margin)) && (l_nx < JR.int32(JR.get(this, :width) - l_margin))) && (l_ny >= l_margin)) && (l_ny < JR.int32(JR.get(this, :height) - l_margin))) do
                            JR.aset(l_frontier, JR.lpostinc(f, :active, 1, :int32), JR.lget(f, :next))
                            JR.aset(l_queued, JR.lget(f, :next), true)
                        end
                    end)
                end)
            end)
            JR.postinc(this, :steps, 1, :int32)
            JR.lset(f, :retraced, (if (l_previous == JR.lget(f, :carved)), do: JR.int32(JR.lget(f, :retraced) + 1), else: 0))
            JR.lset(f, :next, JR.int32(JR.lget(f, :head) + JR.aget(l_directions, JR.call(JR.get(this, :random), :jm_nextInt, [4]))))
            if ((((rem(JR.lget(f, :next), JR.get(this, :width)) < l_margin) || (rem(JR.lget(f, :next), JR.get(this, :width)) >= JR.int32(JR.get(this, :width) - l_margin))) || (JR.idiv(JR.lget(f, :next), JR.get(this, :width)) < l_margin)) || (JR.idiv(JR.lget(f, :next), JR.get(this, :width)) >= JR.int32(JR.get(this, :height) - l_margin))) do
                JR.lset(f, :head, l_center)
                JR.postinc(this, :restarts, 1, :int32)
            else
                JR.lset(f, :head, JR.lget(f, :next))
            end
        end)
    end)
  end


  def jm_neighbors(this, p_cell) when is_integer(p_cell) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :count, 0)
        JR.lset(f, :dy, -1)
        JR.jfor(fn -> (JR.lget(f, :dy) <= 1) end, fn -> JR.lpostinc(f, :dy, 1, :int32) end, fn ->
            JR.lset(f, :dx, -1)
            JR.jfor(fn -> (JR.lget(f, :dx) <= 1) end, fn -> JR.lpostinc(f, :dx, 1, :int32) end, fn ->
                l_x = JR.int32(rem(p_cell, JR.get(this, :width)) + JR.lget(f, :dx))
                l_y = JR.int32(JR.idiv(p_cell, JR.get(this, :width)) + JR.lget(f, :dy))
                if (((((((JR.lget(f, :dx) == 0) && (JR.lget(f, :dy) == 0))) || (l_x < 0)) || (l_y < 0)) || (l_x >= JR.get(this, :width))) || (l_y >= JR.get(this, :height))) do
                    throw(:jcontinue)
                end
                l_adjacent = JR.aget(JR.get(this, :tiles), JR.int32(JR.int32(l_y * JR.get(this, :width)) + l_x))
                if (l_adjacent != 0) do
                    JR.lpostinc(f, :count, 1, :int32)
                end
            end)
        end)
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_entrance(this, p_cell) when is_integer(p_cell) do
    _ = this
    ((JR.aget(JR.get(this, :tiles), p_cell) == GDDungeonGenerator.jstatic_CORRIDOR()) && (((((JR.aget(JR.get(this, :tiles), JR.int32(p_cell - 1)) > 0) || (JR.aget(JR.get(this, :tiles), JR.int32(p_cell + 1)) > 0)) || (JR.aget(JR.get(this, :tiles), JR.int32(p_cell - JR.get(this, :width))) > 0)) || (JR.aget(JR.get(this, :tiles), JR.int32(p_cell + JR.get(this, :width))) > 0))))
  end


  def jm_enabled(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = nil
        throw({:jreturn, ((JR.call("yes", :jm_equalsIgnoreCase, [p_value]) || JR.call("true", :jm_equalsIgnoreCase, [p_value])) || ("1" == p_value))})
    end)
  end


  def jm_generate(p_call, p_cave, p_objects, p_images) when is_boolean(p_cave) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_tile = JR.int32(JR.d2i(JR.call(p_call, :jm_n, [1])))
        l_width = JR.int32(JR.d2i(JR.call(p_call, :jm_n, [2])))
        l_height = JR.int32(JR.d2i(JR.call(p_call, :jm_n, [3])))
        if (((((l_tile <= 0) || (l_width < 3)) || (l_height < 3)) || (l_width > JR.idiv(GDDungeonGenerator.jstatic_MAX_CELLS(), l_height))) || (l_tile > JR.divide(J.Integer.jstatic_MAX_VALUE(), max(l_width, l_height)))) do
            throw({:jreturn, false})
        end
        l_map = GDDungeonGenerator.jnew(l_width, l_height, JR.get(JR.get(p_call, :state), :instanceRandom))
        l_layer = GDInstructionOperands.jm_unquote(JR.call(p_call, :jm_p, [(if p_cave, do: 6, else: 8)]))
        l_clear = GDDungeonGenerator.jm_enabled(JR.call(p_call, :jm_p, [(if p_cave, do: 11, else: 19)]))
        l_floor = JR.call(p_call, :jm_p, [5])
        l_wall = JR.call(p_call, :jm_p, [(if p_cave, do: 12, else: 20)])
        if (!JR.call(p_objects, :jm_containsKey, [l_floor]) || ((!p_cave && !JR.call(p_objects, :jm_containsKey, [JR.call(p_call, :jm_p, [6])])))) do
            throw({:jreturn, false})
        end
        if p_cave do
            JR.call(l_map, :jm_cave, [JR.call(p_call, :jm_n, [8]), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [9]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [10])))])
        else
            JR.call(l_map, :jm_rooms, [JR.int32(JR.d2i(JR.call(p_call, :jm_n, [7]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [9]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [10]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [11]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [12]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [15]))), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [17]))), GDDungeonGenerator.jm_enabled(JR.call(p_call, :jm_p, [16])), JR.int32(JR.d2i(JR.call(p_call, :jm_n, [18])))])
        end
        JR.call(JR.get(p_call, :variables), :jm_set, [JR.get(p_call, :scene), "__DungeonGenerator.StepsTaken", JR.get(l_map, :steps)])
        JR.call(JR.get(p_call, :variables), :jm_set, [JR.get(p_call, :scene), "__DungeonGenerator.WalkerRestarts", JR.get(l_map, :restarts)])
        l_state = JR.get(p_call, :state)
        if JR.call(JR.get(l_state, :dungeonLayers), :jm_add, [l_layer]) do
            JR.call(l_state, :jm_centerWorldView, [l_layer, div((JR.int32(JR.int32(l_width * l_tile) - JR.call(JR.get(p_call, :util), :jm_SceneWindowWidth, []))), 2), div((JR.int32(JR.int32(l_height * l_tile) - JR.call(JR.get(p_call, :util), :jm_SceneWindowHeight, []))), 2)])
            l_preview = JR.call(p_call, :jm_numericVariable, [JR.get(p_call, :scene), "ZoomTarget"])
            if (l_preview > 0.0) do
                JR.call(l_state, :jm_setCameraZoom, [l_layer, l_preview])
            end
        end
        (jloop_n92510 = fn jloop_n92510, l_i ->
          if (l_i < JR.call(JR.get(l_map, :rooms), :jm_size, [])) do
            l_bounds = JR.call(JR.get(l_map, :rooms), :jm_get, [l_i])
            l_room = GDDungeonGenerator.jm_place(l_state, JR.call(p_objects, :jm_get, [l_floor]), JR.call(p_images, :jm_get, [l_floor]), l_layer, JR.int32(l_tile * JR.aget(l_bounds, 0)), JR.int32(l_tile * JR.aget(l_bounds, 1)), JR.int32(l_tile * JR.aget(l_bounds, 2)), JR.int32(l_tile * JR.aget(l_bounds, 3)))
            JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_room, :gdObject), "__DungeonGenerator.RoomID", JR.int32(l_i + 1)])
            JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_room, :gdObject), "__DungeonGenerator.RoomWidth", JR.aget(l_bounds, 2)])
            JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_room, :gdObject), "__DungeonGenerator.RoomHeight", JR.aget(l_bounds, 3)])
            JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_room, :gdObject), "__DungeonGenerator.Visited", true])
            jloop_n92510.(jloop_n92510, JR.int32(l_i + 1))
          end
        end
        jloop_n92510.(jloop_n92510, 0))
        JR.lset(f, :cell, 0)
        JR.jfor(fn -> (JR.lget(f, :cell) < JR.alength(JR.get(l_map, :tiles))) end, fn -> JR.lpostinc(f, :cell, 1, :int32) end, fn ->
            l_kind = JR.aget(JR.get(l_map, :tiles), JR.lget(f, :cell))
            if (l_kind > 0) do
                throw(:jcontinue)
            end
            JR.lset(f, :name, nil)
            if (l_kind == GDDungeonGenerator.jstatic_FLOOR()) do
                JR.lset(f, :name, l_floor)
            else
                if (l_kind == GDDungeonGenerator.jstatic_CORRIDOR()) do
                JR.lset(f, :name, JR.call(p_call, :jm_p, [6]))
            else
                if (JR.call(p_objects, :jm_containsKey, [l_wall]) && (JR.call(l_map, :jm_neighbors, [JR.lget(f, :cell)]) != 0)) do
                JR.lset(f, :name, l_wall)
            else
                if (!l_clear && JR.call(p_objects, :jm_containsKey, [JR.call(p_call, :jm_p, [4])])) do
                JR.lset(f, :name, JR.call(p_call, :jm_p, [4]))
            else
                throw(:jcontinue)
            end
            end
            end
            end
            l_item = GDDungeonGenerator.jm_place(l_state, JR.call(p_objects, :jm_get, [JR.lget(f, :name)]), JR.call(p_images, :jm_get, [JR.lget(f, :name)]), l_layer, JR.int32(l_tile * (rem(JR.lget(f, :cell), l_width))), JR.int32(l_tile * (JR.idiv(JR.lget(f, :cell), l_width))), l_tile, l_tile)
            if (l_kind == GDDungeonGenerator.jstatic_CORRIDOR()) do
                JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "__DungeonGenerator.IsRoomEntrance", (if JR.call(l_map, :jm_entrance, [JR.lget(f, :cell)]), do: 1, else: 0)])
            else
                if ((l_kind == GDDungeonGenerator.jstatic_FLOOR()) && GDDungeonGenerator.jm_enabled(JR.call(p_call, :jm_p, [13]))) do
                JR.call(JR.get(l_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "__DungeonGenerator.Neighbors", JR.call(l_map, :jm_neighbors, [JR.lget(f, :cell)])])
            end
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_place(p_state, p_factory, p_image, p_layer, p_x, p_y, p_width, p_height) when (is_binary(p_image) or is_nil(p_image)) and (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = nil
        l_item = JR.call(p_factory, :jm_createSized, [p_state, p_x, p_y, p_layer, p_width, p_height, (if (p_image == ""), do: GDObject.jstatic_NO_SHARED_FRAME(), else: JR.call(p_state, :jm_worldImage, [p_image]))])
        JR.call(l_item, :jm_setTextGeometry, [p_width, p_height])
        JR.put(l_item, :viewZoom, JR.call(p_state, :jm_cameraZoom, [p_layer]))
        JR.put(l_item, :viewOriginX, JR.call(p_state, :jm_cameraLeft, [p_layer]))
        JR.put(l_item, :viewOriginY, JR.call(p_state, :jm_cameraTop, [p_layer]))
        throw({:jreturn, l_item})
    end)
  end
end


