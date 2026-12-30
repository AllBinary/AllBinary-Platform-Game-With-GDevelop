# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDSceneSave

defmodule Profiles do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_allows), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :standard, false)
    JR.put(this, :names, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_standard, p_names) when is_boolean(p_standard) and (is_binary(p_names) or is_nil(p_names)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_standard, p_names)
    this
  end

  def jinit(this, p_standard, p_names) when is_boolean(p_standard) and (is_binary(p_names) or is_nil(p_names)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :standard, p_standard)
        JR.rput(this, :names, JR.call(p_names, :jm_split, [","]))
    end)
  end


  def jm_allows(this, p_profile) when (is_binary(p_profile) or is_nil(p_profile)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(p_profile, :jm_split, [","]), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            l_value = String.trim(JR.lget(f, :candidate))
            if ((((l_value == "") || JR.call(GDSceneSave.jstatic_DEFAULT(), :jm_equals, [l_value]))) && JR.get(this, :standard)) do
                throw({:jreturn, true})
            end
            if (l_value == "") do
                throw(:jcontinue)
            end
            JR.jforeach(JR.get(this, :names), fn jitem -> JR.lset(f, :name, jitem) end, fn ->
                if (l_value == String.trim(JR.lget(f, :name))) do
                    throw({:jreturn, true})
                end
            end)
        end)
        throw({:jreturn, false})
    end)
  end
end


