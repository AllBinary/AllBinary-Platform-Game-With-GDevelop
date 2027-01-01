;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(ns GDSwtWindow)

(JR/register 'GDSwtWindow 'GDWindow '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :isWatching false)
  this)

(defn jinit_0 [this]
  (GDWindow/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtWindow)] (jinit_0 o) o))

    
(defn jm_watchClose_0 [this]
  (let [ l_display (volatile! nil)](JR/method
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (if (JR/invoke @l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (JR/invoke @l_display :jm_asyncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let []
                (JR/invoke (JR/enclosing jthis 'GDSwtWindow) :jm_watch_1 @l_display)))} [])] jthis)))))

    
(defn jm_watch_1 [this p_display]
  (let [ l_display p_display](JR/method
        (if (or (JR/fget this :isWatching) (JR/invoke l_display :jm_isDisposed_0))
            (do
            (JR/jreturn)))
        (JR/fset this :isWatching true)
        (JR/invoke l_display :jm_addFilter_2 (JR/sget 'SWT "Close") (let [ jthis (JR/anon 'Listener this {
            :jm_handleEvent_1 (fn [jthis p_event] (let [ l_event p_event l_shell (volatile! nil)](JR/method
                (if (not (JR/instance-of (JR/fget l_event :widget) 'Shell))
                    (do
                    (JR/jreturn)))
                (vreset! l_shell (JR/fget l_event :widget))
                (if (or (some? (JR/invoke @l_shell :jm_getParent_0)) (JR/invoke (JR/scall 'GDProjectEditor :jm_getInstance_0) :jm_mayClose_0))
                    (do
                    (JR/jreturn)))
                (JR/fset l_event :doit false)
                (JR/fset l_event :type (JR/sget 'SWT "None"))
                (if (JR/invoke @l_shell :jm_getMinimized_0)
                    (do
                    (JR/invoke @l_shell :jm_setMinimized_1 false)))
                (JR/invoke @l_shell :jm_setActive_0))))} [])] jthis)))))
(JR/signature 'GDSwtWindow :jm_watch_1 "Lorg/eclipse/swt/widgets/Display;" 'jm_watch_1)

    
(defn jm_close_0 [this]
  (let [ l_display (volatile! nil)](JR/method
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (if (JR/invoke @l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (JR/invoke @l_display :jm_asyncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let []
                (GDSwtWindow/jm_closeShells_1 @l_display)))} [])] jthis)))))

    
(defn jm_closeShells_1 [p_display]
  (let [this nil l_display p_display l_shells (volatile! nil) l_index (volatile! nil)](JR/method
        (if (JR/invoke l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (vreset! l_shells (JR/invoke l_display :jm_getShells_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/alen @l_shells)) (do (JR/vinc l_index 1 :int false))
            (if (and (not (JR/invoke (JR/aget* @l_shells @l_index) :jm_isDisposed_0)) (nil? (JR/invoke (JR/aget* @l_shells @l_index) :jm_getParent_0)))
                (do
                (JR/invoke (JR/aget* @l_shells @l_index) :jm_dispose_0))))))))



