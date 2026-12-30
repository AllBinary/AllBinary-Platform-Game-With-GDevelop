# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDSceneSave

defmodule Definition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :profiles, nil)
    JR.put(this, :types, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :locals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :profiles, J.HashMap.jnew())
        JR.rput(this, :types, J.HashMap.jnew())
        JR.rput(this, :globals, J.ArrayList.jnew())
        JR.rput(this, :locals, J.ArrayList.jnew())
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


  def jm_variable(this, p_name, p_global) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_global) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_global do
            JR.call(JR.get(this, :globals), :jm_add, [p_name])
        else
            JR.call(JR.get(this, :locals), :jm_add, [p_name])
        end
    end)
  end


  def jm_anyType(this, p_name, p_factory, p_standard, p_profiles) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_standard) and (is_binary(p_profiles) or is_nil(p_profiles)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :profiles), :jm_put, [p_name, Profiles.jnew(p_standard, p_profiles)])
        JR.call(JR.get(this, :types), :jm_put, [p_name, p_factory])
    end)
  end
end


