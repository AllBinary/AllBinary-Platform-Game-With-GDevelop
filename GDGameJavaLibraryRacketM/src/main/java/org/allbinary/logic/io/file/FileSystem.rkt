#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/layout/GDScreenshot.rkt" (GDScreenshot.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/SystemProperties.rkt" (SystemProperties.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AbFileSystem.rkt" (AbFileSystem.jm_getInstance_0)])
(lazy-require ["./FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(provide (all-defined-out))

(define FileSystem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileSystem")))
(define (FileSystem.jclassValue) FileSystem%)
(JR.registerType "FileSystem" FileSystem%)

(define (FileSystem.jinit_0 this)
  (void))
(define (FileSystem.jnew_0)
  (define this (new FileSystem% [jclass "FileSystem"]))
  (FileSystem.jinit_0 this)
  this)

(define (FileSystem.jm_PathExists_1 _path)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (AbFileSystem.jm_getInstance_0) jm_isDirectoryOrFile_1 _path)))))

(define (FileSystem.jm_LoadStringFromFileSync_1 _path)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 _path _commonStrings (JR.get-field f_PROCESS _commonStrings))
        (jreturn (JR.send (AbFileSystem.jm_getInstance_0) jm_readAsString_1 _path)))))

(define (FileSystem.jm_DirectoryName_1 _currentDirPath)
    (let ([_name JR.null])
      (let/ec jreturn
        (set! _name (JR.send (AbPathData.jm_getInstance_0) jm_removeNameFromPath_1 _currentDirPath))
        (jreturn _name))))

(define (FileSystem.jm_ReadDirectory_2 _currentDirPath _fileList)
    (let ([_PAGE_SIZE JR.null][_logUtil JR.null][_commonStrings JR.null][_stringUtil JR.null][_path JR.null][_realFilePathAsStringArray JR.null][_totalPages JR.null][_size JR.null][_remainingPageSize JR.null][_index JR.null])
      (let/ec jreturn
        (set! _PAGE_SIZE 15)
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _path (FileSystem.jm_FixPath_1 _currentDirPath))
        (set! _realFilePathAsStringArray (JR.send (AbFileSystem.jm_getInstance_0) jm_getFilesAsStringArrayForPath_1 _path))
        (when (JR.null? _realFilePathAsStringArray)
            (begin
            (jreturn (JR.newArray JR.null _PAGE_SIZE))))
        (set! _totalPages (JR.i32 (+ (JR.idiv (JR.length _realFilePathAsStringArray) _PAGE_SIZE) 1)))
        (set! _fileList (JR.newArray JR.null (JR.i32 (* _totalPages _PAGE_SIZE))))
        (set! _size (JR.length _realFilePathAsStringArray))
        (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "FileSystem::ReadDirectory - total files: ") jm_appendint_1 _size) jm_toString_0) _currentDirPath (JR.get-field f_PROCESS _commonStrings))
        (set! _remainingPageSize (JR.i32 (- (JR.length _fileList) (JR.length _realFilePathAsStringArray))))
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (< _index _remainingPageSize)
                (let/ec jcontinue
            (vector-set! _fileList _index (JR.get-field f_EMPTY_STRING _stringUtil)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! _fileList _index (vector-ref _realFilePathAsStringArray _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _fileList))))

(define (FileSystem.jm_FixPath_1 _path)
    (let ()
      (let/ec jreturn
        (when (JR.endsWith _path (JR.get-field f_COLON (CommonSeps.jm_getInstance_0)))
            (begin
            (jreturn (JR.concat _path (JR.charString (JR.get-field f_SEPARATORCHAR (FilePathData.jm_getInstance_0)))))))
        (jreturn _path))))

(define (FileSystem.jm_DesktopPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDScreenshot.jm_getInstance_0) jm_desktopPath_0)))))

(define (FileSystem.jm_UserHomePath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (SystemProperties.jm_getInstance_0) jm_getUserHomePath_0)))))

(define (FileSystem.jm_PathDelimiter_0)
    (let ([_SEPARATOR JR.null])
      (let/ec jreturn
        (set! _SEPARATOR (JR.get-field f_SEPARATORCHAR (FilePathData.jm_getInstance_0)))
        (jreturn _SEPARATOR))))

(define (FileSystem.jm_ExtensionName_1 _fullPath)
    (let ([_pathData JR.null][_name JR.null])
      (let/ec jreturn
        (set! _pathData (AbPathData.jm_getInstance_0))
        (set! _name (JR.send _pathData jm_getNameFromPath_1 _fullPath))
        (if (JR.startsWith _name (JR.get-field f_EXTENSION_SEP _pathData))
            (begin
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (begin
            (jreturn (JR.send _pathData jm_getExtensionWithDot_1 _name)))))))

(define (FileSystem.jm_main_1 _args)
    (let ()
      (let/ec jreturn (void))))



