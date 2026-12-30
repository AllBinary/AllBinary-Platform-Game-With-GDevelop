# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Projects the imported Tiled layers and per-cell animation sequences. 
defmodule GDTiledScene do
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
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDTiledScene.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :maps, nil)
    JR.put(this, :atlas, nil)
    JR.put(this, :frame, nil)
    JR.put(this, :stride, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :fps, 0.0)
    JR.put(this, :elapsed, 0.0)
    JR.put(this, :lastIndex, 0)
    JR.put(this, :lastMode, nil)
    JR.put(this, :lastFile, nil)
    JR.put(this, :lastFrame, 0)
    JR.put(this, :tick, 0)
    JR.put(this, :file, nil)
    JR.put(this, :mode, nil)
    JR.put(this, :index, 0)
    JR.put(this, :speed, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :maps, J.HashMap.jnew())
        JR.rput(this, :atlas, JR.anew(0, 0, "I"))
        JR.rput(this, :frame, JR.anew(0, 0, "I"))
        
        
        
        
        
        JR.put(this, :lastIndex, -1)
        JR.rput(this, :lastMode, "")
        JR.rput(this, :lastFile, "")
        JR.put(this, :lastFrame, -1)
        
        JR.rput(this, :file, "")
        JR.rput(this, :mode, "")
        
        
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


  def jnew(p_file, p_mode, p_index, p_fps, p_speed) when (is_binary(p_file) or is_nil(p_file)) and (is_binary(p_mode) or is_nil(p_mode)) and is_integer(p_index) and is_number(p_fps) and is_number(p_speed) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_file, p_mode, p_index, p_fps, p_speed)
    this
  end

  def jinit(this, p_file, p_mode, p_index, p_fps, p_speed) when (is_binary(p_file) or is_nil(p_file)) and (is_binary(p_mode) or is_nil(p_mode)) and is_integer(p_index) and is_number(p_fps) and is_number(p_speed) do
    p_fps = p_fps * 1.0
    p_speed = p_speed * 1.0
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :file, p_file)
        JR.rput(this, :mode, p_mode)
        JR.put(this, :index, p_index)
        JR.put(this, :fps, p_fps)
        JR.put(this, :speed, p_speed)
    end)
  end


  def jm_add(this, p_file, p_texture, p_w, p_h, p_tileSize, p_animated, p_layers) when (is_binary(p_file) or is_nil(p_file)) and (is_binary(p_texture) or is_nil(p_texture)) and is_integer(p_w) and is_integer(p_h) and is_integer(p_tileSize) and is_boolean(p_animated) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :atlas)) == 0) do
            l_source = GDWorldImage.jm_load(p_texture)
            JR.put(this, :stride, JR.call(l_source, :jm_getWidth, []))
            JR.rput(this, :atlas, JR.anew((JR.get(this, :stride) * JR.call(l_source, :jm_getHeight, [])), 0, "I"))
            JR.call(l_source, :jm_getRGB, [JR.get(this, :atlas), 0, JR.get(this, :stride), 0, 0, JR.get(this, :stride), JR.call(l_source, :jm_getHeight, [])])
            JR.put(this, :width, p_w)
            JR.put(this, :height, p_h)
            JR.rput(this, :frame, JR.anew(JR.int32(p_w * p_h), 0, "I"))
        end
        if ((JR.get(this, :width) != p_w) || (JR.get(this, :height) != p_h)) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Inconsistent map size " <> JR.str(p_file))})
        end
        JR.call(JR.get(this, :maps), :jm_put, [p_file, MapData.jnew(p_tileSize, p_animated, p_layers)])
    end)
  end


  def jm_update(this, p_image, p_milliseconds) when is_integer(p_milliseconds) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_map = JR.call(JR.get(this, :maps), :jm_get, [JR.get(this, :file)])
        if (l_map == nil) do
            throw({:jexception, JR.exception("IllegalArgumentException", "Unknown Tiled map " <> JR.str(JR.get(this, :file)))})
        end
        if ((JR.get(l_map, :animated) && (JR.get(this, :speed) > 0.0)) && (JR.get(this, :fps) > 0.0)) do
            JR.put(this, :elapsed, (JR.get(this, :elapsed) + ((((p_milliseconds * 1.0) * 0.001) * JR.get(this, :fps)) * JR.get(this, :speed))))
            l_frames = JR.int32(JR.d2i(JR.get(this, :elapsed)))
            JR.put(this, :tick, JR.int32(JR.get(this, :tick) + l_frames))
            JR.put(this, :elapsed, (JR.get(this, :elapsed) - (l_frames * 1.0)))
        end
        if ((((JR.get(this, :tick) == JR.get(this, :lastFrame)) && (JR.get(this, :index) == JR.get(this, :lastIndex))) && (JR.get(this, :mode) == JR.get(this, :lastMode))) && (JR.get(this, :file) == JR.get(this, :lastFile))) do
            throw({:jreturn, nil})
        end
        Arrays.jm_fill(JR.get(this, :frame), 0)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(JR.get(l_map, :layers))) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.aget(JR.get(l_map, :layers), JR.lget(f, :i))
            if (if ("index" == JR.get(this, :mode)), do: (JR.lget(f, :i) != JR.get(this, :index)), else: (("visible" == JR.get(this, :mode)) && (JR.aget(l_layer, 0) == 0))) do
                throw(:jcontinue)
            end
            l_size = JR.get(l_map, :tileSize)
            JR.lset(f, :offset, 1)
            JR.jwhile(fn -> (JR.lget(f, :offset) < JR.alength(l_layer)) end, fn ->
                l_x = JR.aget(l_layer, JR.lpostinc(f, :offset, 1, :int32))
                l_y = JR.aget(l_layer, JR.lpostinc(f, :offset, 1, :int32))
                l_flags = JR.aget(l_layer, JR.lpostinc(f, :offset, 1, :int32))
                l_count = JR.aget(l_layer, JR.lpostinc(f, :offset, 1, :int32))
                l_sample = JR.add(JR.lget(f, :offset), (Integer.mod(JR.get(this, :tick), l_count) * 2))
                l_u = JR.aget(l_layer, l_sample)
                l_v = JR.aget(l_layer, JR.int32(l_sample + 1))
                JR.lset(f, :offset, JR.int32(JR.lget(f, :offset) + JR.int32(l_count * 2)))
                JR.lset(f, :dy, 0)
                JR.jfor(fn -> (JR.lget(f, :dy) < l_size) end, fn -> JR.lpostinc(f, :dy, 1, :int32) end, fn ->
                    if ((JR.int32(l_y + JR.lget(f, :dy)) < 0) || (JR.int32(l_y + JR.lget(f, :dy)) >= JR.get(this, :height))) do
                        throw(:jcontinue)
                    end
                    l_iy = (if ((Bitwise.band(l_flags, 2)) == 0), do: JR.lget(f, :dy), else: JR.int32(JR.int32(l_size - 1) - JR.lget(f, :dy)))
                    JR.lset(f, :dx, 0)
                    JR.jfor(fn -> (JR.lget(f, :dx) < l_size) end, fn -> JR.lpostinc(f, :dx, 1, :int32) end, fn ->
                        if ((JR.int32(l_x + JR.lget(f, :dx)) < 0) || (JR.int32(l_x + JR.lget(f, :dx)) >= JR.get(this, :width))) do
                            throw(:jcontinue)
                        end
                        l_ix = (if ((Bitwise.band(l_flags, 4)) == 0), do: JR.lget(f, :dx), else: JR.int32(JR.int32(l_size - 1) - JR.lget(f, :dx)))
                        l_pixel = (if ((Bitwise.band(l_flags, 1)) == 0), do: JR.aget(JR.get(this, :atlas), JR.int32(JR.int32(JR.int32((JR.int32(l_v + l_iy)) * JR.get(this, :stride)) + l_u) + l_ix)), else: JR.aget(JR.get(this, :atlas), JR.int32(JR.int32(JR.int32((JR.int32(l_v + l_ix)) * JR.get(this, :stride)) + l_u) + l_iy)))
                        if (JR.ushr(l_pixel, 24) != 0) do
                            JR.aset(JR.get(this, :frame), JR.int32(JR.int32(JR.int32((JR.int32(l_y + JR.lget(f, :dy))) * JR.get(this, :width)) + l_x) + JR.lget(f, :dx)), l_pixel)
                        end
                    end)
                end)
            end)
        end)
        JR.put(this, :lastFrame, JR.get(this, :tick))
        JR.put(this, :lastIndex, JR.get(this, :index))
        JR.rput(this, :lastMode, JR.get(this, :mode))
        JR.rput(this, :lastFile, JR.get(this, :file))
        JR.call(p_image, :jm_setFrame, [JR.get(this, :frame)])
    end)
  end
end


