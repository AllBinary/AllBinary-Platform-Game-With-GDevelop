# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstruction

defmodule GDInstruction_Anon_change_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :jouter), :jm_execute, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :error, jexception)
            throw({:jexception, JR.exception("IllegalStateException", JR.lget(f, :error))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


