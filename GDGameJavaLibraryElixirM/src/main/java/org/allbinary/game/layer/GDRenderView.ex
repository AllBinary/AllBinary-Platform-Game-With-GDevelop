# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
defmodule GDRenderView do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_EMPTY(), do: JR.static_get(__MODULE__, :EMPTY, fn -> nil end)
  def jstatic_set_EMPTY(value), do: JR.static_put(__MODULE__, :EMPTY, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDRenderView.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :layers, nil)
    JR.put(this, :left, 0)
    JR.put(this, :top, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :excluded, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :layers, AllBinaryGameLayerManager.jm_getNullInstance())
        
        
        
        
        JR.rput(this, :excluded, "")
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


  def jm_capture(this, p_layers, p_left, p_top, p_width, p_height, p_excluded) when is_integer(p_left) and is_integer(p_top) and is_integer(p_width) and is_integer(p_height) and (is_binary(p_excluded) or is_nil(p_excluded)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :layers, p_layers)
        JR.put(this, :left, p_left)
        JR.put(this, :top, p_top)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.rput(this, :excluded, p_excluded)
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y, p_width, p_height) when is_integer(p_x) and is_integer(p_y) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((((JR.get(this, :width) <= 0) || (JR.get(this, :height) <= 0)) || (p_width <= 0)) || (p_height <= 0)) do
            throw({:jreturn, false})
        end
        l_clipX = JR.call(p_graphics, :jm_getClipX, [])
        l_clipY = JR.call(p_graphics, :jm_getClipY, [])
        l_clipW = JR.call(p_graphics, :jm_getClipWidth, [])
        l_clipH = JR.call(p_graphics, :jm_getClipHeight, [])
        if ((((p_x >= JR.int32(l_clipX + l_clipW)) || (p_y >= JR.int32(l_clipY + l_clipH))) || (JR.int32(p_x + p_width) <= l_clipX)) || (JR.int32(p_y + p_height) <= l_clipY)) do
            throw({:jreturn, true})
        end
        l_projection = GDCameraProjection.jm_getInstance()
        l_saved = JR.call(l_projection, :jm_clipViewport, [p_graphics, p_x, p_y, p_width, p_height])
        JR.lset(f, :mapped, false)
        try do
            JR.lset(f, :mapped, JR.call(l_projection, :jm_viewport, [p_graphics, p_x, p_y, JR.fdiv(JR.i2f(p_width), JR.i2f(JR.get(this, :width))), JR.fdiv(JR.i2f(p_height), JR.i2f(JR.get(this, :height)))]))
            if !JR.lget(f, :mapped) do
                throw({:jreturn, false})
            end
            JR.lset(f, :i, (JR.call(JR.get(this, :layers), :jm_getSize, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :i) >= 0) end, fn -> JR.lpostinc(f, :i, -1, :int32) end, fn ->
                if !(JR.instance_of(JR.call(JR.get(this, :layers), :jm_getLayerAt, [JR.lget(f, :i)]), GDGameLayer)) do
                    throw(:jcontinue)
                end
                l_item = JR.call(JR.get(this, :layers), :jm_getLayerAt, [JR.lget(f, :i)])
                if (((!JR.call(l_item, :jm_isVisible, []) || JR.call(l_item, :jm_isDestroyed, [])) || (JR.get(l_item, :renderView) != GDRenderView.jstatic_EMPTY())) || (JR.get(this, :excluded) == JR.get(JR.get(l_item, :gdObject), :name))) do
                    throw(:jcontinue)
                end
                JR.call(l_item, :jm_paintView, [p_graphics, JR.get(this, :left), JR.get(this, :top), true])
            end)
        after
            if JR.lget(f, :mapped) do
                JR.call(l_projection, :jm_transform, [p_graphics, 1.0])
            end
            JR.call(l_projection, :jm_restoreViewport, [p_graphics, l_saved, l_clipX, l_clipY, l_clipW, l_clipH])
        end
        throw({:jreturn, true})
    end)
  end
end


