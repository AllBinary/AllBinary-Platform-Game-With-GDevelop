# Generated Code Do Not Modify
# package org.allbinary.game.layout

defmodule GDPointer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDPointer.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :visible, false)
    JR.put(this, :latestButton, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :visible, true)
        JR.put(this, :latestButton, 1)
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


  def jm_watchButtons(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_recordButton(this, p_button) when is_integer(p_button) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :latestButton, p_button)
    end)
  end


  def jm_latestButton(this) do
    _ = this
    JR.get(this, :latestButton)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDPointer.jstatic_instance()
  end


  def jm_install(p_pointer) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDPointer.jstatic_set_instance(p_pointer)
    end)
  end


  def jm_setVisible(this, p_show) when is_boolean(p_show) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :visible) != p_show) do
            JR.put(this, :visible, p_show)
            JR.call(this, :jm_updateCursor, [p_show])
        end
    end)
  end


  def jm_updateCursor(this, p_show) when is_boolean(p_show) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


