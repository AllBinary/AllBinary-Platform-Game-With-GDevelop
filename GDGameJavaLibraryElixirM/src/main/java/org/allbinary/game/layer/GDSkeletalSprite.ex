# Generated Code Do Not Modify
# package org.allbinary.game.layer

# A single optional animation binding per live layer. 
defmodule GDSkeletalSprite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_register, 2), do: true
  def jstatic_method?(:jm_update, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)
def jstatic_FACTORIES(), do: JR.static_get(__MODULE__, :FACTORIES, fn -> nil end)
  def jstatic_set_FACTORIES(value), do: JR.static_put(__MODULE__, :FACTORIES, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDSkeletalSprite.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :FACTORIES, fn -> jstatic_set_FACTORIES(J.HashMap.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :fractionalMillis, 0.0)
    JR.put(this, :horizontalAnchor, 0.0)
    JR.put(this, :verticalAnchor, 0.0)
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


  def jm_offsetX(this, p_width) when is_integer(p_width) do
    _ = this
    JR.jroundf((JR.i2f(p_width) * JR.get(this, :horizontalAnchor)))
  end


  def jm_offsetY(this, p_height) when is_integer(p_height) do
    _ = this
    JR.jroundf((JR.i2f(p_height) * JR.get(this, :verticalAnchor)))
  end


  def jm_scaledMillis(this, p_elapsed, p_speed) when is_integer(p_elapsed) and is_number(p_speed) do
    p_speed = JR.f32(p_speed)
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_elapsed <= 0) || (p_speed == 0.0)) do
            throw({:jreturn, 0})
        end
        l_scaled = JR.add(JR.get(this, :fractionalMillis), (p_elapsed * abs((p_speed * 1.0))))
        l_whole = JR.d2l(l_scaled)
        JR.put(this, :fractionalMillis, (l_scaled - (l_whole * 1.0)))
        throw({:jreturn, l_whole})
    end)
  end


  def jm_register(p_key, p_factory) when (is_binary(p_key) or is_nil(p_key)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(GDSkeletalSprite.jstatic_FACTORIES(), :jm_put, [p_key, p_factory])
    end)
  end


  def jm_update(p_layer, p_key, p_millis) when (is_binary(p_key) or is_nil(p_key)) and is_integer(p_millis) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (JR.get(p_layer, :skeleton) == GDSkeletalSprite.jstatic_EMPTY()) do
            l_factory = JR.call(GDSkeletalSprite.jstatic_FACTORIES(), :jm_get, [p_key])
            if (l_factory == nil) do
                throw({:jexception, JR.exception("IllegalStateException", "Missing skeletal sprite factory " <> JR.str(p_key))})
            end
            l_width = JR.get(JR.get(p_layer, :gdObject), :width)
            l_height = JR.get(JR.get(p_layer, :gdObject), :height)
            if ((l_width <= 0) || (l_height <= 0)) do
                throw({:jreturn, nil})
            end
            JR.rput(p_layer, :skeleton, JR.call(l_factory, :jm_create, [l_width, l_height]))
        end
        l_clip = JR.call(JR.get(p_layer, :gdObject), :jm_getAnimationFromIndex, [JR.get(JR.get(p_layer, :gdObject), :animation)])
        JR.call(JR.get(p_layer, :skeleton), :jm_setMixDuration, [JR.get(JR.get(p_layer, :gdObject), :animationMixingDuration)])
        l_pixels = JR.call(JR.get(p_layer, :skeleton), :jm_advance, [l_clip, (if JR.get(p_layer, :animationPaused), do: 0, else: JR.call(JR.get(p_layer, :skeleton), :jm_scaledMillis, [p_millis, JR.get(JR.get(p_layer, :gdObject), :timeScale)]))])
        if (JR.alength(l_pixels) != 0) do
            if (JR.alength(JR.get(p_layer, :worldImage)) == 0) do
                l_first = MidpImage.jm_createRGBImage(l_pixels, JR.get(JR.get(p_layer, :gdObject), :width), JR.get(JR.get(p_layer, :gdObject), :height), true)
                JR.rput(p_layer, :worldImage, JR.afrom([GDWorldImage.jnew(l_first)]))
            end
            JR.call(JR.aget(JR.get(p_layer, :worldImage), 0), :jm_setFrame, [l_pixels])
        end
    end)
  end


  def jm_setMixDuration(this, p_seconds) when is_number(p_seconds) do
    p_seconds = JR.f32(p_seconds)
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_advance(this, p_clip, p_millis) when (is_binary(p_clip) or is_nil(p_clip)) and is_integer(p_millis) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.anew(0, 0, "I")})
    end)
  end
end


