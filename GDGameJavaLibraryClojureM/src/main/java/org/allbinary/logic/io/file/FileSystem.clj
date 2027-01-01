;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.logic.io.file

(ns FileSystem)

(JR/register 'FileSystem nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'FileSystem)] (jinit_0 o) o))

    
(defn jm_PathExists_1 [p_path]
  (let [this nil l_path p_path]
        (JR/invoke (JR/scall 'AbFileSystem :jm_getInstance_0) :jm_isDirectoryOrFile_1 l_path)))

    
(defn jm_LoadStringFromFileSync_1 [p_path]
  (let [this nil l_path p_path l_logUtil (volatile! nil) l_commonStrings (volatile! nil)]
        (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0))
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (JR/invoke @l_logUtil :jm_putF_3 l_path @l_commonStrings (JR/fget @l_commonStrings :PROCESS))
        (JR/invoke (JR/scall 'AbFileSystem :jm_getInstance_0) :jm_readAsString_1 l_path)))

    
(defn jm_DirectoryName_1 [p_currentDirPath]
  (let [this nil l_currentDirPath p_currentDirPath l_name (volatile! nil)]
        (vreset! l_name (JR/invoke (JR/scall 'AbPathData :jm_getInstance_0) :jm_removeNameFromPath_1 l_currentDirPath))
        @l_name))

    
(defn jm_ReadDirectory_2 [p_currentDirPath p_fileList]
  (let [this nil l_currentDirPath p_currentDirPath l_fileList (volatile! p_fileList) l_PAGE_SIZE (volatile! nil) l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_stringUtil (volatile! nil) l_path (volatile! nil) l_realFilePathAsStringArray (volatile! nil) l_totalPages (volatile! nil) l_size (volatile! nil) l_remainingPageSize (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_PAGE_SIZE 15)
        (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0))
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (vreset! l_stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (vreset! l_path (FileSystem/jm_FixPath_1 l_currentDirPath))
        (vreset! l_realFilePathAsStringArray (JR/invoke (JR/scall 'AbFileSystem :jm_getInstance_0) :jm_getFilesAsStringArrayForPath_1 @l_path))
        (if (nil? @l_realFilePathAsStringArray)
            (do
            (JR/jreturn (JR/anew "String" 1 @l_PAGE_SIZE))))
        (vreset! l_totalPages (unchecked-int (unchecked-add (JR/idiv (JR/alen @l_realFilePathAsStringArray) @l_PAGE_SIZE) 1)))
        (vreset! l_fileList (JR/anew "String" 1 (unchecked-int (unchecked-multiply @l_totalPages @l_PAGE_SIZE))))
        (vreset! l_size (JR/alen @l_realFilePathAsStringArray))
        (JR/invoke @l_logUtil :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 "FileSystem::ReadDirectory - total files: ") :jm_appendint_1 @l_size)) l_currentDirPath (JR/fget @l_commonStrings :PROCESS))
        (vreset! l_remainingPageSize (unchecked-int (unchecked-subtract (JR/alen @l_fileList) (JR/alen @l_realFilePathAsStringArray))))
        (do (vreset! l_index @l_size)
            (JR/jfor false false (< @l_index @l_remainingPageSize) (do (JR/vinc l_index 1 :int false))
            (JR/aset* @l_fileList @l_index (JR/fget @l_stringUtil :EMPTY_STRING))))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/aset* @l_fileList @l_index (JR/aget* @l_realFilePathAsStringArray @l_index))))
        @l_fileList)))

    
(defn jm_FixPath_1 [p_path]
  (let [this nil l_path p_path](JR/method
        (if (JR/invoke l_path :jm_endsWith_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :COLON))
            (do
            (JR/jreturn (str (JR/s l_path) (JR/cs (JR/fget (JR/scall 'FilePathData :jm_getInstance_0) :SEPARATORCHAR))))))
        l_path)))

    
(defn jm_DesktopPath_0 []
  (let [this nil]
        (JR/invoke (JR/scall 'GDScreenshot :jm_getInstance_0) :jm_desktopPath_0)))

    
(defn jm_UserHomePath_0 []
  (let [this nil]
        (JR/invoke (JR/scall 'SystemProperties :jm_getInstance_0) :jm_getUserHomePath_0)))

    
(defn jm_PathDelimiter_0 []
  (let [this nil l_SEPARATOR (volatile! nil)]
        (vreset! l_SEPARATOR (JR/fget (JR/scall 'FilePathData :jm_getInstance_0) :SEPARATORCHAR))
        @l_SEPARATOR))

    
(defn jm_ExtensionName_1 [p_fullPath]
  (let [this nil l_fullPath p_fullPath l_pathData (volatile! nil) l_name (volatile! nil)]
        (vreset! l_pathData (JR/scall 'AbPathData :jm_getInstance_0))
        (vreset! l_name (JR/invoke @l_pathData :jm_getNameFromPath_1 l_fullPath))
        (if (JR/invoke @l_name :jm_startsWith_1 (JR/fget @l_pathData :EXTENSION_SEP))
            (do
            (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
            (do
            (JR/invoke @l_pathData :jm_getExtensionWithDot_1 @l_name)))))

    
(defn jm_main_1 [p_args]
  (let [this nil l_args p_args]
        nil))



