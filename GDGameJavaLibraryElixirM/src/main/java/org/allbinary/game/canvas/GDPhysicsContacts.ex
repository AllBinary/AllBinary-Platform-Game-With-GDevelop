# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Preserve contacts that begin and end between two GDevelop event passes. 
defmodule GDPhysicsContacts do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_begin), do: Body
  def jparam_type(:jm_sample), do: Body
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :previous, nil)
    JR.put(this, :current, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :previous, IdentityHashMap.jnew())
        JR.rput(this, :current, IdentityHashMap.jnew())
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


  def jm_begin(this, p_body) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :previous), :jm_clear, [])
        JR.lset(f, :edge, JR.call(p_body, :jm_getContactList, []))
        JR.jfor(fn -> (JR.lget(f, :edge) != nil) end, fn -> JR.lset(f, :edge, JR.get(JR.lget(f, :edge), :next)) end, fn ->
            if JR.call(JR.get(JR.lget(f, :edge), :contact), :jm_isTouching, []) do
                JR.call(JR.get(this, :previous), :jm_put, [JR.get(JR.lget(f, :edge), :other), true])
            end
        end)
        JR.call(JR.get(this, :current), :jm_clear, [])
    end)
  end


  def jm_sample(this, p_body) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :edge, JR.call(p_body, :jm_getContactList, []))
        JR.jfor(fn -> (JR.lget(f, :edge) != nil) end, fn -> JR.lset(f, :edge, JR.get(JR.lget(f, :edge), :next)) end, fn ->
            if JR.call(JR.get(JR.lget(f, :edge), :contact), :jm_isTouching, []) do
                JR.call(JR.get(this, :current), :jm_put, [JR.get(JR.lget(f, :edge), :other), true])
            end
        end)
    end)
  end


  def jm_touching(this, p_other, p_started) when is_boolean(p_started) do
    _ = this
    (JR.call(JR.get(this, :current), :jm_containsKey, [p_other]) && ((!p_started || !JR.call(JR.get(this, :previous), :jm_containsKey, [p_other]))))
  end
end


