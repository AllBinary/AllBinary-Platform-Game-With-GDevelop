# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDInstructionState

defmodule GDInstructionState_Anon_request_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [J.Runnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :url, nil)
    JR.put(this, :method, nil)
    JR.put(this, :contentType, nil)
    JR.put(this, :body, nil)
    JR.put(this, :token, 0)
    JR.put(this, :result, nil)
    JR.put(this, :continuation, nil)
    JR.put(this, :error, nil)
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_url, p_method, p_contentType, p_body, p_token, p_result, p_continuation, p_error, p_jouter) when (is_binary(p_url) or is_nil(p_url)) and (is_binary(p_method) or is_nil(p_method)) and (is_binary(p_contentType) or is_nil(p_contentType)) and (is_binary(p_body) or is_nil(p_body)) and is_integer(p_token) and (is_binary(p_result) or is_nil(p_result)) and (is_binary(p_error) or is_nil(p_error)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_url, p_method, p_contentType, p_body, p_token, p_result, p_continuation, p_error, p_jouter)
    this
  end

  def jinit(this, p_url, p_method, p_contentType, p_body, p_token, p_result, p_continuation, p_error, p_jouter) when (is_binary(p_url) or is_nil(p_url)) and (is_binary(p_method) or is_nil(p_method)) and (is_binary(p_contentType) or is_nil(p_contentType)) and (is_binary(p_body) or is_nil(p_body)) and is_integer(p_token) and (is_binary(p_result) or is_nil(p_result)) and (is_binary(p_error) or is_nil(p_error)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :url, p_url)
        JR.rput(this, :method, p_method)
        JR.rput(this, :contentType, p_contentType)
        JR.rput(this, :body, p_body)
        JR.put(this, :token, p_token)
        JR.rput(this, :result, p_result)
        JR.rput(this, :continuation, p_continuation)
        JR.rput(this, :error, p_error)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_connection = JR.call(URL.jnew(JR.get(this, :url)), :jm_openConnection, [])
            try do
                JR.call(l_connection, :jm_setConnectTimeout, [10000])
                JR.call(l_connection, :jm_setReadTimeout, [15000])
                JR.call(l_connection, :jm_setRequestMethod, [(if (JR.string_length(JR.get(this, :method)) == 0), do: "GET", else: JR.get(this, :method))])
                JR.call(l_connection, :jm_setRequestProperty, ["Content-Type", (if (JR.string_length(JR.get(this, :contentType)) == 0), do: "application/x-www-form-urlencoded", else: JR.get(this, :contentType))])
                if ((JR.string_length(JR.get(this, :body)) != 0) && !JR.call("GET", :jm_equalsIgnoreCase, [JR.call(l_connection, :jm_getRequestMethod, [])])) do
                    JR.call(l_connection, :jm_setDoOutput, [true])
                    l_output = JR.call(l_connection, :jm_getOutputStream, [])
                    try do
                        JR.call(l_output, :jm_write, [JR.call(JR.get(this, :body), :jm_getBytes, ["UTF-8"])])
                    after
                        JR.call(l_output, :jm_close, [])
                    end
                end
                l_input = JR.call(l_connection, :jm_getInputStream, [])
                try do
                    l_data = J.ByteArrayOutputStream.jnew()
                    l_buffer = JR.anew(4096, 0, "B")
                    JR.lset(f, :length, 0)
                    JR.jwhile(fn -> ((JR.lset(f, :length, JR.call(l_input, :jm_read, [l_buffer]))) != -1) end, fn ->
                        JR.call(l_data, :jm_write, [l_buffer, 0, JR.lget(f, :length)])
                    end)
                    JR.call(JR.get(JR.get(this, :jouter), :responses), :jm_add, [Response.jnew(JR.get(this, :token), JR.get(this, :result), JR.call(l_data, :jm_toString, ["UTF-8"]), JR.get(this, :continuation))])
                after
                    JR.call(l_input, :jm_close, [])
                end
            after
                JR.call(l_connection, :jm_disconnect, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :problem, jexception)
            JR.call(JR.get(JR.get(this, :jouter), :responses), :jm_add, [Response.jnew(JR.get(this, :token), JR.get(this, :error), JR.call(JR.lget(f, :problem), :jm_toString, []), JR.get(this, :continuation))])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


