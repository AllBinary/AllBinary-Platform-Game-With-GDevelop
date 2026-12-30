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
# package org.allbinary.game.layer

defmodule GDIndividualAnimationBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDAnimationBehaviorBase
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(:jm_hasAnimationEnded, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GDIndividualAnimationBehavior.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    GDAnimationBehaviorBase.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDIndividualAnimationBehavior.jstatic_instance()
  end


  def jm_hasAnimationEnded(p_current) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (!JR.call(p_current, :jm_isLastFrame, []) || !(JR.instance_of(JR.call(p_current, :jm_getAnimationBehavior, []), IndexedAnimationBehavior))) do
            throw({:jreturn, false})
        end
        l_behavior = JR.call(p_current, :jm_getAnimationBehavior, [])
        throw({:jreturn, ((JR.get(l_behavior, :loopTotal) >= 0) && (JR.get(l_behavior, :elapsedTime) >= JR.get(l_behavior, :frameDelayTime)))})
    end)
  end


  def jm_animate(this, p_gdObject, p_initIndexedAnimationInterfaceArray, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if ((p_timeDelta <= 0) || (JR.get(p_gdObject, :timeScale) == 0.0)) do
                throw({:jreturn, nil})
            end
            l_indexedAnimation = JR.aget(p_initIndexedAnimationInterfaceArray, JR.get(p_gdObject, :animation))
            l_expected = JR.call(p_gdObject, :jm_animationFrameCount, [])
            if ((l_expected > 0) && (l_expected != JR.call(l_indexedAnimation, :jm_getSize, []))) do
                throw({:jreturn, nil})
            end
            l_timing = JR.call(l_indexedAnimation, :jm_getAnimationBehavior, [])
            l_forward = (JR.get(p_gdObject, :timeScale) > 0.0)
            l_looping = (JR.get(l_timing, :loopTotal) < 0)
            l_delay = JR.get(l_timing, :frameDelayTime)
            l_scaledDelta = JR.jround((p_timeDelta * abs((JR.get(p_gdObject, :timeScale) * 1.0))))
            l_elapsed = JR.add(min(JR.get(l_timing, :elapsedTime), JR.int64(J.Long.jstatic_MAX_VALUE() - l_scaledDelta)), l_scaledDelta)
            JR.lset(f, :steps, (if (l_delay > 0), do: JR.ldiv(l_elapsed, l_delay), else: 1))
            JR.rput(l_timing, :elapsedTime, (if (l_delay > 0), do: rem(l_elapsed, l_delay), else: 0))
            l_size = JR.call(l_indexedAnimation, :jm_getSize, [])
            if (l_looping && (l_size > 0)) do
                JR.lset(f, :steps, rem(JR.lget(f, :steps), l_size))
            else
                JR.lset(f, :steps, min(JR.lget(f, :steps), max(1, l_size)))
            end
            JR.jwhile(fn -> (JR.lget(f, :steps) > 0) end, fn ->
                if ((!l_looping && l_forward) && JR.call(l_indexedAnimation, :jm_isLastFrame, [])) do
                    JR.rput(l_timing, :elapsedTime, l_delay)
                    throw(:jbreak)
                end
                if l_forward do
                    JR.call(l_indexedAnimation, :jm_nextFrame, [])
                else
                    JR.call(l_indexedAnimation, :jm_previousFrame, [])
                end
                JR.lpostinc(f, :steps, -1, :int64)
            end)
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "animate", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_animate(this, a1, a2, a3), do: JR.scall(GDAnimationBehaviorBase, :jm_animate, [this, a1, a2, a3])
end


