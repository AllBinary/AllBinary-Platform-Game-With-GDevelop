# Generated Code Do Not Modify
# package org.allbinary.game.layer.GDTiledScene

defmodule MapData do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layers, nil)
    JR.put(this, :animated, false)
    JR.put(this, :tileSize, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_tileSize, p_animated, p_layers) when is_integer(p_tileSize) and is_boolean(p_animated) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_tileSize, p_animated, p_layers)
    this
  end

  def jinit(this, p_tileSize, p_animated, p_layers) when is_integer(p_tileSize) and is_boolean(p_animated) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :tileSize, p_tileSize)
        JR.put(this, :animated, p_animated)
        JR.rput(this, :layers, JR.anew(JR.alength(p_layers), nil))
        (jloop_n66011 = fn jloop_n66011, l_i ->
          if (l_i < JR.alength(p_layers)) do
            l_tokens = JR.call(JR.aget(p_layers, l_i), :jm_split, [","])
            JR.aset(JR.get(this, :layers), l_i, JR.anew(JR.alength(l_tokens), 0, "I"))
            (jloop_n66156 = fn jloop_n66156, l_k ->
              if (l_k < JR.alength(l_tokens)) do
                JR.aset(JR.aget(JR.get(this, :layers), l_i), l_k, JR.parse_integer(JR.aget(l_tokens, l_k), 10, 32))
                jloop_n66156.(jloop_n66156, JR.int32(l_k + 1))
              end
            end
            jloop_n66156.(jloop_n66156, 0))
            jloop_n66011.(jloop_n66011, JR.int32(l_i + 1))
          end
        end
        jloop_n66011.(jloop_n66011, 0))
    end)
  end
end


