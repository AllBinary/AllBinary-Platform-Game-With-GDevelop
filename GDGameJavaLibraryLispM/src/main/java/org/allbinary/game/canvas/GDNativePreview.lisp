;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDNativePreview (GDPreview)
  ((f_logUtil :initform nil)
   (f_lockObject :initform nil)
   (f_home :initform nil)
   (f_address :initform nil)
   (f_project :initform nil)
   (f_edited :initform nil)
   (f_shownEdited :initform nil)
   (f_isShown :initform nil)
   (f_lastShow :initform 0)
   (f_isRunning :initform nil)
   (f_process :initform nil)
   (f_lastProject :initform nil)))

(JR.registerInterfaces (quote GDNativePreview) (quote (Runnable )))

; A process waits when nobody reads what it prints. 
(defclass GDNativePreview_Output (JObject)
  ((f_input :initform nil)))

(JR.registerInterfaces (quote GDNativePreview_Output) (quote (Runnable )))

        
(defun GDNativePreview_Output.jnew_1 (_input)
  (declare (ignorable _input))
  (let ((this (make-instance 'GDNativePreview_Output)))
    (JR.rememberOuter this)
    (GDNativePreview_Output.jinit_1 this _input)
    this))

(defun GDNativePreview_Output.jinit_1 (this _input)
  (declare (ignorable this _input))
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_input) _input)))
  this)

        
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this GDNativePreview_Output))
  (declare (ignorable this))
  (let (_bytes)
  (declare (ignorable _bytes))
    (block jreturn
            (setf _bytes (JR.tagArray "B" (JR.newArray 0 4096)))
            (handler-case (progn
                (block jbreak (loop while (>= (jm_read_1 (JR.lexicalField this 'f_input) _bytes) 0) do
                        (block jcontinue
                    nil)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((_closed (JR.caught jcaught))) (declare (ignorable _closed))
                nil)) (t (error jcaught))))))))
(JR.inheritStatics "GDNativePreview_Output" "Runnable")


(defvar GDNativePreview.jcell_LOAD :jnone)
(defun GDNativePreview.jstatic_LOAD ()
  (when (eq GDNativePreview.jcell_LOAD :jnone) (setf GDNativePreview.jcell_LOAD "load?project="))
  GDNativePreview.jcell_LOAD)
(defun (setf GDNativePreview.jstatic_LOAD) (value) (setf GDNativePreview.jcell_LOAD value))

(defvar GDNativePreview.jcell_EDITED :jnone)
(defun GDNativePreview.jstatic_EDITED ()
  (when (eq GDNativePreview.jcell_EDITED :jnone) (setf GDNativePreview.jcell_EDITED "&game="))
  GDNativePreview.jcell_EDITED)
(defun (setf GDNativePreview.jstatic_EDITED) (value) (setf GDNativePreview.jcell_EDITED value))

(defvar GDNativePreview.jcell_STOP :jnone)
(defun GDNativePreview.jstatic_STOP ()
  (when (eq GDNativePreview.jcell_STOP :jnone) (setf GDNativePreview.jcell_STOP "stop"))
  GDNativePreview.jcell_STOP)
(defun (setf GDNativePreview.jstatic_STOP) (value) (setf GDNativePreview.jcell_STOP value))

(defvar GDNativePreview.jcell_PROTOCOL :jnone)
(defun GDNativePreview.jstatic_PROTOCOL ()
  (when (eq GDNativePreview.jcell_PROTOCOL :jnone) (setf GDNativePreview.jcell_PROTOCOL (JR.unescape "\\\"protocol\\\":3")))
  GDNativePreview.jcell_PROTOCOL)
(defun (setf GDNativePreview.jstatic_PROTOCOL) (value) (setf GDNativePreview.jcell_PROTOCOL value))

(defvar GDNativePreview.jcell_ENCODING :jnone)
(defun GDNativePreview.jstatic_ENCODING ()
  (when (eq GDNativePreview.jcell_ENCODING :jnone) (setf GDNativePreview.jcell_ENCODING "UTF-8"))
  GDNativePreview.jcell_ENCODING)
(defun (setf GDNativePreview.jstatic_ENCODING) (value) (setf GDNativePreview.jcell_ENCODING value))

(defvar GDNativePreview.jcell_STATUS :jnone)
(defun GDNativePreview.jstatic_STATUS ()
  (when (eq GDNativePreview.jcell_STATUS :jnone) (setf GDNativePreview.jcell_STATUS "status"))
  GDNativePreview.jcell_STATUS)
(defun (setf GDNativePreview.jstatic_STATUS) (value) (setf GDNativePreview.jcell_STATUS value))

(defvar GDNativePreview.jcell_SHOW :jnone)
(defun GDNativePreview.jstatic_SHOW ()
  (when (eq GDNativePreview.jcell_SHOW :jnone) (setf GDNativePreview.jcell_SHOW "show"))
  GDNativePreview.jcell_SHOW)
(defun (setf GDNativePreview.jstatic_SHOW) (value) (setf GDNativePreview.jcell_SHOW value))

(defvar GDNativePreview.jcell_OPEN :jnone)
(defun GDNativePreview.jstatic_OPEN ()
  (when (eq GDNativePreview.jcell_OPEN :jnone) (setf GDNativePreview.jcell_OPEN "open"))
  GDNativePreview.jcell_OPEN)
(defun (setf GDNativePreview.jstatic_OPEN) (value) (setf GDNativePreview.jcell_OPEN value))

(defvar GDNativePreview.jcell_HELD_MILLIS :jnone)
(defun GDNativePreview.jstatic_HELD_MILLIS ()
  (when (eq GDNativePreview.jcell_HELD_MILLIS :jnone) (setf GDNativePreview.jcell_HELD_MILLIS 500))
  GDNativePreview.jcell_HELD_MILLIS)
(defun (setf GDNativePreview.jstatic_HELD_MILLIS) (value) (setf GDNativePreview.jcell_HELD_MILLIS value))

(defvar GDNativePreview.jcell_TRIES :jnone)
(defun GDNativePreview.jstatic_TRIES ()
  (when (eq GDNativePreview.jcell_TRIES :jnone) (setf GDNativePreview.jcell_TRIES 100))
  GDNativePreview.jcell_TRIES)
(defun (setf GDNativePreview.jstatic_TRIES) (value) (setf GDNativePreview.jcell_TRIES value))

(defvar GDNativePreview.jcell_TRY_MILLIS :jnone)
(defun GDNativePreview.jstatic_TRY_MILLIS ()
  (when (eq GDNativePreview.jcell_TRY_MILLIS :jnone) (setf GDNativePreview.jcell_TRY_MILLIS 200))
  GDNativePreview.jcell_TRY_MILLIS)
(defun (setf GDNativePreview.jstatic_TRY_MILLIS) (value) (setf GDNativePreview.jcell_TRY_MILLIS value))

(defvar GDNativePreview.jcell_CONNECT_MILLIS :jnone)
(defun GDNativePreview.jstatic_CONNECT_MILLIS ()
  (when (eq GDNativePreview.jcell_CONNECT_MILLIS :jnone) (setf GDNativePreview.jcell_CONNECT_MILLIS 1000))
  GDNativePreview.jcell_CONNECT_MILLIS)
(defun (setf GDNativePreview.jstatic_CONNECT_MILLIS) (value) (setf GDNativePreview.jcell_CONNECT_MILLIS value))

(defvar GDNativePreview.jcell_READ_MILLIS :jnone)
(defun GDNativePreview.jstatic_READ_MILLIS ()
  (when (eq GDNativePreview.jcell_READ_MILLIS :jnone) (setf GDNativePreview.jcell_READ_MILLIS 5000))
  GDNativePreview.jcell_READ_MILLIS)
(defun (setf GDNativePreview.jstatic_READ_MILLIS) (value) (setf GDNativePreview.jcell_READ_MILLIS value))

    
(defun GDNativePreview.jm_installConfigured_0 ()
  (let (_home)
  (declare (ignorable _home))
    (block jreturn
        (setf _home (System.jm_getProperty_2 "allbinary.gd.preview" ""))
        (if (or (= (length _home) 0) (not (jm_isFile_0 (GDNativePreview.jm_library_1 (File.jnew_1 _home)))))
            (progn
            (return-from jreturn)))
        (GDPreview.jm_install_1 (GDNativePreview.jnew_2 (File.jnew_1 _home) (jm_intValue_0 (Integer.jm_getInteger_2 "allbinary.gd.preview.port" 8097))))
        (jm_load_1 (GDPreview.jm_getInstance_0) ""))))

    
(defun GDNativePreview.jnew_2 (_home _port)
  (declare (ignorable _home _port))
  (let ((this (make-instance 'GDNativePreview)))
    (GDNativePreview.jinit_2 this _home _port)
    this))

(defun GDNativePreview.jinit_2 (this _home _port)
  (declare (ignorable this _home _port))
  (JR.superInit "GDPreview" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_lockObject) (JR.newJObject "Object"))
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_lastProject) "")
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_home) (jm_getAbsoluteFile_0 _home))
        (setf (JR.lexicalField this 'f_address) (JR.concat (JR.concat "http://127.0.0.1:" (JR.str _port)) "/"))))
  this)

    
(defun GDNativePreview.jm_library_1 (_home)
  (declare (ignorable _home))
  (let ()
    (block jreturn
        (return-from jreturn (File.jnew_2 (File.jnew_2 _home "lib") "preview.jar")))))

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDNativePreview) _path)
  (declare (ignorable this _path))
  (let ()
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (setf (JR.lexicalField this 'f_project) _path)
            (setf (JR.lexicalField this 'f_edited) nil)
            (setf (JR.lexicalField this 'f_shownEdited) nil)
            (jm_start_0 this)))))

    
(unless (fboundp 'jm_show_0) (defgeneric jm_show_0 (this)))
(defmethod jm_show_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (if (jm_isHeld_0 this)
                (progn
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_isShown) t)
            (jm_start_0 this)))))

    
(unless (fboundp 'jm_show_2) (defgeneric jm_show_2 (this p1 p2)))
(defmethod jm_show_2 ((this GDNativePreview) _path _text)
  (declare (ignorable this _path _text))
  (let (_isSame)
  (declare (ignorable _isSame))
    (block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
            (if (jm_isHeld_0 this)
                (progn
                (return-from jreturn)))
            (setf _isSame (if (null _text) (null (JR.lexicalField this 'f_shownEdited)) (equal _text (JR.lexicalField this 'f_shownEdited))))
            (if (not _isSame)
                (progn
                (setf (JR.lexicalField this 'f_project) _path)
                (setf (JR.lexicalField this 'f_edited) _text)
                (setf (JR.lexicalField this 'f_shownEdited) _text)))
            (setf (JR.lexicalField this 'f_isShown) t)
            (jm_start_0 this)))))

    
(unless (fboundp 'jm_isHeld_0) (defgeneric jm_isHeld_0 (this)))
(defmethod jm_isHeld_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let (_time _isHeld)
  (declare (ignorable _time _isHeld))
    (block jreturn
        (setf _time (JR.currentTimeMillis))
        (setf _isHeld (< (JR.i64 (- _time (JR.lexicalField this 'f_lastShow))) (JR.i64 (GDNativePreview.jstatic_HELD_MILLIS))))
        (setf (JR.lexicalField this 'f_lastShow) _time)
        (return-from jreturn _isHeld))))

    
(unless (fboundp 'jm_start_0) (defgeneric jm_start_0 (this)))
(defmethod jm_start_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let (_thread)
  (declare (ignorable _thread))
    (block jreturn
        (if (not (JR.lexicalField this 'f_isRunning))
            (progn
            (setf (JR.lexicalField this 'f_isRunning) t)
            (setf _thread (Thread.jnew_2 this "GDPreview"))
            (jm_setDaemon_1 _thread t)
            (jm_start_0 _thread))))))

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let (_nextProject _nextEdited _isNextShown _isNew _path _file _command)
  (declare (ignorable _nextProject _nextEdited _isNextShown _isNew _path _file _command))
    (block jreturn
        (block jbreak (loop while t do
                (block jcontinue
            (setf _nextProject nil)
            (setf _nextEdited nil)
            (setf _isNextShown nil)
            (JR.withMonitor ((JR.lexicalField this 'f_lockObject))
                (setf _nextProject (JR.lexicalField this 'f_project))
                (setf _nextEdited (JR.lexicalField this 'f_edited))
                (setf _isNextShown (JR.lexicalField this 'f_isShown))
                (setf (JR.lexicalField this 'f_project) nil)
                (setf (JR.lexicalField this 'f_edited) nil)
                (setf (JR.lexicalField this 'f_isShown) nil)
                (if (and (null _nextProject) (not _isNextShown))
                    (progn
                    (setf (JR.lexicalField this 'f_isRunning) nil)
                    (return-from jreturn))))
            (handler-case (progn
                (setf _isNew (jm_connect_0 this))
                (setf _path (if (and (null _nextProject) _isNew) (JR.lexicalField this 'f_lastProject) _nextProject))
                (if (and (not (null _path)) (> (length _path) 0))
                    (progn
                    (setf (JR.lexicalField this 'f_lastProject) _path)
                    (setf _file (File.jnew_1 _path))
                    (setf _command (JR.concat (GDNativePreview.jstatic_LOAD) (JR.str (URLEncoder.jm_encode_2 (jm_getParent_0 (jm_getAbsoluteFile_0 _file)) (GDNativePreview.jstatic_ENCODING)))))
                    (if (not (null _nextEdited))
                        (progn
                        (setf _command (JR.concat (JR.concat _command (GDNativePreview.jstatic_EDITED)) (JR.str (URLEncoder.jm_encode_2 (jm_getPath_0 (jm_write_1 this _nextEdited)) (GDNativePreview.jstatic_ENCODING)))))))
                    (jm_request_1 this _command)))
                (if (and _isNextShown (not (equal (jm_request_1 this (GDNativePreview.jstatic_SHOW)) (GDNativePreview.jstatic_OPEN))))
                    (progn
                    (jm_open_0 this)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "The preview server did not answer" this "run" _e))) (t (error jcaught)))))))))))

    
(unless (fboundp 'jm_write_1) (defgeneric jm_write_1 (this p1)))
(defmethod jm_write_1 ((this GDNativePreview) _text)
  (declare (ignorable this _text))
  (let (_folder _file _output)
  (declare (ignorable _folder _file _output))
    (block jreturn
        (setf _folder (File.jnew_2 (File.jnew_2 (JR.lexicalField this 'f_home) "work") "edited"))
        (jm_mkdirs_0 _folder)
        (setf _file (File.jnew_2 _folder "game.json"))
        (setf _output (FileOutputStream.jnew_1 _file))
        (unwind-protect (progn
            (jm_write_1 _output (JR.getBytes _text (GDNativePreview.jstatic_ENCODING))))
            (progn
            (jm_close_0 _output)))
        (return-from jreturn _file))))

    
(unless (fboundp 'jm_connect_0) (defgeneric jm_connect_0 (this)))
(defmethod jm_connect_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let (_index _java _builder _output)
  (declare (ignorable _index _java _builder _output))
    (block jreturn
        (if (jm_isAnswering_0 this)
            (progn
            (if (>= (JR.indexOf (jm_request_1 this (GDNativePreview.jstatic_STATUS)) (GDNativePreview.jstatic_PROTOCOL)) 0)
                (progn
                (return-from jreturn nil)))
            (jm_request_1 this (GDNativePreview.jstatic_STOP))
            (progn
                (setf _index 0)
                (block jbreak (loop while (and (< _index (GDNativePreview.jstatic_TRIES)) (jm_isAnswering_0 this)) do
                    (block jcontinue
                (Thread.jm_sleep_1 (GDNativePreview.jstatic_TRY_MILLIS)))
                    (setf _index (JR.i32 (+ _index 1))))))))
        (setf _java (System.jm_getProperty_2 "allbinary.gd.preview.java" (jm_getPath_0 (File.jnew_2 (File.jnew_2 (System.jm_getProperty_1 "java.home") "bin") "java"))))
        (setf _builder (ProcessBuilder.jnew_1 (vector _java "-Xmx2500m" "-Dallbinary.preview.parent=true" (JR.concat "-Djava.io.tmpdir=" (jm_getPath_0 (File.jnew_2 (JR.lexicalField this 'f_home) "work"))) "-jar" (jm_getPath_0 (GDNativePreview.jm_library_1 (JR.lexicalField this 'f_home))) (JR.concat (JR.str (jm_getPort_0 (URL.jnew_1 (JR.lexicalField this 'f_address)))) "") (jm_getPath_0 (JR.lexicalField this 'f_home)))))
        (jm_directory_1 _builder (File.jnew_2 (File.jnew_2 (JR.lexicalField this 'f_home) "templates") "GDToolJavaLibraryM"))
        (jm_redirectErrorStream_1 _builder t)
        (setf (JR.lexicalField this 'f_process) (jm_start_0 _builder))
        (setf _output (Thread.jnew_2 (let ((*JR.enclosingInstance* this)) (GDNativePreview_Output.jnew_1 (jm_getInputStream_0 (JR.lexicalField this 'f_process)))) "GDPreviewOutput"))
        (jm_setDaemon_1 _output t)
        (jm_start_0 _output)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (GDNativePreview.jstatic_TRIES)) do
                (block jcontinue
            (Thread.jm_sleep_1 (GDNativePreview.jstatic_TRY_MILLIS))
            (if (jm_isAnswering_0 this)
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_destroy_0 (JR.lexicalField this 'f_process))
        (JR.throw (JR.newException "IOException" (JR.lexicalField this 'f_address))))))

    
(unless (fboundp 'jm_isAnswering_0) (defgeneric jm_isAnswering_0 (this)))
(defmethod jm_isAnswering_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_request_1 this (GDNativePreview.jstatic_STATUS))
            (return-from jreturn t)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((_notStarted (JR.caught jcaught))) (declare (ignorable _notStarted))
            (return-from jreturn nil))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_request_1) (defgeneric jm_request_1 (this p1)))
(defmethod jm_request_1 ((this GDNativePreview) _command)
  (declare (ignorable this _command))
  (let (_connection _answer _input _next)
  (declare (ignorable _connection _answer _input _next))
    (block jreturn
        (setf _connection (jm_openConnection_0 (URL.jnew_1 (JR.concat (JR.concat (JR.lexicalField this 'f_address) "preview/") _command))))
        (jm_setConnectTimeout_1 _connection (GDNativePreview.jstatic_CONNECT_MILLIS))
        (jm_setReadTimeout_1 _connection (GDNativePreview.jstatic_READ_MILLIS))
        (unwind-protect (progn
            (if (not (eq (jm_getResponseCode_0 _connection) (HttpURLConnection.jstatic_HTTP_OK)))
                (progn
                (JR.throw (JR.newException "IOException" (JR.concat (JR.concat _command " ") (JR.str (jm_getResponseCode_0 _connection)))))))
            (setf _answer (StringBuilder.jnew_0))
            (setf _input (jm_getInputStream_0 _connection))
            (unwind-protect (progn
                (setf _next (jm_read_0 _input))
                (block jbreak (loop while (/= _next (JR.i32 (- 1))) do
                        (block jcontinue
                    (jm_append_1 _answer (code-char (logand #xffff (JR.char16 _next))))
                    (setf _next (jm_read_0 _input))))))
                (progn
                (jm_close_0 _input)))
            (return-from jreturn (jm_toString_0 _answer)))
            (progn
            (jm_disconnect_0 _connection))))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDNativePreview))
  (declare (ignorable this))
  (let (_system _command)
  (declare (ignorable _system _command))
    (block jreturn
        (if (equal "true" (System.jm_getProperty_1 "allbinary.test.blockExternalLaunch"))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Blocked " (JR.lexicalField this 'f_address)) this "open")
            (return-from jreturn)))
        (setf _system (jm_toLowerCase_0 (System.jm_getProperty_2 "os.name" "")))
        (setf _command nil)
        (if (JR.startsWith _system "windows")
            (progn
            (setf _command (vector "rundll32" "url.dll,FileProtocolHandler" (JR.lexicalField this 'f_address))))
            (if (JR.startsWith _system "mac")
            (progn
            (setf _command (vector "open" (JR.lexicalField this 'f_address))))
            (progn
            (setf _command (vector "xdg-open" (JR.lexicalField this 'f_address))))))
        (jm_start_0 (ProcessBuilder.jnew_1 _command)))))
(JR.inheritStatics "GDNativePreview" "GDPreview")
(JR.inheritStatics "GDNativePreview" "Runnable")


(JR.classPackage "GDNativePreview" "org.allbinary.game.canvas")

