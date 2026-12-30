# Generated Code Do Not Modify
# package org.allbinary.game.layer

# State transitions for built-in sprite button effects with a single idle frame. 
defmodule GDButtonEffect do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_rasterize), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDButtonEffect.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :mode, nil)
    JR.put(this, :state, nil)
    JR.put(this, :target, nil)
    JR.put(this, :easing, nil)
    JR.put(this, :start, 0)
    JR.put(this, :duration, 0)
    JR.put(this, :from, 0.0)
    JR.put(this, :to, 0.0)
    JR.put(this, :value, 0.0)
    JR.put(this, :color, 0)
    JR.put(this, :fromColor, 0)
    JR.put(this, :toColor, 0)
    JR.put(this, :source, nil)
    JR.put(this, :output, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :drawWidth, 0)
    JR.put(this, :drawHeight, 0)
    JR.put(this, :thickness, 0)
    JR.put(this, :edge, 0)
    JR.put(this, :outlined, false)
    JR.put(this, :outline, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :mode, "")
        JR.rput(this, :state, "")
        JR.rput(this, :target, "")
        JR.rput(this, :easing, "")
        
        
        
        
        
        JR.put(this, :color, JR.int32(0xffffff))
        
        
        JR.rput(this, :source, JR.anew(0, 0, "I"))
        JR.rput(this, :output, JR.anew(0, 0, "I"))
        
        
        
        
        
        
        
        JR.rput(this, :outline, JR.anew(0, 0, "I"))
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
        nil
    end)
  end


  def jnew(p_mode, p_asset, p_thickness, p_outline) when (is_binary(p_mode) or is_nil(p_mode)) and (is_binary(p_asset) or is_nil(p_asset)) and is_integer(p_thickness) and (is_binary(p_outline) or is_nil(p_outline)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_mode, p_asset, p_thickness, p_outline)
    this
  end

  def jinit(this, p_mode, p_asset, p_thickness, p_outline) when (is_binary(p_mode) or is_nil(p_mode)) and (is_binary(p_asset) or is_nil(p_asset)) and is_integer(p_thickness) and (is_binary(p_outline) or is_nil(p_outline)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :mode, p_mode)
        JR.put(this, :thickness, p_thickness)
        if !(p_outline == "") do
            JR.put(this, :edge, GDRichText.jm_rgb(p_outline))
        end
        if (String.ends_with?(p_mode, "ButtonAnimationName") || String.ends_with?(p_mode, "ButtonAngleTween")) do
            throw({:jreturn, nil})
        end
        l_image = GDWorldImage.jm_load(p_asset)
        JR.put(this, :width, JR.call(l_image, :jm_getWidth, []))
        JR.put(this, :height, JR.call(l_image, :jm_getHeight, []))
        JR.rput(this, :source, JR.anew(JR.int32(JR.get(this, :width) * JR.get(this, :height)), 0, "I"))
        JR.call(l_image, :jm_getRGB, [JR.get(this, :source), 0, JR.get(this, :width), 0, 0, JR.get(this, :width), JR.get(this, :height)])
    end)
  end


  def jm_target(this) do
    _ = this
    JR.get(this, :target)
  end


  def jm_value(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_color(this) do
    _ = this
    JR.get(this, :color)
  end


  def jm_ease(this, p_t) when is_number(p_t) do
    p_t = p_t * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ("easeOutQuad" == JR.get(this, :easing)) do
            throw({:jreturn, (p_t * ((2.0 - p_t)))})
        end
        if ("easeInOutQuad" == JR.get(this, :easing)) do
            throw({:jreturn, (if (p_t < 0.5), do: ((2.0 * p_t) * p_t), else: (1.0 - ((2.0 * ((1.0 - p_t))) * ((1.0 - p_t)))))})
        end
        if ("easeOutBounce" == JR.get(this, :easing)) do
            if (p_t < (1.0 / 2.75)) do
                throw({:jreturn, ((7.5625 * p_t) * p_t)})
            end
            l_shift = (if (p_t < (2.0 / 2.75)), do: 1.5, else: (if (p_t < (2.5 / 2.75)), do: 2.25, else: 2.625))
            l_bump = (p_t - (l_shift / 2.75))
            throw({:jreturn, (((7.5625 * l_bump) * l_bump) + ((if (l_shift == 1.5), do: 0.75, else: (if (l_shift == 2.25), do: 0.9375, else: 0.984375))))})
        end
        throw({:jreturn, p_t})
    end)
  end


  def jm_update(this, p_layer, p_next, p_requested, p_now, p_easing, p_millis) when (is_binary(p_next) or is_nil(p_next)) and (is_binary(p_requested) or is_nil(p_requested)) and is_integer(p_now) and (is_binary(p_easing) or is_nil(p_easing)) and is_integer(p_millis) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_changed = !(p_next == JR.get(this, :state))
        if l_changed do
            JR.put(this, :duration, (if (JR.get(this, :state) == ""), do: 0, else: p_millis))
            JR.rput(this, :state, p_next)
            JR.put(this, :start, p_now)
            JR.rput(this, :easing, p_easing)
            JR.rput(this, :target, p_requested)
            if String.ends_with?(JR.get(this, :mode), "ButtonAnimationName") do
                if (!(p_requested == "") && JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [p_requested])])) do
                    JR.call(p_layer, :jm_resetAnimation, [])
                end
                throw({:jreturn, nil})
            end
            if String.ends_with?(JR.get(this, :mode), "ButtonColorTintTween") do
                JR.put(this, :fromColor, JR.get(this, :color))
                JR.put(this, :toColor, GDRichText.jm_rgb(p_requested))
            else
                if !String.ends_with?(JR.get(this, :mode), "ButtonObjectEffects") do
                JR.put(this, :from, JR.get(this, :value))
                JR.put(this, :to, String.to_float(String.trim(p_requested)))
            end
            end
        else
            if (JR.get(this, :duration) == 0) do
            throw({:jreturn, nil})
        end
        end
        l_elapsed = max(0, JR.int64(p_now - JR.get(this, :start)))
        if (l_elapsed >= JR.get(this, :duration)) do
            JR.put(this, :duration, 0)
        end
        l_progress = (if (JR.get(this, :duration) == 0), do: (1 * 1.0), else: __MODULE__.jm_ease(this, JR.fdiv((l_elapsed * 1.0), (JR.get(this, :duration) * 1.0))))
        JR.put(this, :value, (JR.get(this, :from) + (((JR.get(this, :to) - JR.get(this, :from))) * l_progress)))
        if String.ends_with?(JR.get(this, :mode), "ButtonAngleTween") do
            JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.get(this, :value))), p_layer])
            throw({:jreturn, nil})
        end
        if String.ends_with?(JR.get(this, :mode), "ButtonScaleTween") do
            JR.rput(JR.get(p_layer, :gdObject), :scaleX, JR.f32(JR.get(this, :value)))
            JR.rput(JR.get(p_layer, :gdObject), :scaleY, JR.f32(JR.get(this, :value)))
        end
        if String.ends_with?(JR.get(this, :mode), "ButtonColorTintTween") do
            JR.put(this, :color, 0)
            JR.lset(f, :shift, 0)
            JR.jfor(fn -> (JR.lget(f, :shift) <= 16) end, fn -> JR.lset(f, :shift, JR.int32(JR.lget(f, :shift) + 8)) end, fn ->
                l_a = Bitwise.band((JR.ushr(JR.get(this, :fromColor), Bitwise.band(JR.lget(f, :shift), 31))), 255)
                l_b = Bitwise.band((JR.ushr(JR.get(this, :toColor), Bitwise.band(JR.lget(f, :shift), 31))), 255)
                JR.put(this, :color, Bitwise.bor(JR.get(this, :color), JR.int32(Bitwise.bsl(JR.int32(JR.jround(((l_a * 1.0) + (((JR.int32(l_b - l_a)) * 1.0) * l_progress)))), Bitwise.band(JR.lget(f, :shift), 31)))))
            end)
        end
        __MODULE__.jm_rasterize(this, p_layer)
    end)
  end


  def jm_rasterize(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :source)) == 0) do
            throw({:jreturn, nil})
        end
        l_scale = String.ends_with?(JR.get(this, :mode), "ButtonScaleTween")
        JR.put(this, :drawWidth, max(1, (if l_scale, do: JR.int32(JR.jround(((JR.get(this, :width) * 1.0) * JR.get(this, :value)))), else: JR.get(JR.get(p_layer, :gdObject), :width))))
        JR.put(this, :drawHeight, max(1, (if l_scale, do: JR.int32(JR.jround(((JR.get(this, :height) * 1.0) * JR.get(this, :value)))), else: JR.get(JR.get(p_layer, :gdObject), :height))))
        l_count = JR.int32(JR.get(this, :drawWidth) * JR.get(this, :drawHeight))
        if (JR.alength(JR.get(this, :output)) < l_count) do
            JR.rput(this, :output, JR.anew(l_count, 0, "I"))
        end
        l_grey = ("BlackAndWhite" == JR.get(this, :target))
        l_brightness = (if String.ends_with?(JR.get(this, :mode), "ButtonObjectEffectTween"), do: JR.get(this, :value), else: (1 * 1.0))
        l_red = ((((Bitwise.band(Bitwise.bsr(JR.get(this, :color), 16), 255)) * 1.0) * l_brightness) / 255.0)
        l_green = ((((Bitwise.band(Bitwise.bsr(JR.get(this, :color), 8), 255)) * 1.0) * l_brightness) / 255.0)
        l_blue = ((((Bitwise.band(JR.get(this, :color), 255)) * 1.0) * l_brightness) / 255.0)
        (jloop_n77724 = fn jloop_n77724, l_y ->
          if (l_y < JR.get(this, :drawHeight)) do
            l_row = JR.int32((JR.idiv(JR.int32(l_y * JR.get(this, :height)), JR.get(this, :drawHeight))) * JR.get(this, :width))
            (jloop_n77822 = fn jloop_n77822, l_x ->
              if (l_x < JR.get(this, :drawWidth)) do
                l_px = JR.aget(JR.get(this, :source), JR.int32(l_row + JR.idiv(JR.int32(l_x * JR.get(this, :width)), JR.get(this, :drawWidth))))
                l_r = min(255, JR.int32(JR.d2i(((((Bitwise.band(Bitwise.bsr(l_px, 16), 255)) * 1.0) * l_red)))))
                l_g = min(255, JR.int32(JR.d2i(((((Bitwise.band(Bitwise.bsr(l_px, 8), 255)) * 1.0) * l_green)))))
                l_b = min(255, JR.int32(JR.d2i(((((Bitwise.band(l_px, 255)) * 1.0) * l_blue)))))
                l_rgb = (if l_grey, do: JR.int32((div((JR.int32(JR.int32(JR.int32(l_r * 299) + JR.int32(l_g * 587)) + JR.int32(l_b * 114))), 1000)) * JR.int32(0x010101)), else: Bitwise.bor(Bitwise.bor(JR.int32(Bitwise.bsl(l_r, 16)), JR.int32(Bitwise.bsl(l_g, 8))), l_b))
                JR.aset(JR.get(this, :output), JR.int32(JR.int32(l_y * JR.get(this, :drawWidth)) + l_x), Bitwise.bor((Bitwise.band(l_px, JR.int32(0xff000000))), l_rgb))
                jloop_n77822.(jloop_n77822, JR.int32(l_x + 1))
              end
            end
            jloop_n77822.(jloop_n77822, 0))
            jloop_n77724.(jloop_n77724, JR.int32(l_y + 1))
          end
        end
        jloop_n77724.(jloop_n77724, 0))
        JR.put(this, :outlined, ("Outline" == JR.get(this, :target)))
        if JR.get(this, :outlined) do
            if (JR.alength(JR.get(this, :outline)) != l_count) do
                JR.rput(this, :outline, JR.anew(l_count, 0, "I"))
            end
            (jloop_n78808 = fn jloop_n78808, l_i ->
              if (l_i < l_count) do
                JR.aset(JR.get(this, :outline), l_i, Bitwise.bor((Bitwise.band(JR.aget(JR.get(this, :output), l_i), JR.int32(0xff000000))), JR.get(this, :edge)))
                jloop_n78808.(jloop_n78808, JR.int32(l_i + 1))
              end
            end
            jloop_n78808.(jloop_n78808, 0))
        end
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :output)) == 0) do
            throw({:jreturn, false})
        end
        if JR.get(this, :outlined) do
            (jloop_n79087 = fn jloop_n79087, l_step ->
              if (l_step < 16) do
                l_dx = JR.int32(JR.jround(((JR.get(this, :thickness) * 1.0) * :math.cos((((l_step * 1.0) * J.Math.jstatic_PI()) / 8.0)))))
                l_dy = JR.int32(JR.jround(((JR.get(this, :thickness) * 1.0) * :math.sin((((l_step * 1.0) * J.Math.jstatic_PI()) / 8.0)))))
                JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :outline), 0, JR.get(this, :drawWidth), JR.int32(p_x + l_dx), JR.int32(p_y + l_dy), JR.get(this, :drawWidth), JR.get(this, :drawHeight), true])
                jloop_n79087.(jloop_n79087, JR.int32(l_step + 1))
              end
            end
            jloop_n79087.(jloop_n79087, 0))
        end
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :output), 0, JR.get(this, :drawWidth), p_x, p_y, JR.get(this, :drawWidth), JR.get(this, :drawHeight), true])
        throw({:jreturn, true})
    end)
  end
end


