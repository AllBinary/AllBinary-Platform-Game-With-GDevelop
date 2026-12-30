# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule Response do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :generation, 0)
    JR.put(this, :destination, nil)
    JR.put(this, :body, nil)
    JR.put(this, :continuation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_generation, p_destination, p_body, p_continuation) when is_integer(p_generation) and (is_binary(p_destination) or is_nil(p_destination)) and (is_binary(p_body) or is_nil(p_body)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_generation, p_destination, p_body, p_continuation)
    this
  end

  def jinit(this, p_generation, p_destination, p_body, p_continuation) when is_integer(p_generation) and (is_binary(p_destination) or is_nil(p_destination)) and (is_binary(p_body) or is_nil(p_body)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :continuation, p_continuation)
        JR.put(this, :generation, p_generation)
        JR.rput(this, :destination, p_destination)
        JR.rput(this, :body, p_body)
    end)
  end
end


