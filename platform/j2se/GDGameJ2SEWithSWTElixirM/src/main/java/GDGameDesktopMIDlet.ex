# Generated Code Do Not Modify

defmodule GDGameDesktopMIDlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameMIDlet
  def jinterfaces(), do: [MidletJOGLInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :DEVICE_ID, 0)
    JR.put(this, :motionRecognizer, nil)
    JR.put(this, :dragged, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :DEVICE_ID, 0)
        JR.rput(this, :motionRecognizer, AllMotionRecognizer.jnew())
        JR.put(this, :dragged, false)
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
        GDGameMIDlet.jinit(this, GDGameClientInformationInterfaceFactory.jm_getFactoryInstance())
        GDGameDesktopMIDlet.jinitfields(this)
        GDGameSoftwareInfo.jm_setTempClientInformation(JR.call(GDGameClientInformationInterfaceFactory.jm_getFactoryInstance(), :jm_getInstance, []))
        l_motionGesturesHandler = JR.call(JR.call(JR.get(this, :motionRecognizer), :jm_getMotionGestureRecognizer, []), :jm_getMotionGesturesHandler, [])
        JR.call(l_motionGesturesHandler, :jm_addListenerInterface, [GameMotionGestureListener.jnew(MotionGestureReceiveInterfaceFactory.jm_getInstance())])
        JR.call(l_motionGesturesHandler, :jm_addListenerInterface, [GDGameMotionGestureListener.jnew()])
        DefaultGameInitializationListener.jnew()
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :INIT)])
            JR.call(ResourceUtil.jm_getInstance(), :jm_setClassLoader, [JR.call(JR.class_name(this), :jm_getClassLoader, [])])
            l_features = Features.jm_getInstance()
            l_gameFeatureFactory = GameFeatureFactory.jm_getInstance()
            l_inputFeatureFactory = InputFeatureFactory.jm_getInstance()
            l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
            l_sensorFeatureFactory = SensorFeatureFactory.jm_getInstance()
            JR.call(l_features, :jm_removeDefault, [JR.get(l_sensorFeatureFactory, :ORIENTATION_SENSORS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_sensorFeatureFactory, :NO_ORIENTATION)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_graphicsFeatureFactory, :SPRITE_FULL_GRAPHICS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_gameFeatureFactory, :HEALTH_BARS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_gameFeatureFactory, :DAMAGE_FLOATERS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_gameFeatureFactory, :DROPPED_ITEMS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_gameFeatureFactory, :SOUND)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_inputFeatureFactory, :MULTI_KEY_PRESS)])
            JR.call(l_features, :jm_addDefault, [JR.get(l_inputFeatureFactory, :REMOVE_DUPLICATE_KEY_PRESSES)])
            l_gameConfigurationCentral = GameConfigurationCentral.jm_getInstance()
            l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
            JR.call(JR.get(l_gameConfigurationCentral, :VIBRATION), :jm_setDefaultValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0])])
            JR.call(JR.get(l_gameConfigurationCentral, :VIBRATION), :jm_setDefault, [])
            JR.call(JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL), :jm_setDefaultValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [4])])
            JR.call(JR.get(l_gameConfigurationCentral, :SPEED_CHALLENGE_LEVEL), :jm_setDefault, [])
            JR.call(JR.get(l_gameConfigurationCentral, :SPEED), :jm_setDefaultValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [9])])
            JR.call(JR.get(l_gameConfigurationCentral, :SPEED), :jm_setDefault, [])
            JR.call(JR.get(l_gameConfigurationCentral, :PLAYER_INPUT_WAIT), :jm_setDefaultValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [0])])
            JR.call(JR.get(l_gameConfigurationCentral, :PLAYER_INPUT_WAIT), :jm_setDefault, [])
            JR.call(JR.get(l_gameConfigurationCentral, :SCALE), :jm_setDefaultValue, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [3])])
            JR.call(JR.get(l_gameConfigurationCentral, :SCALE), :jm_setDefault, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_stopAll(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(Sounds.jnew(EarlySoundsFactory.jm_getInstance()), :jm_stopAll, [])
            JR.call(Sounds.jnew(GDGameSoundsFactory.jm_getInstance()), :jm_stopAll, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "stopAll", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_mouseClicked(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_mouseClicked(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mouseClicked, [this, a1, a2, a3])


  def jm_mousePressed(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :motionRecognizer), :jm_processStartMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mousePressed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_mousePressed(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mousePressed, [this, a1, a2, a3])


  def jm_mouseReleased(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :dragged, false)
            JR.call(JR.get(this, :motionRecognizer), :jm_processEndMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseReleased", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_mouseReleased(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mouseReleased, [this, a1, a2, a3])




  def jm_mouseMoved(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if JR.get(this, :dragged) do
                JR.call(JR.get(this, :motionRecognizer), :jm_processDraggedMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
            else
                JR.call(JR.get(this, :motionRecognizer), :jm_processMovedMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseMoved", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_mouseMoved(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mouseMoved, [this, a1, a2, a3])


  def jm_mouseDragged(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.put(this, :dragged, true)
            JR.call(JR.get(this, :motionRecognizer), :jm_processDraggedMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseDragged", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_mouseDragged(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mouseDragged, [this, a1, a2, a3])


  def jm_mouseWheelMoved(this, p_x, p_y, p_button) when is_integer(p_x) and is_integer(p_y) and is_integer(p_button) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :motionRecognizer), :jm_processScrolledMotionEvent, [p_x, p_y, JR.get(this, :DEVICE_ID), p_button])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "mouseWheelMoved", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_mouseWheelMoved(this, a1, a2, a3), do: JR.scall(GDGameMIDlet, :jm_mouseWheelMoved, [this, a1, a2, a3])
end


