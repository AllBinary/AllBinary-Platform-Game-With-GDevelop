# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

defmodule FileSystem do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_PathExists, 1), do: true
  def jstatic_method?(:jm_LoadStringFromFileSync, 1), do: true
  def jstatic_method?(:jm_DirectoryName, 1), do: true
  def jstatic_method?(:jm_ReadDirectory, 2), do: true
  def jstatic_method?(:jm_FixPath, 1), do: true
  def jstatic_method?(:jm_DesktopPath, 0), do: true
  def jstatic_method?(:jm_UserHomePath, 0), do: true
  def jstatic_method?(:jm_PathDelimiter, 0), do: true
  def jstatic_method?(:jm_ExtensionName, 1), do: true
  def jstatic_method?(:jm_main, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_PathExists(p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.call(AbFileSystem.jm_getInstance(), :jm_isDirectoryOrFile, [p_path])
  end


  def jm_LoadStringFromFileSync(p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = nil
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        JR.call(l_logUtil, :jm_putF, [p_path, l_commonStrings, JR.get(l_commonStrings, :PROCESS)])
        throw({:jreturn, JR.call(AbFileSystem.jm_getInstance(), :jm_readAsString, [p_path])})
    end)
  end


  def jm_DirectoryName(p_currentDirPath) when (is_binary(p_currentDirPath) or is_nil(p_currentDirPath)) do
    JR.method(fn ->
      _ = nil
        l_name = JR.call(AbPathData.jm_getInstance(), :jm_removeNameFromPath, [p_currentDirPath])
        throw({:jreturn, l_name})
    end)
  end


  def jm_ReadDirectory(p_currentDirPath, p_fileList) when (is_binary(p_currentDirPath) or is_nil(p_currentDirPath)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :fileList, p_fileList)
        l_PAGE_SIZE = 15
        l_logUtil = LogUtil.jm_getInstance()
        l_commonStrings = CommonStrings.jm_getInstance()
        l_stringUtil = StringUtil.jm_getInstance()
        l_path = FileSystem.jm_FixPath(p_currentDirPath)
        l_realFilePathAsStringArray = JR.call(AbFileSystem.jm_getInstance(), :jm_getFilesAsStringArrayForPath, [l_path])
        if (l_realFilePathAsStringArray == nil) do
            throw({:jreturn, JR.anew(l_PAGE_SIZE, nil)})
        end
        l_totalPages = JR.int32((JR.idiv(JR.alength(l_realFilePathAsStringArray), l_PAGE_SIZE)) + 1)
        JR.lset(f, :fileList, JR.anew(JR.int32(l_totalPages * l_PAGE_SIZE), nil))
        l_size = JR.alength(l_realFilePathAsStringArray)
        JR.call(l_logUtil, :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["FileSystem::ReadDirectory - total files: "]), :jm_appendint, [l_size]), :jm_toString, []), p_currentDirPath, JR.get(l_commonStrings, :PROCESS)])
        l_remainingPageSize = JR.int32(JR.alength(JR.lget(f, :fileList)) - JR.alength(l_realFilePathAsStringArray))
        (jloop_n67182 = fn jloop_n67182, l_index ->
          if (l_index < l_remainingPageSize) do
            JR.aset(JR.lget(f, :fileList), l_index, JR.get(l_stringUtil, :EMPTY_STRING))
            jloop_n67182.(jloop_n67182, JR.int32(l_index + 1))
          end
        end
        jloop_n67182.(jloop_n67182, l_size))
        (jloop_n67309 = fn jloop_n67309, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.lget(f, :fileList), l_index, JR.aget(l_realFilePathAsStringArray, l_index))
            jloop_n67309.(jloop_n67309, JR.int32(l_index + 1))
          end
        end
        jloop_n67309.(jloop_n67309, 0))
        throw({:jreturn, JR.lget(f, :fileList)})
    end)
  end


  def jm_FixPath(p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = nil
        if String.ends_with?(p_path, JR.get(CommonSeps.jm_getInstance(), :COLON)) do
            throw({:jreturn, JR.str(p_path) <> JR.str(JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR))})
        end
        throw({:jreturn, p_path})
    end)
  end


  def jm_DesktopPath() do
    JR.call(GDScreenshot.jm_getInstance(), :jm_desktopPath, [])
  end


  def jm_UserHomePath() do
    JR.call(SystemProperties.jm_getInstance(), :jm_getUserHomePath, [])
  end


  def jm_PathDelimiter() do
    JR.method(fn ->
      _ = nil
        l_SEPARATOR = JR.get(FilePathData.jm_getInstance(), :SEPARATORCHAR)
        throw({:jreturn, l_SEPARATOR})
    end)
  end


  def jm_ExtensionName(p_fullPath) when (is_binary(p_fullPath) or is_nil(p_fullPath)) do
    JR.method(fn ->
      _ = nil
        l_pathData = AbPathData.jm_getInstance()
        l_name = JR.call(l_pathData, :jm_getNameFromPath, [p_fullPath])
        if String.starts_with?(l_name, JR.get(l_pathData, :EXTENSION_SEP)) do
            throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
        else
            throw({:jreturn, JR.call(l_pathData, :jm_getExtensionWithDot, [l_name])})
        end
    end)
  end


  def jm_main(p_args) do
    JR.method(fn ->
      _ = nil
        nil
    end)
  end
end


