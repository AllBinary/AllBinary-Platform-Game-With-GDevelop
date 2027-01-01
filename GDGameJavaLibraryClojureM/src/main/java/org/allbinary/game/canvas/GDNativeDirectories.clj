;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Native host opt-in. Only single folder names under existing, trusted roots are writable. 
(ns GDNativeDirectories)

(JR/register 'GDNativeDirectories 'GDDirectories '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :desktop nil)
  (JR/fdefault this :documents nil)
  this)

    
(defn jm_installConfigured_0 []
  (let [this nil l_root (volatile! nil) l_invalidRoot (volatile! nil)](JR/method
        (vreset! l_root (java.lang.System/getProperty "allbinary.gd.directoryRoot" ""))
        (if (JR/invoke @l_root :jm_isEmpty_0)
            (do
            (JR/jreturn)))
        (try (do
            (JR/scall 'GDDirectories :jm_install_1 (GDNativeDirectories/jnew_1 (JR/jvm-new java.io.File @l_root))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (or (JR/instance-of je java.io.IOException) (JR/instance-of je java.lang.SecurityException)) (do (vreset! l_invalidRoot je)
            (JR/scall 'GDDirectories :jm_install_1 (GDDirectories/jnew_0))) :else (throw jt))))))))

    
(defn jinit_1 [this p_root]
  (let [ l_root p_root l_approved (volatile! nil)]
    (GDDirectories/jinit_0 this) (jinitfields this)
        (vreset! l_approved (GDNativeDirectories/jm_existing_1 l_root))
        (JR/fset this :desktop (GDNativeDirectories/jm_existing_1 (JR/jvm-new java.io.File @l_approved "Desktop")))
        (JR/fset this :documents (GDNativeDirectories/jm_existing_1 (JR/jvm-new java.io.File @l_approved "Documents"))))
  this)

(defn jnew_1 [p_root ]
  (let [o (JR/alloc 'GDNativeDirectories)] (jinit_1 o p_root) o))

    
(defn jm_existing_1 [p_directory]
  (let [this nil l_directory p_directory]
        (if (or (or (or (not (JR/invoke l_directory :jm_isAbsolute_0)) (nil? (JR/invoke l_directory :jm_getParentFile_0))) (not (JR/invoke (JR/scall 'AbFileSystem :jm_getInstance_0) :jm_isDirectory_1 (JR/invoke l_directory :jm_getPath_0)))) (not (JR/invoke l_directory :jm_equals_1 (JR/invoke l_directory :jm_getCanonicalFile_0))))
            (do
            (JR/jthrow (JR/jvm-new java.io.IOException "Expected an existing, canonical directory"))))
        l_directory))

    
(defn jm_desktopPath_0 [this]
  (let []
        (JR/invoke (JR/fget this :desktop) :jm_getPath_0)))

    
(defn jm_documentsPath_0 [this]
  (let []
        (JR/invoke (JR/fget this :documents) :jm_getPath_0)))

    
(defn jm_validLeaf_1 [p_name]
  (let [this nil l_name p_name l_c (volatile! nil) l_index (volatile! nil) l_dot (volatile! nil) l_base (volatile! nil)](JR/method
        (if (or (or (or (JR/invoke l_name :jm_isEmpty_0) (> (JR/slength l_name) 255)) (not (JR/sequals l_name (JR/invoke l_name :jm_trim_0)))) (JR/invoke l_name :jm_endsWith_1 "."))
            (do
            (JR/jreturn false)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/slength l_name)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_c (JR/char-at l_name @l_index))
            (if (and (and (and (and (not (java.lang.Character/isLetterOrDigit @l_c)) (not (== (JR/c2i @l_c) (JR/c2i \space)))) (not (== (JR/c2i @l_c) (JR/c2i \_)))) (not (== (JR/c2i @l_c) (JR/c2i \-)))) (not (== (JR/c2i @l_c) (JR/c2i \.))))
                (do
                (JR/jreturn false)))))
        (vreset! l_dot (JR/invoke l_name :jm_indexOf_1 \.))
        (vreset! l_base (JR/invoke (if (< @l_dot 0) l_name (JR/invoke l_name :jm_substring_2 0 @l_dot)) :jm_trim_0))
        (if (or (or (or (or (JR/invoke @l_base :jm_isEmpty_0) (JR/invoke @l_base :jm_equalsIgnoreCase_1 "con")) (JR/invoke @l_base :jm_equalsIgnoreCase_1 "prn")) (JR/invoke @l_base :jm_equalsIgnoreCase_1 "aux")) (JR/invoke @l_base :jm_equalsIgnoreCase_1 "nul"))
            (do
            (JR/jreturn false)))
        (or (or (not (== (JR/slength @l_base) 4)) (not (java.lang.Character/isDigit (JR/char-at @l_base 3)))) (and (not (JR/invoke @l_base :jm_regionMatches_5 true 0 "com" 0 3)) (not (JR/invoke @l_base :jm_regionMatches_5 true 0 "lpt" 0 3)))))))

    
(defn jm_makeDirectory_1 [this p_path]
  (let [ l_path p_path l_parent (volatile! nil) l_leaf (volatile! nil) l_child (volatile! nil) l_invalidDirectory (volatile! nil)](JR/method
        (try (do
            (vreset! l_parent nil)
            (if (JR/invoke l_path :jm_startsWith_1 (JR/add (GDNativeDirectories/jm_desktopPath_0 this) (JR/c2i (JR/scall 'FileSystem :jm_PathDelimiter_0))))
                (do
                (vreset! l_parent (JR/fget this :desktop)))
                (if (JR/invoke l_path :jm_startsWith_1 (JR/add (GDNativeDirectories/jm_documentsPath_0 this) (JR/c2i (JR/scall 'FileSystem :jm_PathDelimiter_0))))
                (do
                (vreset! l_parent (JR/fget this :documents)))
                (do
                (JR/jreturn false))))
            (vreset! l_leaf (JR/invoke l_path :jm_substring_1 (unchecked-int (unchecked-add (JR/invoke (JR/invoke @l_parent :jm_getPath_0) :jm_length_0) 1))))
            (if (not (GDNativeDirectories/jm_validLeaf_1 @l_leaf))
                (do
                (JR/jreturn false)))
            (vreset! l_child (JR/jvm-new java.io.File (GDNativeDirectories/jm_existing_1 @l_parent) @l_leaf))
            (if (or (not (JR/invoke @l_child :jm_equals_1 (JR/invoke @l_child :jm_getCanonicalFile_0))) (JR/invoke (JR/scall 'AbFileSystem :jm_getInstance_0) :jm_isDirectoryOrFile_1 (JR/invoke @l_child :jm_getPath_0)))
                (do
                (JR/jreturn false)))
            (JR/jreturn (JR/invoke @l_child :jm_mkdir_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (or (JR/instance-of je java.io.IOException) (JR/instance-of je java.lang.SecurityException)) (do (vreset! l_invalidDirectory je)
            (JR/jreturn false)) :else (throw jt))))))))
(JR/signature 'GDNativeDirectories :jm_makeDirectory_1 "Ljava/lang/String;" 'jm_makeDirectory_1)



