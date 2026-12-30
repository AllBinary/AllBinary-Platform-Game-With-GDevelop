# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDExtensionExpression

defmodule GDExtensionExpression_Frame do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDInstructionOperands
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_repetitions), do: String
  def jparam_type(:jm_indexedPath), do: String
  def jparam_type(:jm_layers), do: String
  def jparam_type(:jm_snapshot), do: String
  def jparam_type(:jm_childKeys), do: String
  def jparam_type(:jm_firstStep), do: String
  def jparam_type(:jm_truth), do: String
  def jparam_type(:jm_target), do: String
  def jparam_type(:jm_fieldPath), do: String
  def jparam_type(:jm_hasBehaviorField), do: String
  def jparam_type(:jm_behaviorField), do: String
  def jparam_type(:jm_text), do: String
  def jparam_type(:jm_property), do: String
  def jparam_type(:jm_number), do: String
  def jparam_type(:jm_color), do: String
  def jparam_type(:jm_setResult), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :groups, nil)
    JR.put(this, :factories, nil)
    JR.put(this, :iterationCount, 0)
    JR.put(this, :result, 0.0)
    JR.put(this, :returned, nil)
    JR.put(this, :hasReturn, false)
    JR.put(this, :receiverDeleted, false)
    JR.put(this, :registry, nil)
    JR.put(this, :extension, nil)
    JR.put(this, :behaviorType, nil)
    JR.put(this, :opacity, 0)
    JR.put(this, :outlineOpacity, 0)
    JR.put(this, :outlineWidth, 0)
    JR.put(this, :fillColor, nil)
    JR.put(this, :outlineColor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :groups, J.HashMap.jnew())
        JR.rput(this, :factories, J.HashMap.jnew())
        
        
        JR.rput(this, :returned, 0)
        
        
        
        JR.rput(this, :extension, "")
        JR.rput(this, :behaviorType, "")
        JR.put(this, :opacity, 255)
        JR.put(this, :outlineOpacity, 255)
        
        JR.rput(this, :fillColor, "255;255;255")
        JR.rput(this, :outlineColor, "0;0;0")
    nil
  end


  def jm_canContinue(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.preinc(this, :iterationCount, 1, :int32) > 1000000) do
            throw({:jexception, JR.exception("IllegalStateException", "Extension loop did not finish")})
        end
        throw({:jreturn, true})
    end)
  end


  def jm_repetitions(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    _ = this
    max(0, JR.int32(JR.d2i(__MODULE__.jm_number(this, p_expression))))
  end

  def jm_repetitions(this, a1), do: JR.scall(GDInstructionOperands, :jm_repetitions, [this, a1])


  def jm_indexedPath(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :start, JR.index_of(p_path, ?[))
        if (JR.lget(f, :start) < 0) do
            throw({:jreturn, p_path})
        end
        l_result = StringBuilder.jnew(JR.substring(p_path, 0, JR.lget(f, :start)))
        JR.jwhile(fn -> (JR.lget(f, :start) >= 0) end, fn ->
            l_end = JR.index_of(p_path, ?])
            if (l_end < 0) do
                throw({:jexception, JR.exception("IllegalArgumentException", p_path)})
            end
            l_key = JR.substring(p_path, JR.int32(JR.lget(f, :start) + 1), l_end)
            if JR.call(l_key, :jm_contains, ["GetArgumentAsString("]) do
                JR.call(StringBuffer.jm_appendChar(l_result, ?.), :jm_append, [__MODULE__.jm_text(this, l_key)])
            else
                if JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [l_key]), String) do
                JR.call(StringBuffer.jm_appendChar(l_result, ?.), :jm_append, [JR.call(JR.get(this, :arguments), :jm_get, [l_key])])
            else
                JR.call(StringBuffer.jm_appendChar(l_result, ?.), :jm_append, [JR.int32(JR.d2i(__MODULE__.jm_number(this, l_key)))])
            end
            end
            JR.lset(f, :start, JR.index_of(p_path, ?[))
            JR.call(l_result, :jm_append, [p_path, JR.int32(l_end + 1), (if (JR.lget(f, :start) < 0), do: JR.string_length(p_path), else: JR.lget(f, :start))])
        end)
        throw({:jreturn, JR.call(l_result, :jm_toString, [])})
    end)
  end

  def jm_indexedPath(this, a1), do: JR.scall(GDInstructionOperands, :jm_indexedPath, [this, a1])


  def jnew(p_scene, p_game, p_registry) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scene, p_game, p_registry)
    this
  end

  def jinit(this, p_scene, p_game, p_registry) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDInstructionOperands.jinit(this, p_scene, p_game)
        GDExtensionExpression_Frame.jinitfields(this)
        JR.rput(this, :registry, p_registry)
    end)
  end


  def jm_bind(this, p_name, p_value) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_layers = J.ArrayList.jnew()
        if JR.instance_of(p_value, GDExtensionObjectList) do
            l_factory = p_value
            JR.call(JR.get(this, :factories), :jm_put, [p_name, l_factory])
            __MODULE__.jm_bind(this, p_name, JR.get(l_factory, :instances))
            throw({:jreturn, nil})
        end
        if JR.instance_of(p_value, BasicArrayList) do
            l_group = p_value
            (jloop_n82057 = fn jloop_n82057, l_i ->
              if (l_i < JR.call(l_group, :jm_size, [])) do
                JR.call(l_layers, :jm_add, [JR.call(l_group, :jm_get, [l_i])])
                jloop_n82057.(jloop_n82057, JR.int32(l_i + 1))
              end
            end
            jloop_n82057.(jloop_n82057, 0))
        else
            if JR.instance_of(p_value, JArray) do
            JR.jforeach(p_value, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
                if (JR.lget(f, :layer) != nil) do
                    JR.call(l_layers, :jm_add, [JR.lget(f, :layer)])
                end
            end)
        else
            if JR.instance_of(p_value, GDGameLayer) do
            JR.call(l_layers, :jm_add, [p_value])
        else
            JR.call(JR.get(this, :arguments), :jm_put, [p_name, p_value])
            throw({:jreturn, nil})
        end
        end
        end
        JR.call(JR.get(this, :groups), :jm_put, [p_name, l_layers])
        if !JR.call(l_layers, :jm_isEmpty, []) do
            __MODULE__.jm_select(this, p_name, JR.call(l_layers, :jm_get, [0]))
        end
    end)
  end

  def jm_bind(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_bind, [this, a1, a2])


  def jm_layers(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :groups), :jm_containsKey, [p_name]) do
            throw({:jexception, JR.exception("IllegalArgumentException", "No object argument " <> JR.str(p_name))})
        end
        throw({:jreturn, JR.call(JR.get(this, :groups), :jm_get, [p_name])})
    end)
  end

  def jm_layers(this, a1), do: JR.scall(GDInstructionOperands, :jm_layers, [this, a1])


  def jm_snapshot(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    J.ArrayList.jnew(__MODULE__.jm_layers(this, p_name))
  end

  def jm_snapshot(this, a1), do: JR.scall(GDInstructionOperands, :jm_snapshot, [this, a1])


  def jm_select(this, p_name, p_layer) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :arguments), :jm_put, [p_name, p_layer])
    end)
  end

  def jm_select(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_select, [this, a1, a2])


  def jm_collect(this, p_name, p_list) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :groups), :jm_containsKey, [p_name]) do
            JR.call(p_list, :jm_clear, [])
            if JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [p_name]), GDGameLayer) do
                JR.call(p_list, :jm_add, [JR.call(JR.get(this, :arguments), :jm_get, [p_name])])
            end
        else
            JR.scall(GDInstructionOperands, :jm_collect, [this, p_name, p_list])
        end
    end)
  end

  def jm_collect(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_collect, [this, a1, a2])


  def jm_countInstances(this, p_name, p_picked) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_picked) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :groups), :jm_containsKey, [p_name]) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :groups), :jm_get, [p_name]), :jm_size, [])})
        end
        throw({:jreturn, JR.scall(GDInstructionOperands, :jm_countInstances, [this, p_name, p_picked])})
    end)
  end

  def jm_countInstances(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_countInstances, [this, a1, a2])


  def jm_childKeys(this, p_source) when (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_keys = J.ArrayList.jnew()
        l_container = JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), p_source])
        if JR.instance_of(l_container, Map) do
            JR.jforeach(JR.call((l_container), :jm_keySet, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
                JR.call(l_keys, :jm_add, [JR.str(JR.lget(f, :key))])
            end)
        else
            if JR.call(JR.class_name(l_container), :jm_isArray, []) do
            (jloop_n83529 = fn jloop_n83529, l_i ->
              if (l_i < Array.jm_getLength(l_container)) do
                JR.call(l_keys, :jm_add, [JR.str(l_i)])
                jloop_n83529.(jloop_n83529, JR.int32(l_i + 1))
              end
            end
            jloop_n83529.(jloop_n83529, 0))
        end
        end
        throw({:jreturn, l_keys})
    end)
  end

  def jm_childKeys(this, a1), do: JR.scall(GDInstructionOperands, :jm_childKeys, [this, a1])


  def jm_bindChild(this, p_source, p_key, p_keyName, p_valueName) when (is_binary(p_source) or is_nil(p_source)) and (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_keyName) or is_nil(p_keyName)) and (is_binary(p_valueName) or is_nil(p_valueName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_container = JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), p_source])
        l_child = (if JR.instance_of(l_container, Map), do: JR.call((l_container), :jm_get, [p_key]), else: Array.jm_get(l_container, JR.parse_integer(p_key, 10, 32)))
        if !(p_keyName == "") do
            JR.call(JR.get(this, :arguments), :jm_put, [p_keyName, p_key])
        end
        if !(p_valueName == "") do
            JR.call(JR.get(this, :arguments), :jm_put, [p_valueName, l_child])
        end
    end)
  end

  def jm_bindChild(this, a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_bindChild, [this, a1, a2, a3, a4])


  def jm_animateClones(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_source = __MODULE__.jm_target(this, "Object")
        if JR.call(l_source, :jm_isDestroyed, []) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :shadows, JR.call(JR.get(JR.get(this, :state), :shadows), :jm_get, [l_source]))
        if (JR.lget(f, :shadows) == nil) do
            JR.lset(f, :shadows, GDShadowClones.jnew(l_source))
            JR.call(JR.get(JR.get(this, :state), :shadows), :jm_put, [l_source, JR.lget(f, :shadows)])
        end
        JR.call(JR.lget(f, :shadows), :jm_animate, [JR.get(this, :state), JR.call(JR.get(this, :factories), :jm_get, ["Clone"]), JR.int32(JR.d2i(__MODULE__.jm_number(this, "ClonesCount"))), JR.int32(JR.d2i(__MODULE__.jm_number(this, "FramesGap"))), __MODULE__.jm_number(this, "OpacityStart"), __MODULE__.jm_number(this, "OpacityEnd"), __MODULE__.jm_number(this, "ScaleEnd"), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchScaleX")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchScaleY")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchAngle")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchAnimation")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchAnimationFrame")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchHorizontalFlip")]), JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, "MatchVerticalFlip")])])
    end)
  end


  def jm_snapPointyGrid(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_width = __MODULE__.jm_number(this, "CellWidth")
        l_height = __MODULE__.jm_number(this, "CellHeight")
        if ((l_width <= 0.0) || (l_height <= 0.0)) do
            throw({:jreturn, nil})
        end
        l_offsetX = __MODULE__.jm_number(this, "OffsetX")
        l_offsetY = __MODULE__.jm_number(this, "OffsetY")
        JR.jforeach(__MODULE__.jm_layers(this, "Object"), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_z = JR.fdiv(((((JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_Y, []) * 1.0) - l_offsetY)) * 4.0), ((3.0 * l_height)))
            l_x = (JR.fdiv((((JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_X, []) * 1.0) - l_offsetX)), l_width) - (0.5 * l_z))
            l_y = (-l_x - l_z)
            JR.lset(f, :column, :math.floor((l_x + 0.5)))
            JR.lset(f, :row, :math.floor((l_z + 0.5)))
            l_diagonal = :math.floor((l_y + 0.5))
            l_dx = abs((JR.lget(f, :column) - l_x))
            l_dy = abs((l_diagonal - l_y))
            l_dz = abs((JR.lget(f, :row) - l_z))
            if ((l_dx > l_dy) && (l_dx > l_dz)) do
                JR.lset(f, :column, (-l_diagonal - JR.lget(f, :row)))
            else
                if (l_dy <= l_dz) do
                JR.lset(f, :row, (-JR.lget(f, :column) - l_diagonal))
            end
            end
            l_px = JR.int32(JR.jround(((((JR.lget(f, :column) + (JR.lget(f, :row) * 0.5))) * l_width) + l_offsetX)))
            l_py = JR.int32(JR.jround((((JR.lget(f, :row) * 0.75) * l_height) + l_offsetY)))
            JR.call(JR.lget(f, :layer), :jm_setPosition, [l_px, l_py, JR.call(JR.lget(f, :layer), :jm_getZP, [])])
            JR.call(JR.lget(f, :layer), :jm_updateGDObject, [0])
        end)
    end)
  end


  def jm_setNoiseFrequency(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = JR.str(JR.get(this, :extension)) <> "/" <> JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Name"]))
        JR.call(JR.get(JR.get(this, :state), :noiseFrequencies), :jm_put, [l_name, String.to_float(String.trim(JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Frequency"]))))])
    end)
  end


  def jm_readNoiseFrequency(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = JR.str(JR.get(this, :extension)) <> "/" <> JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Name"]))
        JR.put(this, :result, JR.call(JR.get(JR.get(this, :state), :noiseFrequencies), :jm_getOrDefault, [l_name, 0.0]))
    end)
  end


  def jm_assign(this, p_path, p_op, p_source) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_assign(this, JR.get(this, :scene), __MODULE__.jm_indexedPath(this, p_path), p_op, p_source)
    end)
  end

  def jm_assign(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_assign, [this, a1, a2, a3])


  def jm_assign(this, p_owner, p_path, p_op, p_source) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_right = __MODULE__.jm_number(this, p_source)
        if ("=" == p_op) do
            JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, l_right])
            throw({:jreturn, nil})
        end
        l_left = (if JR.call(JR.get(this, :variables), :jm_has, [p_owner, p_path]), do: JR.call((JR.call(JR.get(this, :variables), :jm_get, [p_owner, p_path])), :jm_doubleValue, []), else: 0)
        jswitch = p_op
        cond do
            jswitch == "+" ->
                JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, (l_left + l_right)])
                nil
            jswitch == "-" ->
                JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, (l_left - l_right)])
                nil
            jswitch == "*" ->
                JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, (l_left * l_right)])
                nil
            jswitch == "/" ->
                JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, JR.fdiv(l_left, l_right)])
                nil
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", "Assignment " <> JR.str(p_op))})
        end
    end)
  end

  def jm_assign(this, a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_assign, [this, a1, a2, a3, a4])


  def jm_firstStep(this, p_event) when (is_binary(p_event) or is_nil(p_event)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_layer = __MODULE__.jm_target(this, "Object")
        l_key = __MODULE__.jm_propertyPath(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Behavior"])), "firstStep" <> JR.str(p_event))
        if JR.call(JR.get(this, :variables), :jm_has, [JR.get(l_layer, :gdObject), l_key]) do
            throw({:jreturn, false})
        end
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_layer, :gdObject), l_key, true])
        throw({:jreturn, true})
    end)
  end

  def jm_firstStep(this, a1), do: JR.scall(GDInstructionOperands, :jm_firstStep, [this, a1])


  def jm_timerSeconds(this, p_params) do
    _ = this
    JR.call(JR.get(this, :state), :jm_objectSeconds, [__MODULE__.jm_target(this, JR.aget(p_params, 0)), __MODULE__.jm_text(this, JR.aget(p_params, 1))])
  end


  def jm_dispatch(this, p_type, p_parameters) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_function = JR.call(JR.get(this, :game), :jm_extensionNode, [JR.str(JR.call(p_type, :jm_replace, ["::", "__"])) <> "GDNode", JR.get(this, :registry)])
        l_callerSlot = (((JR.instance_of(l_function, GDExtensionExpression) && (JR.index_of(p_type, "::") == JR.call(p_type, :jm_lastIndexOf, ["::"]))) && (JR.alength(p_parameters) > JR.alength(JR.get((l_function), :names)))) && JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 0)]), GDGameLayer))
        l_start = (if ((JR.alength(p_parameters) > 0) && ((JR.call(JR.aget(p_parameters, 0), :jm_isEmpty, []) || l_callerSlot))), do: 1, else: 0)
        l_args = JR.anew(JR.int32(JR.alength(p_parameters) + 1), nil)
        (jloop_n89106 = fn jloop_n89106, l_i ->
          if (l_i < JR.alength(p_parameters)) do
            l_token = JR.aget(p_parameters, l_i)
            l_dot = JR.index_of(l_token, ?.)
            if JR.call(JR.get(this, :factories), :jm_containsKey, [l_token]) do
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), JR.call(JR.get(this, :factories), :jm_get, [l_token]))
            else
                if ((l_dot > 0) && JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [JR.substring(l_token, 0, l_dot)]), Map)) do
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), JR.call(JR.get(this, :variables), :jm_get, [JR.call(JR.get(this, :arguments), :jm_get, [JR.substring(l_token, 0, l_dot)]), JR.substring(l_token, JR.int32(l_dot + 1))]))
            else
                if JR.call(JR.get(this, :arguments), :jm_containsKey, [l_token]) do
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), JR.call(JR.get(this, :arguments), :jm_get, [l_token]))
            else
                if ((JR.instance_of(l_function, GDExtensionExpression) && JR.call((l_function), :jm_numericParameter, [JR.int32(JR.int32(l_i - l_start) + 1)])) && !(l_token == "")) do
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), __MODULE__.jm_number(this, l_token))
            else
                if JR.call(l_token, :jm_contains, ["::"]) do
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), __MODULE__.jm_property(this, JR.call(l_token, :jm_replace, ["::this.gdUtil.", "::"])))
            else
                JR.aset(l_args, JR.int32(JR.int32(l_i - l_start) + 1), __MODULE__.jm_text(this, l_token))
            end
            end
            end
            end
            end
            jloop_n89106.(jloop_n89106, JR.int32(l_i + 1))
          end
        end
        jloop_n89106.(jloop_n89106, l_start))
        if JR.instance_of(l_function, GDExtensionExpression) do
            l_action = l_function
            l_getterName = JR.call(l_action, :jm_operatorGetter, [])
            if ((!(l_getterName == "") && (JR.alength(l_args) > 2)) && (JR.alength(p_parameters) >= JR.int32(l_start + 2))) do
                l_operator = JR.aget(p_parameters, l_start)
                l_operand = __MODULE__.jm_number(this, JR.aget(p_parameters, JR.int32(l_start + 1)))
                l_target = JR.int32(JR.alength(JR.get(l_action, :names)) - 1)
                JR.arraycopy(l_args, 3, l_args, 1, JR.int32(l_target - 1))
                JR.lset(f, :value, l_operand)
                if !("=" == l_operator) do
                    l_getter = JR.call(JR.get(this, :game), :jm_extensionNode, [l_getterName, JR.get(this, :registry)])
                    JR.call(l_getter, :jm_processExtensionParams, [l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F")])
                    l_previous = JR.call((JR.call(l_getter, :jm_getReturnValue, [])), :jm_doubleValue, [])
                    jswitch = l_operator
                    cond do
                        jswitch == "+" ->
                            JR.lset(f, :value, (l_previous + l_operand))
                            nil
                        jswitch == "-" ->
                            JR.lset(f, :value, (l_previous - l_operand))
                            nil
                        jswitch == "*" ->
                            JR.lset(f, :value, (l_previous * l_operand))
                            nil
                        jswitch == "/" ->
                            JR.lset(f, :value, JR.fdiv(l_previous, l_operand))
                            nil
                        true ->
                            throw({:jexception, JR.exception("IllegalArgumentException", "Unsupported operator " <> JR.str(l_operator))})
                    end
                end
                JR.aset(l_args, l_target, JR.lget(f, :value))
            end
        end
        JR.call(l_function, :jm_processExtensionParams, [l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F")])
        throw({:jreturn, JR.call(l_function, :jm_getReturnValue, [])})
    end)
  end

  def jm_dispatch(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_dispatch, [this, a1, a2])


  def jm_condition(this, p_type, p_inverted, p_parameters) when (is_binary(p_type) or is_nil(p_type)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :receiverDeleted) do
            throw({:jreturn, false})
        end
        if String.starts_with?(p_type, "PlayingCard::PlayingCard::Check") do
            throw({:jreturn, (p_inverted != JR.call(this, :jm_checkCard, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), p_type, JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [JR.aget(p_parameters, 1), JR.aget(p_parameters, 1)])), JR.aget(p_parameters, 2)]))})
        end
        if ("GlobalVolume" == p_type) do
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.get(this, :game), :jm_masterVolume, []), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
        end
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == p_type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == p_type)) do
            throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_justSwitched, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), String.ends_with?(p_type, "BeenChecked")]))})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == p_type) do
            l_button = __MODULE__.jm_target(this, JR.aget(p_parameters, 0))
            throw({:jreturn, (p_inverted != ((JR.call(l_button, :jm_isVisible, []) && JR.call(JR.get(this, :state), :jm_hovered, [l_button, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]))))})
        end
        if ("ObjectTimer" == p_type) do
            throw({:jreturn, (p_inverted != ((__MODULE__.jm_timerSeconds(this, p_parameters) > __MODULE__.jm_number(this, JR.aget(p_parameters, 2)))))})
        end
        if ("CompareObjectTimer" == p_type) do
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(__MODULE__.jm_timerSeconds(this, p_parameters), JR.aget(p_parameters, 2), __MODULE__.jm_number(this, JR.aget(p_parameters, 3))))})
        end
        jswitch = p_type
        cond do
            jswitch == "VarGlobal" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(this, :jm_numericVariable, [JR.get(this, :game), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0))]), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "NumberVariable" or jswitch == "BuiltinCommonInstructions::CompareNumbers" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(__MODULE__.jm_number(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "BehaviorActivated" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_enabled, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [JR.aget(p_parameters, 1), JR.aget(p_parameters, 1)]))]))})
            jswitch == "Speed" or jswitch == "Vitesse" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_speed, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0))]), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "MouseButtonPressed" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_pointerDown, []))})
            jswitch == "IsCursorOnObject" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_hovered, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]))})
            jswitch == "CompareObjectText" or jswitch == "TextObject::String" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_Text, []), :jm_compareTo, [__MODULE__.jm_text(this, JR.aget(p_parameters, 2))]), JR.aget(p_parameters, 1), 0))})
            jswitch == "VarObjet" ->
                JR.lset(f, :layer, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :path, __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 1)))
                JR.lset(f, :current, (if JR.call(JR.get(this, :variables), :jm_has, [JR.get(JR.lget(f, :layer), :gdObject), JR.lget(f, :path)]), do: JR.call(JR.get(this, :variables), :jm_get, [JR.get(JR.lget(f, :layer), :gdObject), JR.lget(f, :path)]), else: 0))
                JR.lset(f, :numericText, JR.call(JR.str(JR.lget(f, :current)), :jm_trim, []))
                JR.lset(f, :number, (if (JR.lget(f, :numericText) == ""), do: 0, else: String.to_float(String.trim(JR.lget(f, :numericText)))))
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.lget(f, :number), JR.aget(p_parameters, 2), __MODULE__.jm_number(this, JR.aget(p_parameters, 3))))})
            jswitch == "VariableChildExists2" ->
                if JR.call(JR.get(this, :arguments), :jm_containsKey, [JR.aget(p_parameters, 0)]) do
                    throw({:jreturn, (p_inverted != JR.call(JR.get(this, :variables), :jm_has, [JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 0)]), __MODULE__.jm_text(this, JR.aget(p_parameters, 1))]))})
                end
                nil
            jswitch == "BooleanVariable" ->
                if JR.call(JR.aget(p_parameters, 0), :jm_contains, ["["]) do
                    throw({:jreturn, (p_inverted != ((JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0))])]) == __MODULE__.jm_truth(this, JR.aget(p_parameters, 1)))))})
                end
                if JR.call(JR.get(this, :arguments), :jm_containsKey, [JR.aget(p_parameters, 0)]) do
                    throw({:jreturn, (p_inverted != ((__MODULE__.jm_truth(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 0)]))) == __MODULE__.jm_truth(this, JR.aget(p_parameters, 1)))))})
                end
                if __MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0)) do
                    throw({:jreturn, (p_inverted != ((JR.call(true, :jm_equals, [__MODULE__.jm_behaviorField(this, JR.aget(p_parameters, 0))]) == __MODULE__.jm_truth(this, JR.aget(p_parameters, 1)))))})
                end
                nil
            jswitch == "StringVariable" ->
                if (JR.call(JR.get(this, :arguments), :jm_containsKey, [JR.aget(p_parameters, 0)]) || __MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0))) do
                    JR.lset(f, :source, (if JR.call(JR.get(this, :arguments), :jm_containsKey, [JR.aget(p_parameters, 0)]), do: JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 0)]), else: __MODULE__.jm_behaviorField(this, JR.aget(p_parameters, 0))))
                    throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.str(JR.lget(f, :source)), :jm_compareTo, [__MODULE__.jm_text(this, JR.aget(p_parameters, 2))]), JR.aget(p_parameters, 1), 0))})
                end
                nil
            jswitch == "CompareArgumentAsString" ->
                JR.lset(f, :argument, JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [__MODULE__.jm_text(this, JR.aget(p_parameters, 0)), ""])))
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.lget(f, :argument), :jm_compareTo, [__MODULE__.jm_text(this, JR.aget(p_parameters, 2))]), JR.aget(p_parameters, 1), 0))})
            jswitch == "TiledSpriteObject::Opacity" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.get(JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), :opacity), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "SceneVariableAsBoolean" ->
                throw({:jreturn, (p_inverted != ((JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.aget(p_parameters, 0)])]) == __MODULE__.jm_truth(this, JR.aget(p_parameters, 1)))))})
            jswitch == "DepartScene" ->
                throw({:jreturn, (p_inverted != JR.get(JR.get(this, :state), :sceneStarted))})
            jswitch == "KeyFromTextPressed" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_held, [__MODULE__.jm_text(this, JR.aget(p_parameters, 1))]))})
            jswitch == "KeyFromTextReleased" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(this, :state), :jm_justReleased, [__MODULE__.jm_text(this, JR.aget(p_parameters, 1))]))})
            jswitch == "CollisionNP" ->
                throw({:jreturn, (p_inverted != __MODULE__.jm_collides(this, JR.aget(p_parameters, 0), JR.aget(p_parameters, 1)))})
            jswitch == "FlippableCapability::FlippableBehavior::FlippedY" or jswitch == "FlippedY" ->
                throw({:jreturn, (p_inverted != ((JR.get(JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), :scaleY) < 0)))})
            jswitch == "FlippableCapability::FlippableBehavior::FlippedX" or jswitch == "FlippedX" ->
                throw({:jreturn, (p_inverted != ((JR.get(JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), :scaleX) < 0)))})
            jswitch == "Distance" ->
                JR.lset(f, :dx, (__MODULE__.jm_number(this, JR.str(JR.aget(p_parameters, 0)) <> ".CenterX()") - __MODULE__.jm_number(this, JR.str(JR.aget(p_parameters, 1)) <> ".CenterX()")))
                JR.lset(f, :dy, (__MODULE__.jm_number(this, JR.str(JR.aget(p_parameters, 0)) <> ".CenterY()") - __MODULE__.jm_number(this, JR.str(JR.aget(p_parameters, 1)) <> ".CenterY()")))
                throw({:jreturn, (p_inverted != ((JR.hypot(JR.lget(f, :dx), JR.lget(f, :dy)) <= __MODULE__.jm_number(this, JR.aget(p_parameters, 2)))))})
            jswitch == "ObjectVariableAsBoolean" ->
                JR.lset(f, :flag, JR.call(JR.get(this, :variables), :jm_get, [JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), JR.aget(p_parameters, 1)]))
                throw({:jreturn, (p_inverted != ((JR.call(true, :jm_equals, [JR.lget(f, :flag)]) == __MODULE__.jm_truth(this, JR.aget(p_parameters, 2)))))})
            jswitch == "PosX" or jswitch == "PosY" ->
                JR.lset(f, :position, __MODULE__.jm_number(this, JR.str(JR.aget(p_parameters, 0)) <> "." <> JR.str(JR.substring(p_type, 3)) <> "()"))
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.lget(f, :position), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "BoundingBoxCenterX" or jswitch == "BoundingBoxLeft" or jswitch == "BoundingBoxRight" or jswitch == "BoundingBoxCenterY" or jswitch == "BoundingBoxTop" or jswitch == "BoundingBoxBottom" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(GDInstructionOperands.jm_property(JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), p_type), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "PickedInstancesCount" ->
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(__MODULE__.jm_layers(this, JR.aget(p_parameters, 0)), :jm_size, []), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            jswitch == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(JR.get(JR.get(this, :scene), :instructions), :platforms), :jm_moving, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0))]))})
            jswitch == "PlatformBehavior::CanJump" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(JR.get(this, :state), :platforms), :jm_canJump, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0))]))})
            jswitch == "PlatformBehavior::IsJumping" ->
                throw({:jreturn, (p_inverted != JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumping, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0))]))})
            jswitch == "GetArgumentAsBoolean" ->
                throw({:jreturn, (p_inverted != __MODULE__.jm_truth(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, [GDInstructionOperands.jm_unquote(JR.aget(p_parameters, 0))]))))})
            true ->
                nil
        end
        if (p_type == "LayerVisible") do
            JR.lset(f, :layer, __MODULE__.jm_target(this, "Object"))
            throw({:jreturn, (p_inverted != ((JR.call(JR.lget(f, :layer), :jm_isVisible, []) && JR.call(JR.get(JR.get(JR.lget(f, :layer), :gdObject), :gdLayerName), :jm_equals, [__MODULE__.jm_text(this, JR.aget(p_parameters, 1))]))))})
        end
        if (p_type == "Visible") do
            throw({:jreturn, (p_inverted != JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_isVisible, []))})
        end
        if ((p_type == "SourisX") || (p_type == "SourisY")) do
            JR.lset(f, :layer, __MODULE__.jm_text(this, JR.aget(p_parameters, 3)))
            l_coordinate = ((if (p_type == "SourisX"), do: JR.int32(JR.call(JR.get(this, :util), :jm_MouseX, []) + JR.call(JR.get(this, :state), :jm_cameraLeft, [JR.lget(f, :layer)])), else: JR.int32(JR.call(JR.get(this, :util), :jm_MouseY, []) + JR.call(JR.get(this, :state), :jm_cameraTop, [JR.lget(f, :layer)]))) * 1.0)
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(l_coordinate, JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
        end
        if (p_type == "SourisBouton") do
            throw({:jreturn, (p_inverted != JR.get(JR.get(this, :state), :touchStarted))})
        end
        if (p_type == "Egal") do
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(__MODULE__.jm_number(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
        end
        l_property = JR.call(p_type, :jm_lastIndexOf, ["::Property"])
        if (l_property > 0) do
            l_name = __MODULE__.jm_propertyPath(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 1)])), JR.substring(p_type, JR.int32(l_property + 10)))
            l_value = JR.call(JR.get(this, :variables), :jm_get, [JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), l_name])
            if (JR.alength(p_parameters) == 2) do
                throw({:jreturn, (p_inverted != JR.call(true, :jm_equals, [l_value]))})
            end
            if JR.instance_of(l_value, String) do
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call((l_value), :jm_compareTo, [__MODULE__.jm_text(this, JR.aget(p_parameters, 3))]), JR.aget(p_parameters, 2), 0))})
            end
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call((l_value), :jm_doubleValue, []), JR.aget(p_parameters, 2), __MODULE__.jm_number(this, JR.aget(p_parameters, 3))))})
        end
        if String.starts_with?(p_type, JR.str(JR.get(this, :extension)) <> "::") do
            throw({:jreturn, (p_inverted != JR.call(true, :jm_equals, [__MODULE__.jm_dispatch(this, p_type, p_parameters)]))})
        end
        if ("VarScene" == p_type) do
            if JR.call(JR.aget(p_parameters, 0), :jm_endsWith, ["]"]) do
                throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(__MODULE__.jm_number(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
            end
            JR.lset(f, :path, __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)))
            l_left = (if JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :path)]), do: JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :path)]), else: 0)
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call((l_left), :jm_doubleValue, []), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
        end
        if ("Angle" == p_type) do
            JR.lset(f, :layer, JR.call(JR.get(this, :arguments), :jm_get, [JR.aget(p_parameters, 0)]))
            throw({:jreturn, (p_inverted != GDInstructionOperands.jm_compare(JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_Angle, []), JR.aget(p_parameters, 1), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))))})
        end
        l_instruction = GDInstruction.jnew(JR.get(this, :scene), JR.get(this, :game), JR.anew(0, nil), p_type, p_inverted, p_parameters)
        JR.call(JR.get(l_instruction, :arguments), :jm_putAll, [JR.get(this, :arguments)])
        throw({:jreturn, JR.call(l_instruction, :jm_execute, [])})
    end)
  end

  def jm_condition(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_condition, [this, a1, a2, a3])


  def jm_truth(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, ((JR.call("true", :jm_equalsIgnoreCase, [p_value]) || JR.call("yes", :jm_equalsIgnoreCase, [p_value])) || ("1" == p_value))})
    end)
  end

  def jm_truth(this, a1), do: JR.scall(GDInstructionOperands, :jm_truth, [this, a1])


  def jm_overlap(this, p_a, p_b) do
    _ = this
    (((((p_a != p_b) && (JR.call(JR.get(p_a, :gdObject), :jm_X, []) < JR.call(JR.get(p_b, :gdObject), :jm_X2, []))) && (JR.call(JR.get(p_a, :gdObject), :jm_X2, []) > JR.call(JR.get(p_b, :gdObject), :jm_X, []))) && (JR.call(JR.get(p_a, :gdObject), :jm_Y, []) < JR.call(JR.get(p_b, :gdObject), :jm_Y2, []))) && (JR.call(JR.get(p_a, :gdObject), :jm_Y2, []) > JR.call(JR.get(p_b, :gdObject), :jm_Y, [])))
  end


  def jm_collides(this, p_first, p_second) when (is_binary(p_first) or is_nil(p_first)) and (is_binary(p_second) or is_nil(p_second)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.call(JR.get(this, :arguments), :jm_containsKey, [p_first]) do
            throw({:jreturn, false})
        end
        l_a = __MODULE__.jm_target(this, p_first)
        JR.jforeach(__MODULE__.jm_layers(this, p_second), fn jitem -> JR.lset(f, :b, jitem) end, fn ->
            if __MODULE__.jm_overlap(this, l_a, JR.lget(f, :b)) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end

  def jm_collides(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_collides, [this, a1, a2])


  def jm_separate(this, p_a, p_b) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_overlap(this, p_a, p_b) do
            throw({:jreturn, nil})
        end
        l_left = JR.int32(JR.call(JR.get(p_b, :gdObject), :jm_X, []) - JR.call(JR.get(p_a, :gdObject), :jm_X2, []))
        l_right = JR.int32(JR.call(JR.get(p_b, :gdObject), :jm_X2, []) - JR.call(JR.get(p_a, :gdObject), :jm_X, []))
        l_top = JR.int32(JR.call(JR.get(p_b, :gdObject), :jm_Y, []) - JR.call(JR.get(p_a, :gdObject), :jm_Y2, []))
        l_bottom = JR.int32(JR.call(JR.get(p_b, :gdObject), :jm_Y2, []) - JR.call(JR.get(p_a, :gdObject), :jm_Y, []))
        l_dx = (if (JR.jabs(l_left) < JR.jabs(l_right)), do: l_left, else: l_right)
        l_dy = (if (JR.jabs(l_top) < JR.jabs(l_bottom)), do: l_top, else: l_bottom)
        l_horizontal = (JR.jabs(l_dx) < JR.jabs(l_dy))
        JR.call(p_a, :jm_setPosition, [JR.int32(JR.call(JR.get(p_a, :gdObject), :jm_X, []) + ((if l_horizontal, do: l_dx, else: 0))), JR.int32(JR.call(JR.get(p_a, :gdObject), :jm_Y, []) + ((if l_horizontal, do: 0, else: l_dy))), JR.call(p_a, :jm_getZP, [])])
        JR.call(p_a, :jm_updateGDObject, [0])
    end)
  end


  def jm_target(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = JR.call(JR.get(this, :arguments), :jm_get, [p_name])
        if !(JR.instance_of(l_value, GDGameLayer)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Missing object " <> JR.str(p_name))})
        end
        throw({:jreturn, l_value})
    end)
  end

  def jm_target(this, a1), do: JR.scall(GDInstructionOperands, :jm_target, [this, a1])


  def jm_propertyPath(this, p_behavior, p_property) when (is_binary(p_behavior) or is_nil(p_behavior)) and (is_binary(p_property) or is_nil(p_property)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, "__behavior." <> JR.str(p_behavior) <> "." <> JR.str(p_property)})
    end)
  end

  def jm_propertyPath(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_propertyPath, [this, a1, a2])


  def jm_defaultValue(this, p_key, p_type, p_value) when (is_binary(p_key) or is_nil(p_key)) and (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_path = __MODULE__.jm_propertyPath(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Behavior"])), p_key)
        l_owner = __MODULE__.jm_target(this, "Object")
        if !JR.call(JR.get(this, :variables), :jm_has, [JR.get(l_owner, :gdObject), l_path]) do
            JR.lset(f, :initial, nil)
            if (p_type == "Number") do
                JR.lset(f, :initial, (if (p_value == ""), do: 0.0, else: String.to_float(String.trim(JR.call(p_value, :jm_replace, [?,, ?.])))))
            else
                if (p_type == "Boolean") do
                JR.lset(f, :initial, JR.box_boolean(p_value))
            else
                JR.lset(f, :initial, p_value)
            end
            end
            JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_owner, :gdObject), l_path, JR.lget(f, :initial)])
        end
    end)
  end

  def jm_defaultValue(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_defaultValue, [this, a1, a2, a3])


  def jm_fieldPath(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, __MODULE__.jm_propertyPath(this, JR.str(JR.call(JR.get(this, :arguments), :jm_get, ["Behavior"])), p_key)})
    end)
  end

  def jm_fieldPath(this, a1), do: JR.scall(GDInstructionOperands, :jm_fieldPath, [this, a1])


  def jm_hasBehaviorField(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, ((JR.call(JR.get(this, :arguments), :jm_containsKey, ["Behavior"]) && JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, ["Object"]), GDGameLayer)) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(__MODULE__.jm_target(this, "Object"), :gdObject), __MODULE__.jm_fieldPath(this, p_key)]))})
    end)
  end

  def jm_hasBehaviorField(this, a1), do: JR.scall(GDInstructionOperands, :jm_hasBehaviorField, [this, a1])


  def jm_behaviorField(this, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(JR.get(this, :variables), :jm_get, [JR.get(__MODULE__.jm_target(this, "Object"), :gdObject), __MODULE__.jm_fieldPath(this, p_key)])})
    end)
  end

  def jm_behaviorField(this, a1), do: JR.scall(GDInstructionOperands, :jm_behaviorField, [this, a1])


  def jm_text(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expression = String.trim(p_value)
        if (!JR.call(JR.get(this, :arguments), :jm_containsKey, [l_expression]) && __MODULE__.jm_hasBehaviorField(this, l_expression)) do
            l_field = __MODULE__.jm_behaviorField(this, l_expression)
            if JR.instance_of(l_field, String) do
                throw({:jreturn, l_field})
            end
        end
        l_dot = JR.index_of(l_expression, ?.)
        l_separator = JR.index_of(l_expression, "::")
        if (((((((l_dot > 0) && (l_separator > l_dot)) && String.ends_with?(l_expression, "()")) && (JR.index_of(l_expression, ?() == JR.int32(JR.string_length(l_expression) - 2))) && JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [JR.substring(l_expression, 0, l_dot)]), GDGameLayer)) && (JR.index_of(l_expression, ?\s) < 0)) && (JR.index_of(l_expression, ?+) < 0)) do
            throw({:jreturn, JR.str(__MODULE__.jm_property(this, JR.call(l_expression, :jm_replace, ["::this.gdUtil.", "::"])))})
        end
        throw({:jreturn, JR.scall(GDInstructionOperands, :jm_text, [this, p_value])})
    end)
  end

  def jm_text(this, a1), do: JR.scall(GDInstructionOperands, :jm_text, [this, a1])


  def jm_property(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_dot = JR.index_of(p_expression, ?.)
        l_marker = JR.index_of(p_expression, "::")
        l_name = JR.substring(p_expression, JR.int32(l_dot + 1), l_marker)
        l_behavior = JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [l_name, l_name]))
        l_owner = __MODULE__.jm_target(this, JR.substring(p_expression, 0, l_dot))
        l_member = JR.substring(p_expression, JR.int32(l_marker + 2), JR.int32(JR.string_length(p_expression) - 2))
        if (("PlayingCard" == l_behavior) || ((("Behavior" == l_name) && ("PlayingCard" == JR.get(this, :behaviorType))))) do
            if ((("Value" == l_member) || ("SuiteId" == l_member)) || ("Id" == l_member)) do
                throw({:jreturn, GDInstructionOperands.jm_cardNumber(JR.call(this, :jm_cardId, [l_owner, l_behavior]), l_member)})
            end
        end
        if (l_member == "MaxSpeed") do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maximumSpeed, [l_owner])})
        end
        if String.starts_with?(l_member, "Property") do
            throw({:jreturn, JR.call(JR.get(this, :variables), :jm_get, [JR.get(l_owner, :gdObject), __MODULE__.jm_propertyPath(this, l_behavior, JR.substring(l_member, 8))])})
        end
        l_type = (if (("Behavior" == l_name) && !(JR.get(this, :behaviorType) == "")), do: JR.get(this, :behaviorType), else: l_behavior)
        l_node = JR.call(JR.get(this, :game), :jm_extensionNode, [JR.str(JR.get(this, :extension)) <> "__" <> JR.str(l_type) <> "__" <> JR.str(l_member) <> "GDNode", JR.get(this, :registry)])
        JR.call(l_node, :jm_processExtensionParams, [JR.afrom([this, l_owner, l_behavior]), JR.anew(3, 0, "I"), JR.anew(3, 0, "J"), JR.anew(3, 0.0, "F")])
        throw({:jreturn, JR.call(l_node, :jm_getReturnValue, [])})
    end)
  end

  def jm_property(this, a1), do: JR.scall(GDInstructionOperands, :jm_property, [this, a1])


  def jm_number(this, p_source) when (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_expression = JR.call(JR.call(String.trim(p_source), :jm_replace, ["::this.gdUtil.", "::"]), :jm_replace, ["this.gdUtil.", ""])
        if String.starts_with?(l_expression, "PlayingCard::") do
            throw({:jreturn, JR.scall(GDInstructionOperands, :jm_number, [this, l_expression])})
        end
        if (__MODULE__.jm_hasBehaviorField(this, l_expression) && JR.instance_of(__MODULE__.jm_behaviorField(this, l_expression), Number)) do
            throw({:jreturn, JR.call((__MODULE__.jm_behaviorField(this, l_expression)), :jm_doubleValue, [])})
        end
        if String.starts_with?(l_expression, "Inventories[") do
            throw({:jreturn, JR.scall(GDInstructionOperands, :jm_number, [this, JR.call(this, :jm_structurePath, [l_expression])])})
        end
        if (String.starts_with?(l_expression, "round(") && String.ends_with?(l_expression, ")")) do
            throw({:jreturn, JR.jround(__MODULE__.jm_number(this, JR.substring(l_expression, 6, JR.int32(JR.string_length(l_expression) - 1))))})
        end
        if (String.starts_with?(l_expression, "RandomFloatInRange(") && String.ends_with?(l_expression, ")")) do
            JR.lset(f, :args, JR.substring(l_expression, 19, JR.int32(JR.string_length(l_expression) - 1)))
            JR.lset(f, :split, GDInstructionOperands.jm_operator(JR.lget(f, :args), ","))
            throw({:jreturn, (JR.call(JR.get(this, :util), :jm_RandomFloatInRange, [__MODULE__.jm_number(this, JR.substring(JR.lget(f, :args), 0, JR.lget(f, :split))), __MODULE__.jm_number(this, JR.substring(JR.lget(f, :args), JR.int32(JR.lget(f, :split) + 1)))]) * 1.0)})
        end
        if (String.starts_with?(l_expression, "max(") && String.ends_with?(l_expression, ")")) do
            JR.lset(f, :args, JR.substring(l_expression, 4, JR.int32(JR.string_length(l_expression) - 1)))
            JR.lset(f, :split, GDInstructionOperands.jm_operator(JR.lget(f, :args), ","))
            throw({:jreturn, max(__MODULE__.jm_number(this, JR.substring(JR.lget(f, :args), 0, JR.lget(f, :split))), __MODULE__.jm_number(this, JR.substring(JR.lget(f, :args), JR.int32(JR.lget(f, :split) + 1))))})
        end
        l_dot = JR.index_of(l_expression, ?.)
        if (((((((((l_dot > 0) && (JR.index_of(l_expression, "::") > l_dot)) && JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [JR.substring(l_expression, 0, l_dot)]), GDGameLayer)) && String.ends_with?(l_expression, "()")) && (JR.index_of(l_expression, ?() == JR.int32(JR.string_length(l_expression) - 2))) && (JR.index_of(l_expression, ?*) < 0)) && (JR.index_of(l_expression, ?/) < 0)) && (JR.index_of(l_expression, ?+) < 0)) && (JR.index_of(l_expression, ?-) < 0)) do
            throw({:jreturn, JR.call((__MODULE__.jm_property(this, l_expression)), :jm_doubleValue, [])})
        end
        throw({:jreturn, JR.scall(GDInstructionOperands, :jm_number, [this, l_expression])})
    end)
  end

  def jm_number(this, a1), do: JR.scall(GDInstructionOperands, :jm_number, [this, a1])


  def jm_paintColor(this, p_drawing, p_color, p_alpha) when (is_binary(p_color) or is_nil(p_color)) and is_integer(p_alpha) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_first = JR.index_of(p_color, ?;)
        l_last = JR.call(p_color, :jm_lastIndexOf, [?;])
        l_rgb = JR.add(JR.add((JR.parse_integer(JR.substring(p_color, 0, l_first), 10, 32) * 65536), (JR.parse_integer(JR.substring(p_color, JR.int32(l_first + 1), l_last), 10, 32) * 256)), JR.parse_integer(JR.substring(p_color, JR.int32(l_last + 1)), 10, 32))
        JR.call(p_drawing, :jm_addFillColor, [JR.call(BasicColorFactory.jm_getInstance(), :jm_createInstanceA, [JR.int32(Bitwise.bsl(p_alpha, 24)), l_rgb])])
    end)
  end

  def jm_paintColor(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_paintColor, [this, a1, a2, a3])


  def jm_draw(this, p_kind, p_args) when (is_binary(p_kind) or is_nil(p_kind)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_drawing = JR.get(__MODULE__.jm_target(this, JR.aget(p_args, 0)), :primitiveDrawing)
        jswitch = p_kind
        cond do
            jswitch == "FillOpacity" ->
                JR.put(this, :opacity, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 2)))))
                throw({:jreturn, nil})
            jswitch == "OutlineOpacity" ->
                JR.put(this, :outlineOpacity, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 2)))))
                throw({:jreturn, nil})
            jswitch == "OutlineSize" ->
                JR.put(this, :outlineWidth, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 2)))))
                throw({:jreturn, nil})
            jswitch == "FillColor" ->
                JR.rput(this, :fillColor, __MODULE__.jm_color(this, JR.aget(p_args, 1)))
                throw({:jreturn, nil})
            jswitch == "OutlineColor" ->
                JR.rput(this, :outlineColor, __MODULE__.jm_color(this, JR.aget(p_args, 1)))
                throw({:jreturn, nil})
            jswitch == "Rectangle" ->
                JR.lset(f, :x, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 1)))))
                JR.lset(f, :y, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 2)))))
                JR.lset(f, :right, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 3)))))
                JR.lset(f, :bottom, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 4)))))
                JR.lset(f, :border, JR.get(this, :outlineWidth))
                if (JR.lget(f, :border) > 0) do
                    __MODULE__.jm_paintColor(this, l_drawing, JR.get(this, :outlineColor), JR.get(this, :outlineOpacity))
                    JR.call(l_drawing, :jm_addFillRectangle, [JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :right), JR.lget(f, :bottom)])
                end
                __MODULE__.jm_paintColor(this, l_drawing, JR.get(this, :fillColor), JR.get(this, :opacity))
                JR.call(l_drawing, :jm_addFillRectangle, [JR.int32(JR.lget(f, :x) + JR.lget(f, :border)), JR.int32(JR.lget(f, :y) + JR.lget(f, :border)), JR.int32(JR.lget(f, :right) - JR.lget(f, :border)), JR.int32(JR.lget(f, :bottom) - JR.lget(f, :border))])
                throw({:jreturn, nil})
            jswitch == "Circle" ->
                JR.lset(f, :cx, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 1)))))
                JR.lset(f, :cy, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 2)))))
                JR.lset(f, :radius, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_args, 3)))))
                __MODULE__.jm_paintColor(this, l_drawing, JR.get(this, :fillColor), JR.get(this, :opacity))
                (jloop_n109559 = fn jloop_n109559, l_row ->
                  if (l_row <= JR.lget(f, :radius)) do
                    JR.lset(f, :chord, JR.int32(JR.d2i(:math.sqrt((((JR.lget(f, :radius) * 1.0) * (JR.lget(f, :radius) * 1.0)) - ((l_row * 1.0) * (l_row * 1.0)))))))
                    JR.call(l_drawing, :jm_addFillRectangle, [JR.int32(JR.lget(f, :cx) - JR.lget(f, :chord)), JR.int32(JR.lget(f, :cy) + l_row), JR.int32(JR.int32(JR.lget(f, :cx) + JR.lget(f, :chord)) + 1), JR.int32(JR.int32(JR.lget(f, :cy) + l_row) + 1)])
                    jloop_n109559.(jloop_n109559, JR.int32(l_row + 1))
                  end
                end
                jloop_n109559.(jloop_n109559, JR.int32(-JR.lget(f, :radius))))
                throw({:jreturn, nil})
            true ->
                throw({:jexception, JR.exception("UnsupportedOperationException", "Primitive drawing " <> JR.str(p_kind))})
        end
    end)
  end

  def jm_draw(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_draw, [this, a1, a2])


  def jm_color(this, p_arg) when (is_binary(p_arg) or is_nil(p_arg)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if JR.call(p_arg, :jm_contains, ["::"]), do: JR.str(__MODULE__.jm_property(this, JR.call(p_arg, :jm_replace, ["::this.gdUtil.", "::"]))), else: __MODULE__.jm_text(this, p_arg))})
    end)
  end

  def jm_color(this, a1), do: JR.scall(GDInstructionOperands, :jm_color, [this, a1])


  def jm_action(this, p_type, p_inverted, p_parameters) when (is_binary(p_type) or is_nil(p_type)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.get(this, :receiverDeleted) do
            throw({:jreturn, nil})
        end
        jswitch = p_type
        jstart = cond do
            jswitch == "PlayingCard::PlayingCard::SetCardId" -> 0
            jswitch == "Tween::TweenBehavior::AddObjectWidthTween2" or jswitch == "Tween::TweenBehavior::AddObjectHeightTween2" -> 1
            jswitch == "TextObject::ChangeColor" -> 2
            jswitch == "TextObject::ShowShadow" -> 3
            jswitch == "TextObject::SetOutline" -> 4
            jswitch == "TextObject::SetShadow" -> 5
            jswitch == "TextObject::Text::SetFontSize" -> 6
            jswitch == "TextObject::String" -> 7
            jswitch == "TiledSpriteObject::Opacity" or jswitch == "SetX" or jswitch == "SetY" -> 8
            jswitch == "RotateTowardAngle" -> 9
            jswitch == "SetAngle" -> 10
            jswitch == "AddForceTowardPosition" or jswitch == "RotateTowardPosition" -> 11
            jswitch == "AddForceAL" -> 12
            jswitch == "ClearForces" or jswitch == "Arreter" -> 13
            jswitch == "SetNumberVariable" -> 14
            jswitch == "SetBooleanVariable" -> 15
            jswitch == "SetStringVariable" -> 16
            jswitch == "SceneVariablePushNumber" or jswitch == "SceneVariableRemoveAt" or jswitch == "GlobalVariableRemoveAt" or jswitch == "GlobalVariablePushString" or jswitch == "PushStringToObjectVariable" or jswitch == "CopyVariableToArgument" or jswitch == "CopyVariableToArgument2" or jswitch == "CopyArgumentToVariable" or jswitch == "CopyArgumentToVariable2" or jswitch == "PlaySound" -> 17
            jswitch == "SetZOrder" or jswitch == "VariableRemoveChild" -> 18
            jswitch == "ResetTimer" -> 19
            jswitch == "RemoveTimer" -> 20
            jswitch == "ModVarGlobal" -> 21
            jswitch == "ModVarGlobalTxt" -> 22
            jswitch == "SetGlobalVariableAsBoolean" -> 23
            jswitch == "ResetObjectTimer" -> 24
            jswitch == "RemoveObjectTimer" -> 25
            jswitch == "SetReturnBoolean" -> 26
            jswitch == "SetReturnString" -> 27
            jswitch == "EnableEffect" or jswitch == "SetEffectStringParameter" -> 28
            jswitch == "SetSceneVariableAsBoolean" -> 29
            jswitch == "Create" -> 30
            jswitch == "ChangeWidth" or jswitch == "ChangeHeight" -> 31
            jswitch == "Delete" -> 32
            jswitch == "TopDownMovementBehavior::SimulateLeftKey" or jswitch == "TopDownMovementBehavior::SimulateRightKey" or jswitch == "TopDownMovementBehavior::SimulateUpKey" or jswitch == "TopDownMovementBehavior::SimulateDownKey" -> 33
            jswitch == "PlatformBehavior::SimulateRightKey" or jswitch == "PlatformBehavior::SimulateLeftKey" -> 34
            jswitch == "PlatformBehavior::MaxSpeed" -> 35
            jswitch == "PlatformBehavior::IgnoreDefaultControls" -> 36
            jswitch == "PlatformBehavior::ChangePlatformType" -> 37
            jswitch == "SetBooleanObjectVariable" or jswitch == "SetObjectVariableAsBoolean" -> 38
            jswitch == "SeparateFromObjects" -> 39
            jswitch == "SetStringObjectVariable" -> 40
            jswitch == "SetNumberObjectVariable" or jswitch == "ModVarObjet" -> 41
            true -> 42
        end
        JR.jswitch(fn ->
            if jstart <= 0 do
                JR.call(this, :jm_setCardId, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [JR.aget(p_parameters, 1), JR.aget(p_parameters, 1)])), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))])
                throw({:jreturn, nil})
            end
            if jstart <= 1 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startSize, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_text(this, JR.aget(p_parameters, 2)), String.ends_with?(p_type, "WidthTween2"), __MODULE__.jm_number(this, JR.aget(p_parameters, 3)), __MODULE__.jm_text(this, JR.aget(p_parameters, 4)), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((1000.0 * __MODULE__.jm_number(this, JR.aget(p_parameters, 5))))), __MODULE__.jm_truth(this, JR.aget(p_parameters, 6))])
                throw({:jreturn, nil})
            end
            if jstart <= 2 do
                JR.rput(JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_textStyle, []), :color, GDRichText.jm_rgb(__MODULE__.jm_text(this, JR.aget(p_parameters, 1))))
                throw({:jreturn, nil})
            end
            if jstart <= 3 do
                JR.put(JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_textStyle, []), :shadow, (("yes" == JR.aget(p_parameters, 1)) || (JR.aget(p_parameters, 1) == "true")))
                throw({:jreturn, nil})
            end
            if jstart <= 4 do
                JR.lset(f, :outline, JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_textStyle, []))
                JR.put(JR.lget(f, :outline), :outline, GDRichText.jm_rgb(__MODULE__.jm_text(this, JR.aget(p_parameters, 1))))
                JR.put(JR.lget(f, :outline), :outlineWidth, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 2)))))
                throw({:jreturn, nil})
            end
            if jstart <= 5 do
                JR.lset(f, :shadow, JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_textStyle, []))
                JR.put(JR.lget(f, :shadow), :shadowColor, GDRichText.jm_rgb(__MODULE__.jm_text(this, JR.aget(p_parameters, 1))))
                JR.put(JR.lget(f, :shadow), :distance, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 3)))))
                JR.put(JR.lget(f, :shadow), :direction, __MODULE__.jm_number(this, JR.aget(p_parameters, 4)))
                throw({:jreturn, nil})
            end
            if jstart <= 6 do
                JR.put(JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_textStyle, []), :size, max(1, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 2))))))
                throw({:jreturn, nil})
            end
            if jstart <= 7 do
                JR.lset(f, :label, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :content, __MODULE__.jm_text(this, JR.aget(p_parameters, 2)))
                JR.call(JR.lget(f, :label), :jm_setText, [(if ("+" == JR.aget(p_parameters, 1)), do: JR.str(JR.call(JR.lget(f, :label), :jm_Text, [])) <> JR.str(JR.lget(f, :content)), else: JR.lget(f, :content))])
                throw({:jreturn, nil})
            end
            if jstart <= 8 do
                JR.lset(f, :eventAction, (if (p_type == "SetX"), do: "MettreX", else: (if (p_type == "SetY"), do: "MettreY", else: (if (p_type == "TiledSpriteObject::Opacity"), do: "Opacity", else: p_type))))
                JR.lset(f, :actionArgs, Arrays.jm_copyOf(p_parameters, JR.alength(p_parameters)))
                if ((p_type == "SetX") || (p_type == "SetY")) do
                    JR.aset(JR.lget(f, :actionArgs), 2, JR.str(__MODULE__.jm_number(this, JR.aget(p_parameters, 2))))
                end
                JR.lset(f, :action, GDInstruction.jnew(JR.get(this, :scene), JR.get(this, :game), JR.anew(0, nil), JR.lget(f, :eventAction), false, JR.lget(f, :actionArgs)))
                JR.call(JR.get(JR.lget(f, :action), :arguments), :jm_putAll, [JR.get(this, :arguments)])
                JR.call(JR.lget(f, :action), :jm_execute, [])
                throw({:jreturn, nil})
            end
            if jstart <= 9 do
                JR.lset(f, :turning, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :difference, JR.ieee_remainder((__MODULE__.jm_number(this, JR.aget(p_parameters, 1)) - (JR.call(JR.get(JR.lget(f, :turning), :gdObject), :jm_Angle, []) * 1.0)), 360.0))
                JR.lset(f, :speedLimit, abs(__MODULE__.jm_number(this, JR.aget(p_parameters, 2))))
                JR.lset(f, :maxTurn, (if (JR.lget(f, :speedLimit) == 0.0), do: (180 * 1.0), else: (JR.lget(f, :speedLimit) * JR.call(JR.get(this, :util), :jm_TimeDelta, []))))
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_rotate, [JR.lget(f, :turning), max(-JR.lget(f, :maxTurn), min(JR.lget(f, :maxTurn), JR.lget(f, :difference)))])
                throw({:jreturn, nil})
            end
            if jstart <= 10 do
                JR.lset(f, :rotated, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.call(JR.get(JR.lget(f, :rotated), :gdObject), :jm_setAngle, [JR.int16(JR.jround(__MODULE__.jm_number(this, JR.aget(p_parameters, 2)))), JR.lget(f, :rotated)])
                throw({:jreturn, nil})
            end
            if jstart <= 11 do
                JR.lset(f, :aimed, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :dx, (__MODULE__.jm_number(this, JR.aget(p_parameters, 1)) - (JR.call(JR.get(JR.lget(f, :aimed), :gdObject), :jm_CenterX, []) * 1.0)))
                JR.lset(f, :dy, (__MODULE__.jm_number(this, JR.aget(p_parameters, 2)) - (JR.call(JR.get(JR.lget(f, :aimed), :gdObject), :jm_CenterY, []) * 1.0)))
                if ((JR.lget(f, :dx) == 0.0) && (JR.lget(f, :dy) == 0.0)) do
                    throw({:jreturn, nil})
                end
                JR.lset(f, :direction, ((:math.atan2(JR.lget(f, :dy), JR.lget(f, :dx))) * (180.0 / :math.pi())))
                if ("AddForceTowardPosition" == p_type) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_add, [JR.lget(f, :aimed), JR.lget(f, :direction), __MODULE__.jm_number(this, JR.aget(p_parameters, 3))])
                else
                    JR.lset(f, :current, (JR.call(JR.get(JR.lget(f, :aimed), :gdObject), :jm_Angle, []) * 1.0))
                    JR.lset(f, :speed, abs(__MODULE__.jm_number(this, JR.aget(p_parameters, 3))))
                    JR.lset(f, :limit, (if (JR.lget(f, :speed) == 0.0), do: (180 * 1.0), else: (JR.lget(f, :speed) * JR.call(JR.get(this, :util), :jm_TimeDelta, []))))
                    JR.lset(f, :turn, JR.ieee_remainder((JR.lget(f, :direction) - JR.lget(f, :current)), 360))
                    JR.call(JR.get(JR.lget(f, :aimed), :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.add(JR.lget(f, :current), max(-JR.lget(f, :limit), min(JR.lget(f, :limit), JR.lget(f, :turn)))))), JR.lget(f, :aimed)])
                end
                throw({:jreturn, nil})
            end
            if jstart <= 12 do
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_add, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_number(this, JR.aget(p_parameters, 1)), __MODULE__.jm_number(this, JR.aget(p_parameters, 2))])
                throw({:jreturn, nil})
            end
            if jstart <= 13 do
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_stop, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0))])
                throw({:jreturn, nil})
            end
            if jstart <= 14 do
                if __MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0)) do
                    __MODULE__.jm_assign(this, JR.get(__MODULE__.jm_target(this, "Object"), :gdObject), __MODULE__.jm_fieldPath(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), JR.aget(p_parameters, 2))
                    throw({:jreturn, nil})
                end
                __MODULE__.jm_assign(this, JR.aget(p_parameters, 0), JR.aget(p_parameters, 1), JR.aget(p_parameters, 2))
                throw({:jreturn, nil})
            end
            if jstart <= 15 do
                if __MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0)) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(__MODULE__.jm_target(this, "Object"), :gdObject), __MODULE__.jm_fieldPath(this, JR.aget(p_parameters, 0)), __MODULE__.jm_truth(this, JR.aget(p_parameters, 1))])
                    throw({:jreturn, nil})
                end
                throw(:jsbreak)
            end
            if jstart <= 16 do
                if (!__MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0)) && ("=" == JR.aget(p_parameters, 1))) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)), __MODULE__.jm_text(this, JR.aget(p_parameters, 2))])
                    throw({:jreturn, nil})
                end
                if __MODULE__.jm_hasBehaviorField(this, JR.aget(p_parameters, 0)) do
                    JR.lset(f, :prefix, (if ("+" == JR.aget(p_parameters, 1)), do: JR.str(__MODULE__.jm_behaviorField(this, JR.aget(p_parameters, 0))), else: ""))
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(__MODULE__.jm_target(this, "Object"), :gdObject), __MODULE__.jm_fieldPath(this, JR.aget(p_parameters, 0)), JR.str(JR.lget(f, :prefix)) <> JR.str(__MODULE__.jm_text(this, JR.aget(p_parameters, 2)))])
                    throw({:jreturn, nil})
                end
                throw(:jsbreak)
            end
            if jstart <= 17 do
                JR.call(JR.get(this, :game), :jm_playExtensionSound, [JR.aget(p_parameters, 1)])
                throw({:jreturn, nil})
            end
            if jstart <= 18 do
                JR.lset(f, :operation, (if ("CopyArgumentToVariable" == p_type), do: "CopyArgumentToVariable2", else: p_type))
                JR.lset(f, :copyOut, ((p_type == "CopyVariableToArgument") || (p_type == "CopyVariableToArgument2")))
                JR.lset(f, :operands, (if JR.lget(f, :copyOut), do: JR.afrom([JR.aget(p_parameters, 0), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 1))]), else: p_parameters))
                JR.lset(f, :instruction, GDInstruction.jnew(JR.get(this, :scene), JR.get(this, :game), JR.anew(0, nil), JR.lget(f, :operation), false, JR.lget(f, :operands)))
                JR.call(JR.get(JR.lget(f, :instruction), :arguments), :jm_putAll, [JR.get(this, :arguments)])
                JR.call(JR.lget(f, :instruction), :jm_execute, [])
                throw({:jreturn, nil})
            end
            if jstart <= 19 do
                JR.call(JR.get(this, :state), :jm_resetTimer, [__MODULE__.jm_text(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 20 do
                JR.call(JR.get(this, :state), :jm_removeTimer, [__MODULE__.jm_text(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 21 do
                __MODULE__.jm_assign(this, JR.get(this, :game), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), JR.aget(p_parameters, 2))
                throw({:jreturn, nil})
            end
            if jstart <= 22 do
                (
                    JR.lset(f, :path, __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)))
                    JR.lset(f, :before, (if (("+" == JR.aget(p_parameters, 1)) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :game), JR.lget(f, :path)])), do: JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :game), JR.lget(f, :path)]), :jm_toString, []), else: ""))
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :game), JR.lget(f, :path), JR.str(JR.lget(f, :before)) <> JR.str(__MODULE__.jm_text(this, JR.aget(p_parameters, 2)))])
                    throw({:jreturn, nil})
                )
            end
            if jstart <= 23 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :game), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)), __MODULE__.jm_truth(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 24 do
                JR.call(JR.get(this, :state), :jm_resetObjectTimer, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_text(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 25 do
                JR.call(JR.get(this, :state), :jm_removeObjectTimer, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_text(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 26 do
                JR.rput(this, :returned, __MODULE__.jm_truth(this, JR.aget(p_parameters, 0)))
                JR.put(this, :hasReturn, true)
                throw({:jreturn, nil})
            end
            if jstart <= 27 do
                JR.rput(this, :returned, __MODULE__.jm_text(this, JR.aget(p_parameters, 0)))
                JR.put(this, :hasReturn, true)
                throw({:jreturn, nil})
            end
            if jstart <= 28 do
                JR.lset(f, :effect, GDInstruction.jnew(JR.get(this, :scene), JR.get(this, :game), JR.anew(0, nil), p_type, false, p_parameters))
                JR.call(JR.get(JR.lget(f, :effect), :arguments), :jm_putAll, [JR.get(this, :arguments)])
                JR.call(JR.lget(f, :effect), :jm_execute, [])
                throw({:jreturn, nil})
            end
            if jstart <= 29 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 0)), __MODULE__.jm_truth(this, JR.aget(p_parameters, 1))])
                throw({:jreturn, nil})
            end
            if jstart <= 30 do
                JR.lset(f, :name, JR.aget(p_parameters, 1))
                if !JR.call(JR.get(this, :factories), :jm_containsKey, [JR.lget(f, :name)]) do
                    throw({:jexception, JR.exception("IllegalArgumentException", "No creation binding for " <> JR.str(JR.lget(f, :name)))})
                end
                JR.lset(f, :created, JR.call(JR.call(JR.get(this, :factories), :jm_get, [JR.lget(f, :name)]), :jm_create, [JR.get(this, :state), JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 2)))), JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 3)))), __MODULE__.jm_text(this, JR.aget(p_parameters, 4))]))
                JR.call(__MODULE__.jm_layers(this, JR.lget(f, :name)), :jm_add, [JR.lget(f, :created)])
                __MODULE__.jm_select(this, JR.lget(f, :name), JR.lget(f, :created))
                throw({:jreturn, nil})
            end
            if jstart <= 31 do
                JR.lset(f, :target, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :size, JR.int32(JR.d2i(__MODULE__.jm_number(this, JR.aget(p_parameters, 2)))))
                if !("=" == JR.aget(p_parameters, 1)) do
                    throw({:jexception, JR.exception("UnsupportedOperationException", JR.str(p_type) <> " " <> JR.str(JR.aget(p_parameters, 1)))})
                end
                JR.call(JR.get(JR.lget(f, :target), :gdObject), :jm_updateSize, [(if (p_type == "ChangeWidth"), do: JR.lget(f, :size), else: JR.get(JR.get(JR.lget(f, :target), :gdObject), :width)), (if (p_type == "ChangeHeight"), do: JR.lget(f, :size), else: JR.get(JR.get(JR.lget(f, :target), :gdObject), :height))])
                JR.call(JR.lget(f, :target), :jm_updateSize, [])
                throw({:jreturn, nil})
            end
            if jstart <= 32 do
                JR.jforeach(__MODULE__.jm_layers(this, JR.aget(p_parameters, 0)), fn jitem -> JR.lset(f, :anyType, jitem) end, fn ->
                    if !JR.call(JR.lget(f, :anyType), :jm_isDestroyed, []) do
                        JR.call(JR.lget(f, :anyType), :jm_setDestroyed, [true])
                    end
                end)
                JR.call(__MODULE__.jm_layers(this, JR.aget(p_parameters, 0)), :jm_clear, [])
                if (("Object" == JR.aget(p_parameters, 0)) && JR.call(JR.get(this, :arguments), :jm_containsKey, ["Behavior"])) do
                    JR.put(this, :receiverDeleted, true)
                end
                JR.call(JR.get(this, :arguments), :jm_remove, [JR.aget(p_parameters, 0)])
                throw({:jreturn, nil})
            end
            if jstart <= 33 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.substring(p_type, JR.add(JR.index_of(p_type, "::Simulate"), 10), JR.int32(JR.string_length(p_type) - 3))])
                throw({:jreturn, nil})
            end
            if jstart <= 34 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), (if String.ends_with?(p_type, "RightKey"), do: "Right", else: "Left")])
                throw({:jreturn, nil})
            end
            if jstart <= 35 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_setMaximumSpeed, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_number(this, JR.aget(p_parameters, 3))])
                throw({:jreturn, nil})
            end
            if jstart <= 36 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_ignoreControls, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), __MODULE__.jm_truth(this, JR.aget(p_parameters, 2))])
                throw({:jreturn, nil})
            end
            if jstart <= 37 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumpThrough, [__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), ("Jumpthru" == __MODULE__.jm_text(this, JR.aget(p_parameters, 2)))])
                throw({:jreturn, nil})
            end
            if jstart <= 38 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), JR.aget(p_parameters, 1), __MODULE__.jm_truth(this, JR.aget(p_parameters, 2))])
                throw({:jreturn, nil})
            end
            if jstart <= 39 do
                JR.jforeach(__MODULE__.jm_layers(this, JR.aget(p_parameters, 1)), fn jitem -> JR.lset(f, :other, jitem) end, fn ->
                    __MODULE__.jm_separate(this, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.lget(f, :other))
                end)
                throw({:jreturn, nil})
            end
            if jstart <= 40 do
                JR.lset(f, :ownerLayer, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)))
                JR.lset(f, :fieldName, __MODULE__.jm_indexedPath(this, JR.aget(p_parameters, 1)))
                JR.lset(f, :prefix, (if (("+" == JR.aget(p_parameters, 2)) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(JR.lget(f, :ownerLayer), :gdObject), JR.lget(f, :fieldName)])), do: JR.str(JR.call(JR.get(this, :variables), :jm_get, [JR.get(JR.lget(f, :ownerLayer), :gdObject), JR.lget(f, :fieldName)])), else: ""))
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :ownerLayer), :gdObject), JR.lget(f, :fieldName), JR.str(JR.lget(f, :prefix)) <> JR.str(__MODULE__.jm_text(this, JR.aget(p_parameters, 3)))])
                throw({:jreturn, nil})
            end
            if jstart <= 41 do
                __MODULE__.jm_assign(this, JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), JR.aget(p_parameters, 1), JR.aget(p_parameters, 2), JR.aget(p_parameters, 3))
                throw({:jreturn, nil})
            end
            if jstart <= 42 do
                throw(:jsbreak)
            end
        end)
        if String.starts_with?(p_type, "PrimitiveDrawing::") do
            __MODULE__.jm_draw(this, JR.substring(p_type, JR.string_length("PrimitiveDrawing::")), p_parameters)
            throw({:jreturn, nil})
        end
        if ((((p_type == "Montre") || (p_type == "Cache")) || (p_type == "Show")) || (p_type == "Hide")) do
            JR.call(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :jm_setVisible, [((p_type == "Montre") || (p_type == "Show"))])
            throw({:jreturn, nil})
        end
        l_separator = JR.call(p_type, :jm_lastIndexOf, ["::"])
        if (l_separator > 0) do
            l_member = JR.substring(p_type, JR.int32(l_separator + 2))
            if (String.starts_with?(l_member, "SetProperty") && (JR.alength(p_parameters) == 3)) do
                JR.lset(f, :behavior, JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [JR.aget(p_parameters, 1), JR.aget(p_parameters, 1)])))
                JR.lset(f, :path, __MODULE__.jm_propertyPath(this, JR.lget(f, :behavior), JR.substring(l_member, JR.string_length("SetProperty"))))
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject), JR.lget(f, :path), __MODULE__.jm_truth(this, JR.aget(p_parameters, 2))])
                throw({:jreturn, nil})
            end
            if (String.starts_with?(l_member, "SetProperty") && (JR.alength(p_parameters) == 4)) do
                JR.lset(f, :behavior, JR.str(JR.call(JR.get(this, :arguments), :jm_getOrDefault, [JR.aget(p_parameters, 1), JR.aget(p_parameters, 1)])))
                JR.lset(f, :path, __MODULE__.jm_propertyPath(this, JR.lget(f, :behavior), JR.substring(l_member, JR.string_length("SetProperty"))))
                l_owner = JR.get(__MODULE__.jm_target(this, JR.aget(p_parameters, 0)), :gdObject)
                if JR.instance_of(JR.call(JR.get(this, :variables), :jm_get, [l_owner, JR.lget(f, :path)]), String) do
                    JR.call(JR.get(this, :variables), :jm_set, [l_owner, JR.lget(f, :path), __MODULE__.jm_text(this, JR.aget(p_parameters, 3))])
                else
                    __MODULE__.jm_assign(this, l_owner, JR.lget(f, :path), JR.aget(p_parameters, 2), JR.aget(p_parameters, 3))
                end
                throw({:jreturn, nil})
            end
            if ((JR.alength(p_parameters) >= 4) && JR.call(JR.aget(p_parameters, 2), :jm_equals, ["="])) do
                l_node = JR.call(JR.get(this, :game), :jm_extensionNode, [JR.str(JR.call(p_type, :jm_replace, ["::", "__"])) <> "GDNode", JR.get(this, :registry)])
                l_objects = JR.afrom([this, __MODULE__.jm_target(this, JR.aget(p_parameters, 0)), JR.aget(p_parameters, 1), JR.box_double(__MODULE__.jm_number(this, JR.aget(p_parameters, 3)))])
                JR.call(l_node, :jm_processExtensionParams, [l_objects, JR.anew(4, 0, "I"), JR.anew(4, 0, "J"), JR.anew(4, 0.0, "F")])
                throw({:jreturn, nil})
            end
        end
        if String.starts_with?(p_type, JR.str(JR.get(this, :extension)) <> "::") do
            __MODULE__.jm_dispatch(this, p_type, p_parameters)
            throw({:jreturn, nil})
        end
        throw({:jexception, JR.exception("UnsupportedOperationException", "Extension action " <> JR.str(p_type))})
    end)
  end

  def jm_action(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_action, [this, a1, a2, a3])


  def jm_setResult(this, p_expression) when (is_binary(p_expression) or is_nil(p_expression)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :result, __MODULE__.jm_number(this, p_expression))
    end)
  end

  def jm_setResult(this, a1), do: JR.scall(GDInstructionOperands, :jm_setResult, [this, a1])
end


