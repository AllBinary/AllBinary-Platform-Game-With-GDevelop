# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDGameInputProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_enqueueBoundLetter, 2), do: true
  def jstatic_method?(:jm_registerLetterInput, 1), do: true
  def jstatic_method?(:jm_enqueueLetter, 2), do: true
  def jstatic_method?(:jm_createDigitKeys, 0), do: true
  def jstatic_method?(:jm_enqueueDigit, 2), do: true
  def jstatic_method?(:jm_enqueueControl, 1), do: true
  def jstatic_method?(:jm_enqueueSpace, 1), do: true
  def jstatic_method?(:jm_enqueueReturn, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processInput), do: AllBinaryLayerManager
  def jparam_type(_), do: nil

def jstatic_LETTER_SCENES(), do: JR.static_get(__MODULE__, :LETTER_SCENES, fn -> nil end)
  def jstatic_set_LETTER_SCENES(value), do: JR.static_put(__MODULE__, :LETTER_SCENES, value)
def jstatic_NO_LETTERS(), do: JR.static_get(__MODULE__, :NO_LETTERS, fn -> nil end)
  def jstatic_set_NO_LETTERS(value), do: JR.static_put(__MODULE__, :NO_LETTERS, value)
def jstatic_activeLetters(), do: JR.static_get(__MODULE__, :activeLetters, fn -> nil end)
  def jstatic_set_activeLetters(value), do: JR.static_put(__MODULE__, :activeLetters, value)
def jstatic_boundLetters(), do: JR.static_get(__MODULE__, :boundLetters, fn -> 0 end)
  def jstatic_set_boundLetters(value), do: JR.static_put(__MODULE__, :boundLetters, value)
def jstatic_SPACE(), do: JR.static_get(__MODULE__, :SPACE, fn -> nil end)
  def jstatic_set_SPACE(value), do: JR.static_put(__MODULE__, :SPACE, value)
def jstatic_CONTROL(), do: JR.static_get(__MODULE__, :CONTROL, fn -> nil end)
  def jstatic_set_CONTROL(value), do: JR.static_put(__MODULE__, :CONTROL, value)
def jstatic_RETURN(), do: JR.static_get(__MODULE__, :RETURN, fn -> nil end)
  def jstatic_set_RETURN(value), do: JR.static_put(__MODULE__, :RETURN, value)
def jstatic_DIGITS(), do: JR.static_get(__MODULE__, :DIGITS, fn -> nil end)
  def jstatic_set_DIGITS(value), do: JR.static_put(__MODULE__, :DIGITS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :LETTER_SCENES, fn -> jstatic_set_LETTER_SCENES(WeakHashMap.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_LETTERS, fn -> jstatic_set_NO_LETTERS(ConcurrentLinkedQueue.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :activeLetters, fn -> jstatic_set_activeLetters(GDGameInputProcessor.jstatic_NO_LETTERS()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SPACE, fn -> jstatic_set_SPACE(PhysicalKey.jnew(32)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :CONTROL, fn -> jstatic_set_CONTROL(PhysicalKey.jnew(17)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :RETURN, fn -> jstatic_set_RETURN(PhysicalKey.jnew(MidpCanvas.jstatic_KEY_NUM0())) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :DIGITS, fn -> jstatic_set_DIGITS(GDGameInputProcessor.jm_createDigitKeys()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :heldLetters, nil)
    JR.put(this, :currentLetters, nil)
    JR.put(this, :digitEvents, nil)
    JR.put(this, :physicalSpace, nil)
    JR.put(this, :physicalControl, nil)
    JR.put(this, :gameKeyEventList, nil)
    JR.put(this, :removalGameKeyEventList, nil)
    JR.put(this, :keyEventList, nil)
    JR.put(this, :removalKeyEventList, nil)
    JR.put(this, :playerGameInput, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        JR.rput(this, :heldLetters, JR.anew(26, false, "Z"))
        JR.rput(this, :currentLetters, GDGameInputProcessor.jstatic_NO_LETTERS())
        JR.rput(this, :digitEvents, __MODULE__.jm_createDigitEvents(this))
        JR.rput(this, :physicalSpace, GameKeyEvent.jm_createEvent(this, 0, JR.get(GDGameInputProcessor.jstatic_SPACE(), :code)))
        JR.rput(this, :physicalControl, GameKeyEvent.jm_createEvent(this, 0, JR.get(GDGameInputProcessor.jstatic_CONTROL(), :code)))
        JR.rput(this, :gameKeyEventList, BasicArrayListD.jnew())
        JR.rput(this, :removalGameKeyEventList, BasicArrayListD.jnew())
        JR.rput(this, :keyEventList, BasicArrayListD.jnew())
        JR.rput(this, :removalKeyEventList, BasicArrayListD.jnew())
        JR.rput(this, :playerGameInput, PlayerInput.jnew(JR.get(this, :keyEventList), JR.get(this, :removalKeyEventList), JR.get(this, :gameKeyEventList), JR.get(this, :removalGameKeyEventList), 0))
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


  def jm_enqueueBoundLetter(p_letter, p_down) when is_integer(p_letter) and is_boolean(p_down) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (((p_letter < ?A) || (p_letter > ?Z)) || ((Bitwise.band(GDGameInputProcessor.jstatic_boundLetters(), (JR.int32(Bitwise.bsl(1, Bitwise.band((JR.int32(p_letter - ?A)), 31)))))) == 0)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, GDGameInputProcessor.jm_enqueueLetter(p_letter, p_down)})
    end)
  end


  def jm_registerLetterInput(p_scene) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.synchronized(GDGameInputProcessor.jstatic_LETTER_SCENES(), fn ->
            if !JR.call(GDGameInputProcessor.jstatic_LETTER_SCENES(), :jm_containsKey, [p_scene]) do
                JR.call(GDGameInputProcessor.jstatic_LETTER_SCENES(), :jm_put, [p_scene, ConcurrentLinkedQueue.jnew()])
            end
        end)
    end)
  end


  def jm_enqueueLetter(p_letter, p_down) when is_integer(p_letter) and is_boolean(p_down) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_events = GDGameInputProcessor.jstatic_activeLetters()
        if (((l_events == GDGameInputProcessor.jstatic_NO_LETTERS()) || (p_letter < ?A)) || (p_letter > ?Z)) do
            throw({:jreturn, false})
        end
        JR.call(l_events, :jm_offer, [(if p_down, do: p_letter, else: JR.int32(-p_letter))])
        throw({:jreturn, true})
    end)
  end


  def jm_processLetters(this, p_globals, p_manager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :events, nil)
        l_polled = JR.call(JR.get(p_globals, :instructions), :jm_polledLetterMask, [])
        JR.synchronized(GDGameInputProcessor.jstatic_LETTER_SCENES(), fn ->
            if ((l_polled != 0) && !JR.call(GDGameInputProcessor.jstatic_LETTER_SCENES(), :jm_containsKey, [p_globals])) do
                GDGameInputProcessor.jm_registerLetterInput(p_globals)
            end
            if !JR.call(GDGameInputProcessor.jstatic_LETTER_SCENES(), :jm_containsKey, [p_globals]) do
                JR.lset(f, :key, JR.int32(?a))
                JR.jfor(fn -> ((JR.lget(f, :key) <= ?z) && (JR.lget(f, :key) < JR.alength(JR.get(p_globals, :inputProcessorArray)))) end, fn -> JR.lpostinc(f, :key, 1, :int32) end, fn ->
                    if JR.instance_of(JR.aget(JR.get(p_globals, :inputProcessorArray), JR.lget(f, :key)), GDRGameInputProcessor) do
                        GDGameInputProcessor.jm_registerLetterInput(p_globals)
                        throw(:jbreak)
                    end
                end)
            end
            JR.lset(f, :events, JR.call(GDGameInputProcessor.jstatic_LETTER_SCENES(), :jm_getOrDefault, [p_globals, GDGameInputProcessor.jstatic_NO_LETTERS()]))
        end)
        if (JR.get(this, :currentLetters) != JR.lget(f, :events)) do
            (jloop_n70477 = fn jloop_n70477, l_i ->
              if (l_i < JR.alength(JR.get(this, :heldLetters))) do
                JR.aset(JR.get(this, :heldLetters), l_i, false)
                jloop_n70477.(jloop_n70477, JR.int32(l_i + 1))
              end
            end
            jloop_n70477.(jloop_n70477, 0))
            JR.rput(this, :currentLetters, JR.lget(f, :events))
        end
        GDGameInputProcessor.jstatic_set_activeLetters(JR.lget(f, :events))
        if (JR.lget(f, :events) == GDGameInputProcessor.jstatic_NO_LETTERS()) do
            GDGameInputProcessor.jstatic_set_boundLetters(0)
            throw({:jreturn, nil})
        end
        l_edge = JR.call(JR.lget(f, :events), :jm_poll, [])
        if (l_edge != nil) do
            l_letter = abs(l_edge)
            JR.call(JR.get(p_globals, :instructions), :jm_key, [l_letter, (l_edge > 0)])
            JR.aset(JR.get(this, :heldLetters), JR.int32(l_letter - ?A), (l_edge > 0))
        end
        JR.lset(f, :bindings, l_polled)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(this, :heldLetters))) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_code = JR.int32(?a + JR.lget(f, :i))
            if ((l_code >= JR.alength(JR.get(p_globals, :inputProcessorArray))) || !(JR.instance_of(JR.aget(JR.get(p_globals, :inputProcessorArray), l_code), GDRGameInputProcessor))) do
                throw(:jcontinue)
            end
            JR.lset(f, :bindings, Bitwise.bor(JR.lget(f, :bindings), JR.int32(Bitwise.bsl(1, Bitwise.band(JR.lget(f, :i), 31)))))
            l_released = ((l_edge != nil) && (l_edge == JR.int32(-(JR.int32(?A + JR.lget(f, :i))))))
            if (!JR.aget(JR.get(this, :heldLetters), JR.lget(f, :i)) && !l_released) do
                throw(:jcontinue)
            end
            JR.lset(f, :key, GameKeyEvent.jm_createEvent(this, 0, l_code))
            if l_released do
                JR.call(JR.aget(JR.get(p_globals, :inputProcessorArray), l_code), :jm_processReleasedEvent, [p_manager, JR.lget(f, :key)])
            else
                JR.call(JR.aget(JR.get(p_globals, :inputProcessorArray), l_code), :jm_processEvent, [p_manager, JR.lget(f, :key)])
            end
        end)
        GDGameInputProcessor.jstatic_set_boundLetters(JR.lget(f, :bindings))
    end)
  end


  def jm_createDigitKeys() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_keys = JR.anew(10, nil)
        JR.aset(l_keys, 0, GDGameInputProcessor.jstatic_RETURN())
        (jloop_n72170 = fn jloop_n72170, l_digit ->
          if (l_digit < JR.alength(l_keys)) do
            JR.aset(l_keys, l_digit, PhysicalKey.jnew(JR.add(MidpCanvas.jstatic_KEY_NUM0(), l_digit)))
            jloop_n72170.(jloop_n72170, JR.int32(l_digit + 1))
          end
        end
        jloop_n72170.(jloop_n72170, 1))
        throw({:jreturn, l_keys})
    end)
  end


  def jm_createDigitEvents(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_events = JR.anew(JR.alength(GDGameInputProcessor.jstatic_DIGITS()), nil)
        (jloop_n72459 = fn jloop_n72459, l_digit ->
          if (l_digit < JR.alength(l_events)) do
            JR.aset(l_events, l_digit, GameKeyEvent.jm_createEvent(this, 0, JR.get(JR.aget(GDGameInputProcessor.jstatic_DIGITS(), l_digit), :code)))
            jloop_n72459.(jloop_n72459, JR.int32(l_digit + 1))
          end
        end
        jloop_n72459.(jloop_n72459, 0))
        throw({:jreturn, l_events})
    end)
  end


  def jm_enqueueDigit(p_digit, p_down) when is_integer(p_digit) and is_boolean(p_down) do
    JR.class_init(__MODULE__)
    JR.call(JR.aget(GDGameInputProcessor.jstatic_DIGITS(), p_digit), :jm_enqueue, [p_down])
  end


  def jm_enqueueControl(p_down) when is_boolean(p_down) do
    JR.class_init(__MODULE__)
    JR.call(GDGameInputProcessor.jstatic_CONTROL(), :jm_enqueue, [p_down])
  end


  def jm_enqueueSpace(p_down) when is_boolean(p_down) do
    JR.class_init(__MODULE__)
    JR.call(GDGameInputProcessor.jstatic_SPACE(), :jm_enqueue, [p_down])
  end


  def jm_enqueueReturn(p_down) when is_boolean(p_down) do
    JR.class_init(__MODULE__)
    JR.call(GDGameInputProcessor.jstatic_RETURN(), :jm_enqueue, [p_down])
  end


  def jm_process(this, p_allbinaryLayerManager, p_specialAnimation) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_specialAnimation == SpecialAnimation.jm_getInstance()) do
            throw({:jreturn, nil})
        end
        l_globals = JR.call((p_specialAnimation), :jm_getGlobals, [])
        __MODULE__.jm_processLetters(this, l_globals, p_allbinaryLayerManager)
        JR.call(GDGameInputProcessor.jstatic_SPACE(), :jm_process, [l_globals, p_allbinaryLayerManager, JR.get(this, :physicalSpace)])
        JR.call(GDGameInputProcessor.jstatic_CONTROL(), :jm_process, [l_globals, p_allbinaryLayerManager, JR.get(this, :physicalControl)])
        (jloop_n73804 = fn jloop_n73804, l_digit ->
          if (l_digit < JR.alength(GDGameInputProcessor.jstatic_DIGITS())) do
            JR.call(JR.aget(GDGameInputProcessor.jstatic_DIGITS(), l_digit), :jm_process, [l_globals, p_allbinaryLayerManager, JR.aget(JR.get(this, :digitEvents), l_digit)])
            jloop_n73804.(jloop_n73804, JR.int32(l_digit + 1))
          end
        end
        jloop_n73804.(jloop_n73804, 0))
        JR.lset(f, :gameKeyEvent, nil)
        l_size = JR.call(JR.get(this, :gameKeyEventList), :jm_size, [])
        (jloop_n74052 = fn jloop_n74052, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :gameKeyEvent, JR.call(JR.get(this, :gameKeyEventList), :jm_get, [l_index]))
            JR.call(JR.get(l_globals, :instructions), :jm_key, [JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []), true])
            JR.call(JR.aget(JR.get(l_globals, :inputProcessorArray), JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, [])), :jm_processEvent, [p_allbinaryLayerManager, JR.lget(f, :gameKeyEvent)])
            jloop_n74052.(jloop_n74052, JR.int32(l_index + 1))
          end
        end
        jloop_n74052.(jloop_n74052, 0))
        l_size2 = JR.call(JR.get(this, :removalGameKeyEventList), :jm_size, [])
        (jloop_n74360 = fn jloop_n74360, l_index ->
          if (l_index < l_size2) do
            JR.lset(f, :gameKeyEvent, JR.call(JR.get(this, :removalGameKeyEventList), :jm_get, [l_index]))
            JR.call(JR.get(l_globals, :instructions), :jm_key, [JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, []), false])
            JR.call(JR.aget(JR.get(l_globals, :inputProcessorArray), JR.call(JR.lget(f, :gameKeyEvent), :jm_getKey, [])), :jm_processReleasedEvent, [p_allbinaryLayerManager, JR.lget(f, :gameKeyEvent)])
            jloop_n74360.(jloop_n74360, JR.int32(l_index + 1))
          end
        end
        jloop_n74360.(jloop_n74360, 0))
        JR.lset(f, :keyAsInteger, nil)
        l_size3 = JR.call(JR.get(this, :keyEventList), :jm_size, [])
        if (l_size3 > 0) do
            JR.lset(f, :keyAsInteger, JR.call(JR.get(this, :keyEventList), :jm_get, [0]))
            JR.call(JR.aget(JR.get(l_globals, :anyKeyProcessorArray), 0), :jm_process, [p_allbinaryLayerManager, JR.lget(f, :keyAsInteger)])
        end
        (jloop_n74833 = fn jloop_n74833, l_index ->
          if (l_index < l_size3) do
            JR.lset(f, :keyAsInteger, JR.call(JR.get(this, :keyEventList), :jm_get, [l_index]))
            JR.call(JR.aget(JR.get(l_globals, :unmappedInputProcessorArray), JR.call(JR.lget(f, :keyAsInteger), :jm_intValue, [])), :jm_process, [p_allbinaryLayerManager, JR.lget(f, :keyAsInteger)])
            jloop_n74833.(jloop_n74833, JR.int32(l_index + 1))
          end
        end
        jloop_n74833.(jloop_n74833, 0))
        l_size4 = JR.call(JR.get(this, :removalKeyEventList), :jm_size, [])
        (jloop_n75090 = fn jloop_n75090, l_index ->
          if (l_index < l_size4) do
            JR.lset(f, :keyAsInteger, JR.call(JR.get(this, :removalKeyEventList), :jm_get, [l_index]))
            JR.call(JR.aget(JR.get(l_globals, :unmappedInputProcessorArray), JR.call(JR.lget(f, :keyAsInteger), :jm_intValue, [])), :jm_processReleased, [p_allbinaryLayerManager, JR.lget(f, :keyAsInteger)])
            jloop_n75090.(jloop_n75090, JR.int32(l_index + 1))
          end
        end
        jloop_n75090.(jloop_n75090, 0))
        JR.call(this, :jm_processInput, [p_allbinaryLayerManager])
    end)
  end


  def jm_processInput(this, p_allbinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :playerGameInput), :jm_update, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(JR.get(this, :gameInputStrings), :PROCESS_INPUT)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getPlayerGameInput(this) do
    _ = this
    JR.get(this, :playerGameInput)
  end


  def jm_getGameKeyEventList(this) do
    _ = this
    JR.get(this, :gameKeyEventList)
  end
end


