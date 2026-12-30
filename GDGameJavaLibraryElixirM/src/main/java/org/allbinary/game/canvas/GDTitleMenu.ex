# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Selection and hit areas for a sprite-backed GDevelop title menu. 
defmodule GDTitleMenu do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_reset), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDTitleMenu.jnew(false, false, JR.anew(0, nil), JR.anew(0, 0, "I"))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :horizontal, false)
    JR.put(this, :keyboard, false)
    JR.put(this, :names, nil)
    JR.put(this, :disabled, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :selected, 0)
    JR.put(this, :clicked, nil)
    JR.put(this, :lastFrame, 0)
    JR.put(this, :focused, false)
    JR.put(this, :initialized, false)
    JR.put(this, :initialVisibility, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :clicked, "")
        JR.put(this, :lastFrame, -1)
        
        
        
    nil
  end


  def jnew(p_horizontal, p_keyboard, p_names, p_bounds) when is_boolean(p_horizontal) and is_boolean(p_keyboard) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_horizontal, p_keyboard, p_names, p_bounds)
    this
  end

  def jinit(this, p_horizontal, p_keyboard, p_names, p_bounds) when is_boolean(p_horizontal) and is_boolean(p_keyboard) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :horizontal, p_horizontal)
        JR.put(this, :keyboard, p_keyboard)
        JR.rput(this, :names, p_names)
        JR.rput(this, :disabled, JR.anew(JR.alength(p_names), false, "Z"))
        JR.rput(this, :bounds, p_bounds)
    end)
  end


  def jm_clicked(this) do
    _ = this
    JR.get(this, :clicked)
  end


  def jm_move(this, p_step) when is_integer(p_step) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(this, :names))) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            JR.put(this, :selected, rem((JR.int32(JR.int32(JR.get(this, :selected) + p_step) + JR.alength(JR.get(this, :names)))), JR.alength(JR.get(this, :names))))
            if !JR.aget(JR.get(this, :disabled), JR.get(this, :selected)) do
                throw(:jbreak)
            end
        end)
    end)
  end


  def jm_enable(this, p_name, p_enabled) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_enabled) do
    JR.method(fn ->
      _ = this
      _ = nil
        (jloop_n79083 = fn jloop_n79083, l_i ->
          if (l_i < JR.alength(JR.get(this, :names))) do
            if JR.call(JR.aget(JR.get(this, :names), l_i), :jm_equals, [p_name]) do
                JR.aset(JR.get(this, :disabled), l_i, !p_enabled)
                if (!p_enabled && (JR.get(this, :selected) == l_i)) do
                    __MODULE__.jm_move(this, 1)
                end
            end
            jloop_n79083.(jloop_n79083, JR.int32(l_i + 1))
          end
        end
        jloop_n79083.(jloop_n79083, 0))
    end)
  end


  def jm_show(this, p_layer, p_visible) when is_boolean(p_visible) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :initialized) do
            JR.put(this, :initialVisibility, p_visible)
            JR.put(this, :initialized, true)
        end
        JR.call(p_layer, :jm_setVisible, [p_visible])
        JR.rput(this, :clicked, "")
        JR.put(this, :focused, false)
        JR.put(this, :selected, 0)
        if ((JR.alength(JR.get(this, :disabled)) > 0) && JR.aget(JR.get(this, :disabled), 0)) do
            __MODULE__.jm_move(this, 1)
        end
    end)
  end


  def jm_reset(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :lastFrame, -1)
        (jloop_n79767 = fn jloop_n79767, l_i ->
          if (l_i < JR.alength(JR.get(this, :disabled))) do
            JR.aset(JR.get(this, :disabled), l_i, false)
            jloop_n79767.(jloop_n79767, JR.int32(l_i + 1))
          end
        end
        jloop_n79767.(jloop_n79767, 0))
        __MODULE__.jm_show(this, p_layer, JR.get(this, :initialVisibility))
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.call(p_layer, :jm_isVisible, []) || (JR.alength(JR.get(this, :names)) == 0)) do
            throw({:jreturn, false})
        end
        if (JR.get(this, :lastFrame) == JR.call(p_state, :jm_frameIndex, [])) do
            throw({:jreturn, !(JR.get(this, :clicked) == "")})
        end
        JR.put(this, :lastFrame, JR.call(p_state, :jm_frameIndex, []))
        JR.rput(this, :clicked, "")
        l_hit = JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)])
        if ((l_hit >= 0) && !JR.aget(JR.get(this, :disabled), l_hit)) do
            JR.put(this, :selected, l_hit)
            JR.put(this, :focused, true)
            JR.rput(this, :clicked, JR.aget(JR.get(this, :names), l_hit))
        else
            if JR.get(this, :keyboard) do
            l_next = (JR.call(p_state, :jm_justPressed, [(if JR.get(this, :horizontal), do: "Right", else: "Down")]) || JR.call(p_state, :jm_justPressed, [(if JR.get(this, :horizontal), do: "d", else: "s")]))
            l_previous = (JR.call(p_state, :jm_justPressed, [(if JR.get(this, :horizontal), do: "Left", else: "Up")]) || JR.call(p_state, :jm_justPressed, [(if JR.get(this, :horizontal), do: "a", else: "w")]))
            if (l_next || l_previous) do
                __MODULE__.jm_move(this, (if l_next, do: 1, else: -1))
                JR.put(this, :focused, true)
            end
            if (!JR.aget(JR.get(this, :disabled), JR.get(this, :selected)) && ((JR.call(p_state, :jm_justPressed, ["Return"]) || JR.call(p_state, :jm_justPressed, ["Space"])))) do
                JR.rput(this, :clicked, JR.aget(JR.get(this, :names), JR.get(this, :selected)))
            end
        end
        end
        throw({:jreturn, !(JR.get(this, :clicked) == "")})
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        (jloop_n81010 = fn jloop_n81010, l_i ->
          if (l_i < JR.alength(JR.get(this, :names))) do
            l_index = JR.int32(2 + JR.int32(4 * l_i))
            l_left = JR.int32(p_x + JR.aget(JR.get(this, :bounds), l_index))
            l_top = JR.int32(p_y + JR.aget(JR.get(this, :bounds), JR.int32(l_index + 1)))
            l_width = JR.aget(JR.get(this, :bounds), JR.int32(l_index + 2))
            l_height = JR.aget(JR.get(this, :bounds), JR.int32(l_index + 3))
            if JR.aget(JR.get(this, :disabled), l_i) do
                JR.call(p_graphics, :jm_setColor, [JR.int32(0x393939)])
                JR.lset(f, :row, 0)
                JR.jfor(fn -> (JR.lget(f, :row) < l_height) end, fn -> JR.lset(f, :row, JR.int32(JR.lget(f, :row) + 3)) end, fn ->
                    JR.call(p_graphics, :jm_fillRect, [l_left, JR.int32(l_top + JR.lget(f, :row)), l_width, 1])
                end)
            else
                if (JR.get(this, :focused) && (l_i == JR.get(this, :selected))) do
                JR.call(p_graphics, :jm_setColor, [JR.int32(0xffffff)])
                JR.call(p_graphics, :jm_drawRect, [JR.int32(l_left - 2), JR.int32(l_top - 2), JR.int32(l_width + 3), JR.int32(l_height + 3)])
            end
            end
            jloop_n81010.(jloop_n81010, JR.int32(l_i + 1))
          end
        end
        jloop_n81010.(jloop_n81010, 0))
    end)
  end
end


