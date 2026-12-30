# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.GDWaypointBehavior2

defmodule BuildingSteeringVisitor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SteeringVisitor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: JObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :positionList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :positionList, BasicArrayListD.jnew())
    nil
  end


  def jm_visit(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (JR.call(JR.call(this, :jm_getList, []), :jm_size, []) > 0) do
                l_allbinaryLayer = JR.call(JR.call(this, :jm_getList, []), :jm_get, [0])
                l_cellPosition = JR.call(JR.call(this, :jm_getPositionList, []), :jm_get, [0])
                l_clear = JR.call(JR.get(this, :jouter), :jm_buildingChase, [l_allbinaryLayer, l_cellPosition])
                if l_clear do
                    JR.call(JR.call(this, :jm_getList, []), :jm_clear, [])
                    JR.call(JR.get(this, :positionList), :jm_clear, [])
                    throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
                end
                throw({:jreturn, false})
            end
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            l_logUtil = LogUtil.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "visit", JR.lget(f, :e)])
            throw({:jreturn, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getPositionList(this) do
    _ = this
    JR.get(this, :positionList)
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      SteeringVisitor.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


