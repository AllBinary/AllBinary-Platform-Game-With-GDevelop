# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
defmodule GDExtensionExpression do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(:jm_contains, 2), do: true
  def jstatic_method?(:jm_hasSelection, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_evaluate), do: GDExtensionExpression_Frame
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :game, nil)
    JR.put(this, :registry, nil)
    JR.put(this, :names, nil)
    JR.put(this, :result, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        JR.rput(this, :result, 0)
    nil
  end


  def jnew(p_id, p_game, p_registry, p_names) when is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id, p_game, p_registry, p_names)
    this
  end

  def jinit(this, p_id, p_game, p_registry, p_names) when is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_id)
        GDExtensionExpression.jinitfields(this)
        JR.rput(this, :game, p_game)
        JR.rput(this, :names, p_names)
        JR.rput(this, :registry, p_registry)
    end)
  end


  def jm_processExtensionParams(this, p_objects, p_ints, p_longs, p_floats) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_frame = GDExtensionExpression_Frame.jnew(GDSceneGlobals.jm_current(), JR.get(this, :game), JR.get(this, :registry))
        if (((p_objects != nil) && (JR.alength(p_objects) > 0)) && JR.instance_of(JR.aget(p_objects, 0), J.HashMap)) do
            JR.jforeach(JR.call((JR.aget(p_objects, 0)), :jm_entrySet, []), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
                if JR.instance_of(JR.call(JR.lget(f, :entry), :jm_getValue, []), GDGameLayer) do
                    JR.call(l_frame, :jm_bind, [JR.str(JR.call(JR.lget(f, :entry), :jm_getKey, [])), JR.call(JR.lget(f, :entry), :jm_getValue, [])])
                end
            end)
        end
        (jloop_n80689 = fn jloop_n80689, l_i ->
          if (l_i < JR.alength(JR.get(this, :names))) do
            if (((p_objects != nil) && (l_i < JR.alength(p_objects))) && (JR.aget(p_objects, l_i) != nil)) do
                JR.call(l_frame, :jm_bind, [JR.aget(JR.get(this, :names), l_i), JR.aget(p_objects, l_i)])
            else
                if ((p_ints != nil) && (l_i < JR.alength(p_ints))) do
                JR.call(l_frame, :jm_bind, [JR.aget(JR.get(this, :names), l_i), JR.aget(p_ints, l_i)])
            end
            end
            jloop_n80689.(jloop_n80689, JR.int32(l_i + 1))
          end
        end
        jloop_n80689.(jloop_n80689, 1))
        try do
            if (((p_objects != nil) && (JR.alength(p_objects) > 0)) && JR.instance_of(JR.aget(p_objects, 0), JArray)) do
                JR.jforeach(JR.aget(p_objects, 0), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
                    JR.call(l_frame, :jm_defaultValue, [JR.aget(JR.lget(f, :entry), 0), JR.aget(JR.lget(f, :entry), 1), JR.aget(JR.lget(f, :entry), 2)])
                end)
            end
            JR.call(this, :jm_evaluate, [l_frame])
            JR.rput(this, :result, (if JR.get(l_frame, :hasReturn), do: JR.get(l_frame, :returned), else: JR.box_double(JR.get(l_frame, :result))))
            throw({:jreturn, true})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :problem, jexception)
            throw({:jexception, JR.exception("IllegalStateException", JR.lget(f, :problem))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_applyTo(this, p_caller, p_layer, p_defaults) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_args = JR.anew(JR.alength(JR.get(this, :names)), nil)
        JR.aset(l_args, 0, p_defaults)
        JR.aset(l_args, 1, p_layer)
        JR.aset(l_args, 2, JR.call(p_caller, :jm_p, [1]))
        (jloop_n81856 = fn jloop_n81856, l_i ->
          if (l_i < JR.alength(l_args)) do
            l_argument = JR.call(p_caller, :jm_p, [JR.int32(l_i - 1)])
            if JR.call(this, :jm_numericParameter, [l_i]) do
                JR.aset(l_args, l_i, JR.box_double(JR.call(p_caller, :jm_n, [JR.int32(l_i - 1)])))
            else
                JR.aset(l_args, l_i, l_argument)
            end
            jloop_n81856.(jloop_n81856, JR.int32(l_i + 1))
          end
        end
        jloop_n81856.(jloop_n81856, 3))
        __MODULE__.jm_processExtensionParams(this, l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F"))
    end)
  end


  def jm_processBehavior(this, p_scene, p_params, p_types, p_index, p_picks, p_factories) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_frame = GDExtensionExpression_Frame.jnew(p_scene, JR.get(this, :game), JR.get(this, :registry))
        l_layers = J.ArrayList.jnew()
        JR.rput(l_frame, :context, p_picks)
        JR.call(l_frame, :jm_collect, [JR.aget(p_params, 0), l_layers])
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(l_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(l_layers, :jm_get, [JR.lget(f, :i)])
            if ((p_index >= 0) && (JR.lget(f, :i) != p_index)) do
                throw(:jcontinue)
            end
            if (((JR.alength(p_picks) > 0) && !GDExtensionExpression.jm_contains(p_picks, l_layer)) && GDExtensionExpression.jm_hasSelection(p_picks, l_layers)) do
                throw(:jcontinue)
            end
            l_args = JR.anew(JR.alength(JR.get(this, :names)), nil)
            JR.aset(l_args, 1, l_layer)
            (jloop_n82986 = fn jloop_n82986, l_p ->
              if ((l_p < JR.alength(p_types)) && (l_p < JR.alength(p_params))) do
                if (((("objectListOrEmptyIfJustDeclared" == JR.aget(p_types, l_p)) || ("objectList" == JR.aget(p_types, l_p)))) && (JR.alength(p_factories) > 0)) do
                    JR.aset(l_args, JR.int32(l_p + 1), JR.aget(p_factories, 0))
                else
                    if ("expression" == JR.aget(p_types, l_p)) do
                    JR.aset(l_args, JR.int32(l_p + 1), JR.box_double(JR.call(l_frame, :jm_number, [JR.aget(p_params, l_p)])))
                else
                    JR.aset(l_args, JR.int32(l_p + 1), JR.call(l_frame, :jm_text, [JR.aget(p_params, l_p)]))
                end
                end
                jloop_n82986.(jloop_n82986, JR.int32(l_p + 1))
              end
            end
            jloop_n82986.(jloop_n82986, 1))
            if (((JR.alength(l_args) == JR.int32(JR.alength(p_types) + 2)) && ("Value" == JR.aget(JR.get(this, :names), JR.int32(JR.alength(JR.get(this, :names)) - 1)))) && (JR.alength(p_params) > JR.alength(p_types))) do
                l_valueIndex = (if ("=" == JR.aget(p_params, JR.int32(JR.alength(p_types) - 1))), do: JR.alength(p_types), else: JR.int32(JR.alength(p_types) + 1))
                if (l_valueIndex < JR.alength(p_params)) do
                    JR.aset(l_args, JR.int32(JR.alength(l_args) - 1), JR.call(l_frame, :jm_number, [JR.aget(p_params, l_valueIndex)]))
                end
            end
            __MODULE__.jm_processExtensionParams(this, l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F"))
        end)
        throw({:jreturn, true})
    end)
  end

  def jm_processBehavior(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GDNode, :jm_processBehavior, [this, a1, a2, a3, a4, a5, a6])


  def jm_contains(p_picks, p_layer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.jforeach(p_picks, fn jitem -> JR.lset(f, :picked, jitem) end, fn ->
            if (JR.lget(f, :picked) == p_layer) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_hasSelection(p_picks, p_layers) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        JR.jforeach(p_picks, fn jitem -> JR.lset(f, :picked, jitem) end, fn ->
            if JR.call(p_layers, :jm_contains, [JR.lget(f, :picked)]) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_initializeBehavior(this, p_layers, p_behavior, p_defaults) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_variables = JR.get(JR.get(GDSceneGlobals.jm_current(), :instructions), :variables)
        l_initialized = "__behavior." <> JR.str(p_behavior) <> ".__initialized"
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if JR.call(l_variables, :jm_has, [JR.get(l_layer, :gdObject), l_initialized]) do
                throw(:jcontinue)
            end
            l_parameters = JR.afrom([p_defaults, l_layer, p_behavior])
            __MODULE__.jm_processExtensionParams(this, l_parameters, JR.anew(3, 0, "I"), JR.anew(3, 0, "J"), JR.anew(3, 0.0, "F"))
            JR.call(l_variables, :jm_set, [JR.get(l_layer, :gdObject), l_initialized, true])
        end)
    end)
  end

  def jm_initializeBehavior(this, a1, a2, a3), do: JR.scall(GDNode, :jm_initializeBehavior, [this, a1, a2, a3])


  def jm_stepBehavior(this, p_layers, p_behavior, p_defaults) when (is_binary(p_behavior) or is_nil(p_behavior)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(p_layers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(p_layers, :jm_get, [JR.lget(f, :i)])
            if !JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_enabled, [l_layer, p_behavior]) do
                throw(:jcontinue)
            end
            l_parameters = JR.afrom([p_defaults, l_layer, p_behavior])
            __MODULE__.jm_processExtensionParams(this, l_parameters, JR.anew(3, 0, "I"), JR.anew(3, 0, "J"), JR.anew(3, 0.0, "F"))
        end)
    end)
  end

  def jm_stepBehavior(this, a1, a2, a3), do: JR.scall(GDNode, :jm_stepBehavior, [this, a1, a2, a3])


  def jm_operatorGetter(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, ""})
    end)
  end


  def jm_numericParameter(this, p_position) when is_integer(p_position) do
    _ = this
    false
  end

  def jm_numericParameter(this, a1), do: JR.scall(GDNode, :jm_numericParameter, [this, a1])


  def jm_evaluate(this, p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("UnsupportedOperationException", "Missing expression body")})
    end)
  end


  def jm_getReturnValue(this) do
    _ = this
    JR.get(this, :result)
  end
end


