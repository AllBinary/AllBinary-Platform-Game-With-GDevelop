# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Local queued dialogue and choices. The event sheet owns the results of each choice. 
defmodule GDDialogueBox do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_open), do: GDInstructionState
  def jparam_type(:jm_close), do: GDInstructionState
  def jparam_type(:jm_advance), do: GDInstructionState
  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)
def jstatic_WIDTH(), do: 0
  def jstatic_set_WIDTH(value), do: JR.static_put(__MODULE__, :WIDTH, value)
def jstatic_HEIGHT(), do: 1
  def jstatic_set_HEIGHT(value), do: JR.static_put(__MODULE__, :HEIGHT, value)
def jstatic_BODY_LEFT(), do: 2
  def jstatic_set_BODY_LEFT(value), do: JR.static_put(__MODULE__, :BODY_LEFT, value)
def jstatic_BODY_TOP(), do: 3
  def jstatic_set_BODY_TOP(value), do: JR.static_put(__MODULE__, :BODY_TOP, value)
def jstatic_BODY_WIDTH(), do: 4
  def jstatic_set_BODY_WIDTH(value), do: JR.static_put(__MODULE__, :BODY_WIDTH, value)
def jstatic_FULL_LEFT(), do: 5
  def jstatic_set_FULL_LEFT(value), do: JR.static_put(__MODULE__, :FULL_LEFT, value)
def jstatic_BUTTON_WIDTH(), do: 6
  def jstatic_set_BUTTON_WIDTH(value), do: JR.static_put(__MODULE__, :BUTTON_WIDTH, value)
def jstatic_BUTTON_HEIGHT(), do: 7
  def jstatic_set_BUTTON_HEIGHT(value), do: JR.static_put(__MODULE__, :BUTTON_HEIGHT, value)
def jstatic_SIDE_MARGIN(), do: 8
  def jstatic_set_SIDE_MARGIN(value), do: JR.static_put(__MODULE__, :SIDE_MARGIN, value)
def jstatic_MINIMUM_WIDTH(), do: 9
  def jstatic_set_MINIMUM_WIDTH(value), do: JR.static_put(__MODULE__, :MINIMUM_WIDTH, value)
def jstatic_GAP(), do: 10
  def jstatic_set_GAP(value), do: JR.static_put(__MODULE__, :GAP, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDDialogueBox.jnew(0, false, false, false, false, false, false, false, "", 0, JR.anew(0, 0, "I"))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :lines, nil)
    JR.put(this, :ids, nil)
    JR.put(this, :labels, nil)
    JR.put(this, :starts, nil)
    JR.put(this, :ends, nil)
    JR.put(this, :initialSpeed, 0.0)
    JR.put(this, :openOnAdd, false)
    JR.put(this, :anywhere, false)
    JR.put(this, :initialPause, false)
    JR.put(this, :escape, false)
    JR.put(this, :initialPortrait, false)
    JR.put(this, :closeAtEnd, false)
    JR.put(this, :controls, false)
    JR.put(this, :widthMode, nil)
    JR.put(this, :spacing, 0)
    JR.put(this, :style, nil)
    JR.put(this, :bounds, nil)
    JR.put(this, :current, 0)
    JR.put(this, :focused, 0)
    JR.put(this, :speed, 0.0)
    JR.put(this, :revealed, 0.0)
    JR.put(this, :priorScale, 0.0)
    JR.put(this, :open, false)
    JR.put(this, :pause, false)
    JR.put(this, :portrait, false)
    JR.put(this, :pendingClose, false)
    JR.put(this, :layoutDirty, false)
    JR.put(this, :picked, nil)
    JR.put(this, :inputFrame, 0)
    JR.put(this, :openedFrame, 0)
    JR.put(this, :pickedFrame, 0)
    JR.put(this, :advancedFrame, 0)
    JR.put(this, :typedFrame, 0)
    JR.put(this, :finishedFrame, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lines, J.ArrayList.jnew())
        JR.rput(this, :ids, J.ArrayList.jnew())
        JR.rput(this, :labels, J.ArrayList.jnew())
        JR.rput(this, :starts, J.ArrayList.jnew())
        JR.rput(this, :ends, J.ArrayList.jnew())
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
        
        
        
        
        JR.put(this, :priorScale, 1.0)
        
        
        
        
        
        JR.rput(this, :picked, "")
        JR.put(this, :inputFrame, -1)
        JR.put(this, :openedFrame, -1)
        JR.put(this, :pickedFrame, -1)
        JR.put(this, :advancedFrame, -1)
        JR.put(this, :typedFrame, -1)
        JR.put(this, :finishedFrame, -1)
    nil
  end


  def jnew(p_speed, p_openOnAdd, p_anywhere, p_pause, p_escape, p_portrait, p_closeAtEnd, p_controls, p_widthMode, p_spacing, p_style) when is_number(p_speed) and is_boolean(p_openOnAdd) and is_boolean(p_anywhere) and is_boolean(p_pause) and is_boolean(p_escape) and is_boolean(p_portrait) and is_boolean(p_closeAtEnd) and is_boolean(p_controls) and (is_binary(p_widthMode) or is_nil(p_widthMode)) and is_integer(p_spacing) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_speed, p_openOnAdd, p_anywhere, p_pause, p_escape, p_portrait, p_closeAtEnd, p_controls, p_widthMode, p_spacing, p_style)
    this
  end

  def jinit(this, p_speed, p_openOnAdd, p_anywhere, p_pause, p_escape, p_portrait, p_closeAtEnd, p_controls, p_widthMode, p_spacing, p_style) when is_number(p_speed) and is_boolean(p_openOnAdd) and is_boolean(p_anywhere) and is_boolean(p_pause) and is_boolean(p_escape) and is_boolean(p_portrait) and is_boolean(p_closeAtEnd) and is_boolean(p_controls) and (is_binary(p_widthMode) or is_nil(p_widthMode)) and is_integer(p_spacing) do
    p_speed = p_speed * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :initialSpeed, p_speed)
        JR.put(this, :openOnAdd, p_openOnAdd)
        JR.put(this, :anywhere, p_anywhere)
        JR.put(this, :initialPause, p_pause)
        JR.put(this, :escape, p_escape)
        JR.put(this, :initialPortrait, p_portrait)
        JR.put(this, :closeAtEnd, p_closeAtEnd)
        JR.put(this, :controls, p_controls)
        JR.rput(this, :widthMode, p_widthMode)
        JR.put(this, :spacing, p_spacing)
        JR.rput(this, :style, p_style)
        __MODULE__.jm_reset(this)
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_clear(this)
        JR.put(this, :open, false)
        JR.put(this, :pause, JR.get(this, :initialPause))
        JR.put(this, :portrait, JR.get(this, :initialPortrait))
        JR.put(this, :speed, JR.get(this, :initialSpeed))
        JR.put(this, :inputFrame, -1)
        JR.put(this, :openedFrame, -1)
        JR.put(this, :pickedFrame, -1)
        JR.put(this, :finishedFrame, -1)
        JR.put(this, :advancedFrame, -1)
        JR.put(this, :typedFrame, -1)
        JR.rput(this, :picked, "")
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :lines), :jm_clear, [])
        JR.call(JR.get(this, :ids), :jm_clear, [])
        JR.call(JR.get(this, :labels), :jm_clear, [])
        JR.put(this, :current, 0)
        JR.put(this, :focused, 0)
        JR.put(this, :revealed, 0.0)
        JR.put(this, :layoutDirty, true)
        JR.rput(this, :bounds, JR.anew(0, 0, "I"))
    end)
  end


  def jm_setPause(this, p_state, p_pause) when is_boolean(p_pause) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :open) && (JR.get(this, :pause) != p_pause)) do
            if p_pause do
                JR.put(this, :priorScale, JR.get(p_state, :timeScale))
                JR.put(p_state, :timeScale, 0.0)
            else
                JR.put(p_state, :timeScale, JR.get(this, :priorScale))
            end
        end
        JR.put(this, :pause, p_pause)
    end)
  end


  def jm_setPortrait(this, p_portrait) when is_boolean(p_portrait) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :portrait, p_portrait)
        JR.put(this, :layoutDirty, true)
    end)
  end


  def jm_setSpeed(this, p_speed) when is_number(p_speed) do
    p_speed = p_speed * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :speed, p_speed)
        if (p_speed <= 0.0) do
            __MODULE__.jm_skip(this)
        end
    end)
  end


  def jm_open(this, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :open) && JR.get(this, :pause)) do
            JR.put(this, :priorScale, JR.get(p_state, :timeScale))
            JR.put(p_state, :timeScale, 0.0)
        end
        JR.put(this, :open, true)
        JR.put(this, :openedFrame, JR.call(p_state, :jm_frameIndex, []))
        JR.put(this, :inputFrame, JR.get(this, :openedFrame))
        JR.put(this, :pendingClose, false)
        JR.put(this, :current, 0)
        __MODULE__.jm_loadLine(this)
    end)
  end


  def jm_close(this, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :open) && JR.get(this, :pause)) do
            JR.put(p_state, :timeScale, JR.get(this, :priorScale))
        end
        JR.put(this, :open, false)
        JR.put(this, :pendingClose, false)
    end)
  end


  def jm_addLine(this, p_state, p_speaker, p_body, p_portrait, p_replace) when (is_binary(p_speaker) or is_nil(p_speaker)) and (is_binary(p_body) or is_nil(p_body)) and (is_binary(p_portrait) or is_nil(p_portrait)) and is_boolean(p_replace) do
    JR.method(fn ->
      _ = this
      _ = nil
        if p_replace do
            __MODULE__.jm_clear(this)
        end
        JR.call(JR.get(this, :lines), :jm_add, [GDDialogueBox_Line.jnew(p_speaker, p_body, p_portrait)])
        JR.put(this, :pendingClose, false)
        if (!JR.get(this, :open) && ((JR.get(this, :openOnAdd) || p_replace))) do
            __MODULE__.jm_open(this, p_state)
        else
            if (JR.call(JR.get(this, :lines), :jm_size, []) == 1) do
            __MODULE__.jm_loadLine(this)
        end
        end
    end)
  end


  def jm_addChoice(this, p_id, p_label) when (is_binary(p_id) or is_nil(p_id)) and (is_binary(p_label) or is_nil(p_label)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :ids), :jm_add, [p_id])
        JR.call(JR.get(this, :labels), :jm_add, [p_label])
        JR.put(this, :layoutDirty, true)
    end)
  end


  def jm_loadLine(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :focused, 0)
        JR.put(this, :revealed, 0.0)
        JR.put(this, :layoutDirty, true)
        if (JR.get(this, :speed) <= 0.0) do
            __MODULE__.jm_skip(this)
        end
    end)
  end


  def jm_skip(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :current) < JR.call(JR.get(this, :lines), :jm_size, [])) do
            JR.put(this, :revealed, (JR.call(JR.get(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)]), :body), :jm_length, []) * 1.0))
        end
    end)
  end


  def jm_typing(this) do
    _ = this
    ((JR.get(this, :open) && (JR.get(this, :current) < JR.call(JR.get(this, :lines), :jm_size, []))) && (JR.get(this, :revealed) < (JR.call(JR.get(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)]), :body), :jm_length, []) * 1.0)))
  end


  def jm_waiting(this) do
    _ = this
    (((JR.get(this, :open) && !__MODULE__.jm_typing(this)) && (JR.int32(JR.get(this, :current) + 1) == JR.call(JR.get(this, :lines), :jm_size, []))) && !JR.call(JR.get(this, :ids), :jm_isEmpty, []))
  end


  def jm_isOpen(this) do
    _ = this
    JR.get(this, :open)
  end


  def jm_finished(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :finishedFrame) == p_frame)
  end


  def jm_advanced(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :advancedFrame) == p_frame)
  end


  def jm_typed(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :typedFrame) == p_frame)
  end


  def jm_chose(this, p_frame) when is_integer(p_frame) do
    _ = this
    (JR.get(this, :pickedFrame) == p_frame)
  end


  def jm_picked(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if __MODULE__.jm_chose(this, p_frame), do: JR.get(this, :picked), else: "")})
    end)
  end


  def jm_focusedChoice(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if __MODULE__.jm_waiting(this), do: JR.call(JR.get(this, :ids), :jm_get, [JR.get(this, :focused)]), else: "")})
    end)
  end


  def jm_speaker(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if JR.call(JR.get(this, :lines), :jm_isEmpty, []), do: "", else: JR.get(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)]), :speaker))})
    end)
  end


  def jm_portrait(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if JR.call(JR.get(this, :lines), :jm_isEmpty, []), do: "", else: JR.get(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)]), :portrait))})
    end)
  end


  def jm_lineIndex(this) do
    _ = this
    JR.get(this, :current)
  end


  def jm_lineCount(this) do
    _ = this
    JR.call(JR.get(this, :lines), :jm_size, [])
  end


  def jm_advance(this, p_state) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (!JR.get(this, :open) || JR.call(JR.get(this, :lines), :jm_isEmpty, [])) do
            throw({:jreturn, nil})
        end
        if __MODULE__.jm_typing(this) do
            __MODULE__.jm_skip(this)
        else
            if __MODULE__.jm_waiting(this) do
            JR.rput(this, :picked, JR.call(JR.get(this, :ids), :jm_get, [JR.get(this, :focused)]))
            JR.put(this, :pickedFrame, JR.call(p_state, :jm_frameIndex, []))
            __MODULE__.jm_clear(this)
            JR.put(this, :pendingClose, JR.get(this, :closeAtEnd))
        else
            if (JR.int32(JR.get(this, :current) + 1) < JR.call(JR.get(this, :lines), :jm_size, [])) do
            JR.postinc(this, :current, 1, :int32)
            JR.put(this, :advancedFrame, JR.call(p_state, :jm_frameIndex, []))
            __MODULE__.jm_loadLine(this)
        else
            JR.put(this, :finishedFrame, JR.call(p_state, :jm_frameIndex, []))
            __MODULE__.jm_clear(this)
            if JR.get(this, :closeAtEnd) do
                __MODULE__.jm_close(this, p_state)
            end
        end
        end
        end
    end)
  end


  def jm_input(this, p_state, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_frame = JR.call(p_state, :jm_frameIndex, [])
        if (!JR.get(this, :open) || (JR.get(this, :inputFrame) == l_frame)) do
            throw({:jreturn, nil})
        end
        JR.put(this, :inputFrame, l_frame)
        if JR.get(this, :pendingClose) do
            __MODULE__.jm_close(this, p_state)
            throw({:jreturn, nil})
        end
        if __MODULE__.jm_typing(this) do
            l_before = JR.int32(JR.d2i(JR.get(this, :revealed)))
            JR.put(this, :revealed, min(JR.call(JR.get(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)]), :body), :jm_length, []), (JR.get(this, :revealed) + (JR.get(this, :speed) * JR.get(p_state, :dialogueDelta)))))
            if (JR.int32(JR.d2i(JR.get(this, :revealed))) > l_before) do
                JR.put(this, :typedFrame, l_frame)
            end
        end
        if (((!JR.get(this, :controls) || !JR.call(p_layer, :jm_isVisible, [])) || !JR.call(p_state, :jm_layerVisible, [JR.get(JR.get(p_layer, :gdObject), :gdLayerName)])) || (JR.int64(l_frame - JR.get(this, :openedFrame)) < 2)) do
            throw({:jreturn, nil})
        end
        if (JR.get(this, :escape) && JR.call(p_state, :jm_justPressed, ["Escape"])) do
            __MODULE__.jm_close(this, p_state)
            throw({:jreturn, nil})
        end
        if __MODULE__.jm_waiting(this) do
            if (JR.alength(JR.get(this, :bounds)) != JR.int32(2 + JR.int32(4 * JR.call(JR.get(this, :ids), :jm_size, [])))) do
                __MODULE__.jm_choiceBounds(this, JR.call(p_layer, :jm_getYP, []), JR.anew(0, 0, "I"))
            end
            l_hit = JR.call(p_state, :jm_titleHit, [p_layer, JR.get(this, :bounds)])
            if (l_hit >= 0) do
                JR.put(this, :focused, l_hit)
                __MODULE__.jm_advance(this, p_state)
                throw({:jreturn, nil})
            end
            if (JR.call(p_state, :jm_justPressed, ["Up"]) || JR.call(p_state, :jm_justPressed, ["w"])) do
                JR.put(this, :focused, rem((JR.int32(JR.int32(JR.get(this, :focused) + JR.call(JR.get(this, :ids), :jm_size, [])) - 1)), JR.call(JR.get(this, :ids), :jm_size, [])))
            else
                if (JR.call(p_state, :jm_justPressed, ["Down"]) || JR.call(p_state, :jm_justPressed, ["s"])) do
                JR.put(this, :focused, rem((JR.int32(JR.get(this, :focused) + 1)), JR.call(JR.get(this, :ids), :jm_size, [])))
            end
            end
        else
            if (if JR.get(this, :anywhere), do: JR.call(p_state, :jm_hasDialogueClick, []), else: JR.call(p_state, :jm_clicked, [p_layer])) do
            __MODULE__.jm_advance(this, p_state)
            throw({:jreturn, nil})
        end
        end
        if (JR.call(p_state, :jm_justPressed, ["Space"]) || JR.call(p_state, :jm_justPressed, ["Return"])) do
            __MODULE__.jm_advance(this, p_state)
        end
    end)
  end


  def jm_choiceBounds(this, p_originY, p_measured) when is_integer(p_originY) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_width = JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_WIDTH())
        l_height = JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_HEIGHT())
        l_margin = JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_SIDE_MARGIN())
        l_h = JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BUTTON_HEIGHT())
        l_stack = JR.int32(JR.int32(JR.call(JR.get(this, :ids), :jm_size, []) * (JR.int32(l_h + JR.get(this, :spacing)))) - JR.get(this, :spacing))
        l_gap = JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_GAP())
        l_top = (if (p_originY >= JR.int32(JR.int32(l_stack + l_gap) + 8)), do: JR.int32(JR.int32(-l_stack) - l_gap), else: JR.int32(l_height + l_gap))
        l_shape = JR.anew(JR.int32(2 + JR.int32(4 * JR.call(JR.get(this, :ids), :jm_size, []))), 0, "I")
        JR.aset(l_shape, 0, l_width)
        JR.aset(l_shape, 1, l_height)
        JR.lset(f, :widest, 0)
        JR.jforeach(p_measured, fn jitem -> JR.lset(f, :label, jitem) end, fn ->
            JR.lset(f, :widest, max(JR.lget(f, :widest), JR.lget(f, :label)))
        end)
        (jloop_n86699 = fn jloop_n86699, l_i ->
          if (l_i < JR.call(JR.get(this, :ids), :jm_size, [])) do
            JR.lset(f, :w, JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BUTTON_WIDTH()))
            if ((l_i < JR.alength(p_measured)) && String.starts_with?(JR.get(this, :widthMode), "Fit to")) do
                l_text = (if (JR.get(this, :widthMode) == "Fit to each label"), do: JR.aget(p_measured, l_i), else: JR.lget(f, :widest))
                JR.lset(f, :w, min(JR.int32(l_width - JR.int32(2 * l_margin)), max(JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_MINIMUM_WIDTH()), JR.int32(l_text + l_h))))
            end
            l_start = JR.int32(2 + JR.int32(l_i * 4))
            JR.aset(l_shape, l_start, JR.int32(JR.int32(l_width - l_margin) - JR.lget(f, :w)))
            JR.aset(l_shape, JR.int32(l_start + 1), JR.int32(l_top + JR.int32(l_i * (JR.int32(l_h + JR.get(this, :spacing))))))
            JR.aset(l_shape, JR.int32(l_start + 2), JR.lget(f, :w))
            JR.aset(l_shape, JR.int32(l_start + 3), l_h)
            jloop_n86699.(jloop_n86699, JR.int32(l_i + 1))
          end
        end
        jloop_n86699.(jloop_n86699, 0))
        JR.rput(this, :bounds, l_shape)
    end)
  end


  def jm_layoutBodyText(this, p_text, p_font, p_width) when (is_binary(p_text) or is_nil(p_text)) and is_integer(p_width) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :starts), :jm_clear, [])
        JR.call(JR.get(this, :ends), :jm_clear, [])
        JR.lset(f, :first, 0)
        JR.jwhile(fn -> (JR.lget(f, :first) < JR.string_length(p_text)) end, fn ->
            JR.lset(f, :end, JR.lget(f, :first))
            JR.lset(f, :space, -1)
            JR.jwhile(fn -> ((JR.lget(f, :end) < JR.string_length(p_text)) && (JR.char_at(p_text, JR.lget(f, :end)) != ?\n)) end, fn ->
                if ((JR.lget(f, :end) > JR.lget(f, :first)) && (JR.call(p_font, :jm_stringWidth, [JR.substring(p_text, JR.lget(f, :first), JR.int32(JR.lget(f, :end) + 1))]) > p_width)) do
                    throw(:jbreak)
                end
                if (JR.char_at(p_text, JR.lget(f, :end)) == ?\s) do
                    JR.lset(f, :space, JR.lget(f, :end))
                end
                JR.lpostinc(f, :end, 1, :int32)
            end)
            if (((JR.lget(f, :end) < JR.string_length(p_text)) && (JR.char_at(p_text, JR.lget(f, :end)) != ?\n)) && (JR.lget(f, :space) > JR.lget(f, :first))) do
                JR.lset(f, :end, JR.lget(f, :space))
            end
            JR.call(JR.get(this, :starts), :jm_add, [JR.lget(f, :first)])
            JR.call(JR.get(this, :ends), :jm_add, [JR.lget(f, :end)])
            JR.lset(f, :first, JR.lget(f, :end))
            JR.jwhile(fn -> ((JR.lget(f, :first) < JR.string_length(p_text)) && (JR.char_at(p_text, JR.lget(f, :first)) == ?\s)) end, fn ->
                JR.lpostinc(f, :first, 1, :int32)
            end)
            if ((JR.lget(f, :first) < JR.string_length(p_text)) && (JR.char_at(p_text, JR.lget(f, :first)) == ?\n)) do
                JR.lpostinc(f, :first, 1, :int32)
            end
        end)
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (((!JR.get(this, :open) || JR.call(JR.get(this, :lines), :jm_isEmpty, [])) || (p_width <= 0)) || (p_height <= 0)) do
            throw({:jreturn, nil})
        end
        l_line = JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :current)])
        l_previous = JR.call(p_graphics, :jm_getFont, [])
        l_color = JR.call(p_graphics, :jm_getColor, [])
        l_sx = JR.fdiv((p_width * 1.0), (JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_WIDTH()) * 1.0))
        l_sy = JR.fdiv((p_height * 1.0), (JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_HEIGHT()) * 1.0))
        l_hasPortrait = ((JR.get(this, :portrait) && !JR.call(JR.get(l_line, :portrait), :jm_isEmpty, [])) && (JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_FULL_LEFT()) < JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BODY_LEFT())))
        l_left = (if l_hasPortrait, do: JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BODY_LEFT()), else: JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_FULL_LEFT()))
        l_textWidth = max(1, JR.int32(JR.d2i(((((JR.int32(JR.int32(JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BODY_WIDTH()) + JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BODY_LEFT())) - l_left)) * 1.0) * l_sx)))))
        l_top = JR.int32(p_y + JR.int32(JR.d2i((((JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_BODY_TOP()) * 1.0) * l_sy)))))
        l_accent = (if (JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_WIDTH()) > 800), do: JR.int32(0x296451), else: JR.int32(0x246181))
        try do
            l_normal = MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_PLAIN(), max(10, div(p_height, 11)))
            l_bold = MidpFont.jm_getFont(MidpFont.jstatic_FACE_SYSTEM(), MidpFont.jstatic_STYLE_BOLD(), max(10, div(p_height, 11)))
            if JR.get(this, :layoutDirty) do
                __MODULE__.jm_layoutBodyText(this, JR.get(l_line, :body), l_normal, l_textWidth)
                l_widths = JR.anew(JR.call(JR.get(this, :labels), :jm_size, []), 0, "I")
                (jloop_n90016 = fn jloop_n90016, l_i ->
                  if (l_i < JR.alength(l_widths)) do
                    JR.aset(l_widths, l_i, JR.int32(JR.d2i(:math.ceil(JR.fdiv(JR.call(l_bold, :jm_stringWidth, [JR.call(JR.get(this, :labels), :jm_get, [l_i])]), l_sx)))))
                    jloop_n90016.(jloop_n90016, JR.int32(l_i + 1))
                  end
                end
                jloop_n90016.(jloop_n90016, 0))
                __MODULE__.jm_choiceBounds(this, JR.int32(JR.d2i((JR.fdiv((p_y * 1.0), l_sy)))), l_widths)
                JR.put(this, :layoutDirty, false)
            end
            GDSettingsDialog.jm_box(p_graphics, p_x, JR.int32(p_y + div(p_height, 8)), p_width, div(JR.int32(p_height * 7), 8), l_accent)
            GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + 4), JR.int32(JR.int32(p_y + div(p_height, 8)) + 4), JR.int32(p_width - 8), JR.int32(div(JR.int32(p_height * 7), 8) - 8), JR.int32(0x162338))
            JR.call(p_graphics, :jm_setFont, [l_bold])
            if !JR.call(JR.get(l_line, :speaker), :jm_isEmpty, []) do
                l_plate = min(div(JR.int32(p_width * 4), 5), max(div(p_width, 4), JR.add(JR.call(l_bold, :jm_stringWidth, [JR.get(l_line, :speaker)]), 40)))
                GDSettingsDialog.jm_box(p_graphics, JR.int32(p_x + div(p_width, 16)), p_y, l_plate, div(p_height, 4), l_accent)
                GDSettingsDialog.jm_center(p_graphics, JR.get(l_line, :speaker), JR.int32(JR.int32(p_x + div(p_width, 16)) + div(l_plate, 2)), JR.int32(p_y + div(p_height, 8)))
            end
            if l_hasPortrait do
                l_inset = JR.int32(p_x + JR.int32(JR.d2i((((JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_FULL_LEFT()) * 1.0) * l_sx)))))
                l_size = JR.int32(JR.int32(JR.d2i(((((JR.int32(l_left - JR.aget(JR.get(this, :style), GDDialogueBox.jstatic_FULL_LEFT()))) * 1.0) * l_sx)))) - 14)
                GDSettingsDialog.jm_box(p_graphics, l_inset, l_top, l_size, l_size, l_accent)
                GDSettingsDialog.jm_center(p_graphics, JR.get(l_line, :portrait), JR.int32(l_inset + div(l_size, 2)), JR.int32(l_top + div(l_size, 2)))
            end
            JR.call(p_graphics, :jm_setFont, [l_normal])
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(this, :starts), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                JR.lset(f, :start, JR.int32(JR.d2i(JR.call(JR.get(this, :starts), :jm_get, [JR.lget(f, :i)]))))
                l_end = min(JR.call(JR.get(this, :ends), :jm_get, [JR.lget(f, :i)]), JR.int32(JR.d2i(JR.get(this, :revealed))))
                if (l_end <= JR.lget(f, :start)) do
                    throw(:jcontinue)
                end
                GDSettingsDialog.jm_text(p_graphics, JR.call(JR.get(l_line, :body), :jm_substring, [JR.lget(f, :start), l_end]), JR.int32(p_x + JR.int32(JR.d2i((((l_left * 1.0) * l_sx))))), JR.add(JR.add(l_top, (JR.lget(f, :i) * JR.call(l_normal, :jm_getHeight, []))), JR.divide(JR.call(l_normal, :jm_getHeight, []), 2)), JR.int32(0xffffff))
            end)
            if __MODULE__.jm_waiting(this) do
                JR.call(p_graphics, :jm_setFont, [l_bold])
                (jloop_n92102 = fn jloop_n92102, l_i ->
                  if (l_i < JR.call(JR.get(this, :ids), :jm_size, [])) do
                    JR.lset(f, :start, JR.int32(2 + JR.int32(4 * l_i)))
                    l_bx = JR.int32(p_x + JR.int32(JR.d2i((((JR.aget(JR.get(this, :bounds), JR.lget(f, :start)) * 1.0) * l_sx)))))
                    l_by = JR.int32(p_y + JR.int32(JR.d2i((((JR.aget(JR.get(this, :bounds), JR.int32(JR.lget(f, :start) + 1)) * 1.0) * l_sy)))))
                    l_w = JR.int32(JR.d2i((((JR.aget(JR.get(this, :bounds), JR.int32(JR.lget(f, :start) + 2)) * 1.0) * l_sx))))
                    l_h = JR.int32(JR.d2i((((JR.aget(JR.get(this, :bounds), JR.int32(JR.lget(f, :start) + 3)) * 1.0) * l_sy))))
                    GDSettingsDialog.jm_box(p_graphics, l_bx, l_by, l_w, l_h, (if (l_i == JR.get(this, :focused)), do: JR.int32(0x8c5b26), else: l_accent))
                    GDSettingsDialog.jm_center(p_graphics, JR.call(JR.get(this, :labels), :jm_get, [l_i]), JR.int32(l_bx + div(l_w, 2)), JR.int32(l_by + div(l_h, 2)))
                    jloop_n92102.(jloop_n92102, JR.int32(l_i + 1))
                  end
                end
                jloop_n92102.(jloop_n92102, 0))
            else
                if !__MODULE__.jm_typing(this) do
                GDSettingsDialog.jm_text(p_graphics, ">", JR.int32(JR.int32(p_x + p_width) - 46), JR.int32(JR.int32(p_y + p_height) - 34), JR.int32(0xffdc84))
            end
            end
        after
            JR.call(p_graphics, :jm_setFont, [l_previous])
            JR.call(p_graphics, :jm_setColor, [l_color])
        end
    end)
  end
end


