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

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDScreenshot/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layout/GDScreenshot" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- AbPathData/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/io/path/AbPathData" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- SystemProperties/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/SystemProperties" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- AbFileSystem/jm_getInstance [& args] (JR/call jfile "./AbFileSystem" "jm_getInstance" args))
(defn- FilePathData/jm_getInstance [& args] (JR/call jfile "./FilePathData" "jm_getInstance" args))

# Java class FileSystem
(var jproto nil)
(var jnew_0 nil)
(var jm_PathExists nil)
(var jm_LoadStringFromFileSync nil)
(var jm_DirectoryName nil)
(var jm_ReadDirectory nil)
(var jm_FixPath nil)
(var jm_DesktopPath nil)
(var jm_UserHomePath nil)
(var jm_PathDelimiter nil)
(var jm_ExtensionName nil)
(var jm_main nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FileSystem" :jname "org.allbinary.logic.io.file.FileSystem"} jproto))
    this))

    
(set jm_PathExists (fn jm_PathExists [_path]
        (JR/invoke (AbFileSystem/jm_getInstance) :jm_isDirectoryOrFile _path)))
    
(set jm_LoadStringFromFileSync (fn jm_LoadStringFromFileSync [_path]
        (var _logUtil (LogUtil/jm_getInstance))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke _logUtil :jm_putF _path _commonStrings (_commonStrings :f_PROCESS))
        (JR/invoke (AbFileSystem/jm_getInstance) :jm_readAsString _path)))
    
(set jm_DirectoryName (fn jm_DirectoryName [_currentDirPath]
        (var _name (JR/invoke (AbPathData/jm_getInstance) :jm_removeNameFromPath _currentDirPath))
        _name))
    
(set jm_ReadDirectory (fn jm_ReadDirectory [_currentDirPath _fileList]
    (var _fileList _fileList)
    (label jreturn
        (var _PAGE_SIZE 15)
        (var _logUtil (LogUtil/jm_getInstance))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _stringUtil (StringUtil/jm_getInstance))
        (var _path (jm_FixPath _currentDirPath))
        (var _realFilePathAsStringArray (JR/invoke (AbFileSystem/jm_getInstance) :jm_getFilesAsStringArrayForPath _path))
        (if (nil? _realFilePathAsStringArray)
            (do
            (return jreturn (array/new-filled _PAGE_SIZE nil))))
        (var _totalPages (JR/i32 (+ (JR/idiv (length _realFilePathAsStringArray) _PAGE_SIZE) 1)))
        (set _fileList (array/new-filled (JR/imul _totalPages _PAGE_SIZE) nil))
        (var _size (length _realFilePathAsStringArray))
        (JR/invoke _logUtil :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "FileSystem::ReadDirectory - total files: ") :jm_appendint _size) :jm_toString) _currentDirPath (_commonStrings :f_PROCESS))
        (var _remainingPageSize (JR/i32 (- (length _fileList) (length _realFilePathAsStringArray))))
        (do
            (var _index _size)
            (while (< (let [jv _index] jv) _remainingPageSize)
                (do
            (set (_fileList _index) (_stringUtil :f_EMPTY_STRING)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set (_fileList _index) (_realFilePathAsStringArray _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _fileList))))
    
(set jm_FixPath (fn jm_FixPath [_path]
        (if (JR/endsWith _path ((CommonSeps/jm_getInstance) :f_COLON))
            (do
            (break (string (JR/str _path) (JR/charString ((FilePathData/jm_getInstance) :f_SEPARATORCHAR))))))
        (break _path)))
    
(set jm_DesktopPath (fn jm_DesktopPath []
        (JR/invoke (GDScreenshot/jm_getInstance) :jm_desktopPath)))
    
(set jm_UserHomePath (fn jm_UserHomePath []
        (JR/invoke (SystemProperties/jm_getInstance) :jm_getUserHomePath)))
    
(set jm_PathDelimiter (fn jm_PathDelimiter []
        (var _SEPARATOR ((FilePathData/jm_getInstance) :f_SEPARATORCHAR))
        _SEPARATOR))
    
(set jm_ExtensionName (fn jm_ExtensionName [_fullPath]
        (var _pathData (AbPathData/jm_getInstance))
        (var _name (JR/invoke _pathData :jm_getNameFromPath _fullPath))
        (if (JR/startsWith _name (_pathData :f_EXTENSION_SEP))
            (do
            (break ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
            (do
            (break (JR/invoke _pathData :jm_getExtensionWithDot _name))))))
    
(set jm_main (fn jm_main [_args]
    nil))

(set jproto @{:java-type "FileSystem" :java-interfaces [] })


