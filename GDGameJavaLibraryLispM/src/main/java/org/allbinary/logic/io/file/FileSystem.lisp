;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.io.file

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FileSystem (JObject)
  ())

(defun FileSystem.jnew_0 ()
  (let ((this (make-instance 'FileSystem)))
    (FileSystem.jinit_0 this)
    this))

(defun FileSystem.jinit_0 (this)
  this)

    
(defun FileSystem.jm_PathExists_1 (_path)
  (declare (ignorable _path))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isDirectoryOrFile_1 (AbFileSystem.jm_getInstance_0) _path)))))

    
(defun FileSystem.jm_LoadStringFromFileSync_1 (_path)
  (declare (ignorable _path))
  (let (_logUtil _commonStrings)
  (declare (ignorable _logUtil _commonStrings))
    (block jreturn
        (setf _logUtil (LogUtil.jm_getInstance_0))
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 _logUtil _path _commonStrings (slot-value _commonStrings 'f_PROCESS))
        (return-from jreturn (jm_readAsString_1 (AbFileSystem.jm_getInstance_0) _path)))))

    
(defun FileSystem.jm_DirectoryName_1 (_currentDirPath)
  (declare (ignorable _currentDirPath))
  (let (_name)
  (declare (ignorable _name))
    (block jreturn
        (setf _name (jm_removeNameFromPath_1 (AbPathData.jm_getInstance_0) _currentDirPath))
        (return-from jreturn _name))))

    
(defun FileSystem.jm_ReadDirectory_2 (_currentDirPath _fileList)
  (declare (ignorable _currentDirPath _fileList))
  (let (_PAGE_SIZE _logUtil _commonStrings _stringUtil _path _realFilePathAsStringArray _totalPages _size _remainingPageSize _index)
  (declare (ignorable _PAGE_SIZE _logUtil _commonStrings _stringUtil _path _realFilePathAsStringArray _totalPages _size _remainingPageSize _index))
    (block jreturn
        (setf _PAGE_SIZE 15)
        (setf _logUtil (LogUtil.jm_getInstance_0))
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _stringUtil (StringUtil.jm_getInstance_0))
        (setf _path (FileSystem.jm_FixPath_1 _currentDirPath))
        (setf _realFilePathAsStringArray (jm_getFilesAsStringArrayForPath_1 (AbFileSystem.jm_getInstance_0) _path))
        (if (null _realFilePathAsStringArray)
            (progn
            (return-from jreturn (JR.newArray nil _PAGE_SIZE))))
        (setf _totalPages (JR.i32 (+ (JR.idiv (length _realFilePathAsStringArray) _PAGE_SIZE) 1)))
        (setf _fileList (JR.newArray nil (JR.i32 (* _totalPages _PAGE_SIZE))))
        (setf _size (length _realFilePathAsStringArray))
        (jm_putF_3 _logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "FileSystem::ReadDirectory - total files: ") _size)) _currentDirPath (slot-value _commonStrings 'f_PROCESS))
        (setf _remainingPageSize (JR.i32 (- (length _fileList) (length _realFilePathAsStringArray))))
        (progn
            (setf _index _size)
            (block jbreak (loop while (< _index _remainingPageSize) do
                (block jcontinue
            (setf (aref _fileList _index) (slot-value _stringUtil 'f_EMPTY_STRING)))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf (aref _fileList _index) (aref _realFilePathAsStringArray _index)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _fileList))))

    
(defun FileSystem.jm_FixPath_1 (_path)
  (declare (ignorable _path))
  (let ()
    (block jreturn
        (if (JR.endsWith _path (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON))
            (progn
            (return-from jreturn (JR.concat _path (JR.charString (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR))))))
        (return-from jreturn _path))))

    
(defun FileSystem.jm_DesktopPath_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (jm_desktopPath_0 (GDScreenshot.jm_getInstance_0))))))

    
(defun FileSystem.jm_UserHomePath_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (jm_getUserHomePath_0 (SystemProperties.jm_getInstance_0))))))

    
(defun FileSystem.jm_PathDelimiter_0 ()
  (let (_SEPARATOR)
  (declare (ignorable _SEPARATOR))
    (block jreturn
        (setf _SEPARATOR (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR))
        (return-from jreturn _SEPARATOR))))

    
(defun FileSystem.jm_ExtensionName_1 (_fullPath)
  (declare (ignorable _fullPath))
  (let (_pathData _name)
  (declare (ignorable _pathData _name))
    (block jreturn
        (setf _pathData (AbPathData.jm_getInstance_0))
        (setf _name (jm_getNameFromPath_1 _pathData _fullPath))
        (if (JR.startsWith _name (slot-value _pathData 'f_EXTENSION_SEP))
            (progn
            (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (progn
            (return-from jreturn (jm_getExtensionWithDot_1 _pathData _name)))))))

    
(defun FileSystem.jm_main_1 (_args)
  (declare (ignorable _args))
  (let ()
    (block jreturn nil)))


(JR.classPackage "FileSystem" "org.allbinary.logic.io.file")

