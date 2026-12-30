#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer.special

defmodule GDWithAllBinaryCollidableBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableBaseBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :conditionWIthGroupActions, nil)
    JR.put(this, :IS_COLLISION, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :IS_COLLISION, "isCollision")
    nil
  end


  def jnew(p_collidableBehavior, p_collidable) when is_boolean(p_collidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidableBehavior, p_collidable)
    this
  end

  def jinit(this, p_collidableBehavior, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CollidableBaseBehavior.jinit(this, p_collidable)
        GDWithAllBinaryCollidableBehavior.jinitfields(this)
        JR.rput(this, :conditionWIthGroupActions, p_collidableBehavior)
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_gdWithAllBinaryCollidableBehavior = (JR.call(p_collisionLayer, :jm_getCollidableInferface, []))
        if (JR.call(JR.get(JR.get(l_gdWithAllBinaryCollidableBehavior, :conditionWIthGroupActions), :groupWithActionsList), :jm_size, []) > 0) do
            if (JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), 0)) do
                if (p_ownerLayer != p_collisionLayer) do
                    throw({:jreturn, JR.scall(CollidableBaseBehavior, :jm_isCollision, [this, p_ownerLayer, p_collisionLayer])})
                end
            end
        else
            nil
        end
        throw({:jreturn, false})
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call((p_collisionLayer), :jm_isDestroyed, []) do
            throw({:jreturn, nil})
        end
        if JR.call((p_ownerLayer), :jm_isDestroyed, []) do
            throw({:jreturn, nil})
        end
        if (JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :groupWithActionsList), :jm_size, []) > 0) do
            l_groupInterfaceArray = JR.call(p_collisionLayer, :jm_getGroupInterface, [])
            l_size = JR.alength(l_groupInterfaceArray)
            JR.lset(f, :indexOfGroup, 0)
            JR.lset(f, :node, nil)
            (jloop_n67210 = fn jloop_n67210, l_index ->
              if (l_index < l_size) do
                JR.lset(f, :indexOfGroup, JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :groupWithActionsList), :jm_indexOf, [JR.aget(l_groupInterfaceArray, l_index)]))
                if (JR.lget(f, :indexOfGroup) >= 0) do
                    JR.lset(f, :node, (JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :actionForGroupsList), :jm_get, [JR.lget(f, :indexOfGroup)])))
                    l_tempGameLayerUtil = TempGameLayerUtil.jm_getInstance()
                    JR.call(l_tempGameLayerUtil, :jm_clear, [])
                    JR.aset(JR.get(l_tempGameLayerUtil, :gameLayerArray), 0, p_ownerLayer)
                    JR.aset(JR.get(l_tempGameLayerUtil, :gameLayerArray), 1, p_collisionLayer)
                    JR.call(l_tempGameLayerUtil, :jm_clear2, [])
                end
                jloop_n67210.(jloop_n67210, JR.int32(l_index + 1))
              end
            end
            jloop_n67210.(jloop_n67210, 0))
        else
            nil
        end
    end)
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log("No Longer Used", this)
        throw({:jreturn, false})
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log("No Longer Used", this)
    end)
  end


  def jm_toString(this, p_ownerLayer, p_collisionLayer, p_stringBuilder) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stringUtil = StringUtil.jm_getInstance()
        JR.lset(f, :size, JR.alength(JR.call(p_ownerLayer, :jm_getGroupInterface, [])))
        (jloop_n68090 = fn jloop_n68090, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n68090.(jloop_n68090, JR.int32(l_index + 1))
          end
        end
        jloop_n68090.(jloop_n68090, 0))
        JR.call(p_stringBuilder, :jm_append, [" != "])
        JR.lset(f, :size, JR.alength(JR.call(p_collisionLayer, :jm_getGroupInterface, [])))
        (jloop_n68302 = fn jloop_n68302, l_index ->
          if (l_index < JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n68302.(jloop_n68302, JR.int32(l_index + 1))
          end
        end
        jloop_n68302.(jloop_n68302, 0))
        throw({:jreturn, JR.call(p_stringBuilder, :jm_toString, [])})
    end)
  end
end


