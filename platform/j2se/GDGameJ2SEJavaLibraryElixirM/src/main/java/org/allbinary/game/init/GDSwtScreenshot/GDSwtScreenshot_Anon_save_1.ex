# Generated Code Do Not Modify
# package org.allbinary.game.init.GDSwtScreenshot

defmodule GDSwtScreenshot_Anon_save_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :loader, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_loader) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_loader)
    this
  end

  def jinit(this, p_loader) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :loader, p_loader)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_device = JR.call(DeviceFactory.jm_getDevice(), :jm_getDeviceDisplay, [])
        l_frame = JR.call(l_device, :jm_getDisplayImage, [])
        if ((l_frame == nil) || JR.call(JR.get(l_frame, :image), :jm_isDisposed, [])) do
            throw({:jexception, JR.exception("IllegalStateException", "No game frame available")})
        end
        JR.rput(JR.get(this, :loader), :data, JR.afrom([JR.call(JR.get(l_frame, :image), :jm_getImageData, [])]))
    end)
  end
end


