# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDSettingsDialog

defmodule Values do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_bind), do: AbeClientInformationInterface
  def jparam_type(:jm_number), do: String
  def jparam_type(:jm_label), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :settings, nil)
    JR.put(this, :active, nil)
    JR.put(this, :client, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :settings, J.HashMap.jnew())
        JR.rput(this, :active, "")
        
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


  def jm_bind(this, p_client) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :client, p_client)
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :settings), :jm_clear, [])
        JR.rput(this, :active, "")
    end)
  end


  def jm_register(this, p_state, p_dialog, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :active, JR.get(p_dialog, :storage))
        l_key = JR.str(JR.get(this, :active)) <> "/" <> JR.str(JR.get(p_item, :id))
        if JR.call(JR.get(this, :settings), :jm_containsKey, [l_key]) do
            throw({:jreturn, JR.call(JR.get(this, :settings), :jm_get, [l_key])})
        end
        if (JR.get(p_dialog, :save) && !(JR.get(this, :active) == "")) do
            l_record = JR.call(p_state, :jm_load, [JR.get(this, :active), JR.get(this, :client), true])
            if JR.call(l_record, :jm_has, [JR.get(p_item, :id)]) do
                l_entry = JR.call(l_record, :jm_get, [JR.get(p_item, :id)])
                l_number = (if JR.instance_of(l_entry, JSONObject), do: JR.call((l_entry), :jm_get, ["value"]), else: l_entry)
                JR.call(p_item, :jm_assign, [String.to_float(String.trim(JR.call(l_number, :jm_toString, [])))])
            end
        end
        JR.call(JR.get(this, :settings), :jm_put, [l_key, p_item])
        throw({:jreturn, p_item})
    end)
  end


  def jm_write(this, p_state, p_dialog, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :active, JR.get(p_dialog, :storage))
        if (JR.get(p_dialog, :save) && !(JR.get(this, :active) == "")) do
            JR.call(p_state, :jm_storeValue, [JR.get(this, :active), JR.call(p_state, :jm_load, [JR.get(this, :active), JR.get(this, :client), false]), JR.get(p_item, :id), JR.get(p_item, :value), JR.get(this, :client)])
        end
    end)
  end


  def jm_number(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_key = JR.str(JR.get(this, :active)) <> "/" <> JR.str(p_id)
        throw({:jreturn, (if JR.call(JR.get(this, :settings), :jm_containsKey, [l_key]), do: JR.get(JR.call(JR.get(this, :settings), :jm_get, [l_key]), :value), else: (0 * 1.0))})
    end)
  end


  def jm_label(this, p_id) when (is_binary(p_id) or is_nil(p_id)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_key = JR.str(JR.get(this, :active)) <> "/" <> JR.str(p_id)
        throw({:jreturn, (if JR.call(JR.get(this, :settings), :jm_containsKey, [l_key]), do: JR.call(JR.call(JR.get(this, :settings), :jm_get, [l_key]), :jm_label, []), else: "")})
    end)
  end
end


