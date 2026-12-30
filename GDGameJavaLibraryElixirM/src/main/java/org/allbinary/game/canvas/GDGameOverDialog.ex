# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Score and retry controls for the GameOverDialog extension. 
defmodule GDGameOverDialog do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDGameOverDialog.jnew("", "", "", 0, JR.anew(0, 0, "I"))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :header, nil)
    JR.put(this, :highScore, nil)
    JR.put(this, :retry, nil)
    JR.put(this, :maximum, 0)
    JR.put(this, :bounds, nil)
    JR.put(this, :ready, false)
    JR.put(this, :scoreLabel, nil)
    JR.put(this, :challenge, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :scoreLabel, "")
        JR.rput(this, :challenge, "")
    nil
  end


  def jnew(p_header, p_highScore, p_retry, p_maximum, p_bounds) when (is_binary(p_header) or is_nil(p_header)) and (is_binary(p_highScore) or is_nil(p_highScore)) and (is_binary(p_retry) or is_nil(p_retry)) and is_integer(p_maximum) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_header, p_highScore, p_retry, p_maximum, p_bounds)
    this
  end

  def jinit(this, p_header, p_highScore, p_retry, p_maximum, p_bounds) when (is_binary(p_header) or is_nil(p_header)) and (is_binary(p_highScore) or is_nil(p_highScore)) and (is_binary(p_retry) or is_nil(p_retry)) and is_integer(p_maximum) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :header, p_header)
        JR.rput(this, :highScore, p_highScore)
        JR.rput(this, :retry, p_retry)
        JR.put(this, :maximum, p_maximum)
        JR.rput(this, :bounds, p_bounds)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :ready, false)
    end)
  end


  def jm_setScore(this, p_score) when is_integer(p_score) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scoreLabel, "You got " <> JR.str(p_score) <> " points!")
        JR.rput(this, :challenge, (if (p_score < JR.get(this, :maximum)), do: "Can you get " <> JR.str(JR.get(this, :maximum)) <> " points?", else: JR.get(this, :highScore)))
        JR.put(this, :ready, true)
    end)
  end


  def jm_retryClicked(this, p_state, p_layer) do
    _ = this
    ((JR.get(this, :ready) && JR.call(p_layer, :jm_isVisible, [])) && (JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)]) == 0))
  end


  def jm_paint(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((!JR.get(this, :ready) || (p_width <= 0)) || (p_height <= 0)) || (JR.aget(JR.get(this, :bounds), 0) <= 0)) || (JR.aget(JR.get(this, :bounds), 1) <= 0)) do
            throw({:jreturn, nil})
        end
        l_font = JR.call(p_graphics, :jm_getFont, [])
        l_color = JR.call(p_graphics, :jm_getColor, [])
        try do
            l_center = JR.int32(p_x + div(p_width, 2))
            GDSettingsDialog.jm_box(p_graphics, p_x, p_y, p_width, p_height, JR.int32(0x20213b))
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), max(12, div(p_height, 11)))])
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :header), l_center, JR.int32(p_y + div(p_height, 4)))
            JR.call(p_graphics, :jm_setFont, [MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), max(10, div(p_height, 16)))])
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :scoreLabel), l_center, JR.int32(p_y + div(JR.int32(p_height * 2), 5)))
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :challenge), l_center, JR.int32(p_y + div(JR.int32(p_height * 3), 5)))
            l_left = JR.int32(p_x + JR.idiv(JR.int32(JR.aget(JR.get(this, :bounds), 2) * p_width), JR.aget(JR.get(this, :bounds), 0)))
            l_top = JR.int32(p_y + JR.idiv(JR.int32(JR.aget(JR.get(this, :bounds), 3) * p_height), JR.aget(JR.get(this, :bounds), 1)))
            l_w = JR.idiv(JR.int32(JR.aget(JR.get(this, :bounds), 4) * p_width), JR.aget(JR.get(this, :bounds), 0))
            l_h = JR.idiv(JR.int32(JR.aget(JR.get(this, :bounds), 5) * p_height), JR.aget(JR.get(this, :bounds), 1))
            GDSettingsDialog.jm_box(p_graphics, l_left, l_top, l_w, l_h, JR.int32(0x783ac2))
            GDSettingsDialog.jm_center(p_graphics, JR.get(this, :retry), JR.int32(l_left + div(l_w, 2)), JR.int32(l_top + div(l_h, 2)))
        after
            JR.call(p_graphics, :jm_setFont, [l_font])
            JR.call(p_graphics, :jm_setColor, [l_color])
        end
    end)
  end
end


