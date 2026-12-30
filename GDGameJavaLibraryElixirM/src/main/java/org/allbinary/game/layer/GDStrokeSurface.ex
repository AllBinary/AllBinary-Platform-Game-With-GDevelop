# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
defmodule GDStrokeSurface do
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
      JR.clinit_field(__MODULE__, :EMPTY, fn -> jstatic_set_EMPTY(GDStrokeSurface.jnew(0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stride, 0)
    JR.put(this, :rows, 0)
    JR.put(this, :pixels, nil)
    JR.put(this, :left, 0)
    JR.put(this, :top, 0)
    JR.put(this, :right, 0)
    JR.put(this, :bottom, 0)
    JR.put(this, :color, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        JR.put(this, :color, JR.int32(0xff000000))
    nil
  end


  def jnew(p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height)
    this
  end

  def jinit(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :stride, p_width)
        JR.put(this, :rows, p_height)
        JR.rput(this, :pixels, JR.anew(JR.int32(p_width * p_height), 0, "I"))
        JR.put(this, :left, p_width)
        JR.put(this, :top, p_height)
    end)
  end


  def jm_width(this) do
    _ = this
    max(0, JR.int32(JR.get(this, :right) - JR.get(this, :left)))
  end


  def jm_height(this) do
    _ = this
    max(0, JR.int32(JR.get(this, :bottom) - JR.get(this, :top)))
  end


  def jm_left(this) do
    _ = this
    JR.get(this, :left)
  end


  def jm_top(this) do
    _ = this
    JR.get(this, :top)
  end


  def jm_setColor(this, p_rgb) when is_integer(p_rgb) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (this != GDStrokeSurface.jstatic_EMPTY()) do
            JR.put(this, :color, Bitwise.bor(JR.int32(0xff000000), p_rgb))
        end
    end)
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (__MODULE__.jm_width(this) == 0) do
            throw({:jreturn, nil})
        end
        (jloop_n66673 = fn jloop_n66673, l_y ->
          if (l_y < JR.get(this, :bottom)) do
            Arrays.jm_fill(JR.get(this, :pixels), JR.int32(JR.int32(l_y * JR.get(this, :stride)) + JR.get(this, :left)), JR.int32(JR.int32(l_y * JR.get(this, :stride)) + JR.get(this, :right)), 0)
            jloop_n66673.(jloop_n66673, JR.int32(l_y + 1))
          end
        end
        jloop_n66673.(jloop_n66673, JR.get(this, :top)))
        JR.put(this, :left, JR.get(this, :stride))
        JR.put(this, :right, 0)
        JR.put(this, :top, JR.get(this, :rows))
        JR.put(this, :bottom, 0)
    end)
  end


  def jm_stroke(this, p_x1, p_y1, p_x2, p_y2, p_diameter) when is_number(p_x1) and is_number(p_y1) and is_number(p_x2) and is_number(p_y2) and is_number(p_diameter) do
    p_x1 = p_x1 * 1.0
    p_y1 = p_y1 * 1.0
    p_x2 = p_x2 * 1.0
    p_y2 = p_y2 * 1.0
    p_diameter = p_diameter * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if ((p_diameter <= 0.0) || (this == GDStrokeSurface.jstatic_EMPTY())) do
            throw({:jreturn, nil})
        end
        l_radius = max(0.5, (p_diameter / 2.0))
        l_minX = max(0, JR.int32(JR.d2i(:math.floor((min(p_x1, p_x2) - l_radius)))))
        l_minY = max(0, JR.int32(JR.d2i(:math.floor((min(p_y1, p_y2) - l_radius)))))
        l_maxX = min(JR.int32(JR.get(this, :stride) - 1), JR.int32(JR.d2i(:math.ceil(JR.add(max(p_x1, p_x2), l_radius)))))
        l_maxY = min(JR.int32(JR.get(this, :rows) - 1), JR.int32(JR.d2i(:math.ceil(JR.add(max(p_y1, p_y2), l_radius)))))
        l_dx = (p_x2 - p_x1)
        l_dy = (p_y2 - p_y1)
        l_squared = ((l_dx * l_dx) + (l_dy * l_dy))
        (jloop_n67863 = fn jloop_n67863, l_y ->
          if (l_y <= l_maxY) do
            (jloop_n67871 = fn jloop_n67871, l_x ->
              if (l_x <= l_maxX) do
                l_t = (if (l_squared == 0.0), do: 0, else: max(0, min(1, JR.fdiv(((((((l_x * 1.0) - p_x1)) * l_dx) + ((((l_y * 1.0) - p_y1)) * l_dy))), l_squared))))
                l_rx = (((l_x * 1.0) - p_x1) - (l_t * l_dx))
                l_ry = (((l_y * 1.0) - p_y1) - (l_t * l_dy))
                if (((l_rx * l_rx) + (l_ry * l_ry)) <= (l_radius * l_radius)) do
                    JR.aset(JR.get(this, :pixels), JR.int32(JR.int32(l_y * JR.get(this, :stride)) + l_x), JR.get(this, :color))
                    JR.put(this, :left, min(JR.get(this, :left), l_x))
                    JR.put(this, :top, min(JR.get(this, :top), l_y))
                    JR.put(this, :right, max(JR.get(this, :right), JR.int32(l_x + 1)))
                    JR.put(this, :bottom, max(JR.get(this, :bottom), JR.int32(l_y + 1)))
                end
                jloop_n67871.(jloop_n67871, JR.int32(l_x + 1))
              end
            end
            jloop_n67871.(jloop_n67871, l_minX))
            jloop_n67863.(jloop_n67863, JR.int32(l_y + 1))
          end
        end
        jloop_n67863.(jloop_n67863, l_minY))
    end)
  end


  def jm_pixel(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_x < JR.get(this, :left)) || (p_x >= JR.get(this, :right))) || (p_y < JR.get(this, :top))) || (p_y >= JR.get(this, :bottom))) do
            throw({:jreturn, 0})
        end
        throw({:jreturn, JR.aget(JR.get(this, :pixels), JR.int32(JR.int32(p_y * JR.get(this, :stride)) + p_x))})
    end)
  end


  def jm_snapshot(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (__MODULE__.jm_width(this) == 0) do
            throw({:jreturn, GDStrokeSurface.jstatic_EMPTY()})
        end
        l_image = GDStrokeSurface.jnew(__MODULE__.jm_width(this), __MODULE__.jm_height(this))
        JR.rput(l_image, :left, 0)
        JR.rput(l_image, :top, 0)
        JR.rput(l_image, :right, JR.get(l_image, :stride))
        JR.rput(l_image, :bottom, JR.get(l_image, :rows))
        (jloop_n69423 = fn jloop_n69423, l_row ->
          if (l_row < JR.get(l_image, :rows)) do
            JR.arraycopy(JR.get(this, :pixels), JR.int32(JR.int32((JR.int32(l_row + JR.get(this, :top))) * JR.get(this, :stride)) + JR.get(this, :left)), JR.get(l_image, :pixels), (l_row * JR.get(l_image, :stride)), JR.get(l_image, :stride))
            jloop_n69423.(jloop_n69423, JR.int32(l_row + 1))
          end
        end
        jloop_n69423.(jloop_n69423, 0))
        throw({:jreturn, l_image})
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((__MODULE__.jm_width(this) > 0) && (__MODULE__.jm_height(this) > 0)) do
            JR.call(p_graphics, :jm_drawRGB, [JR.get(this, :pixels), JR.int32(JR.int32(JR.get(this, :top) * JR.get(this, :stride)) + JR.get(this, :left)), JR.get(this, :stride), JR.int32(p_x + JR.get(this, :left)), JR.int32(p_y + JR.get(this, :top)), __MODULE__.jm_width(this), __MODULE__.jm_height(this), true])
        end
    end)
  end
end


