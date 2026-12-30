# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# The host decides whether and how to provide speech recognition. 
defmodule GDVoiceRecognition do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_listen), do: String
  def jparam_type(:jm_begin), do: String
  def jparam_type(:jm_reject), do: String
  def jparam_type(:jm_recognized), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :status, nil)
    JR.put(this, :error, nil)
    JR.put(this, :result, nil)
    JR.put(this, :success, false)
    JR.put(this, :failed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :status, "")
        JR.rput(this, :error, "")
        JR.rput(this, :result, "")
        
        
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


  def jm_listen(this, p_language) when (is_binary(p_language) or is_nil(p_language)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_reject(this, "Speech recognition unavailable")
    end)
  end


  def jm_begin(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :success, false)
        JR.put(this, :failed, false)
        JR.rput(this, :error, "")
        JR.rput(this, :result, "")
        JR.rput(this, :status, p_message)
    end)
  end


  def jm_reject(this, p_message) when (is_binary(p_message) or is_nil(p_message)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_begin(this, p_message)
        JR.rput(this, :error, p_message)
        JR.put(this, :failed, true)
    end)
  end


  def jm_recognized(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_begin(this, "Recognized")
        JR.rput(this, :result, p_text)
        JR.put(this, :success, true)
    end)
  end


  def jm_success(this) do
    _ = this
    JR.get(this, :success)
  end


  def jm_failed(this) do
    _ = this
    JR.get(this, :failed)
  end


  def jm_status(this) do
    _ = this
    JR.get(this, :status)
  end


  def jm_error(this) do
    _ = this
    JR.get(this, :error)
  end


  def jm_result(this) do
    _ = this
    JR.get(this, :result)
  end
end


