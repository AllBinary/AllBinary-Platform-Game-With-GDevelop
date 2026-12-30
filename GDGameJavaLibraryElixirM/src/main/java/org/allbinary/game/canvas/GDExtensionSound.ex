# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Literal audio referenced only by extension events has no scene-specific factory. 
defmodule GDExtensionSound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_fileName)
    this
  end

  def jinit(this, p_fileName) when (is_binary(p_fileName) or is_nil(p_fileName)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/" <> JR.str(p_fileName))
        GDExtensionSound.jinitfields(this)
    end)
  end
end


