# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Passive GamepadTester row. Only the local input adapter updates controller state. 
defmodule GDGamepadTester do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_CELL(), do: 100
  def jstatic_set_CELL(value), do: JR.static_put(__MODULE__, :CELL, value)
def jstatic_MARKER(), do: 16
  def jstatic_set_MARKER(value), do: JR.static_put(__MODULE__, :MARKER, value)
def jstatic_TRAVEL(), do: 34
  def jstatic_set_TRAVEL(value), do: JR.static_put(__MODULE__, :TRAVEL, value)
def jstatic_WHITE(), do: JR.int32(0xffffff)
  def jstatic_set_WHITE(value), do: JR.static_put(__MODULE__, :WHITE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :state, nil)
    JR.put(this, :controls, nil)
    JR.put(this, :sceneWidth, 0)
    JR.put(this, :sceneHeight, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :player, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :controls, J.ArrayList.jnew())
        
        
        
        
        
    nil
  end


  def jnew(p_state, p_player, p_specs, p_width, p_height, p_sceneWidth, p_sceneHeight) when is_integer(p_player) and is_integer(p_width) and is_integer(p_height) and is_integer(p_sceneWidth) and is_integer(p_sceneHeight) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_state, p_player, p_specs, p_width, p_height, p_sceneWidth, p_sceneHeight)
    this
  end

  def jinit(this, p_state, p_player, p_specs, p_width, p_height, p_sceneWidth, p_sceneHeight) when is_integer(p_player) and is_integer(p_width) and is_integer(p_height) and is_integer(p_sceneWidth) and is_integer(p_sceneHeight) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :state, p_state)
        JR.put(this, :player, p_player)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :sceneWidth, p_sceneWidth)
        JR.put(this, :sceneHeight, p_sceneHeight)
        JR.jforeach(p_specs, fn jitem -> JR.lset(f, :spec, jitem) end, fn ->
            if ((JR.alength(JR.lget(f, :spec)) == 5) && !JR.call(JR.aget(JR.lget(f, :spec), 2), :jm_isEmpty, [])) do
                JR.call(JR.get(this, :controls), :jm_add, [GDGamepadTester_Control.jnew(p_state, JR.lget(f, :spec))])
            end
        end)
    end)
  end


  def jm_connected(this) do
    _ = this
    !JR.call(JR.call(JR.get(this, :state), :jm_gamepadType, [JR.get(this, :player)]), :jm_isEmpty, [])
  end


  def jm_direction(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.get(this, :player), "Right"]) do
            throw({:jreturn, "Right"})
        end
        if JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.get(this, :player), "Left"]) do
            throw({:jreturn, "Left"})
        end
        if JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.get(this, :player), "Down"]) do
            throw({:jreturn, "Down"})
        end
        if JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.get(this, :player), "Up"]) do
            throw({:jreturn, "Up"})
        end
        throw({:jreturn, "Default"})
    end)
  end


  def jm_offset(this, p_right, p_vertical) when is_boolean(p_right) and is_boolean(p_vertical) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.jroundf((JR.i2f(GDGamepadTester.jstatic_TRAVEL()) * JR.call(JR.get(this, :state), :jm_axisValue, [JR.get(this, :player), (if p_right, do: "Right", else: "Left"), (if p_vertical, do: "Vertical", else: "Horizontal")])))})
    end)
  end


  def jm_draw(this, p_graphics, p_control, p_left, p_top, p_scale, p_alpha, p_direction) when is_integer(p_left) and is_integer(p_top) and is_number(p_scale) and is_integer(p_alpha) and (is_binary(p_direction) or is_nil(p_direction)) do
    p_scale = p_scale * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (("Dpad" == JR.get(p_control, :name)) && !(p_direction == JR.get(p_control, :frame))) do
            throw({:jreturn, nil})
        end
        l_down = JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.get(this, :player), JR.get(p_control, :button)])
        JR.lset(f, :x, JR.get(p_control, :x))
        JR.lset(f, :y, JR.get(p_control, :y))
        JR.lset(f, :w, GDGamepadTester.jstatic_CELL())
        JR.lset(f, :h, GDGamepadTester.jstatic_CELL())
        if ("Cursor" == JR.get(p_control, :frame)) do
            l_right = ("RightStick" == JR.get(p_control, :name))
            JR.lset(f, :w, GDGamepadTester.jstatic_MARKER())
            JR.lset(f, :h, GDGamepadTester.jstatic_MARKER())
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) + JR.int32(div((JR.int32(GDGamepadTester.jstatic_CELL() - JR.lget(f, :w))), 2) + __MODULE__.jm_offset(this, l_right, false))))
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + JR.int32(div((JR.int32(GDGamepadTester.jstatic_CELL() - JR.lget(f, :h))), 2) + __MODULE__.jm_offset(this, l_right, true))))
        else
            if ("Bar" == JR.get(p_control, :frame)) do
            if !l_down do
                throw({:jreturn, nil})
            end
            JR.lset(f, :x, JR.int32(JR.lget(f, :x) + 14))
            JR.lset(f, :y, JR.int32(JR.lget(f, :y) + 90))
            JR.lset(f, :w, 72)
            JR.lset(f, :h, 6)
        end
        end
        l_screenX = JR.int32(p_left + JR.int32(JR.jround(((JR.lget(f, :x) * 1.0) * p_scale))))
        l_screenY = JR.int32(p_top + JR.int32(JR.jround(((JR.lget(f, :y) * 1.0) * p_scale))))
        l_screenW = JR.int32(JR.jround(((JR.lget(f, :w) * 1.0) * p_scale)))
        l_screenH = JR.int32(JR.jround(((JR.lget(f, :h) * 1.0) * p_scale)))
        if (l_down && !("Bar" == JR.get(p_control, :frame))) do
            JR.call(p_graphics, :jm_setColor, [JR.int32(0xfff7bd53)])
            JR.call(p_graphics, :jm_fillRect, [l_screenX, l_screenY, l_screenW, l_screenH])
        end
        if (((p_alpha == 255) && (l_screenW == JR.call(JR.call(JR.get(p_control, :image), :jm_getSource, []), :jm_getWidth, []))) && (l_screenH == JR.call(JR.call(JR.get(p_control, :image), :jm_getSource, []), :jm_getHeight, []))) do
            JR.call(p_graphics, :jm_drawImage, [JR.call(JR.get(p_control, :image), :jm_getSource, []), l_screenX, l_screenY, JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
        else
            JR.call(JR.get(p_control, :image), :jm_draw, [p_graphics, l_screenX, l_screenY, 0, l_screenW, l_screenH, Bitwise.bor(JR.int32(Bitwise.bsl(p_alpha, 24)), GDGamepadTester.jstatic_WHITE())])
        end
    end)
  end


  def jm_paint(this, p_graphics, p_layer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_alpha = JR.int32(JR.get(JR.get(p_layer, :gdObject), :opacity))
        if (l_alpha <= 0) do
            throw({:jreturn, nil})
        end
        l_availableWidth = JR.call(p_graphics, :jm_getClipWidth, [])
        l_availableHeight = JR.call(p_graphics, :jm_getClipHeight, [])
        l_scale = (if ((((JR.get(this, :sceneWidth) > 0) && (JR.get(this, :sceneHeight) > 0)) && (l_availableWidth > 0)) && (l_availableHeight > 0)), do: min(1.0, min(JR.fdiv((l_availableWidth * 1.0), (JR.get(this, :sceneWidth) * 1.0)), JR.fdiv((l_availableHeight * 1.0), (JR.get(this, :sceneHeight) * 1.0)))), else: 1)
        l_left = JR.int32(JR.jround(((p_x * 1.0) * l_scale)))
        l_top = JR.int32(JR.jround(((p_y * 1.0) * l_scale)))
        l_oldColor = JR.call(p_graphics, :jm_getColor, [])
        l_oldFont = JR.call(p_graphics, :jm_getFont, [])
        try do
            l_online = __MODULE__.jm_connected(this)
            JR.call(p_graphics, :jm_setColor, [(if l_online, do: JR.int32(0xff404040), else: JR.int32(0xff292929))])
            JR.call(p_graphics, :jm_fillRect, [l_left, l_top, JR.int32(JR.jround(((JR.get(this, :width) * 1.0) * l_scale))), JR.int32(JR.jround(((JR.get(this, :height) * 1.0) * l_scale)))])
            l_direction = __MODULE__.jm_direction(this)
            JR.jforeach(JR.get(this, :controls), fn jitem -> JR.lset(f, :control, jitem) end, fn ->
                __MODULE__.jm_draw(this, p_graphics, JR.lget(f, :control), l_left, l_top, l_scale, l_alpha, l_direction)
            end)
            l_center = JR.int32(l_left + JR.int32(JR.jround((65.0 * l_scale))))
            JR.call(p_graphics, :jm_setColor, [(if l_online, do: JR.int32(0xffe4e4e4), else: JR.int32(0xff989898))])
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), max(12, JR.int32(JR.d2i(((46.0 * l_scale))))))])
            JR.call(p_graphics, :jm_drawString, ["P" <> JR.str(JR.get(this, :player)), l_center, JR.int32(l_top + JR.int32(JR.d2i(((53.0 * l_scale))))), JR.bit_or(Graphics.jstatic_HCENTER(), Graphics.jstatic_TOP())])
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), max(9, JR.int32(JR.d2i(((16.0 * l_scale))))))])
            JR.call(p_graphics, :jm_drawString, [(if l_online, do: "Connected", else: "Disconnected"), l_center, JR.int32(l_top + JR.int32(JR.d2i(((123.0 * l_scale))))), JR.bit_or(Graphics.jstatic_HCENTER(), Graphics.jstatic_TOP())])
        after
            JR.call(p_graphics, :jm_setFont, [l_oldFont])
            JR.call(p_graphics, :jm_setColor, [l_oldColor])
        end
    end)
  end
end


