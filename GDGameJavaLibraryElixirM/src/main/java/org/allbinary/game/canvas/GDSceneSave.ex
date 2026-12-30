# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Local save slots for primitive scene variables and sprite placements. 
defmodule GDSceneSave do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_capture, 1), do: true
  def jstatic_method?(:jm_restore, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_DEFAULT(), do: "default"
  def jstatic_set_DEFAULT(value), do: JR.static_put(__MODULE__, :DEFAULT, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :settings, nil)
    JR.put(this, :saveFrame, 0)
    JR.put(this, :loadFrame, 0)
    JR.put(this, :lastSave, 0)
    JR.put(this, :lastLoad, 0)
    JR.put(this, :saved, false)
    JR.put(this, :loaded, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :settings, J.HashMap.jnew())
        JR.put(this, :saveFrame, -1)
        JR.put(this, :loadFrame, -1)
        JR.put(this, :lastSave, -1)
        JR.put(this, :lastLoad, -1)
        
        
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


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :saveFrame, -1)
        JR.put(this, :loadFrame, -1)
        JR.put(this, :lastSave, -1)
        JR.put(this, :lastLoad, -1)
        JR.call(JR.get(this, :settings), :jm_clear, [])
    end)
  end


  def jm_configure(this, p_name, p_standard, p_profiles) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_standard) and (is_binary(p_profiles) or is_nil(p_profiles)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :settings), :jm_put, [p_name, Profiles.jnew(p_standard, p_profiles)])
    end)
  end


  def jm_completed(this, p_save, p_success, p_frame) when is_boolean(p_save) and is_boolean(p_success) and is_integer(p_frame) do
    _ = this
    (if p_save, do: ((JR.get(this, :saveFrame) == p_frame) && (JR.get(this, :saved) == p_success)), else: ((JR.get(this, :loadFrame) == p_frame) && (JR.get(this, :loaded) == p_success)))
  end


  def jm_elapsed(this, p_save, p_now) when is_boolean(p_save) and is_integer(p_now) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_then = (if p_save, do: JR.get(this, :lastSave), else: JR.get(this, :lastLoad))
        throw({:jreturn, (if (l_then < 0), do: (-1 * 1.0), else: (((JR.int64(p_now - l_then)) * 1.0) * 0.001))})
    end)
  end


  def jm_allowed(this, p_variable, p_profile) when (is_binary(p_variable) or is_nil(p_variable)) and (is_binary(p_profile) or is_nil(p_profile)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :settings), :jm_containsKey, [p_variable]) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :settings), :jm_get, [p_variable]), :jm_allows, [p_profile])})
        end
        throw({:jreturn, ((p_profile == "") || JR.call(GDSceneSave.jstatic_DEFAULT(), :jm_equals, [p_profile]))})
    end)
  end


  def jm_variables(this, p_vars, p_scope, p_names, p_profile, p_data, p_save) when (is_binary(p_profile) or is_nil(p_profile)) and is_boolean(p_save) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(p_names, fn jitem -> JR.lset(f, :name, jitem) end, fn ->
            if !__MODULE__.jm_allowed(this, JR.lget(f, :name), p_profile) do
                throw(:jcontinue)
            end
            if p_save do
                l_value = JR.call(p_vars, :jm_get, [p_scope, JR.lget(f, :name)])
                if ((JR.instance_of(l_value, Number) || JR.instance_of(l_value, String)) || JR.instance_of(l_value, J.Boolean)) do
                    JR.call(p_data, :jm_put, [JR.lget(f, :name), l_value])
                end
            else
                if JR.call(p_data, :jm_has, [JR.lget(f, :name)]) do
                JR.call(p_vars, :jm_set, [p_scope, JR.lget(f, :name), JR.call(p_data, :jm_get, [JR.lget(f, :name)])])
            end
            end
        end)
    end)
  end


  def jm_capture(p_factory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_records = JSONArray.jnew()
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(p_factory, :instances), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(JR.get(p_factory, :instances), :jm_get, [JR.lget(f, :i)])
            if JR.call(l_layer, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_anyType = JR.get(l_layer, :gdObject)
            l_row = JSONObject.jnew()
            JR.call(l_row, :jm_put, ["x", JR.call(l_anyType, :jm_X, [])])
            JR.call(l_row, :jm_put, ["y", JR.call(l_anyType, :jm_Y, [])])
            JR.call(l_row, :jm_put, ["angle", JR.int32(JR.call(l_anyType, :jm_Angle, []))])
            JR.call(l_row, :jm_put, ["animation", JR.get(l_anyType, :animation)])
            JR.call(l_row, :jm_put, ["z", JR.get(l_anyType, :zOrder)])
            JR.call(l_row, :jm_put, ["layer", JR.get(l_anyType, :gdLayerName)])
            JR.call(l_row, :jm_put, ["visible", JR.call(l_layer, :jm_isVisible, [])])
            JR.call(l_records, :jm_put, [l_row])
        end)
        throw({:jreturn, l_records})
    end)
  end


  def jm_restore(p_state, p_factory, p_records) do
    JR.method(fn ->
      _ = nil
        (jloop_n82166 = fn jloop_n82166, l_i ->
          if (l_i >= JR.call(p_records, :jm_length, [])) do
            JR.call((JR.call(JR.get(p_factory, :instances), :jm_get, [l_i])), :jm_setDestroyed, [true])
            jloop_n82166.(jloop_n82166, JR.int32(l_i - 1))
          end
        end
        jloop_n82166.(jloop_n82166, JR.int32(JR.call(JR.get(p_factory, :instances), :jm_size, []) - 1)))
        (jloop_n82347 = fn jloop_n82347, l_i ->
          if (l_i < JR.call(p_records, :jm_length, [])) do
            l_row = JR.call(p_records, :jm_getJSONObject, [l_i])
            l_x = JR.call(l_row, :jm_getInt, ["x"])
            l_y = JR.call(l_row, :jm_getInt, ["y"])
            l_layerName = JR.call(l_row, :jm_getString, ["layer"])
            l_layer = (if (l_i < JR.call(JR.get(p_factory, :instances), :jm_size, [])), do: JR.call(JR.get(p_factory, :instances), :jm_get, [l_i]), else: JR.call(p_factory, :jm_create, [p_state, l_x, l_y, l_layerName]))
            l_anyType = JR.get(l_layer, :gdObject)
            JR.rput(l_anyType, :gdLayerName, l_layerName)
            JR.put(l_anyType, :zOrder, JR.call(l_row, :jm_getInt, ["z"]))
            JR.call(l_layer, :jm_setPosition, [l_x, l_y, JR.get(l_anyType, :zOrder)])
            JR.call(l_layer, :jm_updateGDObject, [0])
            if JR.call(l_anyType, :jm_setAnimationByIndex, [JR.call(l_row, :jm_getInt, ["animation"])]) do
                JR.call(l_layer, :jm_resetAnimation, [])
            end
            JR.call(l_anyType, :jm_setAngle, [JR.int16(JR.call(l_row, :jm_getInt, ["angle"])), l_layer])
            if JR.call(p_state, :jm_hasPhysics, []) do
                JR.call(JR.call(p_state, :jm_physics, []), :jm_restorePlacement, [l_layer])
            end
            JR.call(l_layer, :jm_setVisible, [JR.call(l_row, :jm_getBoolean, ["visible"])])
            jloop_n82347.(jloop_n82347, JR.int32(l_i + 1))
          end
        end
        jloop_n82347.(jloop_n82347, 0))
    end)
  end


  def jm_run(this, p_state, p_scene, p_globals, p_definition, p_slot, p_profile, p_save, p_client) when (is_binary(p_slot) or is_nil(p_slot)) and (is_binary(p_profile) or is_nil(p_profile)) and is_boolean(p_save) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_name = "GDState_" <> JR.str(JR.call(JR.call(p_slot, :jm_replace, [?/, ?_]), :jm_replace, [?\\, ?_]))
        try do
            JR.lset(f, :data, nil)
            if p_save do
                JR.lset(f, :data, JSONObject.jnew())
                JR.call(JR.lget(f, :data), :jm_put, ["globals", JSONObject.jnew()])
                JR.call(JR.lget(f, :data), :jm_put, ["scene", JSONObject.jnew()])
                JR.call(JR.lget(f, :data), :jm_put, ["sprites", JSONObject.jnew()])
            else
                JR.lset(f, :data, JR.call(JR.call(JR.call(p_state, :jm_load, [l_name, p_client, false]), :jm_getJSONObject, ["snapshot"]), :jm_getJSONObject, ["value"]))
            end
            __MODULE__.jm_variables(this, JR.get(p_state, :variables), p_globals, JR.get(p_definition, :globals), p_profile, JR.call(JR.lget(f, :data), :jm_getJSONObject, ["globals"]), p_save)
            __MODULE__.jm_variables(this, JR.get(p_state, :variables), p_scene, JR.get(p_definition, :locals), p_profile, JR.call(JR.lget(f, :data), :jm_getJSONObject, ["scene"]), p_save)
            l_sprites = JR.call(JR.lget(f, :data), :jm_getJSONObject, ["sprites"])
            JR.jforeach(JR.call(JR.get(p_definition, :types), :jm_keySet, []), fn jitem -> JR.lset(f, :type, jitem) end, fn ->
                if !JR.call(JR.call(JR.get(p_definition, :profiles), :jm_get, [JR.lget(f, :type)]), :jm_allows, [p_profile]) do
                    throw(:jcontinue)
                end
                l_factory = JR.call(JR.get(p_definition, :types), :jm_get, [JR.lget(f, :type)])
                if p_save do
                    JR.call(l_sprites, :jm_put, [JR.lget(f, :type), GDSceneSave.jm_capture(l_factory)])
                else
                    if JR.call(l_sprites, :jm_has, [JR.lget(f, :type)]) do
                    GDSceneSave.jm_restore(p_state, l_factory, JR.call(l_sprites, :jm_getJSONArray, [JR.lget(f, :type)]))
                end
                end
            end)
            if p_save do
                JR.call(p_state, :jm_storeValue, [l_name, JSONObject.jnew(), "snapshot", JR.lget(f, :data), p_client])
                JR.put(this, :lastSave, JR.call(p_state, :jm_sceneTime, []))
                JR.put(this, :saved, true)
            else
                JR.put(this, :lastLoad, JR.call(p_state, :jm_sceneTime, []))
                JR.put(this, :loaded, true)
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :failure, jexception)
            if p_save do
                JR.put(this, :saved, false)
            else
                JR.put(this, :loaded, false)
            end
                    true -> throw({:jexception, jexception})
                end
        end
        if p_save do
            JR.put(this, :saveFrame, JR.call(p_state, :jm_frameIndex, []))
        else
            JR.put(this, :loadFrame, JR.call(p_state, :jm_frameIndex, []))
        end
        throw({:jreturn, (if p_save, do: JR.get(this, :saved), else: JR.get(this, :loaded))})
    end)
  end
end


