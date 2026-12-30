# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Picks are scoped by the generated condition/action IDs, including parent event picks. 
defmodule GDInstanceSelection do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_include), do: GDGameLayer
  def jparam_type(:jm_includes), do: GDGameLayer
  def jparam_type(:jm_consider), do: GDGameLayer
  def jparam_type(:jm_restrict), do: J.ArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :members, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :members, IdentityHashMap.jnew())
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
        JR.call(JR.get(this, :members), :jm_clear, [])
    end)
  end


  def jm_include(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :members), :jm_put, [p_layer, true])
    end)
  end


  def jm_includes(this, p_layer) do
    _ = this
    JR.call(true, :jm_equals, [JR.call(JR.get(this, :members), :jm_get, [p_layer])])
  end


  def jm_consider(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :members), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(this, :members), :jm_put, [p_layer, false])
        end
    end)
  end


  def jm_restrict(this, p_layers) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n73716 = fn jloop_n73716, l_i ->
          if (l_i >= 0) do
            l_layer = JR.call(p_layers, :jm_get, [l_i])
            if JR.call(false, :jm_equals, [JR.call(JR.get(this, :members), :jm_get, [l_layer])]) do
                JR.call(p_layers, :jm_remove, [l_i])
            end
            jloop_n73716.(jloop_n73716, JR.int32(l_i - 1))
          end
        end
        jloop_n73716.(jloop_n73716, JR.int32(JR.call(p_layers, :jm_size, []) - 1)))
    end)
  end


  def jm_choose(this, p_layers, p_random) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :live, 0)
        JR.jforeach(p_layers, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            __MODULE__.jm_consider(this, JR.lget(f, :layer))
            if !JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                JR.lpostinc(f, :live, 1, :int32)
            end
        end)
        if (JR.lget(f, :live) == 0) do
            throw({:jreturn, false})
        end
        JR.lset(f, :index, JR.call(p_random, :jm_nextInt, [JR.lget(f, :live)]))
        JR.jforeach(p_layers, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if (!JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) && (JR.lpostinc(f, :index, -1, :int32) == 0)) do
                __MODULE__.jm_include(this, JR.lget(f, :layer))
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_facing(this, p_subjects, p_targets, p_tolerance, p_inverted) when is_number(p_tolerance) and is_boolean(p_inverted) do
    p_tolerance = p_tolerance * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :matched, false)
        if !p_inverted do
            JR.jforeach(p_targets, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
                __MODULE__.jm_consider(this, JR.lget(f, :layer))
            end)
        end
        JR.jforeach(p_subjects, fn jitem -> JR.lset(f, :first, jitem) end, fn ->
            __MODULE__.jm_consider(this, JR.lget(f, :first))
            if JR.call(JR.lget(f, :first), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_subject = JR.get(JR.lget(f, :first), :gdObject)
            l_x = ((JR.call(l_subject, :jm_X, []) * 1.0) + ((JR.get(l_subject, :width) * 1.0) * 0.5))
            l_y = ((JR.call(l_subject, :jm_Y, []) * 1.0) + ((JR.get(l_subject, :height) * 1.0) * 0.5))
            JR.lset(f, :any, false)
            JR.jforeach(p_targets, fn jitem -> JR.lset(f, :second, jitem) end, fn ->
                if ((JR.lget(f, :first) == JR.lget(f, :second)) || JR.call(JR.lget(f, :second), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                l_target = JR.get(JR.lget(f, :second), :gdObject)
                l_dx = (((JR.call(l_target, :jm_X, []) * 1.0) + ((JR.get(l_target, :width) * 1.0) * 0.5)) - l_x)
                l_dy = (((JR.call(l_target, :jm_Y, []) * 1.0) + ((JR.get(l_target, :height) * 1.0) * 0.5)) - l_y)
                l_angle = ((:math.atan2(l_dy, l_dx)) * (180.0 / :math.pi()))
                l_delta = JR.ieee_remainder(((JR.call(l_subject, :jm_Angle, []) * 1.0) - l_angle), 360.0)
                if (abs(l_delta) <= (p_tolerance * 0.5)) do
                    JR.lset(f, :any, true)
                    if !p_inverted do
                        __MODULE__.jm_include(this, JR.lget(f, :second))
                    end
                end
            end)
            if (JR.lget(f, :any) != p_inverted) do
                __MODULE__.jm_include(this, JR.lget(f, :first))
                JR.lset(f, :matched, true)
            end
        end)
        throw({:jreturn, JR.lget(f, :matched)})
    end)
  end
end


