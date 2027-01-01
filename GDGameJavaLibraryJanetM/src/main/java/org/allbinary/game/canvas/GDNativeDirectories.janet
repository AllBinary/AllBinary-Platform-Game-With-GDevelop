# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/File :as File)
(import ../../../../java/io/IOException :as IOException)
(defn- AbFileSystem/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/AbFileSystem" "jm_getInstance" args))
(defn- FileSystem/jm_PathDelimiter [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_PathDelimiter" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Character :as Character)
(import ./GDDirectories :as GDDirectories)

# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
# Java class GDNativeDirectories
(var jproto nil)
(var jnew_1 nil)
(var jm_installConfigured nil)
(var jm_existing nil)
(var jm_desktopPath nil)
(var jm_documentsPath nil)
(var jm_validLeaf nil)
(var jm_makeDirectory nil)

    
(set jm_installConfigured (fn jm_installConfigured []
    (label jreturn
        (var _root (System/jm_getProperty "allbinary.gd.directoryRoot" ""))
        (if (= _root "")
            (do
            (return jreturn)))
        (try
            (do
            (GDDirectories/jm_install (jnew_1 (File/jnew_1 _root))))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "IOException") (JR/exceptionIs jexception "SecurityException"))
            (do (var _invalidRoot jexception)
            (GDDirectories/jm_install (GDDirectories/jnew_0))) (propagate jerror jfiber))))))))
    
(set jnew_1 (fn jnew_1 [_root]
    (var this (JR/constructorTable @{:jclass "GDNativeDirectories" :jname "org.allbinary.game.canvas.GDNativeDirectories" :f_desktop nil :f_documents nil} jproto))
    (JR/initReceiver this GDDirectories/jproto GDDirectories/jnew_0)
    
    
        (var _approved (jm_existing _root))
        (set (this :f_desktop) (jm_existing (File/jnew_2 _approved "Desktop")))
        (set (this :f_documents) (jm_existing (File/jnew_2 _approved "Documents")))
    this))
    
(set jm_existing (fn jm_existing [_directory]
        (if (or (or (or (not (JR/invoke _directory :jm_isAbsolute)) (nil? (JR/invoke _directory :jm_getParentFile))) (not (JR/invoke (AbFileSystem/jm_getInstance) :jm_isDirectory (JR/invoke _directory :jm_getPath)))) (not (JR/invoke _directory :jm_equals (JR/invoke _directory :jm_getCanonicalFile))))
            (do
            (error (JR/newException "IOException" "Expected an existing, canonical directory"))))
        _directory))
    
(set jm_desktopPath (fn jm_desktopPath [this]
        (JR/invoke (this :f_desktop) :jm_getPath)))
    
(set jm_documentsPath (fn jm_documentsPath [this]
        (JR/invoke (this :f_documents) :jm_getPath)))
    
(set jm_validLeaf (fn jm_validLeaf [_name]
    (label jreturn
        (if (or (or (or (= _name "") (> (length _name) 255)) (not (= _name (JR/trim _name)))) (JR/endsWith _name "."))
            (do
            (return jreturn false)))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (length _name))
                (do
            (var _c (get _name _index))
            (if (and (and (and (and (not (Character/jm_isLetterOrDigit _c)) (not= _c (get " " 0))) (not= _c (get "_" 0))) (not= _c (get "-" 0))) (not= _c (get "." 0)))
                (do
                (return jreturn false))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _dot (JR/indexOf _name (get "." 0)))
        (var _base (JR/invoke (if (< _dot 0) _name (JR/substring _name 0 _dot)) :jm_trim))
        (if (or (or (or (or (= _base "") (JR/equalsIgnoreCase _base "con")) (JR/equalsIgnoreCase _base "prn")) (JR/equalsIgnoreCase _base "aux")) (JR/equalsIgnoreCase _base "nul"))
            (do
            (return jreturn false)))
        (return jreturn (or (or (not= (length _base) 4) (not (Character/jm_isDigit (get _base 3)))) (and (not (JR/invoke _base :jm_regionMatches true 0 "com" 0 3)) (not (JR/invoke _base :jm_regionMatches true 0 "lpt" 0 3))))))))
    
(set jm_makeDirectory (fn jm_makeDirectory [this _path]
    (label jreturn
        (try
            (do
            (var _parent nil)
            (if (JR/startsWith _path (JR/add (JR/invoke this :jm_desktopPath) (FileSystem/jm_PathDelimiter) true))
                (do
                (set _parent (this :f_desktop)))
                (if (JR/startsWith _path (JR/add (JR/invoke this :jm_documentsPath) (FileSystem/jm_PathDelimiter) true))
                (do
                (set _parent (this :f_documents)))
                (do
                (return jreturn false))))
            (var _leaf (JR/substring _path (JR/i32 (+ (JR/invoke (JR/invoke _parent :jm_getPath) :jm_length) 1))))
            (if (not (jm_validLeaf _leaf))
                (do
                (return jreturn false)))
            (var _child (File/jnew_2 (jm_existing _parent) _leaf))
            (if (or (not (JR/invoke _child :jm_equals (JR/invoke _child :jm_getCanonicalFile))) (JR/invoke (AbFileSystem/jm_getInstance) :jm_isDirectoryOrFile (JR/invoke _child :jm_getPath)))
                (do
                (return jreturn false)))
            (return jreturn (JR/invoke _child :jm_mkdir)))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "IOException") (JR/exceptionIs jexception "SecurityException"))
            (do (var _invalidDirectory jexception)
            (return jreturn false)) (propagate jerror jfiber))))))))

(set jproto (table/setproto @{:java-type "GDNativeDirectories" :java-interfaces [] :jm_desktopPath jm_desktopPath :jm_desktopPath_0 jm_desktopPath :jm_documentsPath jm_documentsPath :jm_documentsPath_0 jm_documentsPath :jm_makeDirectory jm_makeDirectory :types_jm_makeDirectory_1 ["Any" "String" ]  :jm_makeDirectory_1 jm_makeDirectory} GDDirectories/jproto))


