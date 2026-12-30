# Generated Code Do Not Modify
# package org.allbinary.game.layer

# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
defmodule GDScrollView do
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
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDScrollView.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :track, 0)
    JR.put(this, :thumb, 0)
    JR.put(this, :stride, 0)
    JR.put(this, :limit, 0)
    JR.put(this, :pixels, nil)
    JR.put(this, :view, nil)
    JR.put(this, :pointer, 0)
    JR.put(this, :start, 0)
    JR.put(this, :initial, 0)
    JR.put(this, :thumbDrag, false)
    JR.put(this, :page, false)
    JR.put(this, :offset, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        JR.rput(this, :pixels, JR.anew(0, 0, "I"))
        JR.rput(this, :view, JR.anew(0, 0, "I"))
        JR.put(this, :pointer, -1)
        
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jnew(p_asset, p_width, p_height, p_track, p_thumb) when (is_binary(p_asset) or is_nil(p_asset)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_track) and is_integer(p_thumb) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_asset, p_width, p_height, p_track, p_thumb)
    this
  end

  def jinit(this, p_asset, p_width, p_height, p_track, p_thumb) when (is_binary(p_asset) or is_nil(p_asset)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_track) and is_integer(p_thumb) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        l_atlas = GDWorldImage.jm_load(p_asset)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :track, p_track)
        JR.put(this, :thumb, p_thumb)
        JR.put(this, :stride, JR.call(l_atlas, :jm_getWidth, []))
        JR.put(this, :limit, (JR.call(l_atlas, :jm_getHeight, []) - p_height))
        if (((JR.get(this, :limit) < 0) || (JR.get(this, :stride) < JR.int32(p_width + p_track))) || (p_thumb > p_height)) do
            throw({:jexception, JR.exception("IllegalArgumentException", p_asset)})
        end
        JR.rput(this, :pixels, JR.anew((JR.get(this, :stride) * JR.call(l_atlas, :jm_getHeight, [])), 0, "I"))
        JR.rput(this, :view, JR.anew(JR.int32(p_width * p_height), 0, "I"))
        JR.call(l_atlas, :jm_getRGB, [JR.get(this, :pixels), 0, JR.get(this, :stride), 0, 0, JR.get(this, :stride), JR.call(l_atlas, :jm_getHeight, [])])
    end)
  end


  def jm_position(this) do
    _ = this
    JR.get(this, :offset)
  end


  def jm_range(this) do
    _ = this
    JR.get(this, :limit)
  end


  def jm_thumbY(this, p_position) when is_integer(p_position) do
    _ = this
    (if (JR.get(this, :limit) == 0), do: 0, else: JR.jroundf(JR.fdiv((JR.i2f(p_position) * JR.i2f((JR.int32(JR.get(this, :height) - JR.get(this, :thumb))))), JR.i2f(JR.get(this, :limit)))))
  end


  def jm_drag(this, p_id, p_x, p_y, p_currentY, p_released) when is_integer(p_id) and is_integer(p_x) and is_integer(p_y) and is_integer(p_currentY) and is_boolean(p_released) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((JR.get(this, :limit) == 0) || (p_x < 0)) || (p_y < 0)) || (p_x >= JR.get(this, :width))) || (p_y >= JR.get(this, :height))) do
            throw({:jreturn, nil})
        end
        if (JR.get(this, :pointer) == -1) do
            JR.put(this, :pointer, p_id)
            JR.put(this, :initial, JR.get(this, :offset))
            JR.put(this, :start, p_y)
            JR.put(this, :thumbDrag, ((JR.get(this, :track) > 0) && (p_x >= JR.int32(JR.get(this, :width) - JR.get(this, :track)))))
            l_top = __MODULE__.jm_thumbY(this, JR.get(this, :offset))
            JR.put(this, :page, (JR.get(this, :thumbDrag) && (((p_y < l_top) || (p_y >= JR.int32(l_top + JR.get(this, :thumb)))))))
        end
        if (JR.get(this, :pointer) != p_id) do
            throw({:jreturn, nil})
        end
        if JR.get(this, :page) do
            if p_released do
                JR.put(this, :offset, (if (p_currentY < __MODULE__.jm_thumbY(this, JR.get(this, :initial))), do: 0, else: JR.get(this, :limit)))
            end
        else
            l_delta = JR.int32(p_currentY - JR.get(this, :start))
            l_change = (if JR.get(this, :thumbDrag), do: JR.jround(JR.fdiv((JR.i2f(l_delta) * JR.i2f(JR.get(this, :limit))), max(1, JR.int32(JR.get(this, :height) - JR.get(this, :thumb))))), else: JR.int32(-l_delta))
            JR.put(this, :offset, max(0, min(JR.get(this, :limit), JR.int32(JR.get(this, :initial) + l_change))))
        end
        if p_released do
            JR.put(this, :pointer, -1)
        end
    end)
  end


  def jm_end(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :pointer, -1)
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_position = JR.get(this, :offset)
        l_top = __MODULE__.jm_thumbY(this, l_position)
        l_textWidth = JR.int32(JR.get(this, :width) - JR.get(this, :track))
        JR.lset(f, :row, 0)
        JR.jfor(fn -> (JR.lget(f, :row) < JR.get(this, :height)) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
            l_dest = JR.int32(JR.lget(f, :row) * JR.get(this, :width))
            JR.arraycopy(JR.get(this, :pixels), JR.int32((JR.int32(l_position + JR.lget(f, :row))) * JR.get(this, :stride)), JR.get(this, :view), l_dest, l_textWidth)
            if (JR.get(this, :track) == 0) do
                throw(:jcontinue)
            end
            JR.arraycopy(JR.get(this, :pixels), JR.int32(JR.int32(JR.lget(f, :row) * JR.get(this, :stride)) + l_textWidth), JR.get(this, :view), JR.int32(l_dest + l_textWidth), JR.get(this, :track))
            if ((JR.lget(f, :row) >= l_top) && (JR.lget(f, :row) < JR.int32(l_top + JR.get(this, :thumb)))) do
                l_start = JR.int32(JR.int32((JR.int32(JR.lget(f, :row) - l_top)) * JR.get(this, :stride)) + JR.get(this, :width))
                (jloop_n69308 = fn jloop_n69308, l_col ->
                  if (l_col < JR.get(this, :track)) do
                    l_color = JR.aget(JR.get(this, :pixels), JR.int32(l_start + l_col))
                    if ((JR.ushr(l_color, 24)) > 127) do
                        JR.aset(JR.get(this, :view), JR.int32(JR.int32(l_dest + l_textWidth) + l_col), l_color)
                    end
                    jloop_n69308.(jloop_n69308, JR.int32(l_col + 1))
                  end
                end
                jloop_n69308.(jloop_n69308, 0))
            end
        end)
        JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :view), 0, JR.get(this, :width), p_x, p_y, JR.get(this, :width), JR.get(this, :height), true])
    end)
  end
end


