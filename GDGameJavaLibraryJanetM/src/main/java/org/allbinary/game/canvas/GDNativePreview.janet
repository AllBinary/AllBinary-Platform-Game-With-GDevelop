# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/File :as File)
(import ../../../../java/io/FileOutputStream :as FileOutputStream)
(import ../../../../java/io/IOException :as IOException)
(import ../../../../java/io/InputStream :as InputStream)
(import ../../../../java/net/HttpURLConnection :as HttpURLConnection)
(import ../../../../java/net/URL :as URL)
(import ../../../../java/net/URLEncoder :as URLEncoder)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Thread :as Thread)
(import ../../../../java/lang/Runnable :as Runnable)
(import ../../../../java/lang/StringBuilder :as StringBuilder)
(import ./GDPreview :as GDPreview)
(defn- ProcessBuilder/jnew_1 [& args] (JR/call jfile "./ProcessBuilder" "jnew_1" args))

# Java class GDNativePreview
(var jproto nil)
(var jcell_LOAD :jnone)
(var jstatic_LOAD nil)
(var jsetstatic_LOAD nil)
(var jcell_EDITED :jnone)
(var jstatic_EDITED nil)
(var jsetstatic_EDITED nil)
(var jcell_STOP :jnone)
(var jstatic_STOP nil)
(var jsetstatic_STOP nil)
(var jcell_PROTOCOL :jnone)
(var jstatic_PROTOCOL nil)
(var jsetstatic_PROTOCOL nil)
(var jcell_ENCODING :jnone)
(var jstatic_ENCODING nil)
(var jsetstatic_ENCODING nil)
(var jcell_STATUS :jnone)
(var jstatic_STATUS nil)
(var jsetstatic_STATUS nil)
(var jcell_SHOW :jnone)
(var jstatic_SHOW nil)
(var jsetstatic_SHOW nil)
(var jcell_OPEN :jnone)
(var jstatic_OPEN nil)
(var jsetstatic_OPEN nil)
(var jcell_HELD_MILLIS :jnone)
(var jstatic_HELD_MILLIS nil)
(var jsetstatic_HELD_MILLIS nil)
(var jcell_TRIES :jnone)
(var jstatic_TRIES nil)
(var jsetstatic_TRIES nil)
(var jcell_TRY_MILLIS :jnone)
(var jstatic_TRY_MILLIS nil)
(var jsetstatic_TRY_MILLIS nil)
(var jcell_CONNECT_MILLIS :jnone)
(var jstatic_CONNECT_MILLIS nil)
(var jsetstatic_CONNECT_MILLIS nil)
(var jcell_READ_MILLIS :jnone)
(var jstatic_READ_MILLIS nil)
(var jsetstatic_READ_MILLIS nil)
(var jnew_2 nil)
(var jm_installConfigured nil)
(var jm_library nil)
(var jm_load nil)
(var jm_show_0 nil)
(var jm_show_2 nil)
(var jm_isHeld nil)
(var jm_start nil)
(var jm_run_0 nil)
(var jm_write nil)
(var jm_connect nil)
(var jm_isAnswering nil)
(var jm_request nil)
(var jm_open nil)
(JR/aliasClass (curenv) "GDNativePreview/")
(var Output/jproto nil)
(var Output/jnew_1 nil)
(var Output/jm_run_0 nil)

# Java member class Output
(def- jenv_Output (make-env (curenv)))
(each jform '[
# A process waits when nobody reads what it prints. 
# Java class Output
(var jproto nil)
(var jnew_1 nil)
(var jm_run_0 nil)

        
(set jnew_1 (fn jnew_1 [_input]
    (var this (JR/constructorTable @{:jclass "Output" :jname "org.allbinary.game.canvas.Output" :f_input nil} jproto))
        
            (set (this :f_input) _input)
    this))
        
(set jm_run_0 (fn jm_run_0 [this]
            (var _bytes (JR/tagArray "B" (array/new-filled 4096 0)))
            (try
                (do
                (do
                    (while (>= (JR/invoke (this :f_input) :jm_read _bytes) 0)
                        (do
                    nil))))
                ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "IOException"))
                (do (var _closed jexception)
                nil) (propagate jerror jfiber)))))))

(set jproto @{:java-type "Output" :java-interfaces ["Runnable" ] :jm_run_0 jm_run_0})

] (eval jform jenv_Output))
(JR/mergeClass (curenv) jenv_Output "Output/")

(set jstatic_LOAD (fn jstatic_LOAD []
  (when (= jcell_LOAD :jnone) (set jcell_LOAD "load?project="))
  jcell_LOAD))
(set jsetstatic_LOAD (fn jsetstatic_LOAD [value] (set jcell_LOAD value)))

(set jstatic_EDITED (fn jstatic_EDITED []
  (when (= jcell_EDITED :jnone) (set jcell_EDITED "&game="))
  jcell_EDITED))
(set jsetstatic_EDITED (fn jsetstatic_EDITED [value] (set jcell_EDITED value)))

(set jstatic_STOP (fn jstatic_STOP []
  (when (= jcell_STOP :jnone) (set jcell_STOP "stop"))
  jcell_STOP))
(set jsetstatic_STOP (fn jsetstatic_STOP [value] (set jcell_STOP value)))

(set jstatic_PROTOCOL (fn jstatic_PROTOCOL []
  (when (= jcell_PROTOCOL :jnone) (set jcell_PROTOCOL "\"protocol\":3"))
  jcell_PROTOCOL))
(set jsetstatic_PROTOCOL (fn jsetstatic_PROTOCOL [value] (set jcell_PROTOCOL value)))

(set jstatic_ENCODING (fn jstatic_ENCODING []
  (when (= jcell_ENCODING :jnone) (set jcell_ENCODING "UTF-8"))
  jcell_ENCODING))
(set jsetstatic_ENCODING (fn jsetstatic_ENCODING [value] (set jcell_ENCODING value)))

(set jstatic_STATUS (fn jstatic_STATUS []
  (when (= jcell_STATUS :jnone) (set jcell_STATUS "status"))
  jcell_STATUS))
(set jsetstatic_STATUS (fn jsetstatic_STATUS [value] (set jcell_STATUS value)))

(set jstatic_SHOW (fn jstatic_SHOW []
  (when (= jcell_SHOW :jnone) (set jcell_SHOW "show"))
  jcell_SHOW))
(set jsetstatic_SHOW (fn jsetstatic_SHOW [value] (set jcell_SHOW value)))

(set jstatic_OPEN (fn jstatic_OPEN []
  (when (= jcell_OPEN :jnone) (set jcell_OPEN "open"))
  jcell_OPEN))
(set jsetstatic_OPEN (fn jsetstatic_OPEN [value] (set jcell_OPEN value)))

(set jstatic_HELD_MILLIS (fn jstatic_HELD_MILLIS []
  (when (= jcell_HELD_MILLIS :jnone) (set jcell_HELD_MILLIS 500))
  jcell_HELD_MILLIS))
(set jsetstatic_HELD_MILLIS (fn jsetstatic_HELD_MILLIS [value] (set jcell_HELD_MILLIS value)))

(set jstatic_TRIES (fn jstatic_TRIES []
  (when (= jcell_TRIES :jnone) (set jcell_TRIES 100))
  jcell_TRIES))
(set jsetstatic_TRIES (fn jsetstatic_TRIES [value] (set jcell_TRIES value)))

(set jstatic_TRY_MILLIS (fn jstatic_TRY_MILLIS []
  (when (= jcell_TRY_MILLIS :jnone) (set jcell_TRY_MILLIS 200))
  jcell_TRY_MILLIS))
(set jsetstatic_TRY_MILLIS (fn jsetstatic_TRY_MILLIS [value] (set jcell_TRY_MILLIS value)))

(set jstatic_CONNECT_MILLIS (fn jstatic_CONNECT_MILLIS []
  (when (= jcell_CONNECT_MILLIS :jnone) (set jcell_CONNECT_MILLIS 1000))
  jcell_CONNECT_MILLIS))
(set jsetstatic_CONNECT_MILLIS (fn jsetstatic_CONNECT_MILLIS [value] (set jcell_CONNECT_MILLIS value)))

(set jstatic_READ_MILLIS (fn jstatic_READ_MILLIS []
  (when (= jcell_READ_MILLIS :jnone) (set jcell_READ_MILLIS 5000))
  jcell_READ_MILLIS))
(set jsetstatic_READ_MILLIS (fn jsetstatic_READ_MILLIS [value] (set jcell_READ_MILLIS value)))

    
(set jm_installConfigured (fn jm_installConfigured []
        (var _home (System/jm_getProperty "allbinary.gd.preview" ""))
        (if (or (= (length _home) 0) (not (JR/invoke (jm_library (File/jnew_1 _home)) :jm_isFile)))
            (do
            (break)))
        (GDPreview/jm_install (jnew_2 (File/jnew_1 _home) (JR/invoke (Integer/jm_getInteger "allbinary.gd.preview.port" 8097) :jm_intValue)))
        (JR/invoke (GDPreview/jm_getInstance) :jm_load "")))
    
(set jnew_2 (fn jnew_2 [_home _port]
    (var this (JR/constructorTable @{:jclass "GDNativePreview" :jname "org.allbinary.game.canvas.GDNativePreview" :f_logUtil nil :f_lockObject nil :f_home nil :f_address nil :f_project nil :f_edited nil :f_shownEdited nil :f_isShown false :f_lastShow 0 :f_isRunning false :f_process nil :f_lastProject nil} jproto))
    (JR/initReceiver this GDPreview/jproto GDPreview/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_lockObject (JR/newJObject "Object"))
    
    
    
    
    
    
    
    
    
    (put this :f_lastProject "")
        (set (this :f_home) (JR/invoke _home :jm_getAbsoluteFile))
        (set (this :f_address) (string (string "http://127.0.0.1:" (JR/str _port)) "/"))
    this))
    
(set jm_library (fn jm_library [_home]
        (File/jnew_2 (File/jnew_2 _home "lib") "preview.jar")))
    
(set jm_load (fn jm_load [this _path]
        (do
            (set (this :f_project) _path)
            (set (this :f_edited) nil)
            (set (this :f_shownEdited) nil)
            (JR/invoke this :jm_start))))
    
(set jm_show_0 (fn jm_show_0 [this]
    (label jreturn
        (do
            (if (JR/invoke this :jm_isHeld)
                (do
                (return jreturn)))
            (set (this :f_isShown) true)
            (JR/invoke this :jm_start)))))
    
(set jm_show_2 (fn jm_show_2 [this _path _text]
    (label jreturn
        (do
            (if (JR/invoke this :jm_isHeld)
                (do
                (return jreturn)))
            (var _isSame (if (nil? _text) (nil? (this :f_shownEdited)) (= _text (this :f_shownEdited))))
            (if (not _isSame)
                (do
                (set (this :f_project) _path)
                (set (this :f_edited) _text)
                (set (this :f_shownEdited) _text)))
            (set (this :f_isShown) true)
            (JR/invoke this :jm_start)))))
    
(set jm_isHeld (fn jm_isHeld [this]
        (var _time (JR/currentTimeMillis))
        (var _isHeld (JR/llt (JR/lsub _time (this :f_lastShow)) (jstatic_HELD_MILLIS)))
        (set (this :f_lastShow) _time)
        _isHeld))
    
(set jm_start (fn jm_start [this]
        (if (not (this :f_isRunning))
            (do
            (set (this :f_isRunning) true)
            (var _thread (Thread/jnew_2 this "GDPreview"))
            (JR/invoke _thread :jm_setDaemon true)
            (JR/invoke _thread :jm_start)))))
    
(set jm_run_0 (fn jm_run_0 [this]
    (label jreturn
        (do
            (while true
                (do
            (var _nextProject nil)
            (var _nextEdited nil)
            (var _isNextShown false)
            (do
                (set _nextProject (this :f_project))
                (set _nextEdited (this :f_edited))
                (set _isNextShown (this :f_isShown))
                (set (this :f_project) nil)
                (set (this :f_edited) nil)
                (set (this :f_isShown) false)
                (if (and (nil? _nextProject) (not _isNextShown))
                    (do
                    (set (this :f_isRunning) false)
                    (return jreturn))))
            (try
                (do
                (var _isNew (JR/invoke this :jm_connect))
                (var _path (if (and (nil? _nextProject) _isNew) (this :f_lastProject) _nextProject))
                (if (and (not (nil? _path)) (> (length _path) 0))
                    (do
                    (set (this :f_lastProject) _path)
                    (var _file (File/jnew_1 _path))
                    (var _command (string (JR/str (jstatic_LOAD)) (JR/str (URLEncoder/jm_encode (JR/invoke (JR/invoke _file :jm_getAbsoluteFile) :jm_getParent) (jstatic_ENCODING)))))
                    (if (not (nil? _nextEdited))
                        (do
                        (set _command (string (string (JR/str _command) (JR/str (jstatic_EDITED))) (JR/str (URLEncoder/jm_encode (JR/invoke (JR/invoke this :jm_write _nextEdited) :jm_getPath) (jstatic_ENCODING)))))))
                    (JR/invoke this :jm_request _command)))
                (if (and _isNextShown (not (= (JR/invoke this :jm_request (jstatic_SHOW)) (jstatic_OPEN))))
                    (do
                    (JR/invoke this :jm_open))))
                ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
                (do (var _e jexception)
                (JR/invoke (this :f_logUtil) :jm_put "The preview server did not answer" this "run" _e)) (propagate jerror jfiber)))))))))))
    
(set jm_write (fn jm_write [this _text]
        (var _folder (File/jnew_2 (File/jnew_2 (this :f_home) "work") "edited"))
        (JR/invoke _folder :jm_mkdirs)
        (var _file (File/jnew_2 _folder "game.json"))
        (var _output (FileOutputStream/jnew_1 _file))
        (defer (do
            (JR/invoke _output :jm_close))
            (try
            (do
            (JR/invoke _output :jm_write (JR/getBytes _text (jstatic_ENCODING))))
            ([jerror jfiber] (propagate jerror jfiber))))
        _file))
    
(set jm_connect (fn jm_connect [this]
    (label jreturn
        (if (JR/invoke this :jm_isAnswering)
            (do
            (if (>= (JR/indexOf (JR/invoke this :jm_request (jstatic_STATUS)) (jstatic_PROTOCOL)) 0)
                (do
                (return jreturn false)))
            (JR/invoke this :jm_request (jstatic_STOP))
            (do
                (var _index 0)
                (while (and (< (let [jv _index] jv) (jstatic_TRIES)) (JR/invoke this :jm_isAnswering))
                    (do
                (Thread/jm_sleep (jstatic_TRY_MILLIS)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (var _java (System/jm_getProperty "allbinary.gd.preview.java" (JR/invoke (File/jnew_2 (File/jnew_2 (System/jm_getProperty "java.home") "bin") "java") :jm_getPath)))
        (var _builder (ProcessBuilder/jnew_1 @[_java "-Xmx2500m" "-Dallbinary.preview.parent=true" (string "-Djava.io.tmpdir=" (JR/str (JR/invoke (File/jnew_2 (this :f_home) "work") :jm_getPath))) "-jar" (JR/invoke (jm_library (this :f_home)) :jm_getPath) (string (JR/str (JR/invoke (URL/jnew_1 (this :f_address)) :jm_getPort)) "") (JR/invoke (this :f_home) :jm_getPath)]))
        (JR/invoke _builder :jm_directory (File/jnew_2 (File/jnew_2 (this :f_home) "templates") "GDToolJavaLibraryM"))
        (JR/invoke _builder :jm_redirectErrorStream true)
        (set (this :f_process) (JR/invoke _builder :jm_start))
        (var _output (Thread/jnew_2 (Output/jnew_1 (JR/invoke (this :f_process) :jm_getInputStream)) "GDPreviewOutput"))
        (JR/invoke _output :jm_setDaemon true)
        (JR/invoke _output :jm_start)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (jstatic_TRIES))
                (do
            (Thread/jm_sleep (jstatic_TRY_MILLIS))
            (if (JR/invoke this :jm_isAnswering)
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_process) :jm_destroy)
        (error (JR/newException "IOException" (this :f_address))))))
    
(set jm_isAnswering (fn jm_isAnswering [this]
    (label jreturn
        (try
            (do
            (JR/invoke this :jm_request (jstatic_STATUS))
            (return jreturn true))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "IOException"))
            (do (var _notStarted jexception)
            (return jreturn false)) (propagate jerror jfiber))))))))
    
(set jm_request (fn jm_request [this _command]
    (label jreturn
        (var _connection (JR/invoke (URL/jnew_1 (string (string (JR/str (this :f_address)) "preview/") (JR/str _command))) :jm_openConnection))
        (JR/invoke _connection :jm_setConnectTimeout (jstatic_CONNECT_MILLIS))
        (JR/invoke _connection :jm_setReadTimeout (jstatic_READ_MILLIS))
        (defer (do
            (JR/invoke _connection :jm_disconnect))
            (try
            (do
            (if (not= (JR/invoke _connection :jm_getResponseCode) (HttpURLConnection/jstatic_HTTP_OK))
                (do
                (error (JR/newException "IOException" (string (string (JR/str _command) " ") (JR/str (JR/invoke _connection :jm_getResponseCode)))))))
            (var _answer (StringBuilder/jnew_0))
            (var _input (JR/invoke _connection :jm_getInputStream))
            (defer (do
                (JR/invoke _input :jm_close))
                (try
                (do
                (var _next (JR/invoke _input :jm_read))
                (do
                    (while (not= _next (JR/i32 (- 1)))
                        (do
                    (JR/invoke _answer :jm_append (JR/charString (JR/char16 _next)))
                    (set _next (JR/invoke _input :jm_read))))))
                ([jerror jfiber] (propagate jerror jfiber))))
            (return jreturn (JR/invoke _answer :jm_toString)))
            ([jerror jfiber] (propagate jerror jfiber)))))))
    
(set jm_open (fn jm_open [this]
        (if (= "true" (System/jm_getProperty "allbinary.test.blockExternalLaunch"))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (string "Blocked " (JR/str (this :f_address))) this "open")
            (break)))
        (var _system (JR/invoke (System/jm_getProperty "os.name" "") :jm_toLowerCase))
        (var _command nil)
        (if (JR/startsWith _system "windows")
            (do
            (set _command @["rundll32" "url.dll,FileProtocolHandler" (this :f_address)]))
            (if (JR/startsWith _system "mac")
            (do
            (set _command @["open" (this :f_address)]))
            (do
            (set _command @["xdg-open" (this :f_address)]))))
        (JR/invoke (ProcessBuilder/jnew_1 _command) :jm_start)))

(set jproto (table/setproto @{:java-type "GDNativePreview" :java-interfaces ["Runnable" ] :jm_load jm_load :types_jm_load_1 ["Any" "String" ]  :jm_load_1 jm_load :jm_show_0 jm_show_0 :jm_show_2 jm_show_2 :types_jm_show_2 ["Any" "String" "String" ]  :jm_isHeld jm_isHeld :jm_isHeld_0 jm_isHeld :jm_start jm_start :jm_start_0 jm_start :jm_run_0 jm_run_0 :jm_write jm_write :types_jm_write_1 ["Any" "String" ]  :jm_write_1 jm_write :jm_connect jm_connect :jm_connect_0 jm_connect :jm_isAnswering jm_isAnswering :jm_isAnswering_0 jm_isAnswering :jm_request jm_request :types_jm_request_1 ["Any" "String" ]  :jm_request_1 jm_request :jm_open jm_open :jm_open_0 jm_open} GDPreview/jproto))


