# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule GDInstructionState_Anon_afterSeconds_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :action, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_action) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_action)
    this
  end

  def jinit(this, p_action) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :action, p_action)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :action), :jm_process, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :failure, jexception)
            throw({:jexception, JR.exception("IllegalStateException", JR.lget(f, :failure))})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


