# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
defmodule GDRecolorizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_apply, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDRecolorizer.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :rules, nil)
    JR.put(this, :sources, nil)
    JR.put(this, :rendered, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :rendered, J.HashMap.jnew())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :rules, JR.anew(0, nil))
        JR.rput(this, :sources, JR.anew_of(0, fn -> JR.anew(0, nil) end))
    end)
  end


  def jnew(p_previous, p_sources, p_rule) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_previous, p_sources, p_rule)
    this
  end

  def jinit(this, p_previous, p_sources, p_rule) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :sources, p_sources)
        JR.rput(this, :rules, JR.anew(JR.int32(JR.alength(JR.get(p_previous, :rules)) + 1), nil))
        JR.arraycopy(JR.get(p_previous, :rules), 0, JR.get(this, :rules), 0, JR.alength(JR.get(p_previous, :rules)))
        JR.aset(JR.get(this, :rules), JR.alength(JR.get(p_previous, :rules)), p_rule)
    end)
  end


  def jm_apply(p_pixels, p_rules) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_pixel = Hsl.jnew(0)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(p_pixels)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_color = JR.aget(p_pixels, JR.lget(f, :i))
            if ((JR.ushr(l_color, 24)) == 0) do
                throw(:jcontinue)
            end
            JR.call(l_pixel, :jm_set, [l_color])
            JR.lset(f, :j, JR.int32(JR.alength(p_rules) - 1))
            JR.jfor(fn -> (JR.lget(f, :j) >= 0) end, fn -> JR.lpostinc(f, :j, -1, :int32) end, fn ->
                if JR.call(JR.aget(p_rules, JR.lget(f, :j)), :jm_matches, [l_pixel]) do
                    JR.aset(p_pixels, JR.lget(f, :i), Bitwise.bor((Bitwise.band(l_color, JR.int32(0xff000000))), JR.call(JR.aget(p_rules, JR.lget(f, :j)), :jm_rgb, [l_pixel])))
                    throw(:jbreak)
                end
            end)
        end)
    end)
  end


  def jm_frame(this, p_animation, p_frame) when is_integer(p_animation) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frames = JR.aget(JR.get(this, :sources), max(0, min(p_animation, JR.int32(JR.alength(JR.get(this, :sources)) - 1))))
        l_source = JR.aget(l_frames, Integer.mod(p_frame, JR.alength(l_frames)))
        if !JR.call(JR.get(this, :rendered), :jm_containsKey, [l_source]) do
            l_image = JR.call(l_source, :jm_getSource, [])
            l_width = JR.call(l_image, :jm_getWidth, [])
            l_height = JR.call(l_image, :jm_getHeight, [])
            l_pixels = JR.anew(JR.int32(l_width * l_height), 0, "I")
            JR.call(l_image, :jm_getRGB, [l_pixels, 0, l_width, 0, 0, l_width, l_height])
            GDRecolorizer.jm_apply(l_pixels, JR.get(this, :rules))
            l_mapped = GDWorldImage.jnew(l_image)
            JR.call(l_mapped, :jm_setFrame, [l_pixels])
            JR.call(JR.get(this, :rendered), :jm_put, [l_source, l_mapped])
        end
        throw({:jreturn, JR.call(JR.get(this, :rendered), :jm_get, [l_source])})
    end)
  end
end


