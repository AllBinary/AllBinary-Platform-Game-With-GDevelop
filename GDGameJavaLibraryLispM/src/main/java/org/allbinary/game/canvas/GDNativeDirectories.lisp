;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Native host opt-in. Only single folder names under existing, trusted roots are writable. 
(defclass GDNativeDirectories (GDDirectories)
  ((f_desktop :initform nil)
   (f_documents :initform nil)))

    
(defun GDNativeDirectories.jm_installConfigured_0 ()
  (let (_root)
  (declare (ignorable _root))
    (block jreturn
        (setf _root (System.jm_getProperty_2 "allbinary.gd.directoryRoot" ""))
        (if (= (length _root) 0)
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (GDDirectories.jm_install_1 (GDNativeDirectories.jnew_1 (File.jnew_1 _root)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (IOException SecurityException ))) (let ((_invalidRoot (JR.caught jcaught))) (declare (ignorable _invalidRoot))
            (GDDirectories.jm_install_1 (GDDirectories.jnew_0)))) (t (error jcaught))))))))

    
(defun GDNativeDirectories.jnew_1 (_root)
  (declare (ignorable _root))
  (let ((this (make-instance 'GDNativeDirectories)))
    (GDNativeDirectories.jinit_1 this _root)
    this))

(defun GDNativeDirectories.jinit_1 (this _root)
  (declare (ignorable this _root))
  (JR.superInit "GDDirectories" 0 this)
    
    
  (let (_approved)
  (declare (ignorable _approved))
    (block jreturn
        (setf _approved (GDNativeDirectories.jm_existing_1 _root))
        (setf (JR.lexicalField this 'f_desktop) (GDNativeDirectories.jm_existing_1 (File.jnew_2 _approved "Desktop")))
        (setf (JR.lexicalField this 'f_documents) (GDNativeDirectories.jm_existing_1 (File.jnew_2 _approved "Documents")))))
  this)

    
(defun GDNativeDirectories.jm_existing_1 (_directory)
  (declare (ignorable _directory))
  (let ()
    (block jreturn
        (if (or (or (or (not (jm_isAbsolute_0 _directory)) (null (jm_getParentFile_0 _directory))) (not (jm_isDirectory_1 (AbFileSystem.jm_getInstance_0) (jm_getPath_0 _directory)))) (not (jm_equals_1 _directory (jm_getCanonicalFile_0 _directory))))
            (progn
            (JR.throw (JR.newException "IOException" "Expected an existing, canonical directory"))))
        (return-from jreturn _directory))))

    
(unless (fboundp 'jm_desktopPath_0) (defgeneric jm_desktopPath_0 (this)))
(defmethod jm_desktopPath_0 ((this GDNativeDirectories))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getPath_0 (JR.lexicalField this 'f_desktop))))))

    
(unless (fboundp 'jm_documentsPath_0) (defgeneric jm_documentsPath_0 (this)))
(defmethod jm_documentsPath_0 ((this GDNativeDirectories))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getPath_0 (JR.lexicalField this 'f_documents))))))

    
(defun GDNativeDirectories.jm_validLeaf_1 (_name)
  (declare (ignorable _name))
  (let (_c _index _dot _base)
  (declare (ignorable _c _index _dot _base))
    (block jreturn
        (if (or (or (or (= (length _name) 0) (> (length _name) 255)) (not (equal _name (JR.trim _name)))) (JR.endsWith _name "."))
            (progn
            (return-from jreturn nil)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (length _name)) do
                (block jcontinue
            (setf _c (JR.charAt _name _index))
            (if (and (and (and (and (not (Character.jm_isLetterOrDigit_1 _c)) (/= _c (char-code #\ ))) (/= _c (char-code #\_))) (/= _c (char-code #\-))) (/= _c (char-code #\.)))
                (progn
                (return-from jreturn nil))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _dot (JR.indexOf _name (char-code #\.)))
        (setf _base (jm_trim_0 (if (< _dot 0) _name (JR.substring _name 0 _dot))))
        (if (or (or (or (or (= (length _base) 0) (JR.equalsIgnoreCase _base "con")) (JR.equalsIgnoreCase _base "prn")) (JR.equalsIgnoreCase _base "aux")) (JR.equalsIgnoreCase _base "nul"))
            (progn
            (return-from jreturn nil)))
        (return-from jreturn (or (or (/= (length _base) 4) (not (Character.jm_isDigit_1 (JR.charAt _base 3)))) (and (not (JR.regionMatches _base t 0 "com" 0 3)) (not (JR.regionMatches _base t 0 "lpt" 0 3))))))))

    
(unless (fboundp 'jm_makeDirectory_1) (defgeneric jm_makeDirectory_1 (this p1)))
(defmethod jm_makeDirectory_1 ((this GDNativeDirectories) _path)
  (declare (ignorable this _path))
  (let (_parent _leaf _child)
  (declare (ignorable _parent _leaf _child))
    (block jreturn
        (handler-case (progn
            (setf _parent nil)
            (if (JR.startsWith _path (JR.i32 (+ (jm_desktopPath_0 this) (FileSystem.jm_PathDelimiter_0))))
                (progn
                (setf _parent (JR.lexicalField this 'f_desktop)))
                (if (JR.startsWith _path (JR.i32 (+ (jm_documentsPath_0 this) (FileSystem.jm_PathDelimiter_0))))
                (progn
                (setf _parent (JR.lexicalField this 'f_documents)))
                (progn
                (return-from jreturn nil))))
            (setf _leaf (JR.substring _path (JR.i32 (+ (jm_length_0 (jm_getPath_0 _parent)) 1))))
            (if (not (GDNativeDirectories.jm_validLeaf_1 _leaf))
                (progn
                (return-from jreturn nil)))
            (setf _child (File.jnew_2 (GDNativeDirectories.jm_existing_1 _parent) _leaf))
            (if (or (not (jm_equals_1 _child (jm_getCanonicalFile_0 _child))) (jm_isDirectoryOrFile_1 (AbFileSystem.jm_getInstance_0) (jm_getPath_0 _child)))
                (progn
                (return-from jreturn nil)))
            (return-from jreturn (jm_mkdir_0 _child))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (IOException SecurityException ))) (let ((_invalidDirectory (JR.caught jcaught))) (declare (ignorable _invalidDirectory))
            (return-from jreturn nil))) (t (error jcaught))))))))
(JR.inheritStatics "GDNativeDirectories" "GDDirectories")


(JR.classPackage "GDNativeDirectories" "org.allbinary.game.canvas")

