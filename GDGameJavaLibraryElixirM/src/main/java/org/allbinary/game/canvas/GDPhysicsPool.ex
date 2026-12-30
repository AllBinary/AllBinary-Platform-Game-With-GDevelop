# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Keep solver scratch objects scoped to one Box2D step. 
defmodule GDPhysicsPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [IWorldPool]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pool, nil)
    JR.put(this, :rotationStack, nil)
    JR.put(this, :vectorStack, nil)
    JR.put(this, :rotations, 0)
    JR.put(this, :vectors, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pool, DefaultWorldPool.jnew(World.jstatic_WORLD_POOL_SIZE(), World.jstatic_WORLD_POOL_CONTAINER_SIZE()))
        JR.rput(this, :rotationStack, J.ArrayList.jnew())
        JR.rput(this, :vectorStack, J.ArrayList.jnew())
        
        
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


  def jm_step(this, p_world, p_seconds, p_velocityIterations, p_positionIterations) when is_number(p_seconds) and is_integer(p_velocityIterations) and is_integer(p_positionIterations) do
    p_seconds = JR.f32(p_seconds)
    JR.method(fn ->
      _ = this
      _ = nil
        l_startRotations = JR.get(this, :rotations)
        l_startVectors = JR.get(this, :vectors)
        JR.call(p_world, :jm_step, [p_seconds, p_velocityIterations, p_positionIterations])
        if (JR.get(this, :rotations) > l_startRotations) do
            __MODULE__.jm_pushRot(this, JR.int32(JR.get(this, :rotations) - l_startRotations))
        end
        if (JR.get(this, :vectors) > l_startVectors) do
            __MODULE__.jm_pushVec2(this, JR.int32(JR.get(this, :vectors) - l_startVectors))
        end
    end)
  end


  def jm_popRot(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :rotations) == JR.call(JR.get(this, :rotationStack), :jm_size, [])) do
            JR.call(JR.get(this, :rotationStack), :jm_add, [Rot.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :rotationStack), :jm_get, [JR.postinc(this, :rotations, 1, :int32)])})
    end)
  end


  def jm_pushRot(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_count < 0) || (p_count > JR.get(this, :rotations))) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Rotation pool underflow")})
        end
        JR.put(this, :rotations, JR.int32(JR.get(this, :rotations) - p_count))
    end)
  end


  def jm_popVec2(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :vectors) == JR.call(JR.get(this, :vectorStack), :jm_size, [])) do
            JR.call(JR.get(this, :vectorStack), :jm_add, [Vec2.jnew()])
        end
        throw({:jreturn, JR.call(JR.get(this, :vectorStack), :jm_get, [JR.postinc(this, :vectors, 1, :int32)])})
    end)
  end


  def jm_popVec2Array(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_values = JR.anew(p_count, nil)
        (jloop_n67396 = fn jloop_n67396, l_index ->
          if (l_index < p_count) do
            JR.aset(l_values, l_index, __MODULE__.jm_popVec2(this))
            jloop_n67396.(jloop_n67396, JR.int32(l_index + 1))
          end
        end
        jloop_n67396.(jloop_n67396, 0))
        throw({:jreturn, l_values})
    end)
  end


  def jm_pushVec2(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_count < 0) || (p_count > JR.get(this, :vectors))) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Vector pool underflow")})
        end
        JR.put(this, :vectors, JR.int32(JR.get(this, :vectors) - p_count))
    end)
  end


  def jm_getPolyContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getPolyContactStack, [])
  end


  def jm_getCircleContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getCircleContactStack, [])
  end


  def jm_getPolyCircleContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getPolyCircleContactStack, [])
  end


  def jm_getEdgeCircleContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getEdgeCircleContactStack, [])
  end


  def jm_getEdgePolyContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getEdgePolyContactStack, [])
  end


  def jm_getChainCircleContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getChainCircleContactStack, [])
  end


  def jm_getChainPolyContactStack(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getChainPolyContactStack, [])
  end


  def jm_popVec3(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popVec3, [])
  end


  def jm_popVec3Array(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popVec3Array, [p_count])
  end


  def jm_pushVec3(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pool), :jm_pushVec3, [p_count])
    end)
  end


  def jm_popMat22(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popMat22, [])
  end


  def jm_popMat22Array(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popMat22Array, [p_count])
  end


  def jm_pushMat22(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pool), :jm_pushMat22, [p_count])
    end)
  end


  def jm_popMat33(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popMat33, [])
  end


  def jm_pushMat33(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pool), :jm_pushMat33, [p_count])
    end)
  end


  def jm_popAABB(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popAABB, [])
  end


  def jm_popAABBArray(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_popAABBArray, [p_count])
  end


  def jm_pushAABB(this, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :pool), :jm_pushAABB, [p_count])
    end)
  end


  def jm_getCollision(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getCollision, [])
  end


  def jm_getTimeOfImpact(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getTimeOfImpact, [])
  end


  def jm_getDistance(this) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getDistance, [])
  end


  def jm_getFloatArray(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getFloatArray, [p_count])
  end


  def jm_getIntArray(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getIntArray, [p_count])
  end


  def jm_getVec2Array(this, p_count) when is_integer(p_count) do
    _ = this
    JR.call(JR.get(this, :pool), :jm_getVec2Array, [p_count])
  end
end


