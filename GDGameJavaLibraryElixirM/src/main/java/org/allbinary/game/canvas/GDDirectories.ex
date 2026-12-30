# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Host capability for the synchronous, single-directory GDevelop action. 
defmodule GDDirectories do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_install, 1), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_makeDirectory), do: String
  def jparam_type(_), do: nil

def jstatic_OK(), do: "ok"
  def jstatic_set_OK(value), do: JR.static_put(__MODULE__, :OK, value)
def jstatic_ERROR(), do: "error"
  def jstatic_set_ERROR(value), do: JR.static_put(__MODULE__, :ERROR, value)
def jstatic_service(), do: JR.static_get(__MODULE__, :service, fn -> nil end)
  def jstatic_set_service(value), do: JR.static_put(__MODULE__, :service, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :service, fn -> jstatic_set_service(GDDirectories.jnew()) end)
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
        GDDirectories.jstatic_set_service(p_service)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDDirectories.jstatic_service()
  end


  def jm_desktopPath(this) do
    _ = this
    FileSystem.jm_DesktopPath()
  end


  def jm_documentsPath(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, ""})
    end)
  end


  def jm_makeDirectory(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    _ = this
    false
  end
end


