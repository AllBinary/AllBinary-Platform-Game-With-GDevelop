# Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDInstructionVariables do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_convert, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dynamic, nil)
    JR.put(this, :fields, nil)
    JR.put(this, :removed, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :dynamic, WeakHashMap.jnew())
        JR.rput(this, :fields, J.HashMap.jnew())
        JR.rput(this, :removed, JObject.jnew())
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
        JR.call(JR.get(this, :dynamic), :jm_clear, [])
    end)
  end


  def jm_field(this, p_owner, p_key) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_type = JR.class_name(p_owner)
        if !JR.call(JR.get(this, :fields), :jm_containsKey, [l_type]) do
            l_names = J.HashMap.jnew()
            JR.jforeach(JR.call(l_type, :jm_getFields, []), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
                if !Modifier.jm_isStatic(JR.call(JR.lget(f, :field), :jm_getModifiers, [])) do
                    l_previous = JR.call(l_names, :jm_get, [JR.call(JR.lget(f, :field), :jm_getName, [])])
                    if ((l_previous == nil) || JR.call(JR.call(l_previous, :jm_getDeclaringClass, []), :jm_isAssignableFrom, [JR.call(JR.lget(f, :field), :jm_getDeclaringClass, [])])) do
                        JR.call(l_names, :jm_put, [JR.call(JR.lget(f, :field), :jm_getName, []), JR.lget(f, :field)])
                    end
                end
            end)
            JR.call(JR.get(this, :fields), :jm_put, [l_type, l_names])
        end
        if (!(p_key == "") && J.Character.jm_isDigit(JR.char_at(p_key, 0))) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :fields), :jm_get, [l_type]), :jm_get, ["_" <> JR.str(p_key)])})
        end
        throw({:jreturn, JR.call(JR.call(JR.get(this, :fields), :jm_get, [l_type]), :jm_get, [p_key])})
    end)
  end


  def jm_get(this, p_owner, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((p_owner == nil) || (p_owner == JR.get(this, :removed))) do
            throw({:jreturn, JR.get(this, :removed)})
        end
        l_dot = JR.index_of(p_path, ?.)
        if (l_dot > 0) do
            throw({:jreturn, __MODULE__.jm_get(this, __MODULE__.jm_get(this, p_owner, JR.substring(p_path, 0, l_dot)), JR.substring(p_path, JR.int32(l_dot + 1)))})
        end
        if ((JR.call(JR.class_name(p_owner), :jm_isArray, []) && !(p_path == "")) && J.Character.jm_isDigit(JR.char_at(p_path, 0))) do
            JR.lset(f, :index, JR.parse_integer(p_path, 10, 32))
            if ((JR.lget(f, :index) >= 0) && (JR.lget(f, :index) < Array.jm_getLength(p_owner))) do
                throw({:jreturn, Array.jm_get(p_owner, JR.lget(f, :index))})
            end
        end
        if ((((JR.instance_of(p_owner, J.ArrayList) || JR.instance_of(p_owner, BasicArrayList))) && !(p_path == "")) && J.Character.jm_isDigit(JR.char_at(p_path, 0))) do
            JR.lset(f, :index, JR.parse_integer(p_path, 10, 32))
            if JR.instance_of(p_owner, J.ArrayList) do
                JR.lset(f, :list, p_owner)
                throw({:jreturn, (if (JR.lget(f, :index) < JR.call(JR.lget(f, :list), :jm_size, [])), do: JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]), else: JR.get(this, :removed))})
            end
            JR.lset(f, :list, p_owner)
            throw({:jreturn, (if (JR.lget(f, :index) < JR.call(JR.lget(f, :list), :jm_size, [])), do: JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]), else: JR.get(this, :removed))})
        end
        if JR.instance_of(p_owner, Map) do
            throw({:jreturn, JR.call((p_owner), :jm_get, [p_path])})
        end
        if (JR.call(JR.get(this, :dynamic), :jm_containsKey, [p_owner]) && JR.call(JR.call(JR.get(this, :dynamic), :jm_get, [p_owner]), :jm_containsKey, [p_path])) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :dynamic), :jm_get, [p_owner]), :jm_get, [p_path])})
        end
        l_field = __MODULE__.jm_field(this, p_owner, p_path)
        if (l_field == nil) do
            if JR.instance_of(p_owner, GDVariableNames) do
                l_value = JR.call((p_owner), :jm_getVariableByName, [p_path])
                if (l_value != JR.get(GDVariableNameUtil.jm_getInstance(), :NOT_FOUND)) do
                    throw({:jreturn, l_value})
                end
            end
            throw({:jreturn, JR.get(this, :removed)})
        end
        throw({:jreturn, JR.call(l_field, :jm_get, [p_owner])})
    end)
  end


  def jm_has(this, p_owner, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.index_of(p_path, ?.) > 0) do
            l_dot = JR.index_of(p_path, ?.)
            throw({:jreturn, (__MODULE__.jm_has(this, p_owner, JR.substring(p_path, 0, l_dot)) && __MODULE__.jm_has(this, __MODULE__.jm_get(this, p_owner, JR.substring(p_path, 0, l_dot)), JR.substring(p_path, JR.int32(l_dot + 1))))})
        end
        l_value = __MODULE__.jm_get(this, p_owner, p_path)
        throw({:jreturn, ((l_value != JR.get(this, :removed)) && (l_value != nil))})
    end)
  end


  def jm_convert(p_type, p_value) do
    JR.method(fn ->
      _ = nil
        if (p_type == "String") do
            throw({:jreturn, JR.call(p_value, :jm_toString, [])})
        end
        if JR.instance_of(p_value, Number) do
            l_number = p_value
            if (p_type == J.Integer.jstatic_TYPE()) do
                throw({:jreturn, JR.call(l_number, :jm_intValue, [])})
            end
            if (p_type == J.Long.jstatic_TYPE()) do
                throw({:jreturn, JR.call(l_number, :jm_longValue, [])})
            end
            if (p_type == J.Float.jstatic_TYPE()) do
                throw({:jreturn, JR.call(l_number, :jm_floatValue, [])})
            end
            if (p_type == J.Double.jstatic_TYPE()) do
                throw({:jreturn, JR.call(l_number, :jm_doubleValue, [])})
            end
            if (p_type == J.Short.jstatic_TYPE()) do
                throw({:jreturn, JR.call(l_number, :jm_shortValue, [])})
            end
        end
        throw({:jreturn, p_value})
    end)
  end


  def jm_set(this, p_owner, p_path, p_value) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_path == "") do
            throw({:jreturn, nil})
        end
        l_dot = JR.index_of(p_path, ?.)
        if (l_dot > 0) do
            l_name = JR.substring(p_path, 0, l_dot)
            if !__MODULE__.jm_has(this, p_owner, l_name) do
                __MODULE__.jm_set(this, p_owner, l_name, J.HashMap.jnew())
            end
            __MODULE__.jm_set(this, __MODULE__.jm_get(this, p_owner, l_name), JR.substring(p_path, JR.int32(l_dot + 1)), p_value)
            throw({:jreturn, nil})
        end
        if ((JR.call(JR.class_name(p_owner), :jm_isArray, []) && J.Character.jm_isDigit(JR.char_at(p_path, 0))) && (p_value != JR.get(this, :removed))) do
            l_index = JR.parse_integer(p_path, 10, 32)
            if ((l_index >= 0) && (l_index < Array.jm_getLength(p_owner))) do
                Array.jm_set(p_owner, l_index, GDInstructionVariables.jm_convert(JR.call(JR.class_name(p_owner), :jm_getComponentType, []), p_value))
                throw({:jreturn, nil})
            end
        end
        if JR.instance_of(p_owner, Map) do
            l_values = p_owner
            if (p_value == JR.get(this, :removed)) do
                JR.call(l_values, :jm_remove, [p_path])
            else
                JR.call(l_values, :jm_put, [p_path, p_value])
            end
            throw({:jreturn, nil})
        end
        l_field = __MODULE__.jm_field(this, p_owner, p_path)
        if ((((l_field == nil) && (p_value != JR.get(this, :removed))) && JR.instance_of(p_owner, GDVariableNames)) && JR.call((p_owner), :jm_setVariableByName, [p_path, p_value])) do
            throw({:jreturn, nil})
        end
        if (((((l_field != nil) && (p_value != JR.get(this, :removed))) && !Modifier.jm_isFinal(JR.call(l_field, :jm_getModifiers, []))) && ((!JR.call(JR.call(l_field, :jm_getType, []), :jm_isPrimitive, []) || !(JR.instance_of(p_value, String))))) && ((!JR.call(JR.class_name(p_value), :jm_isArray, []) || JR.call(JR.call(l_field, :jm_getType, []), :jm_isAssignableFrom, [JR.class_name(p_value)])))) do
            JR.call(l_field, :jm_set, [p_owner, GDInstructionVariables.jm_convert(JR.call(l_field, :jm_getType, []), p_value)])
            if JR.call(JR.get(this, :dynamic), :jm_containsKey, [p_owner]) do
                JR.call(JR.call(JR.get(this, :dynamic), :jm_get, [p_owner]), :jm_remove, [p_path])
            end
        else
            __MODULE__.jm_putDynamic(this, p_owner, p_path, p_value)
        end
    end)
  end


  def jm_putDynamic(this, p_owner, p_path, p_value) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :dynamic), :jm_containsKey, [p_owner]) do
            JR.call(JR.get(this, :dynamic), :jm_put, [p_owner, J.HashMap.jnew()])
        end
        JR.call(JR.call(JR.get(this, :dynamic), :jm_get, [p_owner]), :jm_put, [p_path, p_value])
    end)
  end


  def jm_appendAll(this, p_owner, p_source, p_name) when (is_binary(p_source) or is_nil(p_source)) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_array = __MODULE__.jm_get(this, p_owner, p_source)
        l_target = __MODULE__.jm_get(this, p_owner, p_name)
        if (JR.instance_of(l_array, JArray) && JR.instance_of(l_target, JArray)) do
            l_rows = l_array
            l_previous = l_target
            l_joined = JR.anew(JR.int32(JR.alength(l_previous) + JR.alength(l_rows)), nil)
            JR.arraycopy(l_previous, 0, l_joined, 0, JR.alength(l_previous))
            (jloop_n84678 = fn jloop_n84678, l_index ->
              if (l_index < JR.alength(l_rows)) do
                JR.aset(l_joined, JR.int32(JR.alength(l_previous) + l_index), Arrays.jm_copyOf(JR.aget(l_rows, l_index), JR.alength(JR.aget(l_rows, l_index))))
                jloop_n84678.(jloop_n84678, JR.int32(l_index + 1))
              end
            end
            jloop_n84678.(jloop_n84678, 0))
            __MODULE__.jm_set(this, p_owner, p_name, l_joined)
            throw({:jreturn, nil})
        end
        l_start = Array.jm_getLength(l_target)
        l_size = Array.jm_getLength(l_array)
        l_result = Array.jm_newInstance(JR.call(JR.class_name(l_target), :jm_getComponentType, []), JR.int32(l_start + l_size))
        JR.arraycopy(l_target, 0, l_result, 0, l_start)
        (jloop_n85192 = fn jloop_n85192, l_i ->
          if (l_i < l_size) do
            l_value = Array.jm_get(l_array, l_i)
            if JR.instance_of(l_value, JArray) do
                Array.jm_set(l_result, JR.int32(l_start + l_i), Arrays.jm_copyOf(l_value, JR.alength((l_value))))
            else
                Array.jm_set(l_result, JR.int32(l_start + l_i), l_value)
            end
            jloop_n85192.(jloop_n85192, JR.int32(l_i + 1))
          end
        end
        jloop_n85192.(jloop_n85192, 0))
        __MODULE__.jm_set(this, p_owner, p_name, l_result)
    end)
  end


  def jm_reorder(this, p_owner, p_name, p_shuffle) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_shuffle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_array = __MODULE__.jm_get(this, p_owner, p_name)
        (jloop_n85781 = fn jloop_n85781, l_i ->
          if (l_i > 0) do
            if p_shuffle do
                l_pick = JR.int32(JR.d2i((((1.0 - :rand.uniform()) * ((JR.int32(l_i + 1)) * 1.0)))))
                JR.lset(f, :value, Array.jm_get(l_array, l_i))
                Array.jm_set(l_array, l_i, Array.jm_get(l_array, l_pick))
                Array.jm_set(l_array, l_pick, JR.lget(f, :value))
            else
                JR.lset(f, :minimum, l_i)
                (jloop_n85836 = fn jloop_n85836, l_j ->
                  if (l_j < l_i) do
                    if (String.to_float(String.trim(JR.call(Array.jm_get(l_array, l_j), :jm_toString, []))) < String.to_float(String.trim(JR.call(Array.jm_get(l_array, JR.lget(f, :minimum)), :jm_toString, [])))) do
                        JR.lset(f, :minimum, l_j)
                    end
                    jloop_n85836.(jloop_n85836, JR.int32(l_j + 1))
                  end
                end
                jloop_n85836.(jloop_n85836, 0))
                JR.lset(f, :value, Array.jm_get(l_array, l_i))
                Array.jm_set(l_array, l_i, Array.jm_get(l_array, JR.lget(f, :minimum)))
                Array.jm_set(l_array, JR.lget(f, :minimum), JR.lget(f, :value))
            end
            jloop_n85781.(jloop_n85781, JR.int32(l_i - 1))
          end
        end
        jloop_n85781.(jloop_n85781, (Array.jm_getLength(l_array) - 1)))
    end)
  end


  def jm_pushString(this, p_owner, p_path, p_value) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_current = __MODULE__.jm_get(this, p_owner, p_path)
        l_size = (if ((l_current != nil) && JR.call(JR.class_name(l_current), :jm_isArray, [])), do: Array.jm_getLength(l_current), else: 0)
        l_result = JR.anew(JR.int32(l_size + 1), nil)
        (jloop_n86992 = fn jloop_n86992, l_index ->
          if (l_index < l_size) do
            JR.aset(l_result, l_index, JR.str(Array.jm_get(l_current, l_index)))
            jloop_n86992.(jloop_n86992, JR.int32(l_index + 1))
          end
        end
        jloop_n86992.(jloop_n86992, 0))
        JR.aset(l_result, l_size, p_value)
        __MODULE__.jm_set(this, p_owner, p_path, l_result)
    end)
  end


  def jm_removeChild(this, p_owner, p_path, p_child) when (is_binary(p_path) or is_nil(p_path)) and (is_binary(p_child) or is_nil(p_child)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if __MODULE__.jm_has(this, p_owner, p_path) do
            __MODULE__.jm_set(this, __MODULE__.jm_get(this, p_owner, p_path), p_child, JR.get(this, :removed))
        end
    end)
  end


  def jm_childKeys(this, p_owner, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_has(this, p_owner, p_path) do
            throw({:jreturn, JR.anew(0, nil)})
        end
        l_value = __MODULE__.jm_get(this, p_owner, p_path)
        if JR.instance_of(l_value, Map) do
            JR.lset(f, :names, J.ArrayList.jnew())
            JR.jforeach(JR.call((l_value), :jm_keySet, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
                JR.call(JR.lget(f, :names), :jm_add, [JR.str(JR.lget(f, :key))])
            end)
            throw({:jreturn, JR.call(JR.lget(f, :names), :jm_toArray, [JR.anew(0, nil)])})
        end
        if ((JR.call(JR.class_name(l_value), :jm_isArray, []) || JR.instance_of(l_value, J.ArrayList)) || JR.instance_of(l_value, BasicArrayList)) do
            l_indices = JR.anew(__MODULE__.jm_count(this, p_owner, p_path), nil)
            (jloop_n88119 = fn jloop_n88119, l_index ->
              if (l_index < JR.alength(l_indices)) do
                JR.aset(l_indices, l_index, JR.str(l_index))
                jloop_n88119.(jloop_n88119, JR.int32(l_index + 1))
              end
            end
            jloop_n88119.(jloop_n88119, 0))
            throw({:jreturn, l_indices})
        end
        if ((JR.instance_of(l_value, String) || JR.instance_of(l_value, J.Boolean)) || JR.instance_of(l_value, Number)) do
            throw({:jreturn, JR.anew(0, nil)})
        end
        JR.lset(f, :names, J.ArrayList.jnew())
        JR.jforeach(JR.call(JR.class_name(l_value), :jm_getFields, []), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
            if !Modifier.jm_isStatic(JR.call(JR.lget(f, :field), :jm_getModifiers, [])) do
                JR.call(JR.lget(f, :names), :jm_add, [JR.call(JR.lget(f, :field), :jm_getName, [])])
            end
        end)
        throw({:jreturn, __MODULE__.jm_structureKeys(this, l_value, JR.call(JR.lget(f, :names), :jm_toArray, [JR.anew(0, nil)]))})
    end)
  end


  def jm_structureKeys(this, p_structure, p_declared) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_names = J.ArrayList.jnew()
        JR.jforeach(p_declared, fn jitem -> JR.lset(f, :name, jitem) end, fn ->
            if __MODULE__.jm_has(this, p_structure, JR.lget(f, :name)) do
                JR.call(l_names, :jm_add, [JR.lget(f, :name)])
            end
        end)
        if JR.call(JR.get(this, :dynamic), :jm_containsKey, [p_structure]) do
            JR.jforeach(JR.call(JR.call(JR.get(this, :dynamic), :jm_get, [p_structure]), :jm_keySet, []), fn jitem -> JR.lset(f, :name, jitem) end, fn ->
                if (!JR.call(l_names, :jm_contains, [JR.lget(f, :name)]) && __MODULE__.jm_has(this, p_structure, JR.lget(f, :name))) do
                    JR.call(l_names, :jm_add, [JR.lget(f, :name)])
                end
            end)
        end
        throw({:jreturn, JR.call(l_names, :jm_toArray, [JR.anew(0, nil)])})
    end)
  end


  def jm_count(this, p_owner, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !__MODULE__.jm_has(this, p_owner, p_name) do
            throw({:jreturn, 0})
        end
        l_value = __MODULE__.jm_get(this, p_owner, p_name)
        if JR.call(JR.class_name(l_value), :jm_isArray, []) do
            throw({:jreturn, Array.jm_getLength(l_value)})
        end
        if JR.instance_of(l_value, Map) do
            throw({:jreturn, JR.call((l_value), :jm_size, [])})
        end
        if JR.instance_of(l_value, J.ArrayList) do
            throw({:jreturn, JR.call((l_value), :jm_size, [])})
        end
        if JR.instance_of(l_value, BasicArrayList) do
            throw({:jreturn, JR.call((l_value), :jm_size, [])})
        end
        if ((JR.instance_of(l_value, Number) || JR.instance_of(l_value, String)) || JR.instance_of(l_value, J.Boolean)) do
            throw({:jreturn, 0})
        end
        JR.lset(f, :count, 0)
        JR.jforeach(JR.call(JR.class_name(l_value), :jm_getDeclaredFields, []), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
            if ((Modifier.jm_isPublic(JR.call(JR.lget(f, :field), :jm_getModifiers, [])) && !Modifier.jm_isStatic(JR.call(JR.lget(f, :field), :jm_getModifiers, []))) && __MODULE__.jm_has(this, l_value, JR.call(JR.lget(f, :field), :jm_getName, []))) do
                JR.lpostinc(f, :count, 1, :int32)
            end
        end)
        throw({:jreturn, JR.lget(f, :count)})
    end)
  end


  def jm_removeAt(this, p_owner, p_path, p_index) when (is_binary(p_path) or is_nil(p_path)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_has(this, p_owner, p_path) do
            throw({:jreturn, nil})
        end
        l_current = __MODULE__.jm_get(this, p_owner, p_path)
        if ((!JR.call(JR.class_name(l_current), :jm_isArray, []) && !(JR.instance_of(l_current, BasicArrayList))) && !(JR.instance_of(l_current, J.ArrayList))) do
            throw({:jreturn, nil})
        end
        l_size = __MODULE__.jm_count(this, p_owner, p_path)
        l_position = (if (p_index < 0), do: max(0, JR.int32(l_size + p_index)), else: p_index)
        if (l_position >= l_size) do
            throw({:jreturn, nil})
        end
        if JR.instance_of(l_current, J.ArrayList) do
            JR.call((l_current), :jm_remove, [l_position])
            throw({:jreturn, nil})
        end
        __MODULE__.jm_resize(this, p_owner, p_path, l_position, 0, false)
    end)
  end


  def jm_resize(this, p_owner, p_name, p_index, p_number, p_push) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) and is_number(p_number) and is_boolean(p_push) do
    p_number = p_number * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if !__MODULE__.jm_has(this, p_owner, p_name) do
            if p_push do
                __MODULE__.jm_set(this, p_owner, p_name, JR.afloats([p_number]))
            end
            throw({:jreturn, nil})
        end
        l_array = __MODULE__.jm_get(this, p_owner, p_name)
        l_size = __MODULE__.jm_count(this, p_owner, p_name)
        if (!p_push && (((p_index < 0) || (p_index >= l_size)))) do
            throw({:jreturn, nil})
        end
        if JR.instance_of(l_array, BasicArrayList) do
            l_list = l_array
            if p_push do
                JR.call(l_list, :jm_add, [JR.box_double(p_number)])
            else
                JR.call(l_list, :jm_remove, [p_index])
            end
            throw({:jreturn, nil})
        end
        l_type = JR.call(JR.class_name(l_array), :jm_getComponentType, [])
        if (l_type == nil) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Expected array " <> JR.str(p_name))})
        end
        l_result = Array.jm_newInstance(l_type, (if p_push, do: JR.int32(l_size + 1), else: JR.int32(l_size - 1)))
        if p_push do
            JR.arraycopy(l_array, 0, l_result, 0, l_size)
            Array.jm_set(l_result, l_size, GDInstructionVariables.jm_convert(l_type, p_number))
        else
            JR.arraycopy(l_array, 0, l_result, 0, p_index)
            JR.arraycopy(l_array, JR.int32(p_index + 1), l_result, p_index, JR.int32(JR.int32(l_size - p_index) - 1))
        end
        __MODULE__.jm_set(this, p_owner, p_name, l_result)
    end)
  end


  def jm_collect(this, p_owner, p_anyType, p_layers) when (is_binary(p_anyType) or is_nil(p_anyType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_list = JR.str(p_anyType) <> "GDGameLayerList"
        if __MODULE__.jm_has(this, p_owner, l_list) do
            __MODULE__.jm_collectList(this, __MODULE__.jm_get(this, p_owner, l_list), p_layers)
        else
            if __MODULE__.jm_has(this, p_owner, JR.str(l_list) <> "OfList") do
            __MODULE__.jm_collectList(this, __MODULE__.jm_get(this, p_owner, JR.str(l_list) <> "OfList"), p_layers)
        else
            if JR.instance_of(p_owner, GDSceneGlobals) do
            l_state = JR.get((p_owner), :instructions)
            if JR.call(JR.get(l_state, :layerListMap), :jm_containsKey, [p_anyType]) do
                __MODULE__.jm_collectList(this, JR.call(JR.get(l_state, :layerListMap), :jm_get, [p_anyType]), p_layers)
            end
        end
        end
        end
    end)
  end


  def jm_collectList(this, p_list, p_layers) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n92645 = fn jloop_n92645, l_index ->
          if (l_index < JR.call(p_list, :jm_size, [])) do
            l_element = JR.call(p_list, :jm_get, [l_index])
            if JR.instance_of(l_element, GDGameLayer) do
                JR.call(p_layers, :jm_add, [l_element])
            else
                if JR.instance_of(l_element, BasicArrayList) do
                __MODULE__.jm_collectList(this, l_element, p_layers)
            end
            end
            jloop_n92645.(jloop_n92645, JR.int32(l_index + 1))
          end
        end
        jloop_n92645.(jloop_n92645, 0))
    end)
  end
end


