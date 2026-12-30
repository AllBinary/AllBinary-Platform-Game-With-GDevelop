# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Resolve operands against the selected instance and the generated scene and game globals. 
defmodule GDInstructionOperands do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_cardColor, 1), do: true
  def jstatic_method?(:jm_cardNumber, 2), do: true
  def jstatic_method?(:jm_unquote, 1), do: true
  def jstatic_method?(:jm_compare, 3), do: true
  def jstatic_method?(:jm_halfExtent, 2), do: true
  def jstatic_method?(:jm_edgeCoordinate, 2), do: true
  def jstatic_method?(:jm_movingCenter, 2), do: true
  def jstatic_method?(:jm_distanceToClosestEdge, 2), do: true
  def jstatic_method?(:jm_property, 2), do: true
  def jstatic_method?(:jm_operator, 2), do: true
  def jstatic_method?(:jm_term, 1), do: true
  def jstatic_method?(:jm_path, 1), do: true
  def jstatic_method?(:jm_stringValue, 1), do: true
  def jstatic_method?(:jm_channel, 4), do: true
  def jstatic_method?(:jm_parseChoice, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_sourceLayer), do: J.ArrayList
  def jparam_type(:jm_owner), do: String
  def jparam_type(:jm_rectangleObjects), do: String
  def jparam_type(:jm_scope), do: String
  def jparam_type(:jm_rgbMean), do: String
  def jparam_type(:jm_hslToRgb), do: String
  def jparam_type(:jm_cameraLayer), do: String
  def jparam_type(:jm_structurePath), do: String
  def jparam_type(:jm_choose), do: String
  def jparam_type(:jm_text), do: String
  def jparam_type(:jm_number), do: String
  def jparam_type(_), do: nil

def jstatic_RANKS_PER_SUIT(), do: 13
  def jstatic_set_RANKS_PER_SUIT(value), do: JR.static_put(__MODULE__, :RANKS_PER_SUIT, value)
def jstatic_SUITS(), do: 4
  def jstatic_set_SUITS(value), do: JR.static_put(__MODULE__, :SUITS, value)
def jstatic_GRID_NEIGHBORS(), do: "__Minesweeper.Neighbors"
  def jstatic_set_GRID_NEIGHBORS(value), do: JR.static_put(__MODULE__, :GRID_NEIGHBORS, value)
def jstatic_NO_FILTERS(), do: JR.static_get(__MODULE__, :NO_FILTERS, fn -> nil end)
  def jstatic_set_NO_FILTERS(value), do: JR.static_put(__MODULE__, :NO_FILTERS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_FILTERS, fn -> jstatic_set_NO_FILTERS(JR.anew(0, 0, "I")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :scene, nil)
    JR.put(this, :game, nil)
    JR.put(this, :state, nil)
    JR.put(this, :variables, nil)
    JR.put(this, :util, nil)
    JR.put(this, :arguments, nil)
    JR.put(this, :selection, nil)
    JR.put(this, :other, nil)
    JR.put(this, :context, nil)
    JR.put(this, :selected, 0)
    JR.put(this, :nearestNode, 0)
    JR.put(this, :instanceFilters, nil)
    JR.put(this, :pointerSource, false)
    JR.put(this, :pointerSelection, nil)
    JR.put(this, :countLayers, nil)
    JR.put(this, :positionFilters, nil)
    JR.put(this, :pointOffsetX, 0)
    JR.put(this, :pointOffsetY, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :util, GDUtil.jm_getInstance())
        JR.rput(this, :arguments, J.HashMap.jnew())
        JR.rput(this, :selection, J.ArrayList.jnew())
        JR.rput(this, :other, J.ArrayList.jnew())
        JR.rput(this, :context, JR.anew(0, nil))
        
        JR.put(this, :nearestNode, -1)
        JR.rput(this, :instanceFilters, GDInstructionOperands.jstatic_NO_FILTERS())
        
        JR.rput(this, :pointerSelection, "")
        JR.rput(this, :countLayers, J.ArrayList.jnew())
        JR.rput(this, :positionFilters, J.ArrayList.jnew())
        
        
    nil
  end


  def jm_cardColor(p_id) when is_number(p_id) do
    p_id = p_id * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        throw({:jreturn, (if (p_id <= (JR.int32(JR.int32(2 * GDInstructionOperands.jstatic_RANKS_PER_SUIT()) - 1) * 1.0)), do: "Red", else: "Black")})
    end)
  end


  def jm_cardId(this, p_layer, p_behavior) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_path = "__behavior." <> JR.str(p_behavior) <> ".CardId"
        if !JR.call(JR.get(this, :variables), :jm_has, [JR.get(p_layer, :gdObject), l_path]) do
            throw({:jreturn, 0.0})
        end
        throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(p_layer, :gdObject), l_path])})
    end)
  end


  def jm_setCardId(this, p_layer, p_behavior, p_id) when (is_binary(p_behavior) or is_nil(p_behavior)) and is_number(p_id) do
    p_id = p_id * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), "__behavior." <> JR.str(p_behavior) <> ".CardId", p_id])
    end)
  end


  def jm_cardNumber(p_id, p_member) when is_number(p_id) and (is_binary(p_member) or is_nil(p_member)) do
    p_id = p_id * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if ("Value" == p_member) do
            throw({:jreturn, JR.jrem(p_id, (GDInstructionOperands.jstatic_RANKS_PER_SUIT() * 1.0))})
        end
        if ("SuiteId" == p_member) do
            throw({:jreturn, :math.floor(JR.fdiv(p_id, (GDInstructionOperands.jstatic_RANKS_PER_SUIT() * 1.0)))})
        end
        if ("Id" == p_member) do
            throw({:jreturn, p_id})
        end
        throw({:jexception, JR.exception("IllegalArgumentException", "Unknown card property " <> JR.str(p_member))})
    end)
  end


  def jm_checkCard(this, p_layer, p_type, p_behavior, p_expression) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_behavior) or is_nil(p_behavior)) and (is_binary(p_expression) or is_nil(p_expression)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_id = JR.call(this, :jm_cardId, [p_layer, p_behavior])
        if String.ends_with?(p_type, "::CheckColor") do
            throw({:jreturn, JR.call(GDInstructionOperands.jm_cardColor(l_id), :jm_equals, [JR.call(this, :jm_text, [p_expression])])})
        end
        throw({:jreturn, (GDInstructionOperands.jm_cardNumber(l_id, JR.substring(p_type, JR.add(JR.call(p_type, :jm_lastIndexOf, ["::Check"]), 7))) == JR.call(this, :jm_number, [p_expression]))})
    end)
  end


  def jm_sourceLayer(this, p_candidates) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :pointerSource) do
            JR.jforeach(p_candidates, fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                if JR.call(JR.get(this, :state), :jm_overPointer, [JR.lget(f, :candidate), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]) do
                    throw({:jreturn, JR.lget(f, :candidate)})
                end
            end)
        end
        if ((JR.get(this, :nearestNode) >= 0) && JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_containsKey, [JR.get(this, :nearestNode)])) do
            l_nearest = JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_get, [JR.get(this, :nearestNode)])
            if JR.call(p_candidates, :jm_contains, [l_nearest]) do
                throw({:jreturn, l_nearest})
            end
        end
        if ((JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) && JR.call(p_candidates, :jm_contains, [JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])])) do
            throw({:jreturn, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])})
        end
        JR.jforeach(JR.get(this, :context), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            if ((JR.lget(f, :candidate) != nil) && JR.call(p_candidates, :jm_contains, [JR.lget(f, :candidate)])) do
                throw({:jreturn, JR.lget(f, :candidate)})
            end
        end)
        throw({:jreturn, JR.call(p_candidates, :jm_get, [0])})
    end)
  end


  def jm_addPositionFilter(this, p_target, p_horizontal, p_op, p_threshold, p_inverted) when (is_binary(p_target) or is_nil(p_target)) and is_boolean(p_horizontal) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_threshold) or is_nil(p_threshold)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :positionFilters), :jm_add, [PositionFilter.jnew(p_target, p_horizontal, p_op, p_threshold, p_inverted)])
    end)
  end


  def jm_pickedCount(this, p_target, p_candidates) when (is_binary(p_target) or is_nil(p_target)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :positionFilters), :jm_isEmpty, []) do
            throw({:jreturn, JR.call(p_candidates, :jm_size, [])})
        end
        JR.lset(f, :count, 0)
        JR.jforeach(p_candidates, fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            JR.lset(f, :picked, true)
            JR.jforeach(JR.get(this, :positionFilters), fn jitem -> JR.lset(f, :filter, jitem) end, fn ->
                if JR.call(JR.get(JR.lget(f, :filter), :target), :jm_equals, [p_target]) do
                    l_position = ((if JR.get(JR.lget(f, :filter), :horizontal), do: JR.call(JR.get(JR.lget(f, :candidate), :gdObject), :jm_X, []), else: JR.call(JR.get(JR.lget(f, :candidate), :gdObject), :jm_Y, [])) * 1.0)
                    if (JR.get(JR.lget(f, :filter), :inverted) == GDInstructionOperands.jm_compare(l_position, JR.get(JR.lget(f, :filter), :op), JR.call(this, :jm_number, [JR.get(JR.lget(f, :filter), :threshold)]))) do
                        JR.lset(f, :picked, false)
                        throw(:jbreak)
                    end
                end
            end)
            if JR.lget(f, :picked) do
                JR.lpostinc(f, :count, 1, :int32)
            end
        end)
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_countInstances(this, p_target, p_picked) when (is_binary(p_target) or is_nil(p_target)) and is_boolean(p_picked) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_picked do
            JR.call(this, :jm_collect, [p_target, JR.get(this, :countLayers)])
        else
            JR.call(this, :jm_collectScene, [p_target, JR.get(this, :countLayers)])
        end
        throw({:jreturn, (if p_picked, do: JR.call(this, :jm_pickedCount, [p_target, JR.get(this, :countLayers)]), else: JR.call(JR.get(this, :countLayers), :jm_size, []))})
    end)
  end


  def jnew(p_scene, p_game) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scene, p_game)
    this
  end

  def jinit(this, p_scene, p_game) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :scene, p_scene)
        JR.rput(this, :game, p_game)
        JR.rput(this, :state, JR.get(p_scene, :instructions))
        JR.rput(this, :variables, JR.get(JR.get(this, :state), :variables))
    end)
  end


  def jm_collect(this, p_name, p_list) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collectScene, [p_name, p_list])
        if (!(JR.get(this, :pointerSelection) == "") && (JR.get(this, :pointerSelection) == p_name)) do
            (jloop_n87334 = fn jloop_n87334, l_n ->
              if (l_n >= 0) do
                if !JR.call(JR.get(this, :state), :jm_overPointer, [JR.call(p_list, :jm_get, [l_n]), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]) do
                    JR.call(p_list, :jm_remove, [l_n])
                end
                jloop_n87334.(jloop_n87334, JR.int32(l_n - 1))
              end
            end
            jloop_n87334.(jloop_n87334, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        end
        JR.jforeach(JR.get(this, :instanceFilters), fn jitem -> JR.lset(f, :node, jitem) end, fn ->
            JR.call(JR.call(JR.get(this, :state), :jm_picks, [JR.lget(f, :node)]), :jm_restrict, [p_list])
        end)
    end)
  end


  def jm_copyGridFields(this, p_source, p_target, p_fields) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((((p_source == nil) || (p_target == nil)) || JR.call(p_source, :jm_isDestroyed, [])) || JR.call(p_target, :jm_isDestroyed, [])) do
            throw({:jreturn, false})
        end
        JR.jforeach(p_fields, fn jitem -> JR.lset(f, :field, jitem) end, fn ->
            if !JR.call(JR.get(JR.get(p_source, :gdObject), :name), :jm_equals, [JR.aget(JR.lget(f, :field), 0)]) do
                throw(:jcontinue)
            end
            l_path = JR.aget(JR.lget(f, :field), 1)
            l_value = (if JR.call(JR.get(this, :variables), :jm_has, [JR.get(p_source, :gdObject), l_path]), do: JR.call(JR.get(this, :variables), :jm_get, [JR.get(p_source, :gdObject), l_path]), else: JR.aget(JR.lget(f, :field), 2))
            JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_target, :gdObject), l_path, l_value])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_collectScene(this, p_name, p_list) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_list, :jm_clear, [])
        if JR.call(JR.get(JR.get(this, :state), :releasedGroups), :jm_containsKey, [p_name]) do
            l_picked = JR.call(JR.get(JR.get(this, :state), :releasedGroups), :jm_get, [p_name])
            if !JR.call(l_picked, :jm_isDestroyed, []) do
                JR.call(p_list, :jm_add, [l_picked])
            end
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :variables), :jm_collect, [JR.get(this, :scene), p_name, p_list])
        if JR.call(p_list, :jm_isEmpty, []) do
            JR.call(JR.get(this, :variables), :jm_collect, [JR.get(this, :game), p_name, p_list])
        end
    end)
  end


  def jm_owner(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dot = JR.index_of(p_path, ?.)
        l_bracket = JR.index_of(p_path, ?[)
        l_end = (if (l_bracket < 0), do: l_dot, else: (if (l_dot < 0), do: l_bracket, else: min(l_dot, l_bracket)))
        l_root = (if (l_end < 0), do: p_path, else: JR.substring(p_path, 0, l_end))
        if (!JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), l_root]) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :game), l_root])) do
            throw({:jreturn, JR.get(this, :game)})
        end
        throw({:jreturn, JR.get(this, :scene)})
    end)
  end


  def jm_unquote(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        if (((JR.string_length(p_value) >= 2) && String.starts_with?(p_value, "\"")) && String.ends_with?(p_value, "\"")) do
            l_literal = JR.substring(p_value, 1, JR.int32(JR.string_length(p_value) - 1))
            if (JR.index_of(l_literal, ?\\) < 0) do
                throw({:jreturn, l_literal})
            end
            l_text = StringBuilder.jnew()
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(l_literal)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                l_ch = JR.char_at(l_literal, JR.lget(f, :i))
                if ((l_ch == ?\\) && (JR.int32(JR.lget(f, :i) + 1) < JR.string_length(l_literal))) do
                    l_escaped = JR.char_at(l_literal, JR.lpreinc(f, :i, 1, :int32))
                    if ((l_escaped != ?\\) && (l_escaped != ?")) do
                        StringBuffer.jm_appendChar(l_text, ?\\)
                    end
                    StringBuffer.jm_appendChar(l_text, l_escaped)
                else
                    StringBuffer.jm_appendChar(l_text, l_ch)
                end
            end)
            throw({:jreturn, JR.call(l_text, :jm_toString, [])})
        end
        throw({:jreturn, p_value})
    end)
  end


  def jm_compare(p_left, p_op, p_right) when is_number(p_left) and (is_binary(p_op) or is_nil(p_op)) and is_number(p_right) do
    p_left = p_left * 1.0
    p_right = p_right * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        jswitch = p_op
        cond do
            jswitch == "=" or jswitch == "==" ->
                throw({:jreturn, (p_left == p_right)})
            jswitch == "!=" or jswitch == "<>" ->
                throw({:jreturn, (p_left != p_right)})
            jswitch == "<" ->
                throw({:jreturn, (p_left < p_right)})
            jswitch == "<=" ->
                throw({:jreturn, (p_left <= p_right)})
            jswitch == ">" ->
                throw({:jreturn, (p_left > p_right)})
            jswitch == ">=" ->
                throw({:jreturn, (p_left >= p_right)})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", "Comparison " <> JR.str(p_op))})
        end
    end)
  end


  def jm_expressionProperty(this, p_anyType, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GDInstructionOperands.jm_property(p_anyType, p_name)
  end


  def jm_halfExtent(p_anyType, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_width = ((if p_horizontal, do: JR.get(p_anyType, :width), else: JR.get(p_anyType, :height)) * 1.0)
        l_height = ((if p_horizontal, do: JR.get(p_anyType, :height), else: JR.get(p_anyType, :width)) * 1.0)
        l_angle = rem(JR.int32(JR.call(p_anyType, :jm_Angle, [])), 180)
        if (l_angle == 0) do
            throw({:jreturn, (l_width * 0.5)})
        end
        if (JR.jabs(l_angle) == 90) do
            throw({:jreturn, (l_height * 0.5)})
        end
        l_radians = ((l_angle) * (:math.pi() / 180.0))
        throw({:jreturn, ((JR.add((abs(:math.cos(l_radians)) * l_width), (abs(:math.sin(l_radians)) * l_height))) * 0.5)})
    end)
  end


  def jm_edgeCoordinate(p_layer, p_side) when (is_binary(p_side) or is_nil(p_side)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_horizontal = (("BoundingBoxLeft" == p_side) || ("BoundingBoxRight" == p_side))
        throw({:jreturn, (GDInstructionOperands.jm_property(JR.get(p_layer, :gdObject), p_side) - ((if l_horizontal, do: JR.call(p_layer, :jm_spriteOriginX, []), else: JR.call(p_layer, :jm_spriteOriginY, []))))})
    end)
  end


  def jm_movingCenter(p_layer, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_origin = (if p_horizontal, do: JR.call(p_layer, :jm_spriteOriginX, []), else: JR.call(p_layer, :jm_spriteOriginY, []))
        if (l_origin == 0) do
            throw({:jreturn, GDInstructionOperands.jm_property(JR.get(p_layer, :gdObject), (if p_horizontal, do: "BoundingBoxCenterX", else: "BoundingBoxCenterY"))})
        end
        throw({:jreturn, (((if p_horizontal, do: JR.add(JR.call(JR.get(p_layer, :gdObject), :jm_X, []), (JR.get(JR.get(p_layer, :gdObject), :width) * 0.5)), else: JR.add(JR.call(JR.get(p_layer, :gdObject), :jm_Y, []), (JR.get(JR.get(p_layer, :gdObject), :height) * 0.5)))) - l_origin)})
    end)
  end


  def jm_distanceToClosestEdge(p_center, p_moving) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_x = GDInstructionOperands.jm_movingCenter(p_moving, true)
        l_y = GDInstructionOperands.jm_movingCenter(p_moving, false)
        l_left = GDInstructionOperands.jm_edgeCoordinate(p_center, "BoundingBoxLeft")
        l_right = GDInstructionOperands.jm_edgeCoordinate(p_center, "BoundingBoxRight")
        l_top = GDInstructionOperands.jm_edgeCoordinate(p_center, "BoundingBoxTop")
        l_bottom = GDInstructionOperands.jm_edgeCoordinate(p_center, "BoundingBoxBottom")
        if ((((l_x >= l_left) && (l_x <= l_right)) && (l_y >= l_top)) && (l_y <= l_bottom)) do
            throw({:jreturn, min(min((l_x - l_left), (l_right - l_x)), min((l_y - l_top), (l_bottom - l_y)))})
        end
        throw({:jreturn, JR.hypot((l_x - max(l_left, min(l_right, l_x))), (l_y - max(l_top, min(l_bottom, l_y))))})
    end)
  end


  def jm_rectangleObjects(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [p_name]), GDGameLayer) do
            JR.call(JR.get(this, :other), :jm_clear, [])
            JR.call(JR.get(this, :other), :jm_add, [JR.call(JR.get(this, :arguments), :jm_get, [p_name])])
        else
            JR.call(this, :jm_collect, [p_name, JR.get(this, :other)])
        end
    end)
  end


  def jm_property(p_anyType, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        jswitch = p_name
        cond do
            jswitch == "Opacity" ->
                throw({:jreturn, (JR.get(p_anyType, :opacity) * 1.0)})
            jswitch == "CurrentTime" ->
                throw({:jreturn, JR.call(JR.get(p_anyType, :video), :jm_time, [])})
            jswitch == "Duration" ->
                throw({:jreturn, JR.call(JR.get(p_anyType, :video), :jm_duration, [])})
            jswitch == "Volume" ->
                throw({:jreturn, JR.call(JR.get(p_anyType, :video), :jm_volume, [])})
            jswitch == "PlaybackSpeed" ->
                throw({:jreturn, 1.0})
            jswitch == "Width" ->
                throw({:jreturn, (JR.get(p_anyType, :width) * 1.0)})
            jswitch == "Height" ->
                throw({:jreturn, (JR.get(p_anyType, :height) * 1.0)})
            jswitch == "X" ->
                throw({:jreturn, (JR.call(p_anyType, :jm_X, []) * 1.0)})
            jswitch == "Y" ->
                throw({:jreturn, (JR.call(p_anyType, :jm_Y, []) * 1.0)})
            jswitch == "BoundingBoxLeft" ->
                throw({:jreturn, (((JR.call(p_anyType, :jm_X, []) * 1.0) + ((JR.get(p_anyType, :width) * 1.0) * 0.5)) - GDInstructionOperands.jm_halfExtent(p_anyType, true))})
            jswitch == "BoundingBoxTop" ->
                throw({:jreturn, (((JR.call(p_anyType, :jm_Y, []) * 1.0) + ((JR.get(p_anyType, :height) * 1.0) * 0.5)) - GDInstructionOperands.jm_halfExtent(p_anyType, false))})
            jswitch == "CenterX" or jswitch == "BoundingBoxCenterX" ->
                throw({:jreturn, ((JR.call(p_anyType, :jm_X, []) * 1.0) + ((JR.get(p_anyType, :width) * 1.0) * ((0.5 - JR.get(p_anyType, :maskAnchorX)))))})
            jswitch == "CenterY" or jswitch == "BoundingBoxCenterY" ->
                throw({:jreturn, ((JR.call(p_anyType, :jm_Y, []) * 1.0) + ((JR.get(p_anyType, :height) * 1.0) * ((0.5 - JR.get(p_anyType, :maskAnchorY)))))})
            jswitch == "BoundingBoxRight" ->
                throw({:jreturn, JR.add(((JR.call(p_anyType, :jm_X, []) * 1.0) + ((JR.get(p_anyType, :width) * 1.0) * 0.5)), GDInstructionOperands.jm_halfExtent(p_anyType, true))})
            jswitch == "BoundingBoxBottom" ->
                throw({:jreturn, JR.add(((JR.call(p_anyType, :jm_Y, []) * 1.0) + ((JR.get(p_anyType, :height) * 1.0) * 0.5)), GDInstructionOperands.jm_halfExtent(p_anyType, false))})
            jswitch == "Animation" ->
                throw({:jreturn, (JR.get(p_anyType, :animation) * 1.0)})
            jswitch == "AnimationSpeedScale" ->
                throw({:jreturn, (JR.get(p_anyType, :timeScale) * 1.0)})
            jswitch == "SpineObject::Animation" or jswitch == "SpineObject::SpineObject::Animation" ->
                throw({:jreturn, (JR.get(p_anyType, :animationMixingDuration) * 1.0)})
            jswitch == "ZOrder" ->
                throw({:jreturn, (JR.int32(JR.get(p_anyType, :zOrder) - JR.get(p_anyType, :placementDepthBase)) * 1.0)})
            jswitch == "Direction" ->
                throw({:jreturn, (JR.call(p_anyType, :jm_directionOrAngle, []) * 1.0)})
            jswitch == "ScaleX" ->
                throw({:jreturn, (JR.get(p_anyType, :scaleX) * 1.0)})
            jswitch == "ScaleY" ->
                throw({:jreturn, (JR.get(p_anyType, :scaleY) * 1.0)})
            jswitch == "Angle" ->
                throw({:jreturn, (JR.call(p_anyType, :jm_Angle, []) * 1.0)})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", "Object property " <> JR.str(p_name))})
        end
    end)
  end


  def jm_operator(p_expression, p_operators) when (is_binary(p_expression) or is_nil(p_expression)) and (is_binary(p_operators) or is_nil(p_operators)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :depth, 0)
        JR.lset(f, :last, -1)
        JR.lset(f, :quoted, false)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(p_expression)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_ch = JR.char_at(p_expression, JR.lget(f, :i))
            if (JR.lget(f, :quoted) && (l_ch == ?\\)) do
                JR.lpostinc(f, :i, 1, :int32)
                throw(:jcontinue)
            end
            if (l_ch == ?") do
                JR.lset(f, :quoted, !JR.lget(f, :quoted))
            end
            if JR.lget(f, :quoted) do
                throw(:jcontinue)
            end
            if ((l_ch == ?() || (l_ch == ?[)) do
                JR.lpostinc(f, :depth, 1, :int32)
            end
            if ((l_ch == ?)) || (l_ch == ?])) do
                JR.lpostinc(f, :depth, -1, :int32)
            end
            if (JR.lget(f, :depth) < 0) do
                throw({:jexception, JR.exception("IllegalArgumentException", "Unbalanced expression " <> JR.str(p_expression))})
            end
            if ((JR.lget(f, :depth) == 0) && (JR.index_of(p_operators, l_ch) >= 0)) do
                JR.lset(f, :previous, JR.int32(JR.lget(f, :i) - 1))
                JR.jwhile(fn -> ((JR.lget(f, :previous) >= 0) && J.Character.jm_isWhitespace(JR.char_at(p_expression, JR.lget(f, :previous)))) end, fn ->
                    JR.lpostinc(f, :previous, -1, :int32)
                end)
                if ((JR.lget(f, :previous) < 0) || (JR.index_of("+-*/(", JR.char_at(p_expression, JR.lget(f, :previous))) >= 0)) do
                    throw(:jcontinue)
                end
                if ((((JR.lget(f, :previous) > 0) && (JR.index_of("eE", JR.char_at(p_expression, JR.lget(f, :previous))) >= 0)) && J.Character.jm_isDigit(JR.char_at(p_expression, JR.int32(JR.lget(f, :previous) - 1)))) && (((l_ch == ?+) || (l_ch == ?-)))) do
                    throw(:jcontinue)
                end
                JR.lset(f, :last, JR.lget(f, :i))
            end
        end)
        if ((JR.lget(f, :depth) != 0) || JR.lget(f, :quoted)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Unbalanced expression " <> JR.str(p_expression))})
        end
        throw({:jreturn, JR.lget(f, :last)})
    end)
  end


  def jm_term(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_term = String.trim(p_value)
        if String.starts_with?(l_term, "this.gdUtil.") do
            throw({:jreturn, JR.substring(l_term, JR.string_length("this.gdUtil."))})
        end
        if String.starts_with?(l_term, "gdUtil.") do
            throw({:jreturn, JR.substring(l_term, JR.string_length("gdUtil."))})
        end
        throw({:jreturn, l_term})
    end)
  end


  def jm_path(p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_name = String.trim(p_value)
        if String.starts_with?(l_name, "this.globals.") do
            throw({:jreturn, JR.substring(l_name, JR.string_length("this.globals."))})
        end
        if String.starts_with?(l_name, "this.gameGlobals.") do
            throw({:jreturn, JR.substring(l_name, JR.string_length("this.gameGlobals."))})
        end
        if String.starts_with?(l_name, "globals.") do
            throw({:jreturn, JR.substring(l_name, JR.string_length("globals."))})
        end
        if String.starts_with?(l_name, "gameGlobals.") do
            throw({:jreturn, JR.substring(l_name, JR.string_length("gameGlobals."))})
        end
        if String.starts_with?(l_name, "this.") do
            throw({:jreturn, JR.substring(l_name, JR.string_length("this."))})
        end
        throw({:jreturn, l_name})
    end)
  end


  def jm_scope(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (String.starts_with?(p_expression, "this.gameGlobals.") || String.starts_with?(p_expression, "gameGlobals.")) do
            throw({:jreturn, JR.get(this, :game)})
        end
        if (String.starts_with?(p_expression, "this.") || String.starts_with?(p_expression, "globals.")) do
            throw({:jreturn, JR.get(this, :scene)})
        end
        throw({:jreturn, JR.call(this, :jm_owner, [p_expression])})
    end)
  end


  def jm_stringValue(p_value) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if JR.instance_of(p_value, Number) do
            l_number = p_value
            if (JR.call(l_number, :jm_doubleValue, []) == JR.call(l_number, :jm_longValue, [])) do
                throw({:jreturn, JR.str(JR.call(l_number, :jm_longValue, []))})
            end
        end
        throw({:jreturn, JR.str(p_value)})
    end)
  end


  def jm_variableText(this, p_owner, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_open = JR.index_of(p_path, ?[)
        if (((l_open > 0) && String.ends_with?(p_path, "]")) && !JR.call(p_path, :jm_contains, ["]["])) do
            l_base = JR.substring(p_path, 0, l_open)
            if JR.call(JR.get(this, :variables), :jm_has, [p_owner, l_base]) do
                l_array = JR.call(JR.get(this, :variables), :jm_get, [p_owner, l_base])
                if JR.call(JR.class_name(l_array), :jm_isArray, []) do
                    l_index = JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(p_path, JR.int32(l_open + 1), JR.int32(JR.string_length(p_path) - 1))])))
                    if ((l_index < 0) || (l_index >= Array.jm_getLength(l_array))) do
                        throw({:jreturn, ""})
                    end
                    throw({:jreturn, GDInstructionOperands.jm_stringValue(Array.jm_get(l_array, l_index))})
                end
            end
        end
        if !JR.call(JR.get(this, :variables), :jm_has, [p_owner, p_path]) do
            throw({:jreturn, ""})
        end
        throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(JR.get(this, :variables), :jm_get, [p_owner, p_path]))})
    end)
  end


  def jm_channel(p_hue, p_saturation, p_lightness, p_offset) when is_number(p_hue) and is_number(p_saturation) and is_number(p_lightness) and is_integer(p_offset) do
    p_hue = p_hue * 1.0
    p_saturation = p_saturation * 1.0
    p_lightness = p_lightness * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_k = JR.jrem((((p_offset * 1.0) + (p_hue / 30.0))), 12.0)
        l_amplitude = (p_saturation * min(p_lightness, (1.0 - p_lightness)))
        l_factor = max(-1, min(1, min((l_k - 3.0), (9.0 - l_k))))
        throw({:jreturn, JR.int32(JR.jround((255.0 * ((p_lightness - (l_amplitude * l_factor))))))})
    end)
  end


  def jm_rgbMean(this, p_arguments) when (is_binary(p_arguments) or is_nil(p_arguments)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_last = GDInstructionOperands.jm_operator(p_arguments, ",")
        l_first = GDInstructionOperands.jm_operator(JR.substring(p_arguments, 0, l_last), ",")
        l_low = GDRichText.jm_rgb(JR.call(this, :jm_text, [JR.substring(p_arguments, 0, l_first)]))
        l_high = GDRichText.jm_rgb(JR.call(this, :jm_text, [JR.substring(p_arguments, JR.int32(l_first + 1), l_last)]))
        l_ratio = JR.call(this, :jm_number, [JR.substring(p_arguments, JR.int32(l_last + 1))])
        l_color = StringBuilder.jnew()
        JR.lset(f, :shift, 16)
        JR.jfor(fn -> (JR.lget(f, :shift) >= 0) end, fn -> JR.lset(f, :shift, JR.int32(JR.lget(f, :shift) - 8)) end, fn ->
            if (JR.lget(f, :shift) < 16) do
                StringBuffer.jm_appendChar(l_color, ?;)
            end
            l_a = Bitwise.band((JR.ushr(l_low, Bitwise.band(JR.lget(f, :shift), 31))), 255)
            l_b = Bitwise.band((JR.ushr(l_high, Bitwise.band(JR.lget(f, :shift), 31))), 255)
            JR.call(l_color, :jm_append, [max(0, min(255, JR.int32(JR.jround(((l_a * 1.0) + (l_ratio * ((JR.int32(l_b - l_a)) * 1.0)))))))])
        end)
        throw({:jreturn, JR.call(l_color, :jm_toString, [])})
    end)
  end


  def jm_hslToRgb(this, p_arguments) when (is_binary(p_arguments) or is_nil(p_arguments)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_last = GDInstructionOperands.jm_operator(p_arguments, ",")
        if (l_last <= 0) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Expected HSL components")})
        end
        l_first = GDInstructionOperands.jm_operator(JR.substring(p_arguments, 0, l_last), ",")
        if ((l_first <= 0) || (GDInstructionOperands.jm_operator(JR.substring(p_arguments, 0, l_first), ",") >= 0)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Expected three HSL components")})
        end
        l_hue = JR.jrem(((JR.jrem(JR.call(this, :jm_number, [JR.substring(p_arguments, 0, l_first)]), 360.0) + 360.0)), 360.0)
        l_saturation = JR.divide(max(0, min(100, JR.call(this, :jm_number, [JR.substring(p_arguments, JR.int32(l_first + 1), l_last)]))), 100)
        l_lightness = JR.divide(max(0, min(100, JR.call(this, :jm_number, [JR.substring(p_arguments, JR.int32(l_last + 1))]))), 100)
        throw({:jreturn, JR.str(GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 0)) <> ";" <> JR.str(GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 8)) <> ";" <> JR.str(GDInstructionOperands.jm_channel(l_hue, l_saturation, l_lightness, 4))})
    end)
  end


  def jm_cameraLayer(this, p_arguments) when (is_binary(p_arguments) or is_nil(p_arguments)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_comma = GDInstructionOperands.jm_operator(p_arguments, ",")
        throw({:jreturn, JR.call(this, :jm_text, [(if (l_comma < 0), do: p_arguments, else: JR.substring(p_arguments, 0, l_comma))])})
    end)
  end


  def jm_structurePath(this, p_raw) when (is_binary(p_raw) or is_nil(p_raw)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_path = GDInstructionOperands.jm_path(p_raw)
        l_result = StringBuilder.jnew()
        JR.lset(f, :start, 0)
        JR.lset(f, :open, JR.index_of(l_path, ?[))
        JR.jwhile(fn -> (JR.lget(f, :open) >= 0) end, fn ->
            l_end = JR.index_of(l_path, ?])
            if (l_end == -1) do
                throw({:jreturn, l_path})
            end
            l_identifier = JR.substring(l_path, JR.int32(JR.lget(f, :open) + 1), l_end)
            l_base = JR.substring(l_path, 0, JR.lget(f, :open))
            l_arrayOwner = JR.call(this, :jm_owner, [l_base])
            if (((JR.lget(f, :start) == 0) && JR.call(JR.get(this, :variables), :jm_has, [l_arrayOwner, l_base])) && JR.call(JR.class_name(JR.call(JR.get(this, :variables), :jm_get, [l_arrayOwner, l_base])), :jm_isArray, [])) do
                JR.call(StringBuffer.jm_appendChar(JR.call(l_result, :jm_append, [l_base]), ?.), :jm_append, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_identifier])))])
            else
                if ((JR.index_of(l_identifier, ?.) > 0) && !String.starts_with?(l_identifier, "\"")) do
                JR.call(StringBuffer.jm_appendChar(JR.call(l_result, :jm_append, [l_path, JR.lget(f, :start), JR.lget(f, :open)]), ?.), :jm_append, [JR.call(this, :jm_text, [l_identifier])])
            else
                if JR.call(JR.get(this, :arguments), :jm_containsKey, [l_identifier]) do
                JR.call(StringBuffer.jm_appendChar(JR.call(l_result, :jm_append, [l_path, JR.lget(f, :start), JR.lget(f, :open)]), ?.), :jm_append, [JR.call(JR.get(this, :arguments), :jm_get, [l_identifier])])
            else
                if (String.starts_with?(l_identifier, "\"") || String.ends_with?(l_identifier, ")")) do
                JR.call(StringBuffer.jm_appendChar(JR.call(l_result, :jm_append, [l_path, JR.lget(f, :start), JR.lget(f, :open)]), ?.), :jm_append, [JR.call(this, :jm_text, [l_identifier])])
            else
                JR.call(StringBuffer.jm_appendChar(JR.call(l_result, :jm_append, [l_path, JR.lget(f, :start), JR.lget(f, :open)]), ?.), :jm_append, [l_identifier])
            end
            end
            end
            end
            JR.lset(f, :start, JR.int32(l_end + 1))
            JR.lset(f, :open, JR.index_of(l_path, ?[))
        end)
        throw({:jreturn, JR.call(JR.call(l_result, :jm_append, [JR.substring(l_path, JR.lget(f, :start))]), :jm_toString, [])})
    end)
  end


  def jm_objectText(this, p_name, p_field) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_field) or is_nil(p_field)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_collect, [p_name, JR.get(this, :other)])
        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
            throw({:jreturn, ""})
        end
        l_owner = JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject)
        throw({:jreturn, (if JR.call(JR.get(this, :variables), :jm_has, [l_owner, p_field]), do: __MODULE__.jm_variableText(this, l_owner, p_field), else: "")})
    end)
  end


  def jm_choose(this, p_argument) when (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_choices = JR.call(JR.call(this, :jm_text, [p_argument]), :jm_split, [",", -1])
        throw({:jreturn, JR.aget(l_choices, JR.call(JR.get(this, :util), :jm_Random, [JR.int32(JR.alength(l_choices) - 1)]))})
    end)
  end


  def jm_parseChoice(p_raw) when (is_binary(p_raw) or is_nil(p_raw)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_value = String.trim(p_raw)
        JR.lset(f, :index, (if (String.starts_with?(l_value, "+") || String.starts_with?(l_value, "-")), do: 1, else: 0))
        l_start = JR.lget(f, :index)
        JR.jwhile(fn -> (((JR.lget(f, :index) < JR.string_length(l_value)) && (JR.char_at(l_value, JR.lget(f, :index)) >= ?0)) && (JR.char_at(l_value, JR.lget(f, :index)) <= ?9)) end, fn ->
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.lset(f, :digits, JR.int32(JR.lget(f, :index) - l_start))
        if ((JR.lget(f, :index) < JR.string_length(l_value)) && (JR.char_at(l_value, JR.lget(f, :index)) == ?.)) do
            JR.lpostinc(f, :index, 1, :int32)
            JR.jwhile(fn -> (((JR.lget(f, :index) < JR.string_length(l_value)) && (JR.char_at(l_value, JR.lget(f, :index)) >= ?0)) && (JR.char_at(l_value, JR.lget(f, :index)) <= ?9)) end, fn ->
                JR.lpostinc(f, :index, 1, :int32)
                JR.lpostinc(f, :digits, 1, :int32)
            end)
        end
        if (JR.lget(f, :digits) == 0) do
            throw({:jreturn, J.Double.jstatic_NaN()})
        end
        if ((JR.lget(f, :index) < JR.string_length(l_value)) && (((JR.char_at(l_value, JR.lget(f, :index)) == ?E) || (JR.char_at(l_value, JR.lget(f, :index)) == ?e)))) do
            l_exp = JR.lpostinc(f, :index, 1, :int32)
            if ((JR.lget(f, :index) < JR.string_length(l_value)) && (((JR.char_at(l_value, JR.lget(f, :index)) == ?-) || (JR.char_at(l_value, JR.lget(f, :index)) == ?+)))) do
                JR.lpostinc(f, :index, 1, :int32)
            end
            l_after = JR.lget(f, :index)
            JR.jwhile(fn -> (((JR.lget(f, :index) < JR.string_length(l_value)) && (JR.char_at(l_value, JR.lget(f, :index)) >= ?0)) && (JR.char_at(l_value, JR.lget(f, :index)) <= ?9)) end, fn ->
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (JR.lget(f, :index) == l_after) do
                JR.lset(f, :index, l_exp)
            end
        end
        throw({:jreturn, String.to_float(String.trim(JR.substring(l_value, 0, JR.lget(f, :index))))})
    end)
  end


  def jm_digits(this, p_value, p_size) when is_integer(p_value) and is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_text = JR.str(p_value)
        throw({:jreturn, (if (JR.string_length(l_text) < p_size), do: JR.str(JR.substring("000", 0, JR.int32(p_size - JR.string_length(l_text)))) <> JR.str(l_text), else: l_text)})
    end)
  end


  def jm_text(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_expression = GDInstructionOperands.jm_term(p_value)
        if ((l_expression == "") || (l_expression == "EMPTY_STRING")) do
            throw({:jreturn, ""})
        end
        l_plus = GDInstructionOperands.jm_operator(l_expression, "+")
        if (l_plus > 0) do
            throw({:jreturn, JR.add(JR.call(this, :jm_text, [JR.substring(l_expression, 0, l_plus)]), JR.call(this, :jm_text, [JR.substring(l_expression, JR.int32(l_plus + 1))]))})
        end
        if String.starts_with?(l_expression, "\"") do
            throw({:jreturn, GDInstructionOperands.jm_unquote(l_expression)})
        end
        if String.ends_with?(l_expression, ".ClickedButtonId()") do
            l_objectName = GDInstructionOperands.jm_path(JR.substring(l_expression, 0, JR.index_of(l_expression, ".ClickedButtonId()")))
            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :titleClicks), :jm_getOrDefault, [l_objectName, ""])})
        end
        l_open = JR.index_of(l_expression, ?()
        if ((l_open >= 0) && String.ends_with?(l_expression, ")")) do
            l_function = JR.substring(l_expression, 0, l_open)
            l_arg = String.trim(JR.substring(l_expression, JR.int32(l_open + 1), JR.int32(JR.string_length(l_expression) - 1)))
            if String.starts_with?(l_function, "DialogueTree::") do
                l_operation = GDInstructionOperands.jm_term(JR.substring(l_function, JR.string_length("DialogueTree::")))
                if ("Option" == l_operation) do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :dialogue), :jm_option, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))])})
                end
                if ("OptionsCount" == l_operation) do
                    throw({:jreturn, JR.str(JR.call(JR.get(JR.get(this, :state), :dialogue), :jm_optionCount, []))})
                end
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :dialogue), :jm_expression, [l_operation, GDInstructionOperands.jm_unquote(l_arg)])})
            end
            if (((String.ends_with?(l_function, ".PickedChoice") || String.ends_with?(l_function, ".FocusedChoice")) || String.ends_with?(l_function, ".Speaker")) || String.ends_with?(l_function, ".Portrait")) do
                JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.index_of(l_function, ?.)), JR.get(this, :other)])
                if !JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                    l_box = JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :dialogueBox)
                    if (l_box != GDDialogueBox.jstatic_EMPTY()) do
                        if String.ends_with?(l_function, ".PickedChoice") do
                            throw({:jreturn, JR.call(l_box, :jm_picked, [JR.call(JR.get(this, :state), :jm_frameIndex, [])])})
                        end
                        if String.ends_with?(l_function, ".FocusedChoice") do
                            throw({:jreturn, JR.call(l_box, :jm_focusedChoice, [])})
                        end
                        if String.ends_with?(l_function, ".Speaker") do
                            throw({:jreturn, JR.call(l_box, :jm_speaker, [])})
                        end
                        throw({:jreturn, JR.call(l_box, :jm_portrait, [])})
                    end
                end
            end
            if ((String.ends_with?(l_function, ".SelectedItem") || String.ends_with?(l_function, ".LockedItemChoice")) || String.ends_with?(l_function, ".FocusedItem")) do
                JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.index_of(l_function, ?.)), JR.get(this, :other)])
                if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                    throw({:jreturn, ""})
                end
                l_owner = JR.call(this, :jm_sourceLayer, [JR.get(this, :other)])
                if (JR.get(l_owner, :characterSelector) != GDCharacterSelector.jstatic_EMPTY()) do
                    if String.ends_with?(l_function, ".LockedItemChoice") do
                        throw({:jreturn, JR.call(JR.get(l_owner, :characterSelector), :jm_lockedChoice, [])})
                    end
                    if String.ends_with?(l_function, ".FocusedItem") do
                        throw({:jreturn, JR.call(JR.get(l_owner, :characterSelector), :jm_focused, [])})
                    end
                    throw({:jreturn, JR.call(JR.get(l_owner, :characterSelector), :jm_selected, [])})
                end
                throw({:jreturn, __MODULE__.jm_variableText(this, JR.get(l_owner, :gdObject), "SelectedItemId")})
            end
            if ((String.ends_with?(l_function, ".ItemIcon") || String.ends_with?(l_function, ".EquippedItem")) || String.ends_with?(l_function, ".FailureReason")) do
                JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.index_of(l_function, ?.)), JR.get(this, :other)])
                if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                    throw({:jreturn, ""})
                end
                l_shop = JR.get(JR.call(JR.get(this, :other), :jm_get, [0]), :shop)
                if String.ends_with?(l_function, ".FailureReason") do
                    throw({:jreturn, JR.call(l_shop, :jm_failure, [])})
                end
                throw({:jreturn, (if String.ends_with?(l_function, ".ItemIcon"), do: JR.call(l_shop, :jm_image, [JR.call(this, :jm_text, [l_arg])]), else: JR.call(l_shop, :jm_equipped, [JR.call(this, :jm_text, [l_arg])]))})
            end
            if ((l_function == "SettingsDialog::ChoiceValue") || (l_function == "SettingsDialog::this.gdUtil.ChoiceValue")) do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :dialogs), :jm_label, [JR.call(this, :jm_text, [l_arg])])})
            end
            if (JR.call(l_function, :jm_contains, [".Swipe::"]) && String.ends_with?(l_function, "Average4Direction")) do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :objectSwipe), :jm_average, [false])})
            end
            if (JR.call(l_function, :jm_contains, [".Swipe::"]) && String.ends_with?(l_function, "Average8Direction")) do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :objectSwipe), :jm_average, [true])})
            end
            jswitch = l_function
            jstart = cond do
                jswitch == "" -> 0
                jswitch == "FileSystem.DesktopPath" or jswitch == "FileSystem::DesktopPath" or jswitch == "FileSystem::this.gdUtil.DesktopPath" -> 1
                jswitch == "FileSystem.DocumentsPath" or jswitch == "FileSystem::DocumentsPath" or jswitch == "FileSystem::this.gdUtil.DocumentsPath" -> 2
                jswitch == "FileSystem.PathDelimiter" or jswitch == "FileSystem::PathDelimiter" or jswitch == "FileSystem::this.gdUtil.PathDelimiter" -> 3
                jswitch == "LastPressedKey" -> 4
                jswitch == "Toolbar::SelectedTool" or jswitch == "Toolbar::this.gdUtil.SelectedTool" -> 5
                jswitch == "NewLine" -> 6
                jswitch == "GetArgumentAsString" -> 7
                jswitch == "VariableString" -> 8
                jswitch == "GlobalVariableString" -> 9
                jswitch == "Choose::RandomString" or jswitch == "Choose::this.gdUtil.RandomString" -> 10
                jswitch == "ArrayTools::Join" or jswitch == "ArrayTools::this.gdUtil.Join" -> 11
                jswitch == "SubStr" -> 12
                jswitch == "VoiceRecognition::RetrieveStatus" or jswitch == "VoiceRecognition::this.gdUtil.RetrieveStatus" -> 13
                jswitch == "VoiceRecognition::RetrieveError" or jswitch == "VoiceRecognition::this.gdUtil.RetrieveError" -> 14
                jswitch == "VoiceRecognition::RetrievetResultText" or jswitch == "VoiceRecognition::this.gdUtil.RetrievetResultText" -> 15
                jswitch == "Gamepads::this.gdUtil.GamepadType" -> 16
                jswitch == "Gamepads::this.gdUtil.LastButtonString" -> 17
                jswitch == "CommonUtils::this.gdUtil.ToLocaleString" -> 18
                jswitch == "TimeFormatter::ClipTime" or jswitch == "TimeFormatter::this.gdUtil.ClipTime" -> 19
                jswitch == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" -> 20
                jswitch == "PlayerAuthentication::this.gdUtil.Username" -> 21
                jswitch == "SwipeGesture::Layer" or jswitch == "SwipeGesture::this.gdUtil.Layer" -> 22
                jswitch == "LargeNumberToString" or jswitch == "ToString" -> 23
                jswitch == "PlayingCard::Color" or jswitch == "PlayingCard::this.gdUtil.Color" -> 24
                jswitch == "ColorConversion::HslToRgb" or jswitch == "ColorConversion::this.gdUtil.HslToRgb" -> 25
                jswitch == "ColorConversion::RgbMean" or jswitch == "ColorConversion::this.gdUtil.RgbMean" -> 26
                true -> 27
            end
            JR.jswitch(fn ->
                if jstart <= 0 do
                    throw({:jreturn, JR.call(this, :jm_text, [l_arg])})
                end
                if jstart <= 1 do
                    throw({:jreturn, JR.call(GDDirectories.jm_getInstance(), :jm_desktopPath, [])})
                end
                if jstart <= 2 do
                    throw({:jreturn, JR.call(GDDirectories.jm_getInstance(), :jm_documentsPath, [])})
                end
                if jstart <= 3 do
                    throw({:jreturn, JR.char_str(FileSystem.jm_PathDelimiter())})
                end
                if jstart <= 4 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_lastPressedKey, [])})
                end
                if jstart <= 5 do
                    throw({:jreturn, JR.get(JR.get(this, :state), :selectedTool)})
                end
                if jstart <= 6 do
                    throw({:jreturn, "\n"})
                end
                if jstart <= 7 do
                    throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [GDInstructionOperands.jm_unquote(l_arg), ""]))})
                end
                if jstart <= 8 do
                    throw({:jreturn, __MODULE__.jm_variableText(this, __MODULE__.jm_scope(this, l_arg), (if JR.call(l_arg, :jm_contains, ["["]), do: JR.call(this, :jm_structurePath, [l_arg]), else: GDInstructionOperands.jm_path(l_arg)))})
                end
                if jstart <= 9 do
                    JR.lset(f, :globalTextPath, (if (JR.call(l_arg, :jm_contains, ["]["]) || JR.call(l_arg, :jm_contains, ["."])), do: JR.call(this, :jm_structurePath, [l_arg]), else: GDInstructionOperands.jm_path(l_arg)))
                    if JR.call(JR.get(JR.get(this, :game), :implicitStructureStrings), :jm_containsKey, [JR.lget(f, :globalTextPath)]) do
                        throw({:jreturn, JR.call(JR.get(JR.get(this, :game), :implicitStructureStrings), :jm_get, [JR.lget(f, :globalTextPath)])})
                    end
                    throw({:jreturn, __MODULE__.jm_variableText(this, JR.get(this, :game), JR.lget(f, :globalTextPath))})
                end
                if jstart <= 10 do
                    throw({:jreturn, __MODULE__.jm_choose(this, l_arg)})
                end
                if jstart <= 11 do
                    JR.lset(f, :comma, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :source, String.trim(JR.substring(l_arg, 0, JR.lget(f, :comma))))
                    JR.lset(f, :values, JR.call(JR.get(this, :variables), :jm_get, [__MODULE__.jm_scope(this, JR.lget(f, :source)), GDInstructionOperands.jm_path(JR.lget(f, :source))]))
                    if !(JR.instance_of(JR.lget(f, :values), JArray)) do
                        throw({:jreturn, ""})
                    end
                    throw({:jreturn, String.jm_join(JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :comma) + 1))]), JR.lget(f, :values))})
                end
                if jstart <= 12 do
                    JR.lset(f, :end, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :split, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :end)), ","))
                    JR.lset(f, :original, JR.call(this, :jm_text, [JR.substring(l_arg, 0, JR.lget(f, :split))]))
                    JR.lset(f, :begin, min(JR.string_length(JR.lget(f, :original)), max(0, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :split) + 1), JR.lget(f, :end))]))))))
                    JR.lset(f, :length, max(0, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :end) + 1))])))))
                    throw({:jreturn, JR.substring(JR.lget(f, :original), JR.lget(f, :begin), JR.add(JR.lget(f, :begin), min(JR.lget(f, :length), JR.int32(JR.string_length(JR.lget(f, :original)) - JR.lget(f, :begin)))))})
                end
                if jstart <= 13 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_status, [])})
                end
                if jstart <= 14 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_error, [])})
                end
                if jstart <= 15 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_result, [])})
                end
                if jstart <= 16 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_gamepadType, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))])})
                end
                if jstart <= 17 do
                    JR.lset(f, :layoutComma, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_lastGamepadButton, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :layoutComma))]))), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :layoutComma) + 1))])])})
                end
                if jstart <= 18 do
                    throw({:jreturn, JR.call(NumberFormat.jm_getNumberInstance(), :jm_format, [JR.call(this, :jm_number, [l_arg])])})
                end
                if jstart <= 19 do
                    (
                        JR.lset(f, :seconds, max(0, JR.jround(JR.call(this, :jm_number, [l_arg]))))
                        JR.lset(f, :partial, JR.str(__MODULE__.jm_digits(this, rem(div(JR.lget(f, :seconds), 60), 60), 2)) <> ":" <> JR.str(__MODULE__.jm_digits(this, rem(JR.lget(f, :seconds), 60), 2)))
                        throw({:jreturn, (if (JR.lget(f, :seconds) < 3600), do: JR.lget(f, :partial), else: JR.str(__MODULE__.jm_digits(this, div(JR.lget(f, :seconds), 3600), 2)) <> ":" <> JR.str(JR.lget(f, :partial)))})
                    )
                end
                if jstart <= 20 do
                    JR.lset(f, :millis, Integer.mod(JR.d2l(((JR.call(this, :jm_number, [l_arg]) * 1000.0))), 86400000))
                    JR.lset(f, :clock, JR.str(__MODULE__.jm_digits(this, div(JR.lget(f, :millis), 3600000), 2)) <> ":" <> JR.str(__MODULE__.jm_digits(this, rem(div(JR.lget(f, :millis), 60000), 60), 2)) <> ":" <> JR.str(__MODULE__.jm_digits(this, rem(div(JR.lget(f, :millis), 1000), 60), 2)) <> "." <> JR.str(__MODULE__.jm_digits(this, rem(JR.lget(f, :millis), 1000), 3)))
                    throw({:jreturn, (if (JR.lget(f, :millis) < 3600000), do: JR.substring(JR.lget(f, :clock), 3), else: JR.lget(f, :clock))})
                end
                if jstart <= 21 do
                    throw({:jreturn, ""})
                end
                if jstart <= 22 do
                    throw({:jreturn, JR.get(JR.get(JR.get(this, :state), :swipe), :layer)})
                end
                if jstart <= 23 do
                    throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 24 do
                    throw({:jreturn, GDInstructionOperands.jm_cardColor(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 25 do
                    throw({:jreturn, __MODULE__.jm_hslToRgb(this, l_arg)})
                end
                if jstart <= 26 do
                    throw({:jreturn, __MODULE__.jm_rgbMean(this, l_arg)})
                end
                if jstart <= 27 do
                    if (String.ends_with?(l_function, ".VariableString") && (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, []))) do
                        JR.lset(f, :anyType, JR.get(JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]), :gdObject))
                        if (l_function == JR.str(JR.get(JR.lget(f, :anyType), :name)) <> ".VariableString") do
                            throw({:jreturn, __MODULE__.jm_variableText(this, JR.lget(f, :anyType), GDInstructionOperands.jm_path(l_arg))})
                        end
                    end
                    if String.ends_with?(l_function, ".AnimationName") do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - JR.string_length(".AnimationName"))), JR.get(this, :other)])
                        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                            throw({:jreturn, ""})
                        end
                        JR.lset(f, :anyType, JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject))
                        throw({:jreturn, JR.call(JR.lget(f, :anyType), :jm_getAnimationFromIndex, [JR.get(JR.lget(f, :anyType), :animation)])})
                    end
                    if String.ends_with?(l_function, ".ObjectName") do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - JR.string_length(".ObjectName"))), JR.get(this, :other)])
                        throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: "", else: JR.get(JR.get(JR.call(JR.get(this, :other), :jm_get, [0]), :gdObject), :name))})
                    end
                    if String.ends_with?(l_function, ".String") do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - JR.string_length(".String"))), JR.get(this, :other)])
                        throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: "", else: JR.call(JR.call(JR.get(this, :other), :jm_get, [0]), :jm_Text, []))})
                    end
                    if String.ends_with?(l_function, "GDGameLayer.Text") do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - JR.string_length("GDGameLayer.Text"))), JR.get(this, :other)])
                        throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: "", else: JR.call(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :jm_Text, []))})
                    end
                    if String.ends_with?(l_function, ".VariableString") do
                        throw({:jreturn, __MODULE__.jm_objectText(this, JR.substring(l_function, 0, JR.index_of(l_function, ?.)), l_arg)})
                    end
                    if (String.ends_with?(l_function, ".Animation::Name") || String.ends_with?(l_function, ".Animation::this.gdUtil.Name")) do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.index_of(l_function, ?.)), JR.get(this, :other)])
                        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                            throw({:jreturn, ""})
                        end
                        JR.lset(f, :animated, JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject))
                        throw({:jreturn, JR.call(JR.lget(f, :animated), :jm_getAnimationFromIndex, [JR.get(JR.lget(f, :animated), :animation)])})
                    end
                    if String.ends_with?(l_function, ".AnimationName") do
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - JR.string_length(".AnimationName"))), JR.get(this, :other)])
                        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                            throw({:jreturn, ""})
                        end
                        JR.lset(f, :anyType, JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject))
                        throw({:jreturn, JR.call(JR.lget(f, :anyType), :jm_getAnimationFromIndex, [JR.get(JR.lget(f, :anyType), :animation)])})
                    end
                    if String.ends_with?(l_function, ".ObjectName") do
                        if !JR.call(JR.get(JR.get(this, :state), :clickedObject), :jm_isEmpty, []) do
                            throw({:jreturn, JR.get(JR.get(this, :state), :clickedObject)})
                        end
                        JR.call(this, :jm_collect, [JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - 11)), JR.get(this, :other)])
                        throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: "", else: JR.get(JR.get(JR.call(JR.get(this, :other), :jm_get, [0]), :gdObject), :name))})
                    end
                    if String.ends_with?(l_function, ".Layer") do
                        JR.lset(f, :name, JR.substring(l_function, 0, JR.int32(JR.string_length(l_function) - 6)))
                        if JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [JR.lget(f, :name)]), GDGameLayer) do
                            throw({:jreturn, JR.get(JR.get((JR.call(JR.get(this, :arguments), :jm_get, [JR.lget(f, :name)])), :gdObject), :gdLayerName)})
                        end
                        if ((JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) && (JR.lget(f, :name) == JR.get(JR.get(JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]), :gdObject), :name))) do
                            throw({:jreturn, JR.get(JR.get(JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]), :gdObject), :gdLayerName)})
                        end
                        JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :other)])
                        throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: "", else: JR.get(JR.get(JR.call(JR.get(this, :other), :jm_get, [0]), :gdObject), :gdLayerName))})
                    end
                    throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(this, :jm_number, [l_expression]))})
                end
            end)
        end
        if JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_containsKey, [l_expression]) do
            throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_get, [l_expression]))})
        end
        if JR.call(JR.get(this, :arguments), :jm_containsKey, [l_expression]) do
            throw({:jreturn, GDInstructionOperands.jm_stringValue(JR.call(JR.get(this, :arguments), :jm_get, [l_expression]))})
        end
        JR.lset(f, :name, GDInstructionOperands.jm_path(l_expression))
        l_separator = JR.index_of(l_expression, ?.)
        if ((((l_separator > 0) && !String.starts_with?(l_expression, "this.")) && !String.starts_with?(l_expression, "globals.")) && !String.starts_with?(l_expression, "gameGlobals.")) do
            JR.call(this, :jm_collect, [JR.substring(l_expression, 0, l_separator), JR.get(this, :other)])
            if !JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                l_data = JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject)
                l_property = JR.substring(l_expression, JR.int32(l_separator + 1))
                l_arrayStart = JR.index_of(l_property, ?[)
                if (((l_arrayStart > 0) && String.ends_with?(l_property, "]")) && JR.call(JR.get(this, :variables), :jm_has, [l_data, JR.substring(l_property, 0, l_arrayStart)])) do
                    throw({:jreturn, __MODULE__.jm_variableText(this, l_data, l_property)})
                end
                if JR.call(JR.get(this, :variables), :jm_has, [l_data, l_property]) do
                    throw({:jreturn, __MODULE__.jm_variableText(this, l_data, l_property)})
                end
            end
        end
        l_bracket = JR.index_of(JR.lget(f, :name), ?[)
        if (((l_bracket > 0) && String.ends_with?(JR.lget(f, :name), "]")) && JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.substring(JR.lget(f, :name), 0, l_bracket)])) do
            throw({:jreturn, __MODULE__.jm_variableText(this, JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name))})
        end
        l_close = JR.index_of(JR.lget(f, :name), "].")
        if ((l_bracket > 0) && (l_close > l_bracket)) do
            l_index = JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(JR.lget(f, :name), JR.int32(l_bracket + 1), l_close)])))
            JR.lset(f, :field, JR.str(JR.substring(JR.lget(f, :name), 0, JR.int32(l_bracket + 1))) <> JR.str(l_index) <> JR.str(JR.substring(JR.lget(f, :name), l_close)))
            if JR.call(JR.get(JR.get(this, :state), :structureStrings), :jm_containsKey, [JR.lget(f, :field)]) do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :structureStrings), :jm_get, [JR.lget(f, :field)])})
            end
            l_childPath = JR.call(this, :jm_structurePath, [JR.lget(f, :field)])
            l_childOwner = __MODULE__.jm_scope(this, l_expression)
            if JR.call(JR.get(this, :variables), :jm_has, [l_childOwner, l_childPath]) do
                throw({:jreturn, __MODULE__.jm_variableText(this, l_childOwner, l_childPath)})
            end
        end
        l_scope = __MODULE__.jm_scope(this, l_expression)
        if JR.call(JR.get(this, :variables), :jm_has, [l_scope, JR.lget(f, :name)]) do
            throw({:jreturn, __MODULE__.jm_variableText(this, l_scope, JR.lget(f, :name))})
        end
        JR.lset(f, :field, JR.index_of(l_expression, ?.))
        if ((JR.lget(f, :field) > 0) && J.Character.jm_isJavaIdentifierStart(JR.char_at(l_expression, 0))) do
            throw({:jreturn, __MODULE__.jm_objectText(this, JR.substring(l_expression, 0, JR.lget(f, :field)), JR.substring(l_expression, JR.add(JR.lget(f, :field), 1)))})
        end
        throw({:jreturn, l_expression})
    end)
  end


  def jm_numericVariable(this, p_scope, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_scope == JR.get(this, :scene)) && JR.call(JR.get(JR.get(this, :state), :sliderNumbers), :jm_containsKey, [p_path])) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :sliderNumbers), :jm_get, [p_path])})
        end
        if !JR.call(JR.get(this, :variables), :jm_has, [p_scope, p_path]) do
            throw({:jreturn, 0.0})
        end
        l_value = JR.call(JR.get(this, :variables), :jm_get, [p_scope, p_path])
        if JR.instance_of(l_value, Number) do
            throw({:jreturn, JR.call((l_value), :jm_doubleValue, [])})
        end
        if JR.instance_of(l_value, J.Boolean) do
            throw({:jreturn, ((if JR.call(true, :jm_equals, [l_value]), do: 1, else: 0) * 1.0)})
        end
        l_literal = String.trim(JR.call(l_value, :jm_toString, []))
        if (l_literal == "") do
            throw({:jreturn, 0.0})
        end
        throw({:jreturn, String.to_float(String.trim(l_literal))})
    end)
  end


  def jm_behaviorValue(this, p_layer, p_function, p_argument) when (is_binary(p_function) or is_nil(p_function)) and (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_method = JR.call(p_function, :jm_replace, ["::this.gdUtil.", "::"])
        if JR.call(l_method, :jm_contains, [".PlayingCard::"]) do
            throw({:jreturn, GDInstructionOperands.jm_cardNumber(JR.call(this, :jm_cardId, [p_layer, "PlayingCard"]), JR.substring(l_method, JR.add(JR.call(l_method, :jm_lastIndexOf, ["::"]), 2)))})
        end
        if String.ends_with?(l_method, "::AimingAngle") do
            throw({:jreturn, JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [JR.substring(l_method, JR.add(JR.index_of(l_method, ?.), 1), JR.index_of(l_method, "::"))]), :jm_angle, [])})
        end
        if (String.ends_with?(l_method, ".PathPainter::IntersectionX") || String.ends_with?(l_method, ".PathPainter::IntersectionY")) do
            if JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_containsKey, [p_layer]) do
                l_path = JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_get, [p_layer])
                throw({:jreturn, (if String.ends_with?(l_method, "IntersectionX"), do: JR.get(l_path, :hitX), else: JR.get(l_path, :hitY))})
            end
            l_field = "__behavior.PathPainter.MarchingSquare" <> JR.str(JR.substring(l_method, JR.add(JR.index_of(l_method, "::"), 2)))
            if JR.call(JR.get(this, :variables), :jm_has, [JR.get(p_layer, :gdObject), l_field]) do
                throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(p_layer, :gdObject), l_field])})
            end
        end
        throw({:jexception, JR.exception("IllegalArgumentException", "Unknown behavior expression " <> JR.str(p_function))})
    end)
  end


  def jm_groupCenter(this, p_group, p_horizontal) when (is_binary(p_group) or is_nil(p_group)) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_layers = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [String.trim(p_group), l_layers])
        JR.lset(f, :min, J.Double.jstatic_POSITIVE_INFINITY())
        JR.lset(f, :max, J.Double.jstatic_NEGATIVE_INFINITY())
        JR.jforeach(l_layers, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.lset(f, :min, min(JR.lget(f, :min), GDInstructionOperands.jm_property(JR.get(JR.lget(f, :layer), :gdObject), (if p_horizontal, do: "BoundingBoxLeft", else: "BoundingBoxTop"))))
            JR.lset(f, :max, max(JR.lget(f, :max), GDInstructionOperands.jm_property(JR.get(JR.lget(f, :layer), :gdObject), (if p_horizontal, do: "BoundingBoxRight", else: "BoundingBoxBottom"))))
        end)
        throw({:jreturn, (if (JR.lget(f, :min) <= JR.lget(f, :max)), do: (((JR.lget(f, :min) + JR.lget(f, :max))) * 0.5), else: (0 * 1.0))})
    end)
  end


  def jm_betweenPositions(this, p_coordinates, p_distance) when (is_binary(p_coordinates) or is_nil(p_coordinates)) and is_boolean(p_distance) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_third = GDInstructionOperands.jm_operator(p_coordinates, ",")
        l_second = GDInstructionOperands.jm_operator(JR.substring(p_coordinates, 0, l_third), ",")
        l_first = GDInstructionOperands.jm_operator(JR.substring(p_coordinates, 0, l_second), ",")
        l_x1 = JR.call(this, :jm_number, [JR.substring(p_coordinates, 0, l_first)])
        l_y1 = JR.call(this, :jm_number, [JR.substring(p_coordinates, JR.int32(l_first + 1), l_second)])
        l_x2 = JR.call(this, :jm_number, [JR.substring(p_coordinates, JR.int32(l_second + 1), l_third)])
        l_y2 = JR.call(this, :jm_number, [JR.substring(p_coordinates, JR.int32(l_third + 1))])
        if p_distance do
            throw({:jreturn, JR.hypot((l_x2 - l_x1), (l_y2 - l_y1))})
        end
        throw({:jreturn, ((:math.atan2((l_y2 - l_y1), (l_x2 - l_x1))) * (180.0 / :math.pi()))})
    end)
  end


  def jm_number(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_expression = GDInstructionOperands.jm_term(p_value)
        if (l_expression == "") do
            throw({:jreturn, 0.0})
        end
        if ((l_expression == "gameTickTimeDelayHelper.startTime") || (l_expression == "this.gameTickTimeDelayHelper.startTime")) do
            throw({:jreturn, JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :startTime)})
        end
        try do
            throw({:jreturn, String.to_float(String.trim(l_expression))})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                        JR.lset(f, :notLiteral, jexception)
            nil
                    true -> throw({:jexception, jexception})
                end
        end
        JR.lset(f, :split, GDInstructionOperands.jm_operator(l_expression, "+-"))
        if (JR.lget(f, :split) < 0) do
            JR.lset(f, :split, GDInstructionOperands.jm_operator(l_expression, "*/"))
        end
        if (JR.lget(f, :split) > 0) do
            l_left = JR.call(this, :jm_number, [JR.substring(l_expression, 0, JR.lget(f, :split))])
            l_right = JR.call(this, :jm_number, [JR.substring(l_expression, JR.int32(JR.lget(f, :split) + 1))])
            jswitch = JR.char_at(l_expression, JR.lget(f, :split))
            cond do
                jswitch == ?+ ->
                    throw({:jreturn, (l_left + l_right)})
                jswitch == ?- ->
                    throw({:jreturn, (l_left - l_right)})
                jswitch == ?* ->
                    throw({:jreturn, (l_left * l_right)})
                true ->
                    throw({:jreturn, JR.fdiv(l_left, l_right)})
            end
        end
        if String.starts_with?(l_expression, "-") do
            throw({:jreturn, -JR.call(this, :jm_number, [JR.substring(l_expression, 1)])})
        end
        l_open = JR.index_of(l_expression, ?()
        if ((l_open >= 0) && String.ends_with?(l_expression, ")")) do
            l_function = JR.substring(l_expression, 0, l_open)
            l_arg = JR.substring(l_expression, JR.int32(l_open + 1), JR.int32(JR.string_length(l_expression) - 1))
            if JR.call(l_function, :jm_contains, [".Swipe::"]) do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :objectSwipe), :jm_measure, [l_function])})
            end
            if String.starts_with?(l_function, "SwipeGesture::") do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :swipe), :jm_value, [l_function, JR.call(JR.get(this, :state), :jm_sceneTime, [])])})
            end
            jswitch = l_function
            jstart = cond do
                jswitch == "Gamepads::GamepadCount" or jswitch == "Gamepads::this.gdUtil.GamepadCount" -> 0
                jswitch == "SpriteMultitouchJoystick::StickAngle" or jswitch == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" or jswitch == "SpriteMultitouchJoystick::StickForce" or jswitch == "SpriteMultitouchJoystick::this.gdUtil.StickForce" -> 1
                jswitch == "Gamepads::StickAngle" or jswitch == "Gamepads::this.gdUtil.StickAngle" or jswitch == "Gamepads::StickForce" or jswitch == "Gamepads::this.gdUtil.StickForce" -> 2
                jswitch == "Gamepads::LastButtonID" or jswitch == "Gamepads::this.gdUtil.LastButtonID" -> 3
                jswitch == "Gamepads::AxisValue" or jswitch == "Gamepads::this.gdUtil.AxisValue" -> 4
                jswitch == "SettingsDialog::NumberValue" or jswitch == "SettingsDialog::this.gdUtil.NumberValue" -> 5
                jswitch == "StrFind" -> 6
                jswitch == "StrLength" -> 7
                jswitch == "DistanceBetweenPositions" -> 8
                jswitch == "DeviceSensors::OrientationAlpha" or jswitch == "DeviceSensors::this.gdUtil.OrientationAlpha" -> 9
                jswitch == "DeviceSensors::OrientationBeta" or jswitch == "DeviceSensors::this.gdUtil.OrientationBeta" -> 10
                jswitch == "DeviceSensors::OrientationGamma" or jswitch == "DeviceSensors::this.gdUtil.OrientationGamma" -> 11
                jswitch == "SaveState::TimeSinceLastSave" or jswitch == "SaveState::this.gdUtil.TimeSinceLastSave" -> 12
                jswitch == "SaveState::TimeSinceLastLoad" or jswitch == "SaveState::this.gdUtil.TimeSinceLastLoad" -> 13
                jswitch == "ToRad" -> 14
                jswitch == "ToDeg" -> 15
                jswitch == "cos" -> 16
                jswitch == "sign" -> 17
                jswitch == "sin" -> 18
                jswitch == "atan2" -> 19
                jswitch == "AngleBetweenPositions" -> 20
                jswitch == "FindCenterOfObjects::CenterOfObjectsX" or jswitch == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" or jswitch == "FindCenterOfObjects::CenterOfObjectsY" or jswitch == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" -> 21
                jswitch == "DungeonGenerator::RoomID" or jswitch == "DungeonGenerator::this.gdUtil.RoomID" or jswitch == "DungeonGenerator::NeighborCount" or jswitch == "DungeonGenerator::this.gdUtil.NeighborCount" -> 22
                jswitch == "MinesweeperFunctions::NeighborCount" or jswitch == "MinesweeperFunctions::this.gdUtil.NeighborCount" -> 23
                jswitch == "Count" -> 24
                jswitch == "" or jswitch == "Variable" or jswitch == "VariableNumber" -> 25
                jswitch == "GlobalVariable" -> 26
                jswitch == "GetArgumentAsNumber" -> 27
                jswitch == "SceneWindowWidth" or jswitch == "CameraWidth" -> 28
                jswitch == "ScreenHeight" or jswitch == "SceneWindowHeight" or jswitch == "CameraHeight" -> 29
                jswitch == "MouseX" or jswitch == "CursorX" -> 30
                jswitch == "MouseY" or jswitch == "CursorY" -> 31
                jswitch == "min" or jswitch == "max" -> 32
                jswitch == "lerp" -> 33
                jswitch == "clamp" -> 34
                jswitch == "PinchGesture::CurrentCenterX" or jswitch == "PinchGesture::this.gdUtil.CurrentCenterX" -> 35
                jswitch == "PinchGesture::CurrentCenterY" or jswitch == "PinchGesture::this.gdUtil.CurrentCenterY" -> 36
                jswitch == "StartedTouchOrMouseCount" or jswitch == "StartedTouchCount" -> 37
                jswitch == "StartedTouchOrMouseId" or jswitch == "StartedTouchId" -> 38
                jswitch == "TouchX" or jswitch == "TouchY" -> 39
                jswitch == "ToNumber" -> 40
                jswitch == "sqrt" -> 41
                jswitch == "mod" -> 42
                jswitch == "pow" -> 43
                jswitch == "floor" -> 44
                jswitch == "ReadPixels::this.gdUtil.ReadPixelRed" or jswitch == "ReadPixels::this.gdUtil.ReadPixelGreen" or jswitch == "ReadPixels::this.gdUtil.ReadPixelBlue" or jswitch == "ReadPixels::this.gdUtil.ReadPixelAlpha" or jswitch == "ReadPixels::ReadPixelRed" or jswitch == "ReadPixels::ReadPixelGreen" or jswitch == "ReadPixels::ReadPixelBlue" or jswitch == "ReadPixels::ReadPixelAlpha" -> 45
                jswitch == "roundTo" -> 46
                jswitch == "round" -> 47
                jswitch == "ceil" -> 48
                jswitch == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" or jswitch == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" or jswitch == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" or jswitch == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" -> 49
                jswitch == "PlayingCard::Value" or jswitch == "PlayingCard::this.gdUtil.Value" or jswitch == "PlayingCard::SuiteId" or jswitch == "PlayingCard::this.gdUtil.SuiteId" -> 50
                jswitch == "PlayingCard::Count" or jswitch == "PlayingCard::this.gdUtil.Count" -> 51
                jswitch == "RectangleMovement::DistanceToClosestEdge" or jswitch == "RectangleMovement::this.gdUtil.DistanceToClosestEdge" -> 52
                jswitch == "PlayingCard::MaxValue" or jswitch == "PlayingCard::this.gdUtil.MaxValue" -> 53
                jswitch == "CurvedMovement::PathEndX" or jswitch == "CurvedMovement::PathEndY" or jswitch == "CurvedMovement::this.gdUtil.PathEndX" or jswitch == "CurvedMovement::this.gdUtil.PathEndY" -> 54
                jswitch == "XFromAngleAndDistance" or jswitch == "YFromAngleAndDistance" -> 55
                jswitch == "Choose::RandomNumber" or jswitch == "Choose::this.gdUtil.RandomNumber" -> 56
                jswitch == "RandomWithStep" -> 57
                jswitch == "Noise::Seed" or jswitch == "Noise::this.gdUtil.Seed" -> 58
                jswitch == "Noise::Simplex2" or jswitch == "Noise::this.gdUtil.Simplex2" -> 59
                jswitch == "Noise::Noise2d" or jswitch == "Noise::this.gdUtil.Noise2d" -> 60
                jswitch == "ExtendedMath::Map" or jswitch == "ExtendedMath::this.gdUtil.Map" -> 61
                jswitch == "RandomFloat" -> 62
                jswitch == "RandomFloatInRange" -> 63
                jswitch == "RandomInRange" -> 64
                jswitch == "Random" -> 65
                jswitch == "DialogueTree::OptionsCount" or jswitch == "DialogueTree::this.gdUtil.OptionsCount" -> 66
                jswitch == "AngleDifference" -> 67
                jswitch == "exp" -> 68
                jswitch == "abs" -> 69
                jswitch == "MousePointerLock::MovementX" or jswitch == "MousePointerLock::this.gdUtil.MovementX" or jswitch == "MousePointerLock::MovementY" or jswitch == "MousePointerLock::this.gdUtil.MovementY" -> 70
                jswitch == "MousePointerLock::TouchSpeedFactor" or jswitch == "MousePointerLock::this.gdUtil.TouchSpeedFactor" -> 71
                jswitch == "MousePointerLock::TouchX" or jswitch == "MousePointerLock::this.gdUtil.TouchX" or jswitch == "MousePointerLock::TouchY" or jswitch == "MousePointerLock::this.gdUtil.TouchY" -> 72
                jswitch == "WithThreeJS::this.gdUtil.CameraAngle" -> 73
                jswitch == "TimerElapsedTime" -> 74
                jswitch == "Raycaster3D::IntersectionX" or jswitch == "Raycaster3D::this.gdUtil.IntersectionX" -> 75
                jswitch == "Raycaster3D::IntersectionY" or jswitch == "Raycaster3D::this.gdUtil.IntersectionY" -> 76
                jswitch == "ColorConversion::Hue" or jswitch == "ColorConversion::this.gdUtil.Hue" -> 77
                jswitch == "ColorConversion::Saturation" or jswitch == "ColorConversion::this.gdUtil.Saturation" -> 78
                jswitch == "ColorConversion::Lightness" or jswitch == "ColorConversion::this.gdUtil.Lightness" -> 79
                jswitch == "LinkTools::CostSum" or jswitch == "LinkTools::this.gdUtil.CostSum" -> 80
                jswitch == "FPS::FPS" or jswitch == "FPS::PreciseFPS" -> 81
                jswitch == "TimeDelta" -> 82
                jswitch == "SoundChannelVolume" or jswitch == "MusicChannelVolume" -> 83
                jswitch == "MusicChannelPlayingOffset" -> 84
                jswitch == "TimeFromStart" -> 85
                jswitch == "TimeScale" -> 86
                jswitch == "LayerTimeScale" -> 87
                jswitch == "Time" -> 88
                jswitch == "CameraZoom" -> 89
                jswitch == "CameraX" or jswitch == "CameraCenterX" -> 90
                jswitch == "CameraY" or jswitch == "CameraCenterY" -> 91
                jswitch == "CameraRotation" or jswitch == "VueRotation" or jswitch == "CameraAngle" -> 92
                jswitch == "CameraBorderLeft" -> 93
                jswitch == "CameraBorderTop" -> 94
                jswitch == "CameraBorderRight" -> 95
                jswitch == "CameraBorderBottom" -> 96
                jswitch == "ArrayTools::IndexOf" or jswitch == "ArrayTools::this.gdUtil.IndexOf" -> 97
                jswitch == "Inventory::Count" or jswitch == "Inventories::ItemCount" or jswitch == "Inventories::this.gdUtil.ItemCount" or jswitch == "Inventories::ItemCapacity" or jswitch == "Inventories::this.gdUtil.ItemCapacity" -> 98
                jswitch == "SceneInstancesCount" -> 99
                jswitch == "PickedInstancesCount" -> 100
                jswitch == "VariableChildCount" -> 101
                jswitch == "GlobalVariableChildCount" -> 102
                true -> 103
            end
            JR.jswitch(fn ->
                if jstart <= 0 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_gamepadCount, []) * 1.0)})
                end
                if jstart <= 1 do
                    (
                        JR.lset(f, :separator, GDInstructionOperands.jm_operator(l_arg, ","))
                        if (JR.lget(f, :separator) < 0) do
                            throw({:jreturn, 0.0})
                        end
                        throw({:jreturn, JR.call(JR.get(this, :state), :jm_touchStick, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :separator))]))), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :separator) + 1))]), String.ends_with?(l_function, "StickAngle")])})
                    )
                end
                if jstart <= 2 do
                    (
                        JR.lset(f, :stickComma, GDInstructionOperands.jm_operator(l_arg, ","))
                        throw({:jreturn, JR.call(JR.get(this, :state), :jm_stick, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :stickComma))]))), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :stickComma) + 1))]), String.ends_with?(l_function, "StickAngle")])})
                    )
                end
                if jstart <= 3 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_lastButtonId, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))]) * 1.0)})
                end
                if jstart <= 4 do
                    (
                        JR.lset(f, :lastComma, GDInstructionOperands.jm_operator(l_arg, ","))
                        JR.lset(f, :firstComma, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :lastComma)), ","))
                        throw({:jreturn, (JR.call(JR.get(this, :state), :jm_axisValue, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :firstComma))]))), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :firstComma) + 1), JR.lget(f, :lastComma))]), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :lastComma) + 1))])]) * 1.0)})
                    )
                end
                if jstart <= 5 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :dialogs), :jm_number, [JR.call(this, :jm_text, [l_arg])])})
                end
                if jstart <= 6 do
                    (
                        JR.lset(f, :separator, GDInstructionOperands.jm_operator(l_arg, ","))
                        if (JR.lget(f, :separator) < 0) do
                            throw({:jreturn, (-1 * 1.0)})
                        end
                        JR.lset(f, :searched, JR.call(this, :jm_text, [JR.substring(l_arg, 0, JR.lget(f, :separator))]))
                        throw({:jreturn, JR.index_of(JR.lget(f, :searched), JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :separator) + 1))]))})
                    )
                end
                if jstart <= 7 do
                    throw({:jreturn, (JR.string_length(JR.call(this, :jm_text, [l_arg])) * 1.0)})
                end
                if jstart <= 8 do
                    throw({:jreturn, __MODULE__.jm_betweenPositions(this, l_arg, true)})
                end
                if jstart <= 9 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_orientationAlpha, [])})
                end
                if jstart <= 10 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_orientationBeta, [])})
                end
                if jstart <= 11 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_orientationGamma, [])})
                end
                if jstart <= 12 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :saves), :jm_elapsed, [true, JR.call(JR.get(this, :state), :jm_sceneTime, [])])})
                end
                if jstart <= 13 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :saves), :jm_elapsed, [false, JR.call(JR.get(this, :state), :jm_sceneTime, [])])})
                end
                if jstart <= 14 do
                    throw({:jreturn, ((JR.call(this, :jm_number, [l_arg])) * (:math.pi() / 180.0))})
                end
                if jstart <= 15 do
                    throw({:jreturn, ((JR.call(this, :jm_number, [l_arg])) * (180.0 / :math.pi()))})
                end
                if jstart <= 16 do
                    throw({:jreturn, :math.cos(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 17 do
                    throw({:jreturn, JR.signum(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 18 do
                    throw({:jreturn, :math.sin(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 19 do
                    JR.lset(f, :axes, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, :math.atan2(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :axes))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :axes) + 1))]))})
                end
                if jstart <= 20 do
                    throw({:jreturn, __MODULE__.jm_betweenPositions(this, l_arg, false)})
                end
                if jstart <= 21 do
                    (
                        JR.call(this, :jm_collect, [GDInstructionOperands.jm_path(l_arg), JR.get(this, :other)])
                        JR.lset(f, :horizontal, String.ends_with?(l_function, "X"))
                        JR.lset(f, :min, J.Integer.jstatic_MAX_VALUE())
                        JR.lset(f, :max, J.Integer.jstatic_MIN_VALUE())
                        JR.jforeach(JR.get(this, :other), fn jitem -> JR.lset(f, :item, jitem) end, fn ->
                            if !JR.call(JR.lget(f, :item), :jm_isDestroyed, []) do
                                JR.lset(f, :min, min(JR.lget(f, :min), (if JR.lget(f, :horizontal), do: JR.call(JR.lget(f, :item), :jm_getXP, []), else: JR.call(JR.lget(f, :item), :jm_getYP, []))))
                                JR.lset(f, :max, max(JR.lget(f, :max), (if JR.lget(f, :horizontal), do: JR.call(JR.lget(f, :item), :jm_getX2, []), else: JR.call(JR.lget(f, :item), :jm_getY2, []))))
                            end
                        end)
                        if (JR.lget(f, :max) < JR.lget(f, :min)) do
                            throw({:jreturn, (((if JR.lget(f, :horizontal), do: JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [""]) + div(JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), 2)), else: JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [""]) + div(JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []), 2)))) * 1.0)})
                        end
                        throw({:jreturn, ((((JR.lget(f, :max) * 1.0) + (JR.lget(f, :min) * 1.0))) / 2.0)})
                    )
                end
                if jstart <= 22 do
                    JR.call(this, :jm_collect, [GDInstructionOperands.jm_path(l_arg), JR.get(this, :other)])
                    throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: (0 * 1.0), else: JR.call(this, :jm_numericVariable, [JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject), (if String.ends_with?(l_function, "RoomID"), do: "__DungeonGenerator.RoomID", else: "__DungeonGenerator.Neighbors")]))})
                end
                if jstart <= 23 do
                    JR.call(this, :jm_collect, [GDInstructionOperands.jm_path(l_arg), JR.get(this, :other)])
                    throw({:jreturn, (if JR.call(JR.get(this, :other), :jm_isEmpty, []), do: (0 * 1.0), else: JR.call(this, :jm_numericVariable, [JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject), GDInstructionOperands.jstatic_GRID_NEIGHBORS()]))})
                end
                if jstart <= 24 do
                    throw({:jreturn, (JR.call(this, :jm_countInstances, [GDInstructionOperands.jm_path(l_arg), true]) * 1.0)})
                end
                if jstart <= 25 do
                    if (((JR.call(l_arg, :jm_contains, ["]["]) || JR.call(l_arg, :jm_contains, ["]."])) || JR.call(l_arg, :jm_contains, [".VariableString("])) || JR.call(l_arg, :jm_contains, ["[\""])) do
                        throw({:jreturn, JR.call(this, :jm_numericVariable, [__MODULE__.jm_scope(this, l_arg), JR.call(this, :jm_structurePath, [l_arg])])})
                    end
                    throw({:jreturn, JR.call(this, :jm_number, [l_arg])})
                end
                if jstart <= 26 do
                    throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(this, :game), GDInstructionOperands.jm_path(l_arg)])})
                end
                if jstart <= 27 do
                    (
                        JR.lset(f, :argument, String.trim(JR.call(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [GDInstructionOperands.jm_unquote(l_arg), 0]), :jm_toString, [])))
                        throw({:jreturn, (if (JR.lget(f, :argument) == ""), do: 0.0, else: String.to_float(String.trim(JR.lget(f, :argument))))})
                    )
                end
                if jstart <= 28 do
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []) * 1.0)})
                end
                if jstart <= 29 do
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []) * 1.0)})
                end
                if jstart <= 30 do
                    JR.lset(f, :centerX, ((JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []) * 1.0) / 2.0))
                    JR.lset(f, :mouseLayerX, __MODULE__.jm_cameraLayer(this, l_arg))
                    throw({:jreturn, (((JR.call(JR.get(this, :state), :jm_projectedOrigin, [JR.lget(f, :mouseLayerX), true]) * 1.0) + JR.lget(f, :centerX)) + JR.fdiv((((JR.call(JR.get(this, :util), :jm_MouseX, []) * 1.0) - JR.lget(f, :centerX))), JR.call(JR.get(this, :state), :jm_cameraZoom, [JR.lget(f, :mouseLayerX)])))})
                end
                if jstart <= 31 do
                    JR.lset(f, :centerY, ((JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []) * 1.0) / 2.0))
                    JR.lset(f, :mouseLayerY, __MODULE__.jm_cameraLayer(this, l_arg))
                    throw({:jreturn, (((JR.call(JR.get(this, :state), :jm_projectedOrigin, [JR.lget(f, :mouseLayerY), false]) * 1.0) + JR.lget(f, :centerY)) + JR.fdiv((((JR.call(JR.get(this, :util), :jm_MouseY, []) * 1.0) - JR.lget(f, :centerY))), JR.call(JR.get(this, :state), :jm_cameraZoom, [JR.lget(f, :mouseLayerY)])))})
                end
                if jstart <= 32 do
                    JR.lset(f, :divider, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :lhs, JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :divider))]))
                    JR.lset(f, :rhs, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :divider) + 1))]))
                    throw({:jreturn, (if ("min" == l_function), do: min(JR.lget(f, :lhs), JR.lget(f, :rhs)), else: max(JR.lget(f, :lhs), JR.lget(f, :rhs)))})
                end
                if jstart <= 33 do
                    JR.lset(f, :weight, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :boundary, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :weight)), ","))
                    JR.lset(f, :from, JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :boundary))]))
                    throw({:jreturn, (JR.lget(f, :from) + (((JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :boundary) + 1), JR.lget(f, :weight))]) - JR.lget(f, :from))) * JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :weight) + 1))])))})
                end
                if jstart <= 34 do
                    JR.lset(f, :last, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :first, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :last)), ","))
                    throw({:jreturn, max(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :first) + 1), JR.lget(f, :last))]), min(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :last) + 1))]), JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :first))])))})
                end
                if jstart <= 35 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_pinchCenter, [true, JR.call(this, :jm_text, [l_arg])])})
                end
                if jstart <= 36 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_pinchCenter, [false, JR.call(this, :jm_text, [l_arg])])})
                end
                if jstart <= 37 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_startedTouches, []) * 1.0)})
                end
                if jstart <= 38 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_startedId, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))]) * 1.0)})
                end
                if jstart <= 39 do
                    JR.lset(f, :idExpression, l_arg)
                    JR.lset(f, :touchSeparator, GDInstructionOperands.jm_operator(JR.lget(f, :idExpression), ","))
                    JR.jwhile(fn -> (JR.lget(f, :touchSeparator) >= 0) end, fn ->
                        JR.lset(f, :idExpression, JR.substring(JR.lget(f, :idExpression), 0, JR.lget(f, :touchSeparator)))
                        JR.lset(f, :touchSeparator, GDInstructionOperands.jm_operator(JR.lget(f, :idExpression), ","))
                    end)
                    JR.lset(f, :touchId, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.lget(f, :idExpression)]))))
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.lget(f, :touchId), ("TouchX" == l_function)]) * 1.0)})
                end
                if jstart <= 40 do
                    try do
                        throw({:jreturn, String.to_float(String.trim(JR.call(this, :jm_text, [l_arg])))})
                    catch
                        jkind, jreason ->
                            jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                            cond do
                                JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                                    JR.lset(f, :invalid, jexception)
                        throw({:jreturn, 0.0})
                                true -> throw({:jexception, jexception})
                            end
                    end
                end
                if jstart <= 41 do
                    throw({:jreturn, :math.sqrt(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 42 do
                    JR.lset(f, :moduloComma, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :divisor, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :moduloComma) + 1))]))
                    throw({:jreturn, (if (JR.lget(f, :divisor) == 0.0), do: (0 * 1.0), else: JR.jrem(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :moduloComma))]), JR.lget(f, :divisor)))})
                end
                if jstart <= 43 do
                    JR.lset(f, :powerComma, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, :math.pow(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :powerComma))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :powerComma) + 1))]))})
                end
                if jstart <= 44 do
                    throw({:jreturn, :math.floor(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 45 do
                    JR.lset(f, :pixelComma, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :px, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :pixelComma))]))))
                    JR.lset(f, :py, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :pixelComma) + 1))]))))
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_channel, [l_function, JR.lget(f, :px), JR.lget(f, :py)])})
                end
                if jstart <= 46 do
                    JR.lset(f, :roundSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :precision, :math.pow(10, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :roundSeparator) + 1))])))
                    throw({:jreturn, JR.fdiv(:math.floor(((JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :roundSeparator))]) * JR.lget(f, :precision)) + 0.5)), JR.lget(f, :precision))})
                end
                if jstart <= 47 do
                    throw({:jreturn, :math.floor((JR.call(this, :jm_number, [l_arg]) + 0.5))})
                end
                if jstart <= 48 do
                    throw({:jreturn, :math.ceil(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 49 do
                    throw({:jreturn, __MODULE__.jm_groupCenter(this, l_arg, String.ends_with?(l_function, "X"))})
                end
                if jstart <= 50 do
                    throw({:jreturn, GDInstructionOperands.jm_cardNumber(JR.call(this, :jm_number, [l_arg]), JR.call(JR.substring(l_function, JR.add(JR.call(l_function, :jm_lastIndexOf, ["::"]), 2)), :jm_replace, ["this.gdUtil.", ""]))})
                end
                if jstart <= 51 do
                    throw({:jreturn, (JR.int32(GDInstructionOperands.jstatic_RANKS_PER_SUIT() * GDInstructionOperands.jstatic_SUITS()) * 1.0)})
                end
                if jstart <= 52 do
                    (
                        JR.lset(f, :edgeSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                        if (JR.lget(f, :edgeSeparator) < 0) do
                            throw({:jreturn, 0.0})
                        end
                        __MODULE__.jm_rectangleObjects(this, String.trim(JR.substring(l_arg, 0, JR.lget(f, :edgeSeparator))))
                        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                            throw({:jreturn, 0.0})
                        end
                        JR.lset(f, :center, JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]))
                        __MODULE__.jm_rectangleObjects(this, String.trim(JR.substring(l_arg, JR.int32(JR.lget(f, :edgeSeparator) + 1))))
                        if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                            throw({:jreturn, 0.0})
                        end
                        throw({:jreturn, GDInstructionOperands.jm_distanceToClosestEdge(JR.lget(f, :center), JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]))})
                    )
                end
                if jstart <= 53 do
                    throw({:jreturn, (JR.int32(GDInstructionOperands.jstatic_RANKS_PER_SUIT() - 1) * 1.0)})
                end
                if jstart <= 54 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :curves), :jm_endpoint, [JR.call(this, :jm_text, [l_arg]), String.ends_with?(l_function, "X")])})
                end
                if jstart <= 55 do
                    (
                        JR.lset(f, :splitAt, GDInstructionOperands.jm_operator(l_arg, ","))
                        if (JR.lget(f, :splitAt) < 0) do
                            throw({:jexception, JR.exception("IllegalArgumentException", "Expected angle and distance")})
                        end
                        JR.lset(f, :radians, ((JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :splitAt))])) * (:math.pi() / 180.0)))
                        JR.lset(f, :distance, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :splitAt) + 1))]))
                        throw({:jreturn, (JR.lget(f, :distance) * ((if String.starts_with?(l_function, "X"), do: :math.cos(JR.lget(f, :radians)), else: :math.sin(JR.lget(f, :radians)))))})
                    )
                end
                if jstart <= 56 do
                    throw({:jreturn, GDInstructionOperands.jm_parseChoice(__MODULE__.jm_choose(this, l_arg))})
                end
                if jstart <= 57 do
                    JR.lset(f, :stepSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                    JR.lset(f, :limitSeparator, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :stepSeparator)), ","))
                    throw({:jreturn, JR.call(JR.get(this, :util), :jm_RandomWithStep, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :limitSeparator))]))), JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :limitSeparator) + 1), JR.lget(f, :stepSeparator))]))), JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :stepSeparator) + 1))])))])})
                end
                if jstart <= 58 do
                    throw({:jreturn, (JR.call(JR.get(JR.get(this, :state), :noise), :jm_seed, []) * 1.0)})
                end
                if jstart <= 59 do
                    (
                        JR.lset(f, :noiseSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                        throw({:jreturn, JR.call(JR.get(this, :state), :jm_noise2d, ["", JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :noiseSeparator))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :noiseSeparator) + 1))])])})
                    )
                end
                if jstart <= 60 do
                    (
                        JR.lset(f, :noiseSecondComma, GDInstructionOperands.jm_operator(l_arg, ","))
                        JR.lset(f, :noiseFirstComma, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :noiseSecondComma)), ","))
                        JR.lset(f, :generator, JR.call(this, :jm_text, [JR.substring(l_arg, 0, JR.lget(f, :noiseFirstComma))]))
                        throw({:jreturn, JR.call(JR.get(this, :state), :jm_noise2d, [JR.lget(f, :generator), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :noiseFirstComma) + 1), JR.lget(f, :noiseSecondComma))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :noiseSecondComma) + 1))])])})
                    )
                end
                if jstart <= 61 do
                    (
                        JR.lset(f, :numbers, JR.anew(5, 0.0, "D"))
                        JR.lset(f, :end, JR.string_length(l_arg))
                        (jloop_n130241 = fn jloop_n130241, l_index ->
                          if (l_index >= 0) do
                            JR.lset(f, :start, GDInstructionOperands.jm_operator(JR.substring(l_arg, 0, JR.lget(f, :end)), ","))
                            JR.aset(JR.lget(f, :numbers), l_index, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :start) + 1), JR.lget(f, :end))]))
                            JR.lset(f, :end, JR.lget(f, :start))
                            jloop_n130241.(jloop_n130241, JR.int32(l_index - 1))
                          end
                        end
                        jloop_n130241.(jloop_n130241, 4))
                        if (JR.aget(JR.lget(f, :numbers), 2) == JR.aget(JR.lget(f, :numbers), 1)) do
                            throw({:jreturn, JR.aget(JR.lget(f, :numbers), 3)})
                        end
                        throw({:jreturn, (JR.aget(JR.lget(f, :numbers), 3) + JR.fdiv((((JR.aget(JR.lget(f, :numbers), 0) - JR.aget(JR.lget(f, :numbers), 1))) * ((JR.aget(JR.lget(f, :numbers), 4) - JR.aget(JR.lget(f, :numbers), 3)))), ((JR.aget(JR.lget(f, :numbers), 2) - JR.aget(JR.lget(f, :numbers), 1)))))})
                    )
                end
                if jstart <= 62 do
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_RandomFloat, [JR.call(this, :jm_number, [l_arg])]) * 1.0)})
                end
                if jstart <= 63 do
                    JR.lset(f, :floatComma, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_RandomFloatInRange, [JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :floatComma))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :floatComma) + 1))])]) * 1.0)})
                end
                if jstart <= 64 do
                    JR.lset(f, :comma, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_RandomInRange, [JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :comma))]))), JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :comma) + 1))])))]) * 1.0)})
                end
                if jstart <= 65 do
                    throw({:jreturn, JR.call(JR.get(this, :util), :jm_Random, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))])})
                end
                if jstart <= 66 do
                    throw({:jreturn, (JR.call(JR.get(JR.get(this, :state), :dialogue), :jm_optionCount, []) * 1.0)})
                end
                if jstart <= 67 do
                    JR.lset(f, :angleSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                    throw({:jreturn, JR.ieee_remainder((JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :angleSeparator))]) - JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :angleSeparator) + 1))])), 360.0)})
                end
                if jstart <= 68 do
                    throw({:jreturn, :math.exp(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 69 do
                    throw({:jreturn, abs(JR.call(this, :jm_number, [l_arg]))})
                end
                if jstart <= 70 do
                    JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_hover, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])
                    throw({:jreturn, (if String.ends_with?(l_function, "MovementX"), do: JR.get(JR.get(JR.get(this, :state), :relativePointer), :dx), else: JR.get(JR.get(JR.get(this, :state), :relativePointer), :dy))})
                end
                if jstart <= 71 do
                    throw({:jreturn, JR.get(JR.get(JR.get(this, :state), :relativePointer), :touchSpeed)})
                end
                if jstart <= 72 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg]))), String.ends_with?(l_function, "TouchX")]) * 1.0)})
                end
                if jstart <= 73 do
                    JR.lset(f, :axis, JR.call(this, :jm_text, [l_arg]))
                    if ("X" == JR.lget(f, :axis)) do
                        throw({:jreturn, -JR.ieee_remainder(JR.get(JR.get(this, :state), :cameraPitch), 360)})
                    end
                    if ("Y" == JR.lget(f, :axis)) do
                        throw({:jreturn, JR.ieee_remainder(JR.get(JR.get(this, :state), :cameraYaw), 360)})
                    end
                    throw({:jexception, JR.exception("UnsupportedOperationException", "Camera axis " <> JR.str(JR.lget(f, :axis)))})
                end
                if jstart <= 74 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_timerSeconds, [JR.call(this, :jm_text, [l_arg])])})
                end
                if jstart <= 75 do
                    throw({:jreturn, JR.get(JR.get(this, :state), :intersectionX)})
                end
                if jstart <= 76 do
                    throw({:jreturn, JR.get(JR.get(this, :state), :intersectionY)})
                end
                if jstart <= 77 do
                    throw({:jreturn, (JR.get(Hsl.jnew(GDInstruction.jm_tintColor(JR.call(this, :jm_text, [l_arg]))), :hue) * 360.0)})
                end
                if jstart <= 78 do
                    throw({:jreturn, (JR.get(Hsl.jnew(GDInstruction.jm_tintColor(JR.call(this, :jm_text, [l_arg]))), :saturation) * 100.0)})
                end
                if jstart <= 79 do
                    throw({:jreturn, (JR.get(Hsl.jnew(GDInstruction.jm_tintColor(JR.call(this, :jm_text, [l_arg]))), :lightness) * 100.0)})
                end
                if jstart <= 80 do
                    JR.call(this, :jm_collect, [String.trim(l_arg), JR.get(this, :other)])
                    if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                        throw({:jreturn, 0.0})
                    end
                    throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject), GDLinkedGrid.jstatic_DISTANCE()])})
                end
                if jstart <= 81 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_frameRate, [])})
                end
                if jstart <= 82 do
                    throw({:jreturn, JR.call(JR.get(this, :util), :jm_TimeDelta, [])})
                end
                if jstart <= 83 do
                    (
                        JR.lset(f, :volumeChannel, JR.call(((if ("SoundChannelVolume" == l_function), do: JR.get(JR.get(this, :game), :soundChannels), else: JR.get(JR.get(this, :game), :musicChannels))), :jm_get, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))]))
                        throw({:jreturn, (if (JR.lget(f, :volumeChannel) == nil), do: (0 * 1.0), else: ((JR.get(JR.lget(f, :volumeChannel), :volume) * 1.0) + JR.get(JR.lget(f, :volumeChannel), :volumeFraction)))})
                    )
                end
                if jstart <= 84 do
                    JR.lset(f, :music, JR.call(JR.get(JR.get(this, :game), :musicChannels), :jm_get, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))]))
                    throw({:jreturn, (if (JR.lget(f, :music) == nil), do: 0, else: (JR.call(JR.get(JR.lget(f, :music), :player), :jm_getMediaTime, []) / 1000000.0))})
                end
                if jstart <= 85 do
                    throw({:jreturn, ((JR.call(JR.get(this, :state), :jm_sceneTime, []) * 1.0) * 0.001)})
                end
                if jstart <= 86 do
                    throw({:jreturn, JR.get(JR.get(this, :state), :timeScale)})
                end
                if jstart <= 87 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :layerTimeScale), :jm_getOrDefault, [JR.call(this, :jm_text, [l_arg]), 1.0])})
                end
                if jstart <= 88 do
                    throw({:jreturn, (JR.call(JR.get(this, :util), :jm_Time, [JR.call(this, :jm_text, [l_arg])]) * 1.0)})
                end
                if jstart <= 89 do
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_cameraZoom, [__MODULE__.jm_cameraLayer(this, l_arg)])})
                end
                if jstart <= 90 do
                    throw({:jreturn, ((JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_cameraLayer(this, l_arg)]) * 1.0) + ((JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []) * 1.0) / 2.0))})
                end
                if jstart <= 91 do
                    throw({:jreturn, ((JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_cameraLayer(this, l_arg)]) * 1.0) + ((JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []) * 1.0) / 2.0))})
                end
                if jstart <= 92 do
                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_getOrDefault, [__MODULE__.jm_cameraLayer(this, l_arg), 0.0])})
                end
                if jstart <= 93 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_cameraLayer(this, l_arg)]) * 1.0)})
                end
                if jstart <= 94 do
                    throw({:jreturn, (JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_cameraLayer(this, l_arg)]) * 1.0)})
                end
                if jstart <= 95 do
                    throw({:jreturn, (JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_cameraLayer(this, l_arg)]) + JR.call(JR.get(this, :util), :jm_SceneWindowWidth, [])) * 1.0)})
                end
                if jstart <= 96 do
                    throw({:jreturn, (JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_cameraLayer(this, l_arg)]) + JR.call(JR.get(this, :util), :jm_SceneWindowHeight, [])) * 1.0)})
                end
                if jstart <= 97 do
                    JR.lset(f, :splitAt, GDInstructionOperands.jm_operator(l_arg, ","))
                    if (JR.lget(f, :splitAt) < 0) do
                        throw({:jreturn, (-1 * 1.0)})
                    end
                    JR.lset(f, :sourceName, GDInstructionOperands.jm_path(String.trim(JR.substring(l_arg, 0, JR.lget(f, :splitAt)))))
                    JR.lset(f, :items, JR.call(JR.get(this, :variables), :jm_get, [__MODULE__.jm_scope(this, JR.lget(f, :sourceName)), JR.lget(f, :sourceName)]))
                    if !JR.call(JR.class_name(JR.lget(f, :items)), :jm_isArray, []) do
                        throw({:jreturn, (-1 * 1.0)})
                    end
                    JR.lset(f, :sought, JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :splitAt) + 1))]))
                    (jloop_n134919 = fn jloop_n134919, l_at ->
                      if (l_at < Array.jm_getLength(JR.lget(f, :items))) do
                        JR.lset(f, :item, Array.jm_get(JR.lget(f, :items), l_at))
                        if (JR.instance_of(JR.lget(f, :item), Number) && (JR.call((JR.lget(f, :item)), :jm_doubleValue, []) == JR.lget(f, :sought))) do
                            throw({:jreturn, (l_at * 1.0)})
                        end
                        jloop_n134919.(jloop_n134919, JR.int32(l_at + 1))
                      end
                    end
                    jloop_n134919.(jloop_n134919, 0))
                    throw({:jreturn, (-1 * 1.0)})
                end
                if jstart <= 98 do
                    JR.lset(f, :separator, GDInstructionOperands.jm_operator(l_arg, ","))
                    if (JR.lget(f, :separator) < 0) do
                        throw({:jreturn, 0.0})
                    end
                    JR.lset(f, :inventoryName, JR.call(this, :jm_text, [JR.substring(l_arg, 0, JR.lget(f, :separator))]))
                    JR.lset(f, :itemName, JR.call(this, :jm_text, [JR.substring(l_arg, JR.int32(JR.lget(f, :separator) + 1))]))
                    if (JR.lget(f, :itemName) == "") do
                        throw({:jreturn, 0.0})
                    end
                    throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(this, :scene), "Inventories." <> JR.str(JR.lget(f, :inventoryName)) <> "." <> JR.str(JR.lget(f, :itemName)) <> JR.str(((if String.ends_with?(l_function, "ItemCapacity"), do: ".Capacity", else: ".Count")))])})
                end
                if jstart <= 99 do
                    throw({:jreturn, (JR.call(this, :jm_countInstances, [GDInstructionOperands.jm_path(l_arg), false]) * 1.0)})
                end
                if jstart <= 100 do
                    throw({:jreturn, (JR.call(this, :jm_countInstances, [GDInstructionOperands.jm_path(l_arg), true]) * 1.0)})
                end
                if jstart <= 101 do
                    throw({:jreturn, (JR.call(JR.get(this, :variables), :jm_count, [__MODULE__.jm_scope(this, l_arg), (if JR.call(l_arg, :jm_contains, ["]["]), do: JR.call(this, :jm_structurePath, [l_arg]), else: GDInstructionOperands.jm_path(l_arg))]) * 1.0)})
                end
                if jstart <= 102 do
                    throw({:jreturn, (JR.call(JR.get(this, :variables), :jm_count, [JR.get(this, :game), GDInstructionOperands.jm_path(l_arg)]) * 1.0)})
                end
                if jstart <= 103 do
                    JR.lset(f, :dot, JR.index_of(l_function, ?.))
                    if (JR.lget(f, :dot) > 0) do
                        JR.lset(f, :name, JR.substring(l_function, 0, JR.lget(f, :dot)))
                        JR.lset(f, :method, JR.substring(l_function, JR.int32(JR.lget(f, :dot) + 1)))
                        JR.lset(f, :layer, nil)
                        if ((JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) && (JR.lget(f, :name) == JR.get(JR.get(JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]), :gdObject), :name))) do
                            JR.lset(f, :layer, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]))
                        else
                            JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :other)])
                            if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                                throw({:jreturn, 0.0})
                            end
                            JR.lset(f, :layer, JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]))
                        end
                        JR.lset(f, :behaviorSeparator, JR.index_of(JR.lget(f, :method), "::"))
                        if (JR.get(JR.lget(f, :layer), :dialogueBox) != GDDialogueBox.jstatic_EMPTY()) do
                            if (JR.lget(f, :method) == "LineCount") do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :dialogueBox), :jm_lineCount, []) * 1.0)})
                            end
                            if (JR.lget(f, :method) == "CurrentLineIndex") do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :dialogueBox), :jm_lineIndex, []) * 1.0)})
                            end
                        end
                        if ((JR.get(JR.lget(f, :layer), :weaponHud) != GDWeaponHud.jstatic_EMPTY()) && (JR.lget(f, :method) == "ActiveSlot")) do
                            throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :weaponHud), :jm_selected, [])})
                        end
                        if String.starts_with?(JR.lget(f, :method), "FireBullet::") do
                            JR.lset(f, :stat, GDInstructionOperands.jm_term(JR.substring(JR.lget(f, :method), JR.string_length("FireBullet::"))))
                            if (JR.lget(f, :stat) == "ReloadTimeLeft") do
                                throw({:jreturn, max(0, (JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), "__behavior.FireBullet.ReloadDuration"]) - JR.call(JR.get(this, :state), :jm_readObjectTimer, [JR.lget(f, :layer), "__FireBullet.ReloadingTimer"])))})
                            end
                            if ((((JR.lget(f, :stat) == "ShotsPerReload") || (JR.lget(f, :stat) == "ShotsBeforeNextReload")) || (JR.lget(f, :stat) == "AmmoQuantity")) || (JR.lget(f, :stat) == "ReloadDuration")) do
                                throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), "__behavior.FireBullet." <> JR.str(JR.lget(f, :stat))])})
                            end
                        end
                        if (JR.get(JR.lget(f, :layer), :upgradePicker) != GDUpgradePicker.jstatic_EMPTY()) do
                            if ((JR.lget(f, :method) == "RerollCount") || (JR.lget(f, :method) == "this.gdUtil.RerollCount")) do
                                throw({:jreturn, (JR.get(JR.get(JR.lget(f, :layer), :upgradePicker), :rerolls) * 1.0)})
                            end
                            if ((JR.lget(f, :method) == "CardCount") || (JR.lget(f, :method) == "this.gdUtil.CardCount")) do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :upgradePicker), :jm_count, []) * 1.0)})
                            end
                        end
                        if String.starts_with?(JR.lget(f, :method), "PlayingCard::") do
                            throw({:jreturn, JR.call(this, :jm_behaviorValue, [JR.lget(f, :layer), l_function, l_arg])})
                        end
                        if (((JR.lget(f, :behaviorSeparator) > 0) && String.ends_with?(JR.lget(f, :method), "Id")) && (l_arg == "")) do
                            JR.lset(f, :behavior, JR.substring(JR.lget(f, :method), 0, JR.int32(JR.lget(f, :behaviorSeparator) + 2)))
                            JR.lset(f, :property, GDInstructionOperands.jm_term(JR.substring(JR.lget(f, :method), JR.int32(JR.lget(f, :behaviorSeparator) + 2))))
                            throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), JR.str(JR.lget(f, :behavior)) <> JR.str(JR.lget(f, :property))])})
                        end
                        if ((JR.lget(f, :method) == "TweenBehavior::Progress") || (JR.lget(f, :method) == "TweenBehavior::this.gdUtil.Progress")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :tweens), :jm_progress, [JR.lget(f, :layer), JR.call(this, :jm_text, [l_arg]), JR.call(JR.get(this, :state), :jm_sceneTime, [])])})
                        end
                        if ((("JoystickAngle" == JR.lget(f, :method)) || ("JoystickForce" == JR.lget(f, :method))) || ("StickAngle" == JR.lget(f, :method))) do
                            throw({:jreturn, JR.call(JR.get(this, :state), :jm_joystick, [JR.lget(f, :layer), !("JoystickForce" == JR.lget(f, :method))])})
                        end
                        if (("StickForce" == JR.lget(f, :method)) && JR.instance_of(JR.get(JR.lget(f, :layer), :gdObject), SoftJoystickInterface)) do
                            throw({:jreturn, JR.call(JR.get(this, :state), :jm_joystick, [JR.lget(f, :layer), false])})
                        end
                        if ((JR.lget(f, :method) == "PlatformerObject::MaxSpeed") || (JR.lget(f, :method) == "PlatformerObject::this.gdUtil.MaxSpeed")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maximumSpeed, [JR.lget(f, :layer)])})
                        end
                        if String.starts_with?(JR.lget(f, :method), "PlatformerObject::") do
                            JR.lset(f, :setting, JR.call(JR.substring(JR.lget(f, :method), JR.int32(JR.lget(f, :behaviorSeparator) + 2)), :jm_replace, ["this.gdUtil.", ""]))
                            jswitch = JR.lget(f, :setting)
                            cond do
                                jswitch == "Gravity" ->
                                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_gravity, [JR.lget(f, :layer)])})
                                jswitch == "MaxFallingSpeed" ->
                                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maxFall, [JR.lget(f, :layer)])})
                                jswitch == "JumpSustainTime" ->
                                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_sustain, [JR.lget(f, :layer)])})
                                jswitch == "JumpSpeed" ->
                                    throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumpSpeed, [JR.lget(f, :layer)])})
                                true -> nil
                            end
                        end
                        if String.starts_with?(JR.lget(f, :method), "PlatformerEvaluator::") do
                            JR.lset(f, :measurement, JR.call(JR.substring(JR.lget(f, :method), JR.int32(JR.lget(f, :behaviorSeparator) + 2)), :jm_replace, ["this.gdUtil.", ""]))
                            JR.lset(f, :jumpSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                            if ((JR.lget(f, :measurement) == "JumpPeakY") || (JR.lget(f, :measurement) == "JumpPeakTime")) do
                                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_evaluateJump, [JR.lget(f, :layer), JR.lget(f, :measurement), 0, JR.call(this, :jm_number, [l_arg])])})
                            end
                            if ((JR.lget(f, :jumpSeparator) >= 0) && ((((JR.lget(f, :measurement) == "JumpY") || (JR.lget(f, :measurement) == "JumpUpTime")) || (JR.lget(f, :measurement) == "JumpDownTime")))) do
                                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_evaluateJump, [JR.lget(f, :layer), JR.lget(f, :measurement), JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :jumpSeparator))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :jumpSeparator) + 1))])])})
                            end
                        end
                        if (String.ends_with?(JR.lget(f, :method), "::CurrentSpeed") || String.ends_with?(JR.lget(f, :method), "::this.gdUtil.CurrentSpeed")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_horizontalSpeed, [JR.lget(f, :layer)])})
                        end
                        if (String.starts_with?(JR.lget(f, :method), "Physics2::") || String.starts_with?(JR.lget(f, :method), "Physics2Behavior::")) do
                            JR.lset(f, :property, JR.call(JR.substring(JR.lget(f, :method), JR.add(JR.index_of(JR.lget(f, :method), "::"), 2)), :jm_replace, ["this.gdUtil.", ""]))
                            if (JR.lget(f, :property) == "TimeScale") do
                                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_timeScale, [])})
                            end
                            if (JR.call(JR.lget(f, :property), :jm_contains, ["Joint"]) && !(JR.lget(f, :property) == "JointReactionForce")) do
                                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_jointValue, [JR.lget(f, :property), JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))])})
                            end
                            if (JR.lget(f, :property) == "Mass") do
                                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_mass, [JR.lget(f, :layer)])})
                            end
                            if (JR.lget(f, :property) == "MassCenterX") do
                                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_massCenter, [JR.lget(f, :layer), true])})
                            end
                            if (JR.lget(f, :property) == "MassCenterY") do
                                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_massCenter, [JR.lget(f, :layer), false])})
                            end
                            if (JR.lget(f, :property) == "LinearVelocityAngle") do
                                if !JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_ready, []) do
                                    throw({:jreturn, 0.0})
                                end
                                throw({:jreturn, ((:math.atan2(JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [JR.lget(f, :layer), false]), JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [JR.lget(f, :layer), true]))) * (180.0 / :math.pi()))})
                            end
                            if ((JR.lget(f, :property) == "LinearVelocity") || (JR.lget(f, :property) == "LinearVelocityLength")) do
                                if !JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_ready, []) do
                                    throw({:jreturn, 0.0})
                                end
                                throw({:jreturn, JR.hypot(JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [JR.lget(f, :layer), true]), JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [JR.lget(f, :layer), false]))})
                            end
                            if ((JR.lget(f, :property) == "LinearVelocityX") || (JR.lget(f, :property) == "LinearVelocityY")) do
                                if JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_ready, []) do
                                    throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [JR.lget(f, :layer), String.ends_with?(JR.lget(f, :property), "X")])})
                                end
                            end
                        end
                        if (String.ends_with?(JR.lget(f, :method), "::JointReactionForce") || String.ends_with?(JR.lget(f, :method), "::this.gdUtil.JointReactionForce")) do
                            throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_reactionForce, [JR.int32(JR.d2i(JR.call(this, :jm_number, [l_arg])))])})
                        end
                        if String.starts_with?(JR.lget(f, :method), "RectangleMovement::") do
                            throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :rectanglePath), :jm_value, [JR.call(JR.substring(JR.lget(f, :method), JR.add(JR.call(JR.lget(f, :method), :jm_lastIndexOf, [?:]), 1)), :jm_replace, ["this.gdUtil.", ""])])})
                        end
                        if (String.starts_with?(JR.lget(f, :method), "SpeedPathMovement::") && String.ends_with?(JR.lget(f, :method), "MovementAngle")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :curves), :jm_angle, [JR.lget(f, :layer)])})
                        end
                        if (String.starts_with?(JR.lget(f, :method), "SpeedPathMovement::") && String.ends_with?(JR.lget(f, :method), "Speed")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :curves), :jm_speed, [JR.lget(f, :layer)])})
                        end
                        if (("TopDownMovement::Angle" == JR.lget(f, :method)) || ("TopDownMovement::this.gdUtil.Angle" == JR.lget(f, :method))) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_angle, [JR.lget(f, :layer)])})
                        end
                        if ((JR.lget(f, :method) == "Territory::Completion") || (JR.lget(f, :method) == "Territory::this.gdUtil.Completion")) do
                            throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :field), :jm_completion, []) * 1.0)})
                        end
                        if String.starts_with?(JR.lget(f, :method), "MarchingSquaresBehavior::") do
                            JR.lset(f, :fieldMethod, GDInstructionOperands.jm_term(JR.substring(JR.lget(f, :method), JR.add(JR.index_of(JR.lget(f, :method), "::"), 2))))
                            if ("CellWidth" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :field), :jm_cellWidth, [])})
                            end
                            if ("CellHeight" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :field), :jm_cellHeight, [])})
                            end
                            if ("ContourThreshold" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :field), :jm_threshold, [])})
                            end
                            if ("DimensionX" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :field), :jm_columns, []) * 1.0)})
                            end
                            if ("DimensionY" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :field), :jm_rows, []) * 1.0)})
                            end
                            if (("AreaLeft" == JR.lget(f, :fieldMethod)) || ("AreaTop" == JR.lget(f, :fieldMethod))) do
                                throw({:jreturn, 0.0})
                            end
                            if ("AreaRight" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :field), :jm_width, []) * 1.0)})
                            end
                            if ("AreaBottom" == JR.lget(f, :fieldMethod)) do
                                throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :field), :jm_height, []) * 1.0)})
                            end
                            if ((("NormalX" == JR.lget(f, :fieldMethod)) || ("NormalY" == JR.lget(f, :fieldMethod))) || ("NormalZ" == JR.lget(f, :fieldMethod))) do
                                JR.lset(f, :normalSeparator, GDInstructionOperands.jm_operator(l_arg, ","))
                                throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :field), :jm_normal, [JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :normalSeparator))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :normalSeparator) + 1))]), JR.int32(JR.char_at(JR.lget(f, :fieldMethod), 6) - ?X)])})
                            end
                            if ("FieldValue" == JR.lget(f, :fieldMethod)) do
                                JR.lset(f, :pointComma, GDInstructionOperands.jm_operator(l_arg, ","))
                                throw({:jreturn, JR.call(JR.get(JR.lget(f, :layer), :field), :jm_valueAt, [JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :pointComma))]), JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :pointComma) + 1))])])})
                            end
                        end
                        if ((JR.call(JR.lget(f, :method), :jm_contains, ["::"]) && !String.starts_with?(JR.lget(f, :method), "DraggableSliderControl::")) && !String.starts_with?(JR.lget(f, :method), "Physics2::this.gdUtil.LinearVelocity")) do
                            throw({:jreturn, JR.call(this, :jm_behaviorValue, [JR.lget(f, :layer), l_function, l_arg])})
                        end
                        if ((JR.lget(f, :method) == "Charges") || (JR.lget(f, :method) == "this.gdUtil.Charges")) do
                            throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :abilities), :jm_charges, [JR.call(this, :jm_text, [l_arg])]) * 1.0)})
                        end
                        if (JR.lget(f, :method) == "ForceLength") do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_speed, [JR.lget(f, :layer)])})
                        end
                        if ((JR.lget(f, :method) == "ForceX") || (JR.lget(f, :method) == "ForceY")) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_component, [JR.lget(f, :layer), (JR.lget(f, :method) == "ForceX"), JR.call(JR.get(this, :state), :jm_frameIndex, [])])})
                        end
                        if (JR.lget(f, :method) == "ForceAngle") do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_angle, [JR.lget(f, :layer)])})
                        end
                        if (JR.lget(f, :method) == "ObjectTimerElapsedTime") do
                            throw({:jreturn, JR.call(JR.get(this, :state), :jm_readObjectTimer, [JR.lget(f, :layer), JR.call(this, :jm_text, [l_arg])])})
                        end
                        if (JR.lget(f, :method) == "AngleToObject") do
                            JR.call(this, :jm_collect, [String.trim(l_arg), JR.get(this, :other)])
                            if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                                throw({:jreturn, 0.0})
                            end
                            JR.lset(f, :center, JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject))
                            throw({:jreturn, ((:math.atan2(JR.int32(JR.call(JR.lget(f, :center), :jm_CenterY, []) - JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterY, [])), JR.int32(JR.call(JR.lget(f, :center), :jm_CenterX, []) - JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterX, [])))) * (180.0 / :math.pi()))})
                        end
                        if (JR.lget(f, :method) == "AngleToPosition") do
                            JR.lset(f, :angleSeparatorForPoint, GDInstructionOperands.jm_operator(l_arg, ","))
                            throw({:jreturn, ((:math.atan2((JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :angleSeparatorForPoint) + 1))]) - (JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterY, []) * 1.0)), (JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :angleSeparatorForPoint))]) - (JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterX, []) * 1.0)))) * (180.0 / :math.pi()))})
                        end
                        if (JR.lget(f, :method) == "VariableChildCount") do
                            throw({:jreturn, (JR.call(JR.get(this, :variables), :jm_count, [JR.get(JR.lget(f, :layer), :gdObject), GDInstructionOperands.jm_path(l_arg)]) * 1.0)})
                        end
                        if (JR.lget(f, :method) == "Sprite") do
                            throw({:jreturn, JR.call(JR.call(JR.lget(f, :layer), :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])})
                        end
                        if (JR.lget(f, :method) == "XOffset") do
                            throw({:jreturn, JR.get(JR.lget(f, :layer), :textureOffsetX)})
                        end
                        if (JR.lget(f, :method) == "YOffset") do
                            throw({:jreturn, JR.get(JR.lget(f, :layer), :textureOffsetY)})
                        end
                        if (JR.lget(f, :method) == "ClaimedReward") do
                            throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), "ClaimedAmount"])})
                        end
                        if (JR.lget(f, :method) == "ActiveSlot") do
                            throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), "ActiveSlotNum"])})
                        end
                        if (JR.lget(f, :method) == "Variable") do
                            throw({:jreturn, JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :layer), :gdObject), l_arg])})
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityX" == JR.lget(f, :method)) do
                            throw({:jreturn, (JR.call(JR.lget(f, :layer), :jm_isMovingX, []) * 1.0)})
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityY" == JR.lget(f, :method)) do
                            throw({:jreturn, (JR.call(JR.lget(f, :layer), :jm_isMovingY, []) * 1.0)})
                        end
                        if ("DistanceToPosition" == JR.lget(f, :method)) do
                            JR.lset(f, :distanceComma, GDInstructionOperands.jm_operator(l_arg, ","))
                            throw({:jreturn, JR.hypot((JR.call(this, :jm_number, [JR.substring(l_arg, 0, JR.lget(f, :distanceComma))]) - (JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterX, []) * 1.0)), (JR.call(this, :jm_number, [JR.substring(l_arg, JR.int32(JR.lget(f, :distanceComma) + 1))]) - (JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterY, []) * 1.0)))})
                        end
                        if ("Distance" == JR.lget(f, :method)) do
                            JR.call(this, :jm_collect, [l_arg, JR.get(this, :other)])
                            if JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                                throw({:jreturn, 0.0})
                            end
                            JR.lset(f, :target, JR.get(JR.call(JR.get(this, :other), :jm_get, [0]), :gdObject))
                            throw({:jreturn, JR.hypot(JR.int32(JR.call(JR.lget(f, :target), :jm_CenterX, []) - JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterX, [])), JR.int32(JR.call(JR.lget(f, :target), :jm_CenterY, []) - JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_CenterY, [])))})
                        end
                        if ("ChosenLevel" == JR.lget(f, :method)) do
                            throw({:jreturn, (JR.get(JR.get(JR.lget(f, :layer), :selector), :chosen) * 1.0)})
                        end
                        if ("ItemLevel" == JR.lget(f, :method)) do
                            throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :shop), :jm_level, [JR.call(this, :jm_text, [l_arg])]) * 1.0)})
                        end
                        if ("Money" == JR.lget(f, :method)) do
                            throw({:jreturn, (JR.call(JR.get(JR.lget(f, :layer), :shop), :jm_money, [JR.call(this, :jm_text, [l_arg])]) * 1.0)})
                        end
                        if (("Scale::Value" == JR.lget(f, :method)) || ("Scale::this.gdUtil.Value" == JR.lget(f, :method))) do
                            throw({:jreturn, JR.get(JR.get(JR.lget(f, :layer), :gdObject), :scaleX)})
                        end
                        if (("Value" == JR.lget(f, :method)) || ("this.gdUtil.Value" == JR.lget(f, :method))) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :panelControls), :jm_get, [JR.lget(f, :layer)])})
                        end
                        if (("DraggableSliderControl::this.gdUtil.Value" == JR.lget(f, :method)) || ("DraggableSliderControl::Value" == JR.lget(f, :method))) do
                            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :sliderValues), :jm_getOrDefault, [JR.lget(f, :layer), 0.0])})
                        end
                        if ((((("PointX" == JR.lget(f, :method)) || ("PointY" == JR.lget(f, :method)))) && JR.call(JR.get(this, :state), :jm_hasPhysics, [])) && JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_hasAnchor, [JR.lget(f, :layer), GDInstructionOperands.jm_path(GDInstructionOperands.jm_unquote(l_arg))])) do
                            throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_anchorValue, [JR.lget(f, :layer), GDInstructionOperands.jm_path(GDInstructionOperands.jm_unquote(l_arg)), ("PointX" == JR.lget(f, :method))])})
                        end
                        if (("PointX" == JR.lget(f, :method)) || ("PointY" == JR.lget(f, :method))) do
                            JR.lset(f, :horizontal, ("PointX" == JR.lget(f, :method)))
                            JR.lset(f, :point, GDInstructionOperands.jm_path(GDInstructionOperands.jm_unquote(l_arg)))
                            if (JR.call(JR.get(this, :state), :jm_hasOffsetOrigin, [JR.get(JR.lget(f, :layer), :gdObject), JR.lget(f, :point)]) && !JR.call(JR.get(JR.get(this, :state), :platforms), :jm_usesLayerBounds, [JR.lget(f, :layer)])) do
                                throw({:jreturn, (JR.call(JR.get(this, :state), :jm_spriteWorldPoint, [JR.get(JR.lget(f, :layer), :gdObject), JR.lget(f, :point), JR.lget(f, :horizontal)]) * 1.0)})
                            end
                            JR.lset(f, :coordinate, JR.call(JR.get(this, :state), :jm_pointOffset, [JR.lget(f, :layer), JR.lget(f, :point), (if JR.lget(f, :horizontal), do: 0, else: 1), (if JR.lget(f, :horizontal), do: JR.get(this, :pointOffsetX), else: JR.get(this, :pointOffsetY))]))
                            JR.lset(f, :scale, JR.f32((if JR.lget(f, :horizontal), do: JR.get(JR.get(JR.lget(f, :layer), :gdObject), :scaleX), else: JR.get(JR.get(JR.lget(f, :layer), :gdObject), :scaleY))))
                            JR.lset(f, :offset, JR.jround((abs(JR.lget(f, :scale)) * JR.lget(f, :coordinate))))
                            JR.lset(f, :dimension, (if JR.lget(f, :horizontal), do: JR.get(JR.get(JR.lget(f, :layer), :gdObject), :width), else: JR.get(JR.get(JR.lget(f, :layer), :gdObject), :height)))
                            throw({:jreturn, JR.add(((if JR.lget(f, :horizontal), do: JR.call(JR.lget(f, :layer), :jm_getXP, []), else: JR.call(JR.lget(f, :layer), :jm_getYP, []))), ((if (JR.lget(f, :scale) < 0.0), do: JR.int32(JR.lget(f, :dimension) - JR.lget(f, :offset)), else: JR.lget(f, :offset))))})
                        end
                        throw({:jreturn, JR.call(this, :jm_expressionProperty, [JR.get(JR.lget(f, :layer), :gdObject), JR.lget(f, :method)])})
                    end
                end
            end)
            throw({:jexception, JR.exception("IllegalArgumentException", "Unsupported numeric expression " <> JR.str(l_expression))})
        end
        if JR.call(JR.get(this, :arguments), :jm_containsKey, [l_expression]) do
            throw({:jreturn, String.to_float(String.trim(JR.call(JR.call(JR.get(this, :arguments), :jm_get, [l_expression]), :jm_toString, [])))})
        end
        if JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_containsKey, [l_expression]) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_get, [l_expression])})
        end
        l_arrayStart = JR.index_of(l_expression, ?[)
        l_arrayEnd = JR.index_of(l_expression, "].")
        if (((l_arrayStart > 0) && (l_arrayEnd > l_arrayStart)) && !JR.call(JR.get(JR.get(this, :state), :structureStrings), :jm_isEmpty, [])) do
            l_arrayName = GDInstructionOperands.jm_path(JR.substring(l_expression, 0, l_arrayStart))
            JR.lset(f, :item, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_expression, JR.int32(l_arrayStart + 1), l_arrayEnd)]))))
            l_key = JR.str(l_arrayName) <> JR.char_str(?[) <> JR.str(JR.lget(f, :item)) <> JR.str(JR.substring(l_expression, l_arrayEnd))
            if JR.call(JR.get(JR.get(this, :state), :structureStrings), :jm_containsKey, [l_key]) do
                l_valueText = JR.call(JR.get(JR.get(this, :state), :structureStrings), :jm_get, [l_key])
                throw({:jreturn, (if (l_valueText == ""), do: 0, else: String.to_float(String.trim(l_valueText)))})
            end
        end
        JR.lset(f, :dot, JR.index_of(l_expression, ?.))
        if ((JR.lget(f, :dot) > 0) && !String.starts_with?(l_expression, "this.")) do
            JR.call(this, :jm_collect, [JR.substring(l_expression, 0, JR.lget(f, :dot)), JR.get(this, :other)])
            if !JR.call(JR.get(this, :other), :jm_isEmpty, []) do
                l_owner = JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :other)]), :gdObject)
                l_path = JR.substring(l_expression, JR.int32(JR.lget(f, :dot) + 1))
                l_bracket = JR.index_of(l_path, ?[)
                if ((l_bracket > 0) && String.ends_with?(l_path, "]")) do
                    l_fieldName = JR.substring(l_path, 0, l_bracket)
                    if !JR.call(JR.get(this, :variables), :jm_has, [l_owner, l_fieldName]) do
                        throw({:jreturn, 0.0})
                    end
                    l_array = JR.call(JR.get(this, :variables), :jm_get, [l_owner, l_fieldName])
                    JR.lset(f, :index, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_path, JR.int32(l_bracket + 1), JR.int32(JR.string_length(l_path) - 1))]))))
                    if ((!JR.call(JR.class_name(l_array), :jm_isArray, []) || (JR.lget(f, :index) < 0)) || (JR.lget(f, :index) >= Array.jm_getLength(l_array))) do
                        throw({:jreturn, 0.0})
                    end
                    throw({:jreturn, String.to_float(String.trim(JR.call(Array.jm_get(l_array, JR.lget(f, :index)), :jm_toString, [])))})
                end
                throw({:jreturn, JR.call(this, :jm_numericVariable, [l_owner, l_path])})
            end
        end
        l_bracketStart = JR.index_of(l_expression, ?[)
        if ((l_bracketStart > 0) && String.ends_with?(l_expression, "]")) do
            l_container = JR.substring(l_expression, 0, l_bracketStart)
            l_parent = __MODULE__.jm_scope(this, l_container)
            l_field = GDInstructionOperands.jm_path(l_container)
            if !JR.call(JR.get(this, :variables), :jm_has, [l_parent, l_field]) do
                throw({:jreturn, 0.0})
            end
            l_values = JR.call(JR.get(this, :variables), :jm_get, [l_parent, l_field])
            if (!JR.call(JR.class_name(l_values), :jm_isArray, []) && JR.call(JR.substring(l_expression, l_bracketStart), :jm_contains, ["."])) do
                throw({:jreturn, JR.call(this, :jm_numericVariable, [l_parent, JR.call(this, :jm_structurePath, [l_expression])])})
            end
            l_nested = JR.index_of(l_expression, "][")
            if ((l_nested > 0) && JR.instance_of(l_values, JArray)) do
                l_row = JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_expression, JR.int32(l_bracketStart + 1), l_nested)])))
                l_col = JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_expression, JR.int32(l_nested + 2), JR.int32(JR.string_length(l_expression) - 1))])))
                l_rows = l_values
                if ((((l_row < 0) || (l_row >= JR.alength(l_rows))) || (l_col < 0)) || (l_col >= JR.alength(JR.aget(l_rows, l_row)))) do
                    throw({:jreturn, 0.0})
                end
                throw({:jreturn, String.to_float(String.trim(JR.aget(JR.aget(l_rows, l_row), l_col)))})
            end
            JR.lset(f, :index, JR.int32(JR.d2i(JR.call(this, :jm_number, [JR.substring(l_expression, JR.int32(l_bracketStart + 1), JR.int32(JR.string_length(l_expression) - 1))]))))
            if ((!JR.call(JR.class_name(l_values), :jm_isArray, []) || (JR.lget(f, :index) < 0)) || (JR.lget(f, :index) >= Array.jm_getLength(l_values))) do
                throw({:jreturn, 0.0})
            end
            l_entry = Array.jm_get(l_values, JR.lget(f, :index))
            if (l_entry == nil) do
                throw({:jreturn, 0.0})
            end
            if JR.instance_of(l_entry, Number) do
                throw({:jreturn, JR.call((l_entry), :jm_doubleValue, [])})
            end
            throw({:jreturn, String.to_float(String.trim(JR.call(l_entry, :jm_toString, [])))})
        end
        throw({:jreturn, JR.call(this, :jm_numericVariable, [__MODULE__.jm_scope(this, l_expression), GDInstructionOperands.jm_path(l_expression)])})
    end)
  end
end


