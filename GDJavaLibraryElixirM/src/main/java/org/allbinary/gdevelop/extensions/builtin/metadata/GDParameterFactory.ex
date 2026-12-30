# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

defmodule GDParameterFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_get), do: String
  def jparam_type(:jm_isObject), do: String
  def jparam_type(:jm_isBehavior), do: String
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDParameterFactory.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :OBJECT, nil)
    JR.put(this, :OBJECT_PTR, nil)
    JR.put(this, :OBJECT_LIST, nil)
    JR.put(this, :OBJECT_LIST_WITHOUT_PICKING, nil)
    JR.put(this, :BEHAVIOR, nil)
    JR.put(this, :NUMBER, nil)
    JR.put(this, :EXPRESSION, nil)
    JR.put(this, :CAMERA, nil)
    JR.put(this, :FORCE_MULTIPLIER, nil)
    JR.put(this, :STRING, nil)
    JR.put(this, :LAYER, nil)
    JR.put(this, :COLOR, nil)
    JR.put(this, :FILE, nil)
    JR.put(this, :JOY_AXIS, nil)
    JR.put(this, :STRING_WITH_SELECTOR, nil)
    JR.put(this, :SCENE_NAME, nil)
    JR.put(this, :OBJECT_POINT_NAME, nil)
    JR.put(this, :OBJECT_ANIMATION_NAME, nil)
    JR.put(this, :VARIABLE, nil)
    JR.put(this, :OBJECT_VAR, nil)
    JR.put(this, :GLOBAL_VAR, nil)
    JR.put(this, :SCENE_VAR, nil)
    JR.put(this, :RELATIONAL_OPERATOR, nil)
    JR.put(this, :OPERATOR, nil)
    JR.put(this, :TRUE_OR_FALSE, nil)
    JR.put(this, :YES_OR_NO, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :OBJECT, "anyType")
        JR.rput(this, :OBJECT_PTR, "objectPtr")
        JR.rput(this, :OBJECT_LIST, "objectList")
        JR.rput(this, :OBJECT_LIST_WITHOUT_PICKING, "objectListWithoutPicking")
        JR.rput(this, :BEHAVIOR, "behavior")
        JR.rput(this, :NUMBER, "number")
        JR.rput(this, :EXPRESSION, "expression")
        JR.rput(this, :CAMERA, "camera")
        JR.rput(this, :FORCE_MULTIPLIER, "forceMultiplier")
        JR.rput(this, :STRING, "string")
        JR.rput(this, :LAYER, "layer")
        JR.rput(this, :COLOR, "color")
        JR.rput(this, :FILE, "file")
        JR.rput(this, :JOY_AXIS, "joyaxis")
        JR.rput(this, :STRING_WITH_SELECTOR, "stringWithSelector")
        JR.rput(this, :SCENE_NAME, "sceneName")
        JR.rput(this, :OBJECT_POINT_NAME, "objectPointName")
        JR.rput(this, :OBJECT_ANIMATION_NAME, "objectAnimationName")
        JR.rput(this, :VARIABLE, "variable")
        JR.rput(this, :OBJECT_VAR, "objectvar")
        JR.rput(this, :GLOBAL_VAR, "globalvar")
        JR.rput(this, :SCENE_VAR, "scenevar")
        JR.rput(this, :RELATIONAL_OPERATOR, "relationalOperator")
        JR.rput(this, :OPERATOR, "operator")
        JR.rput(this, :TRUE_OR_FALSE, "trueorfale")
        JR.rput(this, :YES_OR_NO, "yesorno")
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
    GDParameterFactory.jstatic_instance()
  end


  def jm_get(this, p_parameterType) when (is_binary(p_parameterType) or is_nil(p_parameterType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_PTR)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_PTR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_LIST)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_LIST)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_LIST_WITHOUT_PICKING)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_LIST_WITHOUT_PICKING)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :BEHAVIOR)]) == 0) do
            throw({:jreturn, JR.get(this, :BEHAVIOR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :NUMBER)]) == 0) do
            throw({:jreturn, JR.get(this, :NUMBER)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :EXPRESSION)]) == 0) do
            throw({:jreturn, JR.get(this, :EXPRESSION)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :CAMERA)]) == 0) do
            throw({:jreturn, JR.get(this, :CAMERA)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :FORCE_MULTIPLIER)]) == 0) do
            throw({:jreturn, JR.get(this, :FORCE_MULTIPLIER)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :STRING)]) == 0) do
            throw({:jreturn, JR.get(this, :STRING)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :LAYER)]) == 0) do
            throw({:jreturn, JR.get(this, :LAYER)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :COLOR)]) == 0) do
            throw({:jreturn, JR.get(this, :COLOR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :FILE)]) == 0) do
            throw({:jreturn, JR.get(this, :FILE)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :JOY_AXIS)]) == 0) do
            throw({:jreturn, JR.get(this, :JOY_AXIS)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :STRING_WITH_SELECTOR)]) == 0) do
            throw({:jreturn, JR.get(this, :STRING_WITH_SELECTOR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :SCENE_NAME)]) == 0) do
            throw({:jreturn, JR.get(this, :SCENE_NAME)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_POINT_NAME)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_POINT_NAME)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_ANIMATION_NAME)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_ANIMATION_NAME)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :VARIABLE)]) == 0) do
            throw({:jreturn, JR.get(this, :VARIABLE)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :OBJECT_VAR)]) == 0) do
            throw({:jreturn, JR.get(this, :OBJECT_VAR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :GLOBAL_VAR)]) == 0) do
            throw({:jreturn, JR.get(this, :GLOBAL_VAR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :SCENE_VAR)]) == 0) do
            throw({:jreturn, JR.get(this, :SCENE_VAR)})
        else
            if (JR.call(p_parameterType, :jm_compareTo, [JR.get(this, :RELATIONAL_OPERATOR)]) == 0) do
            throw({:jreturn, JR.get(this, :RELATIONAL_OPERATOR)})
        else
            throw({:jexception, JR.exception("RuntimeException", "")})
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
    end)
  end


  def jm_isObject(this, p_parameterType) when (is_binary(p_parameterType) or is_nil(p_parameterType)) do
    _ = this
    ((((p_parameterType == JR.get(this, :OBJECT)) || (p_parameterType == JR.get(this, :OBJECT_PTR))) || (p_parameterType == JR.get(this, :OBJECT_LIST))) || (p_parameterType == JR.get(this, :OBJECT_LIST_WITHOUT_PICKING)))
  end


  def jm_isBehavior(this, p_parameterType) when (is_binary(p_parameterType) or is_nil(p_parameterType)) do
    _ = this
    (p_parameterType == JR.get(this, :BEHAVIOR))
  end


  def jm_isExpression(this, p_type, p_parameterType) when (is_binary(p_type) or is_nil(p_type)) and (is_binary(p_parameterType) or is_nil(p_parameterType)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_type == JR.get(this, :NUMBER)) do
            throw({:jreturn, (((p_parameterType == JR.get(this, :EXPRESSION)) || (p_parameterType == JR.get(this, :CAMERA))) || (p_parameterType == JR.get(this, :FORCE_MULTIPLIER)))})
        else
            if (p_type == "string") do
            throw({:jreturn, (((((((((p_parameterType == JR.get(this, :STRING)) || (p_parameterType == JR.get(this, :LAYER))) || (p_parameterType == JR.get(this, :COLOR))) || (p_parameterType == JR.get(this, :FILE))) || (p_parameterType == JR.get(this, :JOY_AXIS))) || (p_parameterType == JR.get(this, :STRING_WITH_SELECTOR))) || (p_parameterType == JR.get(this, :SCENE_NAME))) || (p_parameterType == JR.get(this, :OBJECT_POINT_NAME))) || (p_parameterType == JR.get(this, :OBJECT_ANIMATION_NAME)))})
        else
            if (p_type == JR.get(this, :VARIABLE)) do
            throw({:jreturn, (((p_parameterType == JR.get(this, :OBJECT_VAR)) || (p_parameterType == JR.get(this, :GLOBAL_VAR))) || (p_parameterType == JR.get(this, :SCENE_VAR)))})
        end
        end
        end
        throw({:jreturn, false})
    end)
  end
end


