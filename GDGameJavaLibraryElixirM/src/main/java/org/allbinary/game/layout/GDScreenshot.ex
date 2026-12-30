# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Capture the game's published frame through the current rendering backend. 
defmodule GDScreenshot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_save), do: String
  def jparam_type(_), do: nil

def jstatic_backend(), do: JR.static_get(__MODULE__, :backend, fn -> nil end)
  def jstatic_set_backend(value), do: JR.static_put(__MODULE__, :backend, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :backend, fn -> jstatic_set_backend(GDScreenshot.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_install(p_service) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        GDScreenshot.jstatic_set_backend(p_service)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDScreenshot.jstatic_backend()
  end


  def jm_desktopPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(J.File.jnew(J.System.jm_getProperty("user.home"), "Desktop"), :jm_getPath, [])})
    end)
  end


  def jm_save(this, p_filename) when (is_binary(p_filename) or is_nil(p_filename)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("UnsupportedOperationException", "No screenshot backend installed")})
    end)
  end
end


