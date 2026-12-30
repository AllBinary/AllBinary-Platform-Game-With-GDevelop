# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
defmodule GDNativeDirectories do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDDirectories
  def jstatic_method?(:jm_installConfigured, 0), do: true
  def jstatic_method?(:jm_existing, 1), do: true
  def jstatic_method?(:jm_validLeaf, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_makeDirectory), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :desktop, nil)
    JR.put(this, :documents, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_installConfigured() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        l_root = J.System.jm_getProperty("allbinary.gd.directoryRoot", "")
        if (l_root == "") do
            throw({:jreturn, nil})
        end
        try do
            GDDirectories.jm_install(GDNativeDirectories.jnew(J.File.jnew(l_root)))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) or JR.exception_is(jexception, "SecurityException", J.SecurityException) ->
                        JR.lset(f, :invalidRoot, jexception)
            GDDirectories.jm_install(GDDirectories.jnew())
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jnew(p_root) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_root)
    this
  end

  def jinit(this, p_root) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      GDDirectories.jinit(this)
      jinitfields(this)
        l_approved = GDNativeDirectories.jm_existing(p_root)
        JR.rput(this, :desktop, GDNativeDirectories.jm_existing(J.File.jnew(l_approved, "Desktop")))
        JR.rput(this, :documents, GDNativeDirectories.jm_existing(J.File.jnew(l_approved, "Documents")))
    end)
  end


  def jm_existing(p_directory) do
    JR.method(fn ->
      _ = nil
        if (((!JR.call(p_directory, :jm_isAbsolute, []) || (JR.call(p_directory, :jm_getParentFile, []) == nil)) || !JR.call(AbFileSystem.jm_getInstance(), :jm_isDirectory, [JR.call(p_directory, :jm_getPath, [])])) || !JR.call(p_directory, :jm_equals, [JR.call(p_directory, :jm_getCanonicalFile, [])])) do
            throw({:jexception, JR.exception("IOException", "Expected an existing, canonical directory")})
        end
        throw({:jreturn, p_directory})
    end)
  end


  def jm_desktopPath(this) do
    _ = this
    JR.call(JR.get(this, :desktop), :jm_getPath, [])
  end


  def jm_documentsPath(this) do
    _ = this
    JR.call(JR.get(this, :documents), :jm_getPath, [])
  end


  def jm_validLeaf(p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = nil
        if ((((p_name == "") || (JR.string_length(p_name) > 255)) || !(p_name == String.trim(p_name))) || String.ends_with?(p_name, ".")) do
            throw({:jreturn, false})
        end
        (jloop_n67052 = fn jloop_n67052, l_index ->
          if (l_index < JR.string_length(p_name)) do
            l_c = JR.char_at(p_name, l_index)
            if ((((!J.Character.jm_isLetterOrDigit(l_c) && (l_c != ?\s)) && (l_c != ?_)) && (l_c != ?-)) && (l_c != ?.)) do
                throw({:jreturn, false})
            end
            jloop_n67052.(jloop_n67052, JR.int32(l_index + 1))
          end
        end
        jloop_n67052.(jloop_n67052, 0))
        l_dot = JR.index_of(p_name, ?.)
        l_base = JR.call(((if (l_dot < 0), do: p_name, else: JR.substring(p_name, 0, l_dot))), :jm_trim, [])
        if (((((l_base == "") || JR.call(l_base, :jm_equalsIgnoreCase, ["con"])) || JR.call(l_base, :jm_equalsIgnoreCase, ["prn"])) || JR.call(l_base, :jm_equalsIgnoreCase, ["aux"])) || JR.call(l_base, :jm_equalsIgnoreCase, ["nul"])) do
            throw({:jreturn, false})
        end
        throw({:jreturn, (((JR.string_length(l_base) != 4) || !J.Character.jm_isDigit(JR.char_at(l_base, 3))) || ((!JR.call(l_base, :jm_regionMatches, [true, 0, "com", 0, 3]) && !JR.call(l_base, :jm_regionMatches, [true, 0, "lpt", 0, 3]))))})
    end)
  end

  def jm_validLeaf(a1), do: JR.scall(GDDirectories, :jm_validLeaf, [a1])


  def jm_makeDirectory(this, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :parent, nil)
            if String.starts_with?(p_path, JR.add(__MODULE__.jm_desktopPath(this), FileSystem.jm_PathDelimiter())) do
                JR.lset(f, :parent, JR.get(this, :desktop))
            else
                if String.starts_with?(p_path, JR.add(__MODULE__.jm_documentsPath(this), FileSystem.jm_PathDelimiter())) do
                JR.lset(f, :parent, JR.get(this, :documents))
            else
                throw({:jreturn, false})
            end
            end
            l_leaf = JR.substring(p_path, JR.int32(JR.call(JR.call(JR.lget(f, :parent), :jm_getPath, []), :jm_length, []) + 1))
            if !GDNativeDirectories.jm_validLeaf(l_leaf) do
                throw({:jreturn, false})
            end
            l_child = J.File.jnew(GDNativeDirectories.jm_existing(JR.lget(f, :parent)), l_leaf)
            if (!JR.call(l_child, :jm_equals, [JR.call(l_child, :jm_getCanonicalFile, [])]) || JR.call(AbFileSystem.jm_getInstance(), :jm_isDirectoryOrFile, [JR.call(l_child, :jm_getPath, [])])) do
                throw({:jreturn, false})
            end
            throw({:jreturn, JR.call(l_child, :jm_mkdir, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "IOException", J.IOException) or JR.exception_is(jexception, "SecurityException", J.SecurityException) ->
                        JR.lset(f, :invalidDirectory, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_makeDirectory(this, a1), do: JR.scall(GDDirectories, :jm_makeDirectory, [this, a1])
end


