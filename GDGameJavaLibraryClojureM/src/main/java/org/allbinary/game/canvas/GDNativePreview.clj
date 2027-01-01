;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDNativePreview)

(JR/register 'GDNativePreview 'GDPreview '[java.lang.Runnable])

(def jsv_LOAD (atom nil))
(def jsv_EDITED (atom nil))
(def jsv_STOP (atom nil))
(def jsv_PROTOCOL (atom nil))
(def jsv_ENCODING (atom nil))
(def jsv_STATUS (atom nil))
(def jsv_SHOW (atom nil))
(def jsv_OPEN (atom nil))
(def jsv_HELD_MILLIS (atom 0))
(def jsv_TRIES (atom 0))
(def jsv_TRY_MILLIS (atom 0))
(def jsv_CONNECT_MILLIS (atom 0))
(def jsv_READ_MILLIS (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_LOAD [] (JR/ensure-init jclinit-state jclinit) @jsv_LOAD)
(defn jstatic_set_LOAD [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_LOAD v))
(defn jstatic_EDITED [] (JR/ensure-init jclinit-state jclinit) @jsv_EDITED)
(defn jstatic_set_EDITED [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EDITED v))
(defn jstatic_STOP [] (JR/ensure-init jclinit-state jclinit) @jsv_STOP)
(defn jstatic_set_STOP [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_STOP v))
(defn jstatic_PROTOCOL [] (JR/ensure-init jclinit-state jclinit) @jsv_PROTOCOL)
(defn jstatic_set_PROTOCOL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_PROTOCOL v))
(defn jstatic_ENCODING [] (JR/ensure-init jclinit-state jclinit) @jsv_ENCODING)
(defn jstatic_set_ENCODING [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ENCODING v))
(defn jstatic_STATUS [] (JR/ensure-init jclinit-state jclinit) @jsv_STATUS)
(defn jstatic_set_STATUS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_STATUS v))
(defn jstatic_SHOW [] (JR/ensure-init jclinit-state jclinit) @jsv_SHOW)
(defn jstatic_set_SHOW [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SHOW v))
(defn jstatic_OPEN [] (JR/ensure-init jclinit-state jclinit) @jsv_OPEN)
(defn jstatic_set_OPEN [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_OPEN v))
(defn jstatic_HELD_MILLIS [] (JR/ensure-init jclinit-state jclinit) @jsv_HELD_MILLIS)
(defn jstatic_set_HELD_MILLIS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_HELD_MILLIS v))
(defn jstatic_TRIES [] (JR/ensure-init jclinit-state jclinit) @jsv_TRIES)
(defn jstatic_set_TRIES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TRIES v))
(defn jstatic_TRY_MILLIS [] (JR/ensure-init jclinit-state jclinit) @jsv_TRY_MILLIS)
(defn jstatic_set_TRY_MILLIS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TRY_MILLIS v))
(defn jstatic_CONNECT_MILLIS [] (JR/ensure-init jclinit-state jclinit) @jsv_CONNECT_MILLIS)
(defn jstatic_set_CONNECT_MILLIS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_CONNECT_MILLIS v))
(defn jstatic_READ_MILLIS [] (JR/ensure-init jclinit-state jclinit) @jsv_READ_MILLIS)
(defn jstatic_set_READ_MILLIS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_READ_MILLIS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_LOAD "load?project=")
    (reset! jsv_EDITED "&game=")
    (reset! jsv_STOP "stop")
    (reset! jsv_PROTOCOL "\"protocol\":3")
    (reset! jsv_ENCODING "UTF-8")
    (reset! jsv_STATUS "status")
    (reset! jsv_SHOW "show")
    (reset! jsv_OPEN "open")
    (reset! jsv_HELD_MILLIS 500)
    (reset! jsv_TRIES 100)
    (reset! jsv_TRY_MILLIS 200)
    (reset! jsv_CONNECT_MILLIS 1000)
    (reset! jsv_READ_MILLIS 5000)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :lockObject nil)
  (JR/fdefault this :home nil)
  (JR/fdefault this :address nil)
  (JR/fdefault this :project nil)
  (JR/fdefault this :edited nil)
  (JR/fdefault this :shownEdited nil)
  (JR/fdefault this :isShown false)
  (JR/fdefault this :lastShow 0)
  (JR/fdefault this :isRunning false)
  (JR/fdefault this :process nil)
  (JR/fdefault this :lastProject nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :lockObject (JR/jvm-new java.lang.Object))
    (JR/fset this :lastProject "")
  this)

    
(defn jm_installConfigured_0 []
  (let [this nil l_home (volatile! nil)](JR/method
        (vreset! l_home (java.lang.System/getProperty "allbinary.gd.preview" ""))
        (if (or (== (JR/slength @l_home) 0) (not (JR/invoke (GDNativePreview/jm_library_1 (JR/jvm-new java.io.File @l_home)) :jm_isFile_0)))
            (do
            (JR/jreturn)))
        (JR/scall 'GDPreview :jm_install_1 (GDNativePreview/jnew_2 (JR/jvm-new java.io.File @l_home) (JR/invoke (java.lang.Integer/getInteger "allbinary.gd.preview.port" 8097) :jm_intValue_0)))
        (JR/invoke (JR/scall 'GDPreview :jm_getInstance_0) :jm_load_1 ""))))

    
(defn jinit_2 [this p_home p_port]
  (let [ l_home p_home l_port p_port]
    (GDPreview/jinit_0 this) (jinitfields this)
        (JR/fset this :home (JR/invoke l_home :jm_getAbsoluteFile_0))
        (JR/fset this :address (str (JR/s (str (JR/s "http://127.0.0.1:") (JR/s l_port))) (JR/s "/"))))
  this)

(defn jnew_2 [p_home p_port ]
  (let [o (JR/alloc 'GDNativePreview)] (jinit_2 o p_home p_port) o))

    
(defn jm_library_1 [p_home]
  (let [this nil l_home p_home]
        (JR/jvm-new java.io.File (JR/jvm-new java.io.File l_home "lib") "preview.jar")))

    
(defn jm_load_1 [this p_path]
  (let [ l_path p_path]
        (locking (JR/fget this :lockObject)
            (JR/fset this :project l_path)
            (JR/fset this :edited nil)
            (JR/fset this :shownEdited nil)
            (GDNativePreview/jm_start_0 this))))
(JR/signature 'GDNativePreview :jm_load_1 "Ljava/lang/String;" 'jm_load_1)

    
(defn jm_show_0 [this]
  (let [](JR/method
        (locking (JR/fget this :lockObject)
            (if (GDNativePreview/jm_isHeld_0 this)
                (do
                (JR/jreturn)))
            (JR/fset this :isShown true)
            (GDNativePreview/jm_start_0 this)))))

    
(defn jm_show_2 [this p_path p_text]
  (let [ l_path p_path l_text p_text l_isSame (volatile! nil)](JR/method
        (locking (JR/fget this :lockObject)
            (if (GDNativePreview/jm_isHeld_0 this)
                (do
                (JR/jreturn)))
            (vreset! l_isSame (if (nil? l_text) (nil? (JR/fget this :shownEdited)) (JR/sequals l_text (JR/fget this :shownEdited))))
            (if (not @l_isSame)
                (do
                (JR/fset this :project l_path)
                (JR/fset this :edited l_text)
                (JR/fset this :shownEdited l_text)))
            (JR/fset this :isShown true)
            (GDNativePreview/jm_start_0 this)))))
(JR/signature 'GDNativePreview :jm_show_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_show_2)

    
(defn jm_isHeld_0 [this]
  (let [ l_time (volatile! nil) l_isHeld (volatile! nil)]
        (vreset! l_time (java.lang.System/currentTimeMillis))
        (vreset! l_isHeld (< (unchecked-subtract @l_time (JR/fget this :lastShow)) (GDNativePreview/jstatic_HELD_MILLIS)))
        (JR/fset this :lastShow @l_time)
        @l_isHeld))

    
(defn jm_start_0 [this]
  (let [ l_thread (volatile! nil)]
        (if (not (JR/fget this :isRunning))
            (do
            (JR/fset this :isRunning true)
            (vreset! l_thread (JR/jvm-new java.lang.Thread this "GDPreview"))
            (JR/invoke @l_thread :jm_setDaemon_1 true)
            (JR/invoke @l_thread :jm_start_0)))))

    
(defn jm_run_0 [this]
  (let [ l_nextProject (volatile! nil) l_nextEdited (volatile! nil) l_isNextShown (volatile! nil) l_isNew (volatile! nil) l_path (volatile! nil) l_file (volatile! nil) l_command (volatile! nil) l_e (volatile! nil)](JR/method
        (JR/jwhile false false true
            (vreset! l_nextProject nil)
            (vreset! l_nextEdited nil)
            (vreset! l_isNextShown false)
            (locking (JR/fget this :lockObject)
                (vreset! l_nextProject (JR/fget this :project))
                (vreset! l_nextEdited (JR/fget this :edited))
                (vreset! l_isNextShown (JR/fget this :isShown))
                (JR/fset this :project nil)
                (JR/fset this :edited nil)
                (JR/fset this :isShown false)
                (if (and (nil? @l_nextProject) (not @l_isNextShown))
                    (do
                    (JR/fset this :isRunning false)
                    (JR/jreturn))))
            (try (do
                (vreset! l_isNew (GDNativePreview/jm_connect_0 this))
                (vreset! l_path (if (and (nil? @l_nextProject) @l_isNew) (JR/fget this :lastProject) @l_nextProject))
                (if (and (some? @l_path) (> (JR/slength @l_path) 0))
                    (do
                    (JR/fset this :lastProject @l_path)
                    (vreset! l_file (JR/jvm-new java.io.File @l_path))
                    (vreset! l_command (str (JR/s (GDNativePreview/jstatic_LOAD)) (JR/s (java.net.URLEncoder/encode (JR/invoke (JR/invoke @l_file :jm_getAbsoluteFile_0) :jm_getParent_0) (GDNativePreview/jstatic_ENCODING)))))
                    (if (some? @l_nextEdited)
                        (do
                        (vreset! l_command (str (JR/s (str (JR/s @l_command) (JR/s (GDNativePreview/jstatic_EDITED)))) (JR/s (java.net.URLEncoder/encode (JR/invoke (GDNativePreview/jm_write_1 this @l_nextEdited) :jm_getPath_0) (GDNativePreview/jstatic_ENCODING)))))))
                    (GDNativePreview/jm_request_1 this @l_command)))
                (if (and @l_isNextShown (not (JR/sequals (GDNativePreview/jm_request_1 this (GDNativePreview/jstatic_SHOW)) (GDNativePreview/jstatic_OPEN))))
                    (do
                    (GDNativePreview/jm_open_0 this))))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 "The preview server did not answer" this "run" @l_e)) :else (throw jt)))))))))

    
(defn jm_write_1 [this p_text]
  (let [ l_text p_text l_folder (volatile! nil) l_file (volatile! nil) l_output (volatile! nil)]
        (vreset! l_folder (JR/jvm-new java.io.File (JR/jvm-new java.io.File (JR/fget this :home) "work") "edited"))
        (JR/invoke @l_folder :jm_mkdirs_0)
        (vreset! l_file (JR/jvm-new java.io.File @l_folder "game.json"))
        (vreset! l_output (JR/jvm-new java.io.FileOutputStream @l_file))
        (try (do
            (JR/invoke @l_output :jm_write_1 (JR/invoke l_text :jm_getBytes_1 (GDNativePreview/jstatic_ENCODING))))
            (finally
            (JR/invoke @l_output :jm_close_0)))
        @l_file))
(JR/signature 'GDNativePreview :jm_write_1 "Ljava/lang/String;" 'jm_write_1)

    
(defn jm_connect_0 [this]
  (let [ l_index (volatile! nil) l_java (volatile! nil) l_builder (volatile! nil) l_output (volatile! nil)](JR/method
        (if (GDNativePreview/jm_isAnswering_0 this)
            (do
            (if (>= (JR/invoke (GDNativePreview/jm_request_1 this (GDNativePreview/jstatic_STATUS)) :jm_indexOf_1 (GDNativePreview/jstatic_PROTOCOL)) 0)
                (do
                (JR/jreturn false)))
            (GDNativePreview/jm_request_1 this (GDNativePreview/jstatic_STOP))
            (do (vreset! l_index 0)
                (JR/jfor false false (and (< @l_index (GDNativePreview/jstatic_TRIES)) (GDNativePreview/jm_isAnswering_0 this)) (do (JR/vinc l_index 1 :int false))
                (java.lang.Thread/sleep (GDNativePreview/jstatic_TRY_MILLIS))))))
        (vreset! l_java (java.lang.System/getProperty "allbinary.gd.preview.java" (JR/invoke (JR/jvm-new java.io.File (JR/jvm-new java.io.File (java.lang.System/getProperty "java.home") "bin") "java") :jm_getPath_0)))
        (vreset! l_builder (JR/jvm-new java.lang.ProcessBuilder (JR/afrom "String" 1 [@l_java "-Xmx2500m" "-Dallbinary.preview.parent=true" (str (JR/s "-Djava.io.tmpdir=") (JR/s (JR/invoke (JR/jvm-new java.io.File (JR/fget this :home) "work") :jm_getPath_0))) "-jar" (JR/invoke (GDNativePreview/jm_library_1 (JR/fget this :home)) :jm_getPath_0) (str (JR/s (JR/invoke (JR/jvm-new java.net.URL (JR/fget this :address)) :jm_getPort_0)) (JR/s "")) (JR/invoke (JR/fget this :home) :jm_getPath_0)])))
        (JR/invoke @l_builder :jm_directory_1 (JR/jvm-new java.io.File (JR/jvm-new java.io.File (JR/fget this :home) "templates") "GDToolJavaLibraryM"))
        (JR/invoke @l_builder :jm_redirectErrorStream_1 true)
        (JR/fset this :process (JR/invoke @l_builder :jm_start_0))
        (vreset! l_output (JR/jvm-new java.lang.Thread (GDNativePreview_Output/jnew_1 (JR/invoke (JR/fget this :process) :jm_getInputStream_0)) "GDPreviewOutput"))
        (JR/invoke @l_output :jm_setDaemon_1 true)
        (JR/invoke @l_output :jm_start_0)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (GDNativePreview/jstatic_TRIES)) (do (JR/vinc l_index 1 :int false))
            (java.lang.Thread/sleep (GDNativePreview/jstatic_TRY_MILLIS))
            (if (GDNativePreview/jm_isAnswering_0 this)
                (do
                (JR/jreturn true)))))
        (JR/invoke (JR/fget this :process) :jm_destroy_0)
        (JR/jthrow (JR/jvm-new java.io.IOException (JR/fget this :address))))))

    
(defn jm_isAnswering_0 [this]
  (let [ l_notStarted (volatile! nil)](JR/method
        (try (do
            (GDNativePreview/jm_request_1 this (GDNativePreview/jstatic_STATUS))
            (JR/jreturn true))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.io.IOException) (do (vreset! l_notStarted je)
            (JR/jreturn false)) :else (throw jt))))))))

    
(defn jm_request_1 [this p_command]
  (let [ l_command p_command l_connection (volatile! nil) l_answer (volatile! nil) l_input (volatile! nil) l_next (volatile! nil)](JR/method
        (vreset! l_connection (JR/invoke (JR/jvm-new java.net.URL (str (JR/s (str (JR/s (JR/fget this :address)) (JR/s "preview/"))) (JR/s l_command))) :jm_openConnection_0))
        (JR/invoke @l_connection :jm_setConnectTimeout_1 (GDNativePreview/jstatic_CONNECT_MILLIS))
        (JR/invoke @l_connection :jm_setReadTimeout_1 (GDNativePreview/jstatic_READ_MILLIS))
        (try (do
            (if (not (JR/eq (JR/invoke @l_connection :jm_getResponseCode_0) java.net.HttpURLConnection/HTTP_OK))
                (do
                (JR/jthrow (JR/jvm-new java.io.IOException (str (JR/s (str (JR/s l_command) (JR/s " "))) (JR/s (JR/invoke @l_connection :jm_getResponseCode_0)))))))
            (vreset! l_answer (JR/jvm-new java.lang.StringBuilder))
            (vreset! l_input (JR/invoke @l_connection :jm_getInputStream_0))
            (try (do
                (vreset! l_next (JR/invoke @l_input :jm_read_0))
                (JR/jwhile false false (not (== @l_next (unchecked-int (unchecked-negate (JR/c2i 1)))))
                    (JR/invoke @l_answer :jm_append_1 (JR/i2c @l_next))
                    (vreset! l_next (JR/invoke @l_input :jm_read_0))))
                (finally
                (JR/invoke @l_input :jm_close_0)))
            (JR/jreturn (JR/to-string-of @l_answer)))
            (finally
            (JR/invoke @l_connection :jm_disconnect_0))))))
(JR/signature 'GDNativePreview :jm_request_1 "Ljava/lang/String;" 'jm_request_1)

    
(defn jm_open_0 [this]
  (let [ l_system (volatile! nil) l_command (volatile! nil)](JR/method
        (if (JR/sequals "true" (java.lang.System/getProperty "allbinary.test.blockExternalLaunch"))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s "Blocked ") (JR/s (JR/fget this :address))) this "open")
            (JR/jreturn)))
        (vreset! l_system (JR/invoke (java.lang.System/getProperty "os.name" "") :jm_toLowerCase_0))
        (vreset! l_command nil)
        (if (JR/invoke @l_system :jm_startsWith_1 "windows")
            (do
            (vreset! l_command (JR/afrom "String" 1 ["rundll32" "url.dll,FileProtocolHandler" (JR/fget this :address)])))
            (if (JR/invoke @l_system :jm_startsWith_1 "mac")
            (do
            (vreset! l_command (JR/afrom "String" 1 ["open" (JR/fget this :address)])))
            (do
            (vreset! l_command (JR/afrom "String" 1 ["xdg-open" (JR/fget this :address)])))))
        (JR/invoke (JR/jvm-new java.lang.ProcessBuilder @l_command) :jm_start_0))))


;; A process waits when nobody reads what it prints. 
(ns GDNativePreview_Output)

(JR/register 'GDNativePreview_Output nil '[java.lang.Runnable])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :input nil)
  this)

        
(defn jinit_1 [this p_input]
  (let [ l_input p_input]
    nil (jinitfields this)
            (JR/fset this :input l_input))
  this)

(defn jnew_1 [p_input ]
  (let [o (JR/alloc 'GDNativePreview_Output)] (jinit_1 o p_input) o))

        
(defn jm_run_0 [this]
  (let [ l_bytes (volatile! nil) l_closed (volatile! nil)]
            (vreset! l_bytes (JR/anew "BYTE" 1 4096))
            (try (do
                (JR/jwhile false false (>= (JR/invoke (JR/fget this :input) :jm_read_1 @l_bytes) 0)
                    nil))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.io.IOException) (do (vreset! l_closed je)
                nil) :else (throw jt)))))))



