# Generated Code Do Not Modify
# package org.allbinary.game.init

defmodule GDSwtScreenshot do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDScreenshot
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_save), do: String
  def jparam_type(_), do: nil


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
    GDScreenshot.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_save(this, p_filename) when (is_binary(p_filename) or is_nil(p_filename)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_target = JR.call(JR.call(Paths.jm_get(p_filename), :jm_toAbsolutePath, []), :jm_normalize, [])
        l_display = Display.jm_getDefault()
        l_loader = ImageLoader.jnew()
        JR.call(l_display, :jm_syncExec, [GDSwtScreenshot_Anon_save_1.jnew(l_loader)])
        Files.jm_createDirectories(JR.call(l_target, :jm_getParent, []))
        JR.call(l_loader, :jm_save, [JR.call(l_target, :jm_toString, []), SWT.jstatic_IMAGE_PNG()])
    end)
  end

  def jm_save(this, a1), do: JR.scall(GDScreenshot, :jm_save, [this, a1])
end


