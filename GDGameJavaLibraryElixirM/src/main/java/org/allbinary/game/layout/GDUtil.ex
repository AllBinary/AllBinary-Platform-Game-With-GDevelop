# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.layout

defmodule GDUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setResizeMode), do: String
  def jparam_type(:jm_setCurrentSceneName), do: String
  def jparam_type(:jm_CameraBorderLeft), do: String
  def jparam_type(:jm_CameraBorderTop), do: String
  def jparam_type(:jm_CameraBorderBottom), do: String
  def jparam_type(:jm_CameraBorderRight), do: String
  def jparam_type(:jm_ToJSONType), do: GDStructure
  def jparam_type(:jm_CameraCenterX), do: String
  def jparam_type(:jm_CameraCenterY), do: String
  def jparam_type(:jm_TimerElapsedTime), do: TimeDelayHelper
  def jparam_type(:jm_Time), do: String
  def jparam_type(:jm_ToNumber), do: String
  def jparam_type(:jm_StrLength), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDUtil.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :randomFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :globalsGameTickTimeDelayHelper, nil)
    JR.put(this, :adaptResolution, false)
    JR.put(this, :resizeMode, nil)
    JR.put(this, :resolutionWidth, 0)
    JR.put(this, :resolutionHeight, 0)
    JR.put(this, :currentSceneName, nil)
    JR.put(this, :fStringMaker, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :randomFactory, MyRandomFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :globalsGameTickTimeDelayHelper, GameTickTimeDelayHelper.jnew(:os.system_time(:millisecond)))
        
        JR.rput(this, :resizeMode, "")
        
        
        JR.rput(this, :currentSceneName, "")
        JR.rput(this, :fStringMaker, StringMaker.jnew())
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


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDUtil.jstatic_instance()
  end


  def jm_TimeDelta(this) do
    _ = this
    (JR.get(JR.get(this, :globalsGameTickTimeDelayHelper), :timeDelta) * 0.001)
  end


  def jm_setAdaptResolution(this, p_enabled, p_projectWidth, p_projectHeight) when is_boolean(p_enabled) and is_integer(p_projectWidth) and is_integer(p_projectHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_enabled && (JR.get(this, :resolutionWidth) == 0)) do
            JR.call(this, :jm_setResolution, [p_projectWidth, p_projectHeight])
        end
        JR.put(this, :adaptResolution, p_enabled)
    end)
  end


  def jm_setResizeMode(this, p_mode) when (is_binary(p_mode) or is_nil(p_mode)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :resizeMode, p_mode)
    end)
  end


  def jm_mouseInsideCanvas(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_x = JR.call(this, :jm_MouseX, [])
        l_y = JR.call(this, :jm_MouseY, [])
        throw({:jreturn, ((((l_x >= 0) && (l_y >= 0)) && (l_x < JR.call(this, :jm_ScreenWidth, []))) && (l_y < JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastHeight, [])))})
    end)
  end


  def jm_setResolution(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_width > 0) && (p_height > 0)) do
            JR.put(this, :resolutionWidth, p_width)
            JR.put(this, :resolutionHeight, p_height)
        end
    end)
  end


  def jm_resetResolution(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :adaptResolution, false)
        JR.rput(this, :resizeMode, "")
        JR.put(this, :resolutionWidth, 0)
        JR.put(this, :resolutionHeight, 0)
    end)
  end


  def jm_ScreenWidth(this) do
    _ = this
    JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastWidth, [])
  end


  def jm_setCurrentSceneName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :currentSceneName, p_name)
    end)
  end


  def jm_CurrentSceneName(this) do
    _ = this
    JR.get(this, :currentSceneName)
  end


  def jm_SceneWindowWidth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_physical = JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastWidth, [])
        l_other = JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastHeight, [])
        if ((((JR.get(this, :adaptResolution) && (JR.get(this, :resolutionHeight) > 0)) && (l_physical > 0)) && (l_other > 0)) && ((("adaptWidth" == JR.get(this, :resizeMode)) || ((("scaleOuter" == JR.get(this, :resizeMode)) && (JR.int64(l_physical * JR.get(this, :resolutionHeight)) > JR.int64(l_other * JR.get(this, :resolutionWidth)))))))) do
            throw({:jreturn, JR.int32((JR.ldiv(JR.int64(JR.get(this, :resolutionHeight) * l_physical), l_other)))})
        end
        throw({:jreturn, (if (JR.get(this, :resolutionWidth) > 0), do: JR.get(this, :resolutionWidth), else: l_physical)})
    end)
  end


  def jm_getWindowHeightScale(this, p_designHeight) when is_integer(p_designHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_height = JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastHeight, [])
        throw({:jreturn, JR.f32((if (l_height > 0), do: JR.fdiv((JR.i2f(l_height)), JR.i2f(p_designHeight)), else: 1.0))})
    end)
  end


  def jm_SceneWindowHeight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_physical = JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastHeight, [])
        l_other = JR.call(JR.get(this, :gameTickDisplayInfoSingleton), :jm_getLastWidth, [])
        if ((((JR.get(this, :adaptResolution) && (JR.get(this, :resolutionWidth) > 0)) && (l_physical > 0)) && (l_other > 0)) && ((("adaptHeight" == JR.get(this, :resizeMode)) || ((("scaleOuter" == JR.get(this, :resizeMode)) && (JR.int64(l_physical * JR.get(this, :resolutionWidth)) > JR.int64(l_other * JR.get(this, :resolutionHeight)))))))) do
            throw({:jreturn, JR.int32((JR.ldiv(JR.int64(JR.get(this, :resolutionWidth) * l_physical), l_other)))})
        end
        throw({:jreturn, (if (JR.get(this, :resolutionHeight) > 0), do: JR.get(this, :resolutionHeight), else: l_physical)})
    end)
  end


  def jm_createTint(this, p_argb) when is_integer(p_argb) do
    _ = this
    JR.call(BasicColorFactory.jm_getInstance(), :jm_createInstanceA, [Bitwise.band(p_argb, JR.int32(0xff000000)), Bitwise.band(p_argb, JR.int32(0xffffff))])
  end


  def jm_RandomInRange(this, p_a, p_b) when is_integer(p_a) and is_integer(p_b) do
    _ = this
    JR.add(min(p_a, p_b), JR.call(this, :jm_Random, [JR.jabs(JR.int32(p_b - p_a))]))
  end


  def jm_CameraBorderLeft(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.int32(JR.call(this, :jm_CameraX, ["", 0]) - div(JR.call(this, :jm_SceneWindowWidth, []), 2))})
    end)
  end


  def jm_CameraBorderLeft(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(this, :jm_CameraBorderLeft, [p_layer, 0])
  end


  def jm_CameraBorderTop(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(this, :jm_CameraBorderTop, [p_layer, 0])
  end


  def jm_CameraBorderBottom(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(this, :jm_CameraBorderBottom, [p_layer, 0])
  end


  def jm_CameraZoom(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    (if GDSceneGlobals.jm_hasCurrent(), do: JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraZoom, [p_layer]), else: 1.0)
  end


  def jm_CameraBorderLeft(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraX, [p_layer, p_camera]) - div(JR.call(this, :jm_SceneWindowWidth, []), 2))
  end


  def jm_CameraBorderTop(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraY, [p_layer, p_camera]) - div(JR.call(this, :jm_SceneWindowHeight, []), 2))
  end


  def jm_CameraBorderRight(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraBorderLeft, [p_layer, p_camera]) + JR.call(this, :jm_SceneWindowWidth, []))
  end


  def jm_CameraBorderBottom(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraBorderTop, [p_layer, p_camera]) + JR.call(this, :jm_SceneWindowHeight, []))
  end


  def jm_CameraBorderTop(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.int32(JR.call(this, :jm_CameraY, ["", 0]) - div(JR.call(this, :jm_SceneWindowHeight, []), 2))})
    end)
  end


  def jm_CameraBorderRight(this) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraBorderLeft, []) + JR.call(this, :jm_SceneWindowWidth, []))
  end


  def jm_CameraBorderRight(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_width = JR.call(this, :jm_SceneWindowWidth, [])
        throw({:jreturn, JR.int32(JR.int32(JR.call(this, :jm_CameraX, [p_layer, 0]) - div(l_width, 2)) + l_width)})
    end)
  end


  def jm_CameraBorderBottom(this) do
    _ = this
    JR.int32(JR.call(this, :jm_CameraBorderTop, []) + JR.call(this, :jm_SceneWindowHeight, []))
  end


  def jm_CursorX(this) do
    _ = this
    JR.int32(JR.call(this, :jm_MouseX, []) + JR.call(this, :jm_CameraBorderLeft, []))
  end


  def jm_CursorY(this) do
    _ = this
    JR.int32(JR.call(this, :jm_MouseY, []) + JR.call(this, :jm_CameraBorderTop, []))
  end


  def jm_CursorX(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_MouseX, []) + JR.call(this, :jm_CameraBorderLeft, [p_layer, p_camera]))
  end


  def jm_CursorY(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(JR.call(this, :jm_MouseY, []) + JR.call(this, :jm_CameraBorderTop, [p_layer, p_camera]))
  end


  def jm_Random(this, p_range) when is_integer(p_range) do
    _ = this
    JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextInt, [JR.int32(p_range + 1)])
  end

  def jm_Random(this, p_range) when is_number(p_range) do
    p_range = p_range * 1.0
    _ = this
    JR.f32(((JR.f32(JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextInt, [JR.int32(JR.d2i(((p_range * 1000.0))))]))) / 1000.0))
  end


  def jm_DistanceBetweenPositions(this, p_x, p_y, p_otherX, p_otherY) when is_number(p_x) and is_number(p_y) and is_number(p_otherX) and is_number(p_otherY) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_otherX = p_otherX * 1.0
    p_otherY = p_otherY * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_dx = (p_otherX - p_x)
        l_dy = (p_otherY - p_y)
        throw({:jreturn, :math.sqrt(((l_dx * l_dx) + (l_dy * l_dy)))})
    end)
  end


  def jm_lerp(this, p_start, p_end, p_fraction) when is_integer(p_start) and is_integer(p_end) and is_number(p_fraction) do
    p_fraction = p_fraction * 1.0
    _ = this
    JR.int32(JR.jround(((p_start * 1.0) + ((((p_end * 1.0) - (p_start * 1.0))) * p_fraction))))
  end


  def jm_RandomWithStep(this, p_min, p_max, p_step) when is_integer(p_min) and is_integer(p_max) and is_integer(p_step) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_max <= p_min) do
            throw({:jreturn, p_min})
        end
        l_stride = max(1, p_step)
        l_choices = JR.int64(JR.ldiv((JR.int64(p_max - p_min)), l_stride) + 1)
        if (l_choices <= J.Integer.jstatic_MAX_VALUE()) do
            throw({:jreturn, JR.int32((JR.add(p_min, (JR.call(this, :jm_Random, [JR.int32(JR.int32(l_choices) - 1)]) * l_stride))))})
        end
        throw({:jreturn, JR.int32((JR.int64(p_min + JR.int64(JR.d2l((((1.0 - :rand.uniform()) * (l_choices * 1.0)))) * l_stride))))})
    end)
  end

  def jm_RandomWithStep(this, p_min, p_max, p_step) when is_number(p_min) and is_number(p_max) and is_number(p_step) do
    p_min = p_min * 1.0
    p_max = p_max * 1.0
    p_step = p_step * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_max <= p_min) || (p_step <= 0.0)) do
            throw({:jreturn, p_min})
        end
        l_intervals = JR.fdiv(((p_max - p_min)), p_step)
        l_choices = (:math.floor(JR.add(l_intervals, :math.ulp(l_intervals))) + 1.0)
        throw({:jreturn, min(p_max, (p_min + (:math.floor(((1.0 - :rand.uniform()) * l_choices)) * p_step)))})
    end)
  end



  def jm_RandomFloat(this, p_range) when is_number(p_range) do
    p_range = p_range * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_range <= 0.0) do
            throw({:jreturn, 0.0})
        end
        throw({:jreturn, JR.call(this, :jm_Random, [p_range])})
    end)
  end



  def jm_RandomFloatInRange(this, p_min, p_max) when is_number(p_min) and is_number(p_max) do
    cond do
      true -> jm_RandomFloatInRange__FF(this, p_min, p_max)
    end
  end

  # Java overload RandomFloatInRange(FLOAT min, FLOAT max) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_RandomFloatInRange__DD(this, p_min, p_max) when is_number(p_min) and is_number(p_max) do
    p_min = p_min * 1.0
    p_max = p_max * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_next = ((p_max - p_min))
        l_nextF = JR.f32((JR.f32(l_next) * 1000.0))
        l_nextI = JR.jroundf(l_nextF)
        l_random = JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextInt, [l_nextI])
        l_randomF = JR.i2f(l_random)
        l_result = JR.f32((JR.f32(p_min) + ((l_randomF / 1000.0))))
        throw({:jreturn, l_result})
    end)
  end

  def jm_RandomFloatInRange__FF(this, p_min, p_max) when is_number(p_min) and is_number(p_max) do
    p_min = JR.f32(p_min)
    p_max = JR.f32(p_max)
    JR.method(fn ->
      _ = this
      _ = nil
        l_nextF = JR.f32((((p_max - p_min)) * 1000.0))
        l_nextI = JR.jroundf(l_nextF)
        l_random = JR.call(JR.get(this, :randomFactory), :jm_getAbsoluteNextInt, [l_nextI])
        l_randomF = JR.i2f(l_random)
        l_result = JR.f32((p_min + ((l_randomF / 1000.0))))
        throw({:jreturn, l_result})
    end)
  end



  def jm_Variable(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_Variable(this, p_value) when is_number(p_value) do
    cond do
      true -> jm_Variable__D(this, p_value)
    end
  end

  # Java overload Variable(DOUBLE value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_Variable(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_Variable__I(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_Variable__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    p_value
  end

  def jm_Variable__D(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    p_value
  end

  def jm_Variable__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end





  def jm_VariableString(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_VariableString(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    p_string
  end

  def jm_VariableString(this, p_anyType) do
    _ = this
    JR.call(p_anyType, :jm_toString, [])
  end




  def jm_VariableChildCount(this, p_array) do
    cond do
      true -> jm_VariableChildCount___3I(this, p_array)
    end
  end

  # Java overload VariableChildCount(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_VariableChildCount___3LString_2(this, p_array) do
    _ = this
    JR.alength(p_array)
  end

  def jm_VariableChildCount___3I(this, p_array) do
    _ = this
    JR.alength(p_array)
  end



  def jm_GlobalVariable(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_GlobalVariable__I(this, p_value)
    end
  end

  # Java overload GlobalVariable(INT value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_GlobalVariable(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_GlobalVariable(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    p_value
  end

  def jm_GlobalVariable__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_GlobalVariable__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    p_value
  end

  def jm_GlobalVariable__J(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_GlobalVariable__I(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end





  def jm_GlobalVariableString(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_GlobalVariableString__J(this, p_value)
    end
  end

  # Java overload GlobalVariableString(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_GlobalVariableString(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_GlobalVariableString__I(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_GlobalVariableString__J(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_GlobalVariableString__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end




  def jm_GlobalVariableChildCount(this, p_array) do
    cond do
      JR.array_code(p_array) == "I" -> jm_GlobalVariableChildCount___3I(this, p_array)
      true -> jm_GlobalVariableChildCount___3J(this, p_array)
    end
  end

  # Java overload GlobalVariableChildCount(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  # Java overload GlobalVariableChildCount(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_GlobalVariableChildCount___3LString_2(this, p_array) do
    _ = this
    JR.alength(p_array)
  end

  def jm_GlobalVariableChildCount___3I(this, p_array) do
    _ = this
    JR.alength(p_array)
  end

  def jm_GlobalVariableChildCount___3J(this, p_array) do
    _ = this
    JR.alength(p_array)
  end




  def jm_GlobalVarToJSON(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_GlobalVarToJSON__J(this, p_value)
    end
  end

  # Java overload GlobalVarToJSON(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_GlobalVarToJSON(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_GlobalVarToJSON__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_GlobalVarToJSON__I(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_GlobalVarToJSON__J(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end




  def jm_ToJSONType(this, p_value) do
    _ = this
    JR.call(p_value, :jm_getJSONType, [])
  end


  def jm_ToJSON(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_ToJSON__J(this, p_value)
    end
  end

  # Java overload ToJSON(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_ToJSON(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_ToJSON(this, p_value) do
    _ = this
    JR.call(p_value, :jm_toJSONAsString, [])
  end

  def jm_ToJSON__LGDStructure_2(this, p_value) do
    _ = this
    JR.call(p_value, :jm_toJSONAsString, [])
  end

  def jm_ToJSON__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_ToJSON__I(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_ToJSON__J(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end





  def jm_SceneInstancesCount(this, p_size) when is_integer(p_size) do
    _ = this
    p_size
  end


  def jm_MouseX(this) do
    _ = this
    JR.call(JR.get(JR.get(this, :gameGlobalsFactory), :point), :jm_getX, [])
  end


  def jm_MouseY(this) do
    _ = this
    JR.call(JR.get(JR.get(this, :gameGlobalsFactory), :point), :jm_getY, [])
  end


  def jm_MouseX(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_zoom = (if GDSceneGlobals.jm_hasCurrent(), do: JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraZoom, [p_layer]), else: 1.0)
        l_offset = JR.int32(JR.call(this, :jm_MouseX, []) - div(JR.call(this, :jm_SceneWindowWidth, []), 2))
        throw({:jreturn, JR.int32(JR.call(this, :jm_CameraX, [p_layer, p_camera]) + JR.int32(JR.jround(JR.fdiv((l_offset * 1.0), l_zoom))))})
    end)
  end


  def jm_MouseY(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_zoom = (if GDSceneGlobals.jm_hasCurrent(), do: JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraZoom, [p_layer]), else: 1.0)
        l_offset = JR.int32(JR.call(this, :jm_MouseY, []) - div(JR.call(this, :jm_SceneWindowHeight, []), 2))
        throw({:jreturn, JR.int32(JR.call(this, :jm_CameraY, [p_layer, p_camera]) + JR.int32(JR.jround(JR.fdiv((l_offset * 1.0), l_zoom))))})
    end)
  end


  def jm_CameraCenterX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_CameraX, ["", 0])})
    end)
  end


  def jm_CameraCenterY(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_CameraY, ["", 0])})
    end)
  end


  def jm_CameraCenterX(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(this, :jm_CameraX, [p_layer, 0])
  end


  def jm_CameraCenterY(this, p_layer) when (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    JR.call(this, :jm_CameraY, [p_layer, 0])
  end


  def jm_CameraCenterX(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.call(this, :jm_CameraX, [p_layer, p_camera])
  end


  def jm_CameraCenterY(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.call(this, :jm_CameraY, [p_layer, p_camera])
  end


  def jm_CameraX(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_CameraX, ["", 0])})
    end)
  end


  def jm_CameraX(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(((if GDSceneGlobals.jm_hasCurrent(), do: JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraLeft, [p_layer]), else: 0)) + div(JR.call(this, :jm_SceneWindowWidth, []), 2))
  end


  def jm_CameraY(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.int32(((if GDSceneGlobals.jm_hasCurrent(), do: JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraTop, [p_layer]), else: 0)) + div(JR.call(this, :jm_SceneWindowHeight, []), 2))
  end


  def jm_CameraWidth(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_CameraWidth, ["", 0])})
    end)
  end


  def jm_CameraHeight(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, JR.call(this, :jm_CameraHeight, ["", 0])})
    end)
  end


  def jm_CameraWidth(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.call(this, :jm_SceneWindowWidth, [])
  end


  def jm_CameraHeight(this, p_layer, p_camera) when (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_camera) do
    _ = this
    JR.call(this, :jm_SceneWindowHeight, [])
  end


  def jm_TimerElapsedTime(this, p_timeDelayHelper) do
    _ = this
    JR.divide(JR.call(p_timeDelayHelper, :jm_getElapsed, [JR.get(JR.get(this, :globalsGameTickTimeDelayHelper), :lastStartTime)]), 1000)
  end


  def jm_GetArgumentAsNumber(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end


  def jm_trunc(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    JR.int32(JR.d2i(p_value))
  end


  def jm_floor(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_floor__J(this, p_value)
    end
  end

  # Java overload floor(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_floor(this, p_value) when is_number(p_value) do
    cond do
      true -> jm_floor__D(this, p_value)
    end
  end

  # Java overload floor(DOUBLE value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_floor__I(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_floor__J(this, p_value) when is_integer(p_value) do
    _ = this
    JR.f32(p_value)
  end

  def jm_floor__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    JR.f32(:math.floor((p_value * 1.0)))
  end

  def jm_floor__D(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    JR.int32(JR.d2i(:math.floor(p_value)))
  end





  def jm_mod(this, p_value, p_mod) when is_integer(p_value) and is_integer(p_mod) do
    _ = this
    rem(p_value, p_mod)
  end

  def jm_mod(this, p_value, p_mod) when is_number(p_value) and is_number(p_mod) do
    p_value = p_value * 1.0
    p_mod = p_mod * 1.0
    _ = this
    JR.f32((JR.jrem(p_value, p_mod)))
  end



  def jm_XFromAngleAndDistance(this, p_degrees, p_distance) when is_number(p_degrees) and is_number(p_distance) do
    p_degrees = p_degrees * 1.0
    p_distance = p_distance * 1.0
    _ = this
    (p_distance * :math.cos(((p_degrees) * (:math.pi() / 180.0))))
  end


  def jm_YFromAngleAndDistance(this, p_degrees, p_distance) when is_number(p_degrees) and is_number(p_distance) do
    p_degrees = p_degrees * 1.0
    p_distance = p_distance * 1.0
    _ = this
    (p_distance * :math.sin(((p_degrees) * (:math.pi() / 180.0))))
  end


  def jm_AngleDifference(this, p_first, p_second) when is_number(p_first) and is_number(p_second) do
    p_first = p_first * 1.0
    p_second = p_second * 1.0
    _ = this
    JR.ieee_remainder((p_first - p_second), 360.0)
  end


  def jm_AngleBetweenPositions(this, p_x1, p_y1, p_x2, p_y2) when is_number(p_x1) and is_number(p_y1) and is_number(p_x2) and is_number(p_y2) do
    p_x1 = p_x1 * 1.0
    p_y1 = p_y1 * 1.0
    p_x2 = p_x2 * 1.0
    p_y2 = p_y2 * 1.0
    _ = this
    ((:math.atan2((p_y2 - p_y1), (p_x2 - p_x1))) * (180.0 / :math.pi()))
  end


  def jm_clamp(this, p_value, p_minimum, p_maximum) when is_integer(p_value) and is_integer(p_minimum) and is_integer(p_maximum) do
    _ = this
    min(p_maximum, max(p_minimum, p_value))
  end


  def jm_round(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_round__J(this, p_value)
    end
  end

  # Java overload round(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_round(this, p_value) when is_number(p_value) do
    cond do
      true -> jm_round__F(this, p_value)
    end
  end

  # Java overload round(FLOAT value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_round__I(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_round__J(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_round__D(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    JR.jround(p_value)
  end

  def jm_round__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    JR.f32(JR.jroundf(p_value))
  end





  def jm_abs(this, p_value) when is_integer(p_value) do
    _ = this
    JR.jabs(p_value)
  end

  def jm_abs(this, p_value) when is_number(p_value) do
    cond do
      true -> jm_abs__F(this, p_value)
    end
  end

  # Java overload abs(FLOAT value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_abs__I(this, p_value) when is_integer(p_value) do
    _ = this
    JR.jabs(p_value)
  end

  def jm_abs__D(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    abs(p_value)
  end

  def jm_abs__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    abs(p_value)
  end




  def jm_log2(this, p_value) when is_integer(p_value) do
    _ = this
    :math.log((p_value * 1.0))
  end


  def jm_sqrt(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    :math.sqrt(p_value)
  end


  def jm_sin(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    _ = this
    :math.sin(p_angle)
  end


  def jm_cos(this, p_angle) when is_number(p_angle) do
    p_angle = p_angle * 1.0
    _ = this
    :math.cos(p_angle)
  end


  def jm_min(this, p_min, p_max) when is_integer(p_min) and is_integer(p_max) do
    _ = this
    min(p_min, p_max)
  end

  def jm_min(this, p_first, p_second) when is_number(p_first) and is_number(p_second) do
    p_first = p_first * 1.0
    p_second = p_second * 1.0
    _ = this
    min(p_first, p_second)
  end


  def jm_max(this, p_min, p_max) when is_integer(p_min) and is_integer(p_max) do
    _ = this
    max(p_min, p_max)
  end

  def jm_max(this, p_first, p_second) when is_number(p_first) and is_number(p_second) do
    p_first = p_first * 1.0
    p_second = p_second * 1.0
    _ = this
    max(p_first, p_second)
  end




  def jm_ceil(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    _ = this
    JR.int32(JR.d2i(:math.ceil(p_value)))
  end


  def jm_ToRad(this, p_angdeg) when is_number(p_angdeg) do
    p_angdeg = p_angdeg * 1.0
    _ = this
    p_angdeg
  end


  def jm_Time(this, p_field) when (is_binary(p_field) or is_nil(p_field)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_now = J.Date.jnew()
        jswitch = p_field
        cond do
            jswitch == "timestamp" ->
                throw({:jreturn, JR.call(l_now, :jm_getTime, [])})
            jswitch == "hour" ->
                throw({:jreturn, JR.call(l_now, :jm_getHours, [])})
            jswitch == "min" ->
                throw({:jreturn, JR.call(l_now, :jm_getMinutes, [])})
            jswitch == "sec" ->
                throw({:jreturn, JR.call(l_now, :jm_getSeconds, [])})
            jswitch == "mday" ->
                throw({:jreturn, JR.call(l_now, :jm_getDate, [])})
            jswitch == "mon" ->
                throw({:jreturn, JR.call(l_now, :jm_getMonth, [])})
            jswitch == "year" ->
                throw({:jreturn, JR.call(l_now, :jm_getYear, [])})
            jswitch == "wday" ->
                throw({:jreturn, JR.call(l_now, :jm_getDay, [])})
            jswitch == "yday" ->
                throw({:jreturn, JR.divide(((JR.call(l_now, :jm_getTime, []) - JR.call(J.Date.jnew(JR.call(l_now, :jm_getYear, []), 0, 0), :jm_getTime, []))), 86400000)})
            true ->
                throw({:jreturn, 0})
        end
    end)
  end


  def jm_TimeFromStart(this) do
    _ = this
    JR.divide(JR.call(JR.get(this, :globalsGameTickTimeDelayHelper), :jm_getTimeFromStart, []), 100)
  end


  def jm_NewLine(this) do
    _ = this
    JR.get(JR.get(this, :commonSeps), :NEW_LINE)
  end


  def jm_LastTouchId(this) do
    _ = this
    0
  end


  def jm_LastEndedTouchId(this) do
    _ = this
    0
  end


  def jm_StartedTouchCount(this) do
    _ = this
    JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_startedTouches, [])
  end


  def jm_StartedTouchId(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_startedId, [p_index])
  end


  def jm_TouchX(this, p_touchId) when is_integer(p_touchId) do
    _ = this
    JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_touchCoordinate, [p_touchId, true])
  end


  def jm_TouchY(this, p_touchId) when is_integer(p_touchId) do
    _ = this
    JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_touchCoordinate, [p_touchId, false])
  end


  def jm_TouchX(this, p_touchId, p_name, p_unknown) when is_integer(p_touchId) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_unknown) do
    _ = this
    JR.int32(JR.call(this, :jm_TouchX, [p_touchId]) + JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraLeft, [p_name]))
  end


  def jm_TouchY(this, p_touchId, p_name, p_unknown) when is_integer(p_touchId) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_unknown) do
    _ = this
    JR.int32(JR.call(this, :jm_TouchY, [p_touchId]) + JR.call(JR.get(GDSceneGlobals.jm_current(), :instructions), :jm_cameraTop, [p_name]))
  end


  def jm_ToNumber(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    String.to_float(String.trim(p_string))
  end


  def jm_StrLength(this, p_string) when (is_binary(p_string) or is_nil(p_string)) do
    _ = this
    JR.string_length(p_string)
  end


  def jm_StrFind(this, p_string, p_key) when (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_key) or is_nil(p_key)) do
    _ = this
    JR.index_of(p_string, p_key)
  end


  def jm_StrReplaceAll(this, p_string, p_find, p_replace) when (is_binary(p_string) or is_nil(p_string)) and (is_binary(p_find) or is_nil(p_find)) and (is_binary(p_replace) or is_nil(p_replace)) do
    _ = this
    JR.call(p_string, :jm_replace, [p_find, p_replace])
  end


  def jm_SubStr(this, p_string, p_startIndex, p_endIndex) when (is_binary(p_string) or is_nil(p_string)) and is_integer(p_startIndex) and is_integer(p_endIndex) do
    _ = this
    JR.substring(p_string, p_startIndex, p_endIndex)
  end


  def jm_ToString(this, p_value) when is_integer(p_value) do
    cond do
      true -> jm_ToString__J(this, p_value)
    end
  end

  # Java overload ToString(LONG value) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_ToString(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_ToString(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fStringMaker), :jm_delete, [0, JR.call(JR.get(this, :fStringMaker), :jm_length, [])])
        throw({:jreturn, JR.call(JR.call(JR.get(this, :fStringMaker), :jm_appendfloat, [p_value]), :jm_toString, [])})
    end)
  end

  def jm_ToString__LString_2(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    _ = this
    p_value
  end

  def jm_ToString__I(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_abs, [p_value]) > 499) do
            throw({:jreturn, JR.str(p_value)})
        else
            throw({:jreturn, JR.call(JR.get(this, :smallIntegerSingletonFactory), :jm_getString, [p_value])})
        end
    end)
  end

  def jm_ToString__J(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_ToString__F(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :fStringMaker), :jm_delete, [0, JR.call(JR.get(this, :fStringMaker), :jm_length, [])])
        throw({:jreturn, JR.call(JR.call(JR.get(this, :fStringMaker), :jm_appendfloat, [p_value]), :jm_toString, [])})
    end)
  end




  def jm_LargeNumberToString(this, p_value) when is_integer(p_value) do
    _ = this
    JR.str(p_value)
  end

  def jm_LargeNumberToString(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    JR.str(JR.d2l(p_value))
  end




  def jm_ToNotString(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end
end


