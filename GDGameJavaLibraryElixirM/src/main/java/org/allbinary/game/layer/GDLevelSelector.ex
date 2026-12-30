# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Grid and map buttons use the authored tile order, including snake layouts. 
defmodule GDLevelSelector do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(GDLevelSelector.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :positions, nil)
    JR.put(this, :total, 0)
    JR.put(this, :slots, 0)
    JR.put(this, :atlas, nil)
    JR.put(this, :showStars, false)
    JR.put(this, :stars, nil)
    JR.put(this, :unlocked, 0)
    JR.put(this, :chosen, 0)
    JR.put(this, :page, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        JR.rput(this, :stars, JR.anew(0, nil))
        
        
        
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
        JR.rput(this, :positions, JR.anew(0, 0, "I"))
        JR.put(this, :total, 0)
        JR.put(this, :slots, 0)
        JR.rput(this, :atlas, JR.anew(0, nil))
        JR.put(this, :showStars, false)
    end)
  end


  def jnew(p_resource, p_count, p_available, p_showStars, p_positions) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_count) and is_integer(p_available) and is_boolean(p_showStars) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_resource, p_count, p_available, p_showStars, p_positions)
    this
  end

  def jinit(this, p_resource, p_count, p_available, p_showStars, p_positions) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_count) and is_integer(p_available) and is_boolean(p_showStars) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :positions, p_positions)
        JR.put(this, :total, p_count)
        JR.put(this, :unlocked, p_available)
        JR.put(this, :slots, JR.int32(div(JR.alength(p_positions), 2) - 3))
        JR.put(this, :showStars, p_showStars)
        JR.rput(this, :atlas, JR.afrom([GDWorldImage.jm_load(p_resource)]))
    end)
  end


  def jm_setStars(this, p_values) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :stars, p_values)
    end)
  end


  def jm_goToLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :slots) > 0) do
            JR.put(this, :page, JR.divide(max(0, (min(p_level, JR.get(this, :total)) - 1)), JR.get(this, :slots)))
        end
    end)
  end


  def jm_click(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.int32(JR.get(this, :slots) + 2)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_dx = JR.int32(p_x - JR.aget(JR.get(this, :positions), JR.int32(JR.lget(f, :i) * 2)))
            l_dy = JR.int32(p_y - JR.aget(JR.get(this, :positions), JR.int32(JR.int32(JR.lget(f, :i) * 2) + 1)))
            l_size = (if (JR.lget(f, :i) < JR.get(this, :slots)), do: 96, else: 64)
            if ((((l_dx < 0) || (l_dy < 0)) || (l_dx >= l_size)) || (l_dy >= l_size)) do
                throw(:jcontinue)
            end
            if (JR.lget(f, :i) == JR.get(this, :slots)) do
                JR.put(this, :page, max(0, JR.int32(JR.get(this, :page) - 1)))
            else
                if (JR.lget(f, :i) > JR.get(this, :slots)) do
                if (JR.int32((JR.int32(JR.get(this, :page) + 1)) * JR.get(this, :slots)) < JR.get(this, :total)) do
                    JR.postinc(this, :page, 1, :int32)
                end
            else
                l_level = JR.int32(JR.int32(JR.int32(JR.get(this, :page) * JR.get(this, :slots)) + JR.lget(f, :i)) + 1)
                if ((l_level <= JR.get(this, :unlocked)) && (l_level <= JR.get(this, :total))) do
                    JR.put(this, :chosen, l_level)
                end
            end
            end
            throw({:jreturn, nil})
        end)
    end)
  end


  def jm_region(this, p_graphics, p_index, p_width, p_height, p_x, p_y) when is_integer(p_index) and is_integer(p_width) and is_integer(p_height) and is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(p_graphics, :jm_drawRegion, [JR.aget(JR.get(this, :atlas), 0), JR.int32(rem(p_index, 10) * 96), JR.int32(div(p_index, 10) * 96), p_width, p_height, 0, p_x, p_y, JR.bit_or(Graphics.jstatic_TOP(), Graphics.jstatic_LEFT())])
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.get(this, :slots)) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_level = JR.int32(JR.int32(JR.int32(JR.get(this, :page) * JR.get(this, :slots)) + JR.lget(f, :i)) + 1)
            if (l_level > JR.get(this, :total)) do
                throw(:jbreak)
            end
            l_left = JR.int32(p_x + JR.aget(JR.get(this, :positions), JR.int32(2 * JR.lget(f, :i))))
            l_top = JR.int32(p_y + JR.aget(JR.get(this, :positions), JR.int32(JR.int32(2 * JR.lget(f, :i)) + 1)))
            __MODULE__.jm_region(this, p_graphics, (if (l_level <= JR.get(this, :unlocked)), do: l_level, else: 0), 96, 96, l_left, l_top)
            if JR.get(this, :showStars) do
                l_score = (if ((l_level <= JR.alength(JR.get(this, :stars))) && JR.instance_of(JR.aget(JR.get(this, :stars), JR.int32(l_level - 1)), Number)), do: JR.call((JR.aget(JR.get(this, :stars), JR.int32(l_level - 1))), :jm_intValue, []), else: 0)
                __MODULE__.jm_region(this, p_graphics, JR.add(JR.int32(JR.get(this, :total) + 1), max(0, min(3, l_score))), 91, 35, JR.int32(l_left + 2), JR.int32(l_top + 98))
            end
        end)
        if (JR.get(this, :total) > JR.get(this, :slots)) do
            __MODULE__.jm_region(this, p_graphics, JR.int32(JR.int32(JR.get(this, :total) + 7) + JR.get(this, :page)), 96, 40, JR.int32(p_x + JR.aget(JR.get(this, :positions), JR.int32(JR.alength(JR.get(this, :positions)) - 2))), JR.int32(p_y + JR.aget(JR.get(this, :positions), JR.int32(JR.alength(JR.get(this, :positions)) - 1))))
            (jloop_n69362 = fn jloop_n69362, l_i ->
              if (l_i < 2) do
                l_offset = JR.int32(2 * (JR.int32(JR.get(this, :slots) + l_i)))
                __MODULE__.jm_region(this, p_graphics, JR.int32(JR.int32(JR.get(this, :total) + 5) + l_i), 64, 64, JR.int32(p_x + JR.aget(JR.get(this, :positions), l_offset)), JR.int32(p_y + JR.aget(JR.get(this, :positions), JR.int32(l_offset + 1))))
                jloop_n69362.(jloop_n69362, JR.int32(l_i + 1))
              end
            end
            jloop_n69362.(jloop_n69362, 0))
        end
    end)
  end
end


