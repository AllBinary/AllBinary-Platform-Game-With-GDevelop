# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDSettingsDialog

defmodule GDSettingsDialog_Item do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :kind, 0)
    JR.put(this, :id, nil)
    JR.put(this, :low, 0.0)
    JR.put(this, :high, 0.0)
    JR.put(this, :step, 0.0)
    JR.put(this, :initial, 0.0)
    JR.put(this, :choices, nil)
    JR.put(this, :suffix, nil)
    JR.put(this, :value, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_kind, p_id, p_low, p_high, p_step, p_initial, p_choices, p_suffix) when is_integer(p_kind) and (is_binary(p_id) or is_nil(p_id)) and is_number(p_low) and is_number(p_high) and is_number(p_step) and is_number(p_initial) and (is_binary(p_suffix) or is_nil(p_suffix)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_kind, p_id, p_low, p_high, p_step, p_initial, p_choices, p_suffix)
    this
  end

  def jinit(this, p_kind, p_id, p_low, p_high, p_step, p_initial, p_choices, p_suffix) when is_integer(p_kind) and (is_binary(p_id) or is_nil(p_id)) and is_number(p_low) and is_number(p_high) and is_number(p_step) and is_number(p_initial) and (is_binary(p_suffix) or is_nil(p_suffix)) do
    p_low = p_low * 1.0
    p_high = p_high * 1.0
    p_step = p_step * 1.0
    p_initial = p_initial * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :kind, p_kind)
        JR.rput(this, :id, p_id)
        JR.put(this, :low, p_low)
        JR.put(this, :high, max(p_low, p_high))
        JR.put(this, :step, (if (p_step > 0.0), do: p_step, else: (1 * 1.0)))
        JR.put(this, :initial, p_initial)
        JR.rput(this, :choices, p_choices)
        JR.rput(this, :suffix, p_suffix)
        __MODULE__.jm_assign(this, p_initial)
    end)
  end


  def jm_assign(this, p_requested) when is_number(p_requested) do
    p_requested = p_requested * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_snapped = JR.add(JR.get(this, :low), (JR.jround(JR.fdiv(((p_requested - JR.get(this, :low))), JR.get(this, :step))) * JR.get(this, :step)))
        JR.put(this, :value, max(JR.get(this, :low), min(JR.get(this, :high), (JR.jround((l_snapped * 1000000.0)) / 1000000.0))))
    end)
  end


  def jm_label(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :kind) == GDSettingsDialog.jstatic_TOGGLE()) do
            throw({:jreturn, (if (JR.get(this, :value) >= 0.5), do: "On", else: "Off")})
        end
        if ((JR.get(this, :kind) == GDSettingsDialog.jstatic_CHOICE()) && (JR.alength(JR.get(this, :choices)) > 0)) do
            throw({:jreturn, JR.call(JR.aget(JR.get(this, :choices), JR.int32(JR.d2i(JR.get(this, :value)))), :jm_trim, [])})
        end
        throw({:jreturn, JR.str(((if (JR.get(this, :value) == (JR.d2l(JR.get(this, :value)) * 1.0)), do: JR.str(JR.d2l(JR.get(this, :value))), else: JR.str(JR.get(this, :value))))) <> JR.str(JR.get(this, :suffix))})
    end)
  end
end


