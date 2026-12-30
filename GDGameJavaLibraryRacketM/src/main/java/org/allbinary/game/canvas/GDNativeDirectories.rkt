#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/File.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Character.rkt"
  "./GDDirectories.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileSystem.rkt" (AbFileSystem.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileSystem.rkt" (FileSystem.jm_PathDelimiter_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDDirectories.rkt"))

; Native host opt-in. Only single folder names under existing, trusted roots are writable. 
(define GDNativeDirectories%
  (class GDDirectories%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDNativeDirectories")
    (field [f_desktop JR.null])
    (field [f_documents JR.null])
    (define/override (jm_desktopPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_desktop this) jm_getPath_0)))))
    (define/override (jm_documentsPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_documents this) jm_getPath_0)))))
    (define/override (jm_makeDirectory_1 _path)
    (let ([_parent JR.null][_leaf JR.null][_child JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (or (JR.catches? jerror "IOException") (JR.catches? jerror "SecurityException"))) (lambda (jerror) (let ([_invalidDirectory (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _parent JR.null)
            (if (JR.startsWith _path (JR.concat (JR.send this jm_desktopPath_0) (JR.charString (FileSystem.jm_PathDelimiter_0))))
                (begin
                (set! _parent (JR.get-field f_desktop this)))
                (if (JR.startsWith _path (JR.concat (JR.send this jm_documentsPath_0) (JR.charString (FileSystem.jm_PathDelimiter_0))))
                (begin
                (set! _parent (JR.get-field f_documents this)))
                (begin
                (jreturn #f))))
            (set! _leaf (JR.substring _path (JR.i32 (+ (JR.valueCall (JR.send _parent jm_getPath_0) 'jm_length_0) 1))))
            (when (not (GDNativeDirectories.jm_validLeaf_1 _leaf))
                (begin
                (jreturn #f)))
            (set! _child (File.jnew_2 (GDNativeDirectories.jm_existing_1 _parent) _leaf))
            (when (or (not (JR.send _child jm_equals_1 (JR.send _child jm_getCanonicalFile_0))) (JR.send (AbFileSystem.jm_getInstance_0) jm_isDirectoryOrFile_1 (JR.send _child jm_getPath_0)))
                (begin
                (jreturn #f)))
            (jreturn (JR.send _child jm_mkdir_0))))))))
(define (GDNativeDirectories.jclassValue) GDNativeDirectories%)
(JR.registerType "GDNativeDirectories" GDNativeDirectories%)

(JR.registerClass! GDNativeDirectories% GDDirectories% #f)

(define (GDNativeDirectories.jinit_1 this _root)
  (GDDirectories.jinit_0 this)
    
    
    (let ([_approved JR.null])
      (let/ec jreturn
        (set! _approved (GDNativeDirectories.jm_existing_1 _root))
        (JR.set-field! f_desktop this (GDNativeDirectories.jm_existing_1 (File.jnew_2 _approved "Desktop")))
        (JR.set-field! f_documents this (GDNativeDirectories.jm_existing_1 (File.jnew_2 _approved "Documents"))))))
(define (GDNativeDirectories.jnew_1 _root)
  (JR.clinitChain GDDirectories%)
  (define this (new GDNativeDirectories% [jclass "GDNativeDirectories"]))
  (GDNativeDirectories.jinit_1 this _root)
  this)

(define (GDNativeDirectories.jm_installConfigured_0)
  (JR.clinitChain GDDirectories%)
    (let ([_root JR.null])
      (let/ec jreturn
        (set! _root (System.jm_getProperty_2 "allbinary.gd.directoryRoot" ""))
        (when (= (string-length _root) 0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (or (JR.catches? jerror "IOException") (JR.catches? jerror "SecurityException"))) (lambda (jerror) (let ([_invalidRoot (JR.caughtThrowable jerror)])
            (GDDirectories.jm_install_1 (GDDirectories.jnew_0))))])
            (GDDirectories.jm_install_1 (GDNativeDirectories.jnew_1 (File.jnew_1 _root)))))))

(define (GDNativeDirectories.jm_existing_1 _directory)
  (JR.clinitChain GDDirectories%)
    (let ()
      (let/ec jreturn
        (when (or (or (or (not (JR.send _directory jm_isAbsolute_0)) (JR.null? (JR.send _directory jm_getParentFile_0))) (not (JR.send (AbFileSystem.jm_getInstance_0) jm_isDirectory_1 (JR.send _directory jm_getPath_0)))) (not (JR.send _directory jm_equals_1 (JR.send _directory jm_getCanonicalFile_0))))
            (begin
            (raise (JR.newException "IOException" "Expected an existing, canonical directory"))))
        (jreturn _directory))))

(define (GDNativeDirectories.jm_validLeaf_1 _name)
  (JR.clinitChain GDDirectories%)
    (let ([_c JR.null][_index JR.null][_dot JR.null][_base JR.null])
      (let/ec jreturn
        (when (or (or (or (= (string-length _name) 0) (> (string-length _name) 255)) (not (equal? _name (JR.trim _name)))) (JR.endsWith _name "."))
            (begin
            (jreturn #f)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (string-length _name))
                (let/ec jcontinue
            (set! _c (JR.charAt _name _index))
            (when (and (and (and (and (not (Character.jm_isLetterOrDigit_1 _c)) (not (= _c 32))) (not (= _c (char->integer #\_)))) (not (= _c (char->integer #\-)))) (not (= _c (char->integer #\.))))
                (begin
                (jreturn #f))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _dot (JR.indexOf _name (char->integer #\.)))
        (set! _base (JR.send (if (< _dot 0) _name (JR.substring _name 0 _dot)) jm_trim_0))
        (when (or (or (or (or (= (string-length _base) 0) (JR.equalsIgnoreCase _base "con")) (JR.equalsIgnoreCase _base "prn")) (JR.equalsIgnoreCase _base "aux")) (JR.equalsIgnoreCase _base "nul"))
            (begin
            (jreturn #f)))
        (jreturn (or (or (not (= (string-length _base) 4)) (not (Character.jm_isDigit_1 (JR.charAt _base 3)))) (and (not (JR.regionMatches _base #t 0 "com" 0 3)) (not (JR.regionMatches _base #t 0 "lpt" 0 3))))))))



