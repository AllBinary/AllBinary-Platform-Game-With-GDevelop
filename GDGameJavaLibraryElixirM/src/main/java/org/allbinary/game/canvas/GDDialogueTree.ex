# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
defmodule GDDialogueTree do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_register, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_load), do: String
  def jparam_type(:jm_read), do: String
  def jparam_type(:jm_condition), do: String
  def jparam_type(:jm_loadState), do: String
  def jparam_type(_), do: nil

def jstatic_RESOURCES(), do: JR.static_get(__MODULE__, :RESOURCES, fn -> nil end)
  def jstatic_set_RESOURCES(value), do: JR.static_put(__MODULE__, :RESOURCES, value)
def jstatic_HEX(), do: "0123456789abcdef"
  def jstatic_set_HEX(value), do: JR.static_put(__MODULE__, :HEX, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :RESOURCES, fn -> jstatic_set_RESOURCES(J.HashMap.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :branches, nil)
    JR.put(this, :visited, nil)
    JR.put(this, :flags, nil)
    JR.put(this, :lines, nil)
    JR.put(this, :choices, nil)
    JR.put(this, :destinations, nil)
    JR.put(this, :enabled, nil)
    JR.put(this, :offsets, nil)
    JR.put(this, :directives, nil)
    JR.put(this, :commands, nil)
    JR.put(this, :nextDirective, 0)
    JR.put(this, :kind, nil)
    JR.put(this, :line, nil)
    JR.put(this, :command, nil)
    JR.put(this, :parameters, nil)
    JR.put(this, :cursor, 0)
    JR.put(this, :visible, 0)
    JR.put(this, :selected, 0)
    JR.put(this, :changed, 0)
    JR.put(this, :called, 0)
    JR.put(this, :waitUntil, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :branches, J.HashMap.jnew())
        JR.rput(this, :visited, J.HashSet.jnew())
        JR.rput(this, :flags, J.HashMap.jnew())
        JR.rput(this, :lines, J.ArrayList.jnew())
        JR.rput(this, :choices, J.ArrayList.jnew())
        JR.rput(this, :destinations, J.ArrayList.jnew())
        JR.rput(this, :enabled, J.ArrayList.jnew())
        JR.rput(this, :offsets, J.ArrayList.jnew())
        JR.rput(this, :directives, J.ArrayList.jnew())
        JR.rput(this, :commands, J.HashMap.jnew())
        
        JR.rput(this, :kind, "")
        JR.rput(this, :line, "")
        JR.rput(this, :command, "")
        JR.rput(this, :parameters, "")
        
        
        
        JR.put(this, :changed, -1)
        JR.put(this, :called, -1)
        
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


  def jm_register(p_name, p_chunks) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :count, 0)
        JR.jforeach(p_chunks, fn jitem -> JR.lset(f, :chunk, jitem) end, fn ->
            if ((Bitwise.band(JR.string_length(JR.lget(f, :chunk)), 1)) != 0) do
                throw({:jexception, JR.exception("IOException", "Incomplete dialogue data")})
            end
            JR.lset(f, :count, JR.int32(JR.lget(f, :count) + div(JR.string_length(JR.lget(f, :chunk)), 2)))
        end)
        l_bytes = JR.anew(JR.lget(f, :count), 0, "B")
        JR.lset(f, :index, 0)
        JR.jforeach(p_chunks, fn jitem -> JR.lset(f, :chunk, jitem) end, fn ->
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.string_length(JR.lget(f, :chunk))) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
                l_high = JR.call(GDDialogueTree.jstatic_HEX(), :jm_indexOf, [JR.char_at(JR.lget(f, :chunk), JR.lget(f, :i))])
                l_low = JR.call(GDDialogueTree.jstatic_HEX(), :jm_indexOf, [JR.char_at(JR.lget(f, :chunk), JR.int32(JR.lget(f, :i) + 1))])
                if ((l_high < 0) || (l_low < 0)) do
                    throw({:jexception, JR.exception("IOException", "Invalid dialogue data")})
                end
                JR.aset(l_bytes, JR.lpostinc(f, :index, 1, :int32), JR.int8((Bitwise.bor((JR.int32(Bitwise.bsl(l_high, 4))), l_low))))
            end)
        end)
        JR.call(GDDialogueTree.jstatic_RESOURCES(), :jm_put, [p_name, JR.from_chars(l_bytes, "UTF-8")])
    end)
  end


  def jm_load(this, p_file) when (is_binary(p_file) or is_nil(p_file)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((((p_file == "") || JR.call(p_file, :jm_contains, [".."])) || JR.call(p_file, :jm_contains, [":"])) || JR.call(p_file, :jm_contains, ["/"])) || JR.call(p_file, :jm_contains, ["\\"])) do
            throw({:jexception, JR.exception("IOException", "Expected a local dialogue resource")})
        end
        if !JR.call(GDDialogueTree.jstatic_RESOURCES(), :jm_containsKey, [p_file]) do
            throw({:jexception, JR.exception("IOException", "Missing dialogue file " <> JR.str(p_file))})
        end
        __MODULE__.jm_read(this, JR.call(GDDialogueTree.jstatic_RESOURCES(), :jm_get, [p_file]))
    end)
  end


  def jm_read(this, p_data) when (is_binary(p_data) or is_nil(p_data)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_tree = JSONArray.jnew(p_data)
        JR.call(JR.get(this, :branches), :jm_clear, [])
        JR.rput(this, :kind, "")
        (jloop_n75647 = fn jloop_n75647, l_i ->
          if (l_i < JR.call(l_tree, :jm_length, [])) do
            l_node = JR.call(l_tree, :jm_getJSONObject, [l_i])
            JR.call(JR.get(this, :branches), :jm_put, [JR.call(JR.call(l_node, :jm_getString, ["title"]), :jm_trim, []), JR.call(l_node, :jm_getString, ["body"])])
            jloop_n75647.(jloop_n75647, JR.int32(l_i + 1))
          end
        end
        jloop_n75647.(jloop_n75647, 0))
    end)
  end


  def jm_condition(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_and = JR.index_of(p_text, " and ")
        if (l_and >= 0) do
            throw({:jreturn, (__MODULE__.jm_condition(this, JR.substring(p_text, 0, l_and)) && __MODULE__.jm_condition(this, JR.substring(p_text, JR.int32(l_and + 5))))})
        end
        l_eq = JR.index_of(p_text, "==")
        l_key = String.trim(JR.call(((if (l_eq < 0), do: p_text, else: JR.substring(p_text, 0, l_eq))), :jm_replace, ["$", ""]))
        l_expected = ((l_eq < 0) || JR.call("true", :jm_equalsIgnoreCase, [String.trim(JR.substring(p_text, JR.int32(l_eq + 2)))]))
        throw({:jreturn, (JR.call(JR.get(this, :flags), :jm_getOrDefault, [l_key, false]) == l_expected)})
    end)
  end


  def jm_active(this) do
    _ = this
    (JR.call(JR.get(this, :enabled), :jm_isEmpty, []) || JR.call(JR.get(this, :enabled), :jm_get, [JR.int32(JR.call(JR.get(this, :enabled), :jm_size, []) - 1)]))
  end


  def jm_start(this, p_title, p_frame) when (is_binary(p_title) or is_nil(p_title)) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :kind, "")
        if !JR.call(JR.get(this, :branches), :jm_containsKey, [p_title]) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :visited), :jm_add, [p_title])
        JR.call(JR.get(this, :lines), :jm_clear, [])
        JR.call(JR.get(this, :enabled), :jm_clear, [])
        JR.call(JR.get(this, :choices), :jm_clear, [])
        JR.call(JR.get(this, :destinations), :jm_clear, [])
        JR.put(this, :cursor, 0)
        JR.put(this, :waitUntil, 0)
        JR.rput(this, :line, "")
        JR.put(this, :visible, 0)
        l_body = JR.call(JR.get(this, :branches), :jm_get, [p_title])
        JR.lset(f, :at, 0)
        JR.jfor(fn -> (JR.lget(f, :at) < JR.string_length(l_body)) end, fn -> nil end, fn ->
            l_end = JR.index_of(l_body, ?\n)
            l_line = String.trim(JR.substring(l_body, JR.lget(f, :at), (if (l_end < 0), do: JR.string_length(l_body), else: l_end)))
            if !(l_line == "") do
                JR.call(JR.get(this, :lines), :jm_add, [l_line])
            end
            JR.lset(f, :at, (if (l_end < 0), do: JR.string_length(l_body), else: JR.int32(l_end + 1)))
        end)
        __MODULE__.jm_next(this, p_frame)
    end)
  end


  def jm_command(this, p_token, p_frame) when (is_binary(p_token) or is_nil(p_token)) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_space = JR.index_of(p_token, ?\s)
        l_name = (if (l_space < 0), do: p_token, else: JR.substring(p_token, 0, l_space))
        l_arguments = (if (l_space < 0), do: "", else: String.trim(JR.substring(p_token, JR.int32(l_space + 1))))
        if ("if" == l_name) do
            JR.call(JR.get(this, :enabled), :jm_add, [(__MODULE__.jm_active(this) && __MODULE__.jm_condition(this, l_arguments))])
        else
            if (("else" == l_name) && !JR.call(JR.get(this, :enabled), :jm_isEmpty, [])) do
            l_prior = JR.call(JR.get(this, :enabled), :jm_remove, [JR.int32(JR.call(JR.get(this, :enabled), :jm_size, []) - 1)])
            JR.call(JR.get(this, :enabled), :jm_add, [(__MODULE__.jm_active(this) && !l_prior)])
        else
            if (("endif" == l_name) && !JR.call(JR.get(this, :enabled), :jm_isEmpty, [])) do
            JR.call(JR.get(this, :enabled), :jm_remove, [JR.int32(JR.call(JR.get(this, :enabled), :jm_size, []) - 1)])
        else
            if __MODULE__.jm_active(this) do
            l_separator = JR.index_of(l_arguments, " to ")
            if (("set" == l_name) && (l_separator > 0)) do
                JR.call(JR.get(this, :flags), :jm_put, [String.trim(JR.call(JR.substring(l_arguments, 0, l_separator), :jm_replace, ["$", ""])), JR.box_boolean(String.trim(JR.substring(l_arguments, JR.int32(l_separator + 4))))])
            else
                if ("wait" == l_name) do
                JR.put(this, :waitUntil, JR.add(:os.system_time(:millisecond), JR.parse_integer(l_arguments, 10, 32)))
            else
                if (JR.get(this, :called) != p_frame) do
                    JR.call(JR.get(this, :commands), :jm_clear, [])
                end
                JR.call(JR.get(this, :commands), :jm_put, [l_name, l_arguments])
                JR.rput(this, :command, l_name)
                JR.rput(this, :parameters, l_arguments)
                JR.put(this, :called, p_frame)
            end
            end
        end
        end
        end
        end
    end)
  end


  def jm_next(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :kind, "")
        JR.call(JR.get(this, :choices), :jm_clear, [])
        JR.call(JR.get(this, :destinations), :jm_clear, [])
        JR.jwhile(fn -> (JR.get(this, :cursor) < JR.call(JR.get(this, :lines), :jm_size, [])) end, fn ->
            JR.lset(f, :value, JR.call(JR.get(this, :lines), :jm_get, [JR.postinc(this, :cursor, 1, :int32)]))
            JR.jwhile(fn -> (String.starts_with?(JR.lget(f, :value), "<<") && JR.call(JR.lget(f, :value), :jm_contains, [">>"])) end, fn ->
                l_end = JR.index_of(JR.lget(f, :value), ">>")
                __MODULE__.jm_command(this, String.trim(JR.substring(JR.lget(f, :value), 2, l_end)), p_frame)
                JR.lset(f, :value, String.trim(JR.substring(JR.lget(f, :value), JR.int32(l_end + 2))))
            end)
            if (!__MODULE__.jm_active(this) || (JR.lget(f, :value) == "")) do
                throw(:jcontinue)
            end
            l_option = JR.index_of(JR.lget(f, :value), "[[")
            if (l_option > 0) do
                JR.call(JR.get(this, :lines), :jm_add, [JR.get(this, :cursor), JR.substring(JR.lget(f, :value), l_option)])
                JR.lset(f, :value, String.trim(JR.substring(JR.lget(f, :value), 0, l_option)))
            end
            if (String.starts_with?(JR.lget(f, :value), "[[") && JR.call(JR.lget(f, :value), :jm_contains, ["]]"])) do
                JR.jwhile(fn -> (String.starts_with?(JR.lget(f, :value), "[[") && JR.call(JR.lget(f, :value), :jm_contains, ["]]"])) end, fn ->
                    JR.lset(f, :close, JR.index_of(JR.lget(f, :value), "]]"))
                    l_item = String.trim(JR.substring(JR.lget(f, :value), 2, JR.lget(f, :close)))
                    l_bar = JR.index_of(l_item, ?|)
                    JR.call(JR.get(this, :choices), :jm_add, [(if (l_bar < 0), do: l_item, else: String.trim(JR.substring(l_item, 0, l_bar)))])
                    JR.call(JR.get(this, :destinations), :jm_add, [String.trim(JR.substring(l_item, JR.int32(l_bar + 1)))])
                    JR.lset(f, :value, String.trim(JR.substring(JR.lget(f, :value), JR.int32(JR.lget(f, :close) + 2))))
                end)
                if ((JR.get(this, :cursor) < JR.call(JR.get(this, :lines), :jm_size, [])) && JR.call(JR.call(JR.get(this, :lines), :jm_get, [JR.get(this, :cursor)]), :jm_startsWith, ["[["])) do
                    throw(:jcontinue)
                end
                JR.rput(this, :kind, "options")
                JR.put(this, :selected, 0)
                JR.put(this, :changed, p_frame)
                throw({:jreturn, nil})
            end
            JR.rput(this, :kind, "text")
            JR.call(JR.get(this, :offsets), :jm_clear, [])
            JR.call(JR.get(this, :directives), :jm_clear, [])
            JR.put(this, :nextDirective, 0)
            l_content = StringBuilder.jnew()
            JR.lset(f, :start, 0)
            JR.jwhile(fn -> (JR.lget(f, :start) < JR.string_length(JR.lget(f, :value))) end, fn ->
                l_open = JR.index_of(JR.lget(f, :value), "<<")
                JR.lset(f, :close, (if (l_open < 0), do: -1, else: JR.index_of(JR.lget(f, :value), ">>")))
                if (JR.lget(f, :close) < 0) do
                    JR.call(l_content, :jm_append, [JR.substring(JR.lget(f, :value), JR.lget(f, :start))])
                    throw(:jbreak)
                end
                JR.call(l_content, :jm_append, [JR.substring(JR.lget(f, :value), JR.lget(f, :start), l_open)])
                JR.call(JR.get(this, :offsets), :jm_add, [JR.call(l_content, :jm_length, [])])
                JR.call(JR.get(this, :directives), :jm_add, [String.trim(JR.substring(JR.lget(f, :value), JR.int32(l_open + 2), JR.lget(f, :close)))])
                JR.lset(f, :start, JR.int32(JR.lget(f, :close) + 2))
            end)
            JR.rput(this, :line, JR.call(l_content, :jm_toString, []))
            JR.put(this, :visible, 0)
            throw({:jreturn, nil})
        end)
    end)
  end


  def jm_optionCount(this) do
    _ = this
    JR.call(JR.get(this, :choices), :jm_size, [])
  end


  def jm_option(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jreturn, (if ((p_index >= 0) && (p_index < JR.call(JR.get(this, :choices), :jm_size, []))), do: JR.call(JR.get(this, :choices), :jm_get, [p_index]), else: "")})
    end)
  end


  def jm_expression(this, p_function, p_argument) when (is_binary(p_function) or is_nil(p_function)) and (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        jswitch = p_function
        cond do
            jswitch == "LineText" ->
                throw({:jreturn, JR.get(this, :line)})
            jswitch == "ClippedLineText" ->
                throw({:jreturn, JR.substring(JR.get(this, :line), 0, JR.get(this, :visible))})
            jswitch == "CommandParameter" ->
                if ("-1" == p_argument) do
                    throw({:jreturn, JR.get(this, :command)})
                end
                JR.lset(f, :parts, JR.call(JR.get(this, :parameters), :jm_split, [" "]))
                JR.lset(f, :index, JR.parse_integer(p_argument, 10, 32))
                throw({:jreturn, (if ((JR.lget(f, :index) >= 0) && (JR.lget(f, :index) < JR.alength(JR.lget(f, :parts)))), do: JR.aget(JR.lget(f, :parts), JR.lget(f, :index)), else: "")})
            jswitch == "VerticalOptionsList" ->
                JR.lset(f, :text, StringBuilder.jnew())
                (jloop_n81509 = fn jloop_n81509, l_i ->
                  if (l_i < JR.call(JR.get(this, :choices), :jm_size, [])) do
                    if (l_i > 0) do
                        StringBuffer.jm_appendChar(JR.lget(f, :text), ?\n)
                    end
                    JR.call(JR.call(JR.lget(f, :text), :jm_append, [(if (l_i == JR.get(this, :selected)), do: p_argument, else: " ")]), :jm_append, [JR.call(JR.get(this, :choices), :jm_get, [l_i])])
                    jloop_n81509.(jloop_n81509, JR.int32(l_i + 1))
                  end
                end
                jloop_n81509.(jloop_n81509, 0))
                throw({:jreturn, JR.call(JR.lget(f, :text), :jm_toString, [])})
            true ->
                throw({:jreturn, ""})
        end
    end)
  end


  def jm_select(this, p_index, p_frame) when is_integer(p_index) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_count = JR.call(JR.get(this, :choices), :jm_size, [])
        if (l_count == 0) do
            throw({:jreturn, nil})
        end
        l_next = rem((JR.int32((rem(p_index, l_count)) + l_count)), l_count)
        if (JR.get(this, :selected) != l_next) do
            JR.put(this, :selected, l_next)
            JR.put(this, :changed, p_frame)
        end
    end)
  end


  def jm_runDirectives(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.jwhile(fn -> ((JR.get(this, :nextDirective) < JR.call(JR.get(this, :offsets), :jm_size, [])) && (JR.call(JR.get(this, :offsets), :jm_get, [JR.get(this, :nextDirective)]) <= JR.get(this, :visible))) end, fn ->
            __MODULE__.jm_command(this, JR.call(JR.get(this, :directives), :jm_get, [JR.postinc(this, :nextDirective, 1, :int32)]), p_frame)
        end)
    end)
  end


  def jm_saveState(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_data = JSONObject.jnew()
        l_variables = JSONObject.jnew()
        l_seen = JSONObject.jnew()
        JR.jforeach(JR.call(JR.get(this, :flags), :jm_keySet, []), fn jitem -> JR.lset(f, :name, jitem) end, fn ->
            JR.call(l_variables, :jm_put, [JR.lget(f, :name), JR.call(JR.get(this, :flags), :jm_get, [JR.lget(f, :name)])])
        end)
        JR.jforeach(JR.get(this, :visited), fn jitem -> JR.lset(f, :name, jitem) end, fn ->
            JR.call(l_seen, :jm_put, [JR.lget(f, :name), true])
        end)
        JR.call(l_data, :jm_put, ["variables", l_variables])
        JR.call(l_data, :jm_put, ["visited", l_seen])
        throw({:jreturn, JR.call(l_data, :jm_toString, [])})
    end)
  end


  def jm_loadState(this, p_value) when (is_binary(p_value) or is_nil(p_value)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_value == "") do
            throw({:jreturn, nil})
        end
        l_data = JSONObject.jnew(p_value)
        l_variables = JR.call(l_data, :jm_getJSONObject, ["variables"])
        l_seen = JR.call(l_data, :jm_getJSONObject, ["visited"])
        JR.call(JR.get(this, :flags), :jm_clear, [])
        JR.call(JR.get(this, :visited), :jm_clear, [])
        JR.jforeach(JR.call(l_variables, :jm_keysAsArray, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
            JR.call(JR.get(this, :flags), :jm_put, [JR.call(JR.lget(f, :key), :jm_toString, []), JR.box_boolean(JR.call(JR.call(l_variables, :jm_get, [JR.call(JR.lget(f, :key), :jm_toString, [])]), :jm_toString, []))])
        end)
        JR.jforeach(JR.call(l_seen, :jm_keysAsArray, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
            if (JR.call(JR.call(l_seen, :jm_get, [JR.call(JR.lget(f, :key), :jm_toString, [])]), :jm_toString, []) == "true") do
                JR.call(JR.get(this, :visited), :jm_add, [JR.call(JR.lget(f, :key), :jm_toString, [])])
            end
        end)
    end)
  end


  def jm_execute(this, p_instruction, p_type, p_frame) when (is_binary(p_type) or is_nil(p_type)) and is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        jswitch = p_type
        cond do
            jswitch == "KeyPressed" ->
                throw({:jreturn, JR.call(JR.get(p_instruction, :state), :jm_held, [JR.call(p_instruction, :jm_p, [1])])})
            jswitch == "KeyReleased" ->
                throw({:jreturn, JR.call(JR.get(p_instruction, :state), :jm_justReleased, [JR.call(p_instruction, :jm_p, [1])])})
            jswitch == "LoadDialogueFromJsonFile" ->
                __MODULE__.jm_load(this, JR.call(p_instruction, :jm_p, [1]))
                nil
            jswitch == "StartDialogueFromBranch" ->
                __MODULE__.jm_start(this, JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])]), p_frame)
                nil
            jswitch == "IsDialogueRunning" ->
                throw({:jreturn, !(JR.get(this, :kind) == "")})
            jswitch == "IsDialogueLineType" ->
                throw({:jreturn, (JR.get(this, :kind) == JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])]))})
            jswitch == "IsCommandCalled" ->
                JR.lset(f, :requested, JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])]))
                if ((JR.get(this, :called) != p_frame) || !JR.call(JR.get(this, :commands), :jm_containsKey, [JR.lget(f, :requested)])) do
                    throw({:jreturn, false})
                end
                JR.rput(this, :command, JR.lget(f, :requested))
                JR.rput(this, :parameters, JR.call(JR.get(this, :commands), :jm_get, [JR.lget(f, :requested)]))
                throw({:jreturn, true})
            jswitch == "GoToNextLine" ->
                __MODULE__.jm_next(this, p_frame)
                nil
            jswitch == "HasClippedTextScrollingCompleted" ->
                throw({:jreturn, (JR.get(this, :visible) >= JR.string_length(JR.get(this, :line)))})
            jswitch == "CompleteClippedTextScrolling" ->
                JR.put(this, :visible, JR.string_length(JR.get(this, :line)))
                __MODULE__.jm_runDirectives(this, p_frame)
                nil
            jswitch == "ScrollClippedText" ->
                if ((JR.get(this, :visible) < JR.string_length(JR.get(this, :line))) && (:os.system_time(:millisecond) >= JR.get(this, :waitUntil))) do
                    JR.lset(f, :first, JR.char_at(JR.get(this, :line), JR.postinc(this, :visible, 1, :int32)))
                    if (((JR.lget(f, :first) >= JR.int32(0xd800)) && (JR.lget(f, :first) <= JR.int32(0xdbff))) && (JR.get(this, :visible) < JR.string_length(JR.get(this, :line)))) do
                        JR.postinc(this, :visible, 1, :int32)
                    end
                    __MODULE__.jm_runDirectives(this, p_frame)
                end
                nil
            jswitch == "SelectPreviousOption" ->
                __MODULE__.jm_select(this, JR.int32(JR.get(this, :selected) - 1), p_frame)
                nil
            jswitch == "SelectNextOption" ->
                __MODULE__.jm_select(this, JR.int32(JR.get(this, :selected) + 1), p_frame)
                nil
            jswitch == "SelectOption" ->
                __MODULE__.jm_select(this, JR.int32(JR.d2i(JR.call(p_instruction, :jm_n, [0]))), p_frame)
                nil
            jswitch == "ConfirmSelectOption" ->
                if !JR.call(JR.get(this, :destinations), :jm_isEmpty, []) do
                    __MODULE__.jm_start(this, JR.call(JR.get(this, :destinations), :jm_get, [JR.get(this, :selected)]), p_frame)
                end
                nil
            jswitch == "HasSelectedOptionChanged" ->
                throw({:jreturn, (p_frame == JR.get(this, :changed))})
            jswitch == "WasBranchVisited" ->
                throw({:jreturn, JR.call(JR.get(this, :visited), :jm_contains, [JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])])])})
            jswitch == "SetBooleanVariable" ->
                JR.call(JR.get(this, :flags), :jm_put, [JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])]), JR.box_boolean(JR.call(p_instruction, :jm_p, [1]))])
                nil
            jswitch == "CompareDialogueStateBooleanVariable" ->
                throw({:jreturn, (JR.call(JR.get(this, :flags), :jm_getOrDefault, [JR.call(p_instruction, :jm_text, [JR.call(p_instruction, :jm_p, [0])]), false]) == (JR.call(p_instruction, :jm_p, [1]) == "true"))})
            jswitch == "SaveState" ->
                JR.call(JR.get(p_instruction, :variables), :jm_set, [JR.call(p_instruction, :jm_owner, [JR.call(p_instruction, :jm_p, [0])]), JR.call(p_instruction, :jm_p, [0]), __MODULE__.jm_saveState(this)])
                nil
            jswitch == "LoadState" ->
                JR.lset(f, :path, JR.call(p_instruction, :jm_p, [0]))
                JR.lset(f, :owner, JR.call(p_instruction, :jm_owner, [JR.lget(f, :path)]))
                if JR.call(JR.get(p_instruction, :variables), :jm_has, [JR.lget(f, :owner), JR.lget(f, :path)]) do
                    __MODULE__.jm_loadState(this, JR.call(JR.call(JR.get(p_instruction, :variables), :jm_get, [JR.lget(f, :owner), JR.lget(f, :path)]), :jm_toString, []))
                end
                nil
            jswitch == "ClearState" ->
                JR.call(JR.get(this, :flags), :jm_clear, [])
                JR.call(JR.get(this, :visited), :jm_clear, [])
                nil
            true ->
                throw({:jreturn, false})
        end
        throw({:jreturn, true})
    end)
  end
end


