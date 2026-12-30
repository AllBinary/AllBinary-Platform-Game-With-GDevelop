# Generated Code Do Not Modify
# package org.allbinary.game.init

defmodule GDSwtPointer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDPointer
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :tracking, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end

  def jinit(this) do
    GDPointer.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_watchButtons(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_display = Display.jm_getDefault()
        if JR.call(l_display, :jm_isDisposed, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_display, :jm_asyncExec, [JR.lambda(fn [] -> JR.method(fn ->
                f = JR.frame()
                _ = f
            if (JR.get(this, :tracking) || JR.call(l_display, :jm_isDisposed, [])) do
                throw({:jreturn, nil})
            end
            JR.put(this, :tracking, true)
            JR.call(l_display, :jm_addFilter, [SWT.jstatic_MouseDown(), JR.lambda(fn [p_event] -> _ = p_event; JR.call(this, :jm_recordButton, [JR.get(p_event, :button)]) end)])
            end) end)])
    end)
  end


  def jm_updateCursor(this, p_show) when is_boolean(p_show) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_display = Display.jm_getDefault()
        if JR.call(l_display, :jm_isDisposed, []) do
            throw({:jreturn, nil})
        end
        JR.call(l_display, :jm_asyncExec, [JR.lambda(fn [] -> JR.method(fn ->
                f = JR.frame()
                _ = f
            JR.jforeach(JR.call(l_display, :jm_getShells, []), fn jitem -> JR.lset(f, :shell, jitem) end, fn ->
                if (JR.call(JR.lget(f, :shell), :jm_isDisposed, []) || (JR.call(JR.lget(f, :shell), :jm_getParent, []) != nil)) do
                    throw(:jcontinue)
                end
                l_key = JR.call("GDSwtPointer", :jm_getName, [])
                if p_show do
                    if JR.instance_of(JR.call(JR.lget(f, :shell), :jm_getData, [l_key]), Cursor) do
                        JR.call(JR.lget(f, :shell), :jm_setCursor, [JR.call(JR.lget(f, :shell), :jm_getData, [JR.str(l_key) <> ".original"])])
                    end
                else
                    if !(JR.instance_of(JR.call(JR.lget(f, :shell), :jm_getData, [l_key]), Cursor)) do
                        l_image = ImageData.jnew(16, 16, 24, PaletteData.jnew(JR.int32(0xff0000), JR.int32(0xff00), JR.int32(0xff)))
                        JR.rput(l_image, :alphaData, JR.anew(256, 0, "B"))
                        l_hidden = Cursor.jnew(l_display, l_image, 0, 0)
                        JR.call(JR.lget(f, :shell), :jm_setData, [l_key, l_hidden])
                        JR.call(JR.lget(f, :shell), :jm_addListener, [SWT.jstatic_Dispose(), JR.lambda(fn [p_event] -> _ = p_event; JR.call(l_hidden, :jm_dispose, []) end)])
                    end
                    if (JR.call(JR.lget(f, :shell), :jm_getCursor, []) != JR.call(JR.lget(f, :shell), :jm_getData, [l_key])) do
                        JR.call(JR.lget(f, :shell), :jm_setData, [JR.str(l_key) <> ".original", JR.call(JR.lget(f, :shell), :jm_getCursor, [])])
                        JR.call(JR.lget(f, :shell), :jm_setCursor, [JR.call(JR.lget(f, :shell), :jm_getData, [l_key])])
                    end
                end
            end)
            end) end)])
    end)
  end

  def jm_updateCursor(this, a1), do: JR.scall(GDPointer, :jm_updateCursor, [this, a1])
end


