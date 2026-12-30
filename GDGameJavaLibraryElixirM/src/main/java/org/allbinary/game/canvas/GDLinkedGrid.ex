# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# LinkTools searches expand from the targets through the caller's eligible objects. 
defmodule GDLinkedGrid do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_enqueue, 2), do: true
  def jstatic_method?(:jm_pathAction, 2), do: true
  def jstatic_method?(:jm_reach, 3), do: true
  def jstatic_method?(:jm_snap, 1), do: true
  def jstatic_method?(:jm_linkIsometric, 1), do: true
  def jstatic_method?(:jm_inCell, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DISTANCE(), do: "__linkTools.weightSum"
  def jstatic_set_DISTANCE(value), do: JR.static_put(__MODULE__, :DISTANCE, value)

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


  def jm_enqueue(p_open, p_node) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.lset(f, :left, 0)
        JR.lset(f, :right, JR.call(p_open, :jm_size, []))
        JR.jwhile(fn -> (JR.lget(f, :left) < JR.lget(f, :right)) end, fn ->
            l_middle = div((JR.int32(JR.lget(f, :left) + JR.lget(f, :right))), 2)
            l_current = JR.call(p_open, :jm_get, [l_middle])
            if ((JR.get(l_current, :cost) < JR.get(p_node, :cost)) || (((JR.get(l_current, :cost) == JR.get(p_node, :cost)) && (JR.get(l_current, :depth) < JR.get(p_node, :depth))))) do
                JR.lset(f, :right, l_middle)
            else
                JR.lset(f, :left, JR.int32(l_middle + 1))
            end
        end)
        JR.call(p_open, :jm_add, [JR.lget(f, :left), p_node])
    end)
  end


  def jm_pathAction(p_data, p_operation) when (is_binary(p_operation) or is_nil(p_operation)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [0]), JR.get(p_data, :selection)])
        l_terrain = J.ArrayList.jnew()
        l_destinations = J.ArrayList.jnew()
        if (p_operation == "MoveTo") do
            JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [2]), l_terrain])
            JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [3]), l_destinations])
        end
        JR.lset(f, :result, false)
        JR.rput(p_data, :selected, 0)
        JR.jfor(fn -> (JR.get(p_data, :selected) < JR.call(JR.get(p_data, :selection), :jm_size, [])) end, fn -> JR.postinc(p_data, :selected, 1, :auto) end, fn ->
            l_actor = JR.call(JR.get(p_data, :selection), :jm_get, [JR.get(p_data, :selected)])
            if JR.call(l_actor, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            if (p_operation == "MoveTo") do
                JR.lset(f, :motion, GDLinkedGrid_Motion.jnew())
                if JR.call(JR.lget(f, :motion), :jm_route, [p_data, l_actor, l_terrain, l_destinations, JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [4])])]) do
                    JR.call(JR.get(JR.get(p_data, :state), :linkMotion), :jm_put, [l_actor, JR.lget(f, :motion)])
                    JR.lset(f, :result, true)
                else
                    JR.call(JR.get(JR.get(p_data, :state), :linkMotion), :jm_remove, [l_actor])
                end
                throw(:jcontinue)
            end
            JR.lset(f, :motion, JR.call(JR.get(JR.get(p_data, :state), :linkMotion), :jm_get, [l_actor]))
            if (JR.lget(f, :motion) == nil) do
                throw(:jcontinue)
            end
            if (p_operation == "ForgetPath") do
                JR.call(JR.get(JR.get(p_data, :state), :linkMotion), :jm_remove, [l_actor])
                JR.lset(f, :result, true)
            else
                if ((((p_operation == "HasReachedNode") && JR.get(JR.lget(f, :motion), :atNode)) || ((p_operation == "HasReachedDestination") && JR.call(JR.lget(f, :motion), :jm_arrived, []))) || ((p_operation == "IsMoving") && JR.call(JR.lget(f, :motion), :jm_moving, []))) do
                JR.lset(f, :result, true)
            end
            end
        end)
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_reach(p_data, p_node, p_weighted) when is_integer(p_node) and is_boolean(p_weighted) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_matches = JR.call(JR.get(p_data, :state), :jm_picks, [p_node])
        JR.call(l_matches, :jm_reset, [])
        l_candidates = J.ArrayList.jnew()
        JR.call(p_data, :jm_collectScene, [JR.call(p_data, :jm_p, [1]), l_candidates])
        JR.jforeach(l_candidates, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.call(l_matches, :jm_consider, [JR.lget(f, :layer)])
        end)
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [1]), l_candidates])
        l_available = IdentityHashMap.jnew()
        JR.jforeach(l_candidates, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if !JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                JR.call(l_available, :jm_put, [JR.lget(f, :layer), true])
            end
        end)
        l_targets = J.ArrayList.jnew()
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [2]), l_targets])
        if (JR.call(l_targets, :jm_isEmpty, []) || JR.call(l_available, :jm_isEmpty, [])) do
            throw({:jreturn, false})
        end
        l_initial = (if p_weighted, do: JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [3])]), else: "")
        l_limit = JR.call(p_data, :jm_n, [(if p_weighted, do: 4, else: 3)])
        l_costClass = JR.call(p_data, :jm_text, [JR.call(p_data, :jm_p, [(if p_weighted, do: 5, else: 4)])])
        l_maxDepth = (if p_weighted, do: JR.call(p_data, :jm_n, [6]), else: (J.Integer.jstatic_MAX_VALUE() * 1.0))
        l_skipFirst = (p_weighted && ((JR.call("yes", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [7])]) || JR.call("true", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [7])]))))
        l_path = "linktools_Cost." <> JR.str(l_costClass)
        l_open = J.ArrayList.jnew()
        JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
            if JR.call(JR.lget(f, :target), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_start = (if (l_initial == ""), do: (0 * 1.0), else: JR.call(p_data, :jm_numericVariable, [JR.get(JR.lget(f, :target), :gdObject), l_initial]))
            JR.call(JR.get(p_data, :variables), :jm_set, [JR.get(JR.lget(f, :target), :gdObject), GDLinkedGrid.jstatic_DISTANCE(), l_start])
            GDLinkedGrid.jm_enqueue(l_open, GDLinkedGrid_Node.jnew(JR.lget(f, :target), l_start, 0))
        end)
        JR.lset(f, :found, false)
        JR.jwhile(fn -> !JR.call(l_open, :jm_isEmpty, []) end, fn ->
            l_current = JR.call(l_open, :jm_remove, [JR.int32(JR.call(l_open, :jm_size, []) - 1)])
            if ((JR.get(l_current, :depth) * 1.0) >= l_maxDepth) do
                throw(:jcontinue)
            end
            l_links = JR.get(JR.get(l_current, :layer), :linkedGDGameLayerList)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(l_links, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_next = JR.call(l_links, :jm_get, [JR.lget(f, :i)])
                if !JR.call(l_available, :jm_containsKey, [l_next]) do
                    throw(:jcontinue)
                end
                if (!(l_costClass == "") && !JR.call(JR.get(p_data, :variables), :jm_has, [JR.get(l_next, :gdObject), l_path])) do
                    throw(:jcontinue)
                end
                l_terrain = (if (l_costClass == ""), do: (1 * 1.0), else: JR.call(p_data, :jm_numericVariable, [JR.get(l_next, :gdObject), l_path]))
                l_cost = (if ((l_terrain == 0.0) || p_weighted), do: l_terrain, else: (1 * 1.0))
                if (JR.add(JR.get(l_current, :cost), l_cost) > l_limit) do
                    throw(:jcontinue)
                end
                l_sum = (if (l_skipFirst && (JR.get(l_current, :depth) == 0)), do: JR.get(l_current, :cost), else: JR.add(JR.get(l_current, :cost), l_cost))
                JR.call(l_available, :jm_remove, [l_next])
                JR.call(l_matches, :jm_include, [l_next])
                JR.lset(f, :found, true)
                JR.call(JR.get(p_data, :variables), :jm_set, [JR.get(l_next, :gdObject), GDLinkedGrid.jstatic_DISTANCE(), l_sum])
                GDLinkedGrid.jm_enqueue(l_open, GDLinkedGrid_Node.jnew(l_next, l_sum, JR.int32(JR.get(l_current, :depth) + 1)))
            end)
        end)
        throw({:jreturn, JR.lget(f, :found)})
    end)
  end


  def jm_snap(p_data) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_width = JR.call(p_data, :jm_n, [2])
        l_height = JR.call(p_data, :jm_n, [3])
        if !(((l_width > 0.0) && (l_height > 0.0))) do
            throw({:jreturn, false})
        end
        l_offsetX = JR.call(p_data, :jm_n, [4])
        l_offsetY = JR.call(p_data, :jm_n, [5])
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [1]), JR.get(p_data, :selection)])
        JR.jforeach(JR.get(p_data, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_x = JR.fdiv((((JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_X, []) * 1.0) - l_offsetX)), l_width)
            l_y = JR.fdiv((((JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_Y, []) * 1.0) - l_offsetY)), l_height)
            JR.lset(f, :col, JR.jround((2.0 * l_x)))
            JR.lset(f, :row, JR.jround((2.0 * l_y)))
            if (rem((JR.int64(JR.lget(f, :col) + JR.lget(f, :row))), 2) != 0) do
                l_dx = (l_x - ((JR.lget(f, :col) * 1.0) * 0.5))
                l_dy = (l_y - ((JR.lget(f, :row) * 1.0) * 0.5))
                if (abs(l_dx) > abs(l_dy)) do
                    JR.lset(f, :col, JR.int64(JR.lget(f, :col) + (if (l_dx > 0.0), do: 1, else: -1)))
                else
                    JR.lset(f, :row, JR.int64(JR.lget(f, :row) + (if (l_dy > 0.0), do: 1, else: -1)))
                end
            end
            JR.call(JR.lget(f, :layer), :jm_setPosition, [JR.int32(JR.jround((l_offsetX + (((JR.lget(f, :col) * 1.0) * 0.5) * l_width)))), JR.int32(JR.jround((l_offsetY + (((JR.lget(f, :row) * 1.0) * 0.5) * l_height)))), JR.call(JR.lget(f, :layer), :jm_getZP, [])])
            JR.call(JR.lget(f, :layer), :jm_updateGDObject, [0])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_linkIsometric(p_data) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_width = JR.call(p_data, :jm_n, [3])
        l_height = JR.call(p_data, :jm_n, [4])
        if !(((l_width > 0.0) && (l_height > 0.0))) do
            throw({:jreturn, false})
        end
        l_diagonal = (JR.call("yes", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [5])]) || JR.call("true", :jm_equalsIgnoreCase, [JR.call(p_data, :jm_p, [5])]))
        l_neighbors = J.ArrayList.jnew()
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [1]), JR.get(p_data, :selection)])
        JR.call(p_data, :jm_collect, [JR.call(p_data, :jm_p, [2]), l_neighbors])
        JR.jforeach(JR.get(p_data, :selection), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
            if JR.call(JR.lget(f, :source), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.jforeach(l_neighbors, fn jitem -> JR.lset(f, :neighbor, jitem) end, fn ->
                if ((JR.lget(f, :source) == JR.lget(f, :neighbor)) || JR.call(JR.lget(f, :neighbor), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                l_x = JR.jabs(JR.int32(JR.call(JR.get(JR.lget(f, :source), :gdObject), :jm_X, []) - JR.call(JR.get(JR.lget(f, :neighbor), :gdObject), :jm_X, [])))
                l_y = JR.jabs(JR.int32(JR.call(JR.get(JR.lget(f, :source), :gdObject), :jm_Y, []) - JR.call(JR.get(JR.lget(f, :neighbor), :gdObject), :jm_Y, [])))
                if (GDLinkedGrid.jm_inCell((l_x - (l_width * 0.5)), (l_y - (l_height * 0.5)), l_width, l_height) || ((l_diagonal && ((GDLinkedGrid.jm_inCell((l_x - l_width), l_y, l_width, l_height) || GDLinkedGrid.jm_inCell(l_x, (l_y - l_height), l_width, l_height)))))) do
                    GDInstruction.jm_link(JR.lget(f, :source), JR.lget(f, :neighbor))
                end
            end)
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_inCell(p_x, p_y, p_width, p_height) when is_number(p_x) and is_number(p_y) and is_number(p_width) and is_number(p_height) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    (JR.add(JR.fdiv(abs(p_x), p_width), JR.fdiv(abs(p_y), p_height)) < 0.5)
  end
end


