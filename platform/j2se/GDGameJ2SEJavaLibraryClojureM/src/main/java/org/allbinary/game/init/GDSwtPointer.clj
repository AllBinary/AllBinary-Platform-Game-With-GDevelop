;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(ns GDSwtPointer)

(JR/register 'GDSwtPointer 'GDPointer '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :tracking false)
  this)

(defn jinit_0 [this]
  (GDPointer/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtPointer)] (jinit_0 o) o))

    
(defn jm_watchButtons_0 [this]
  (let [ l_display (volatile! nil)](JR/method
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (if (JR/invoke @l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (JR/invoke @l_display :jm_asyncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let []
                (JR/invoke (JR/enclosing jthis 'GDSwtPointer) :jm_track_1 @l_display)))} [])] jthis)))))

    
(defn jm_track_1 [this p_display]
  (let [ l_display p_display](JR/method
        (if (or (JR/fget this :tracking) (JR/invoke l_display :jm_isDisposed_0))
            (do
            (JR/jreturn)))
        (JR/fset this :tracking true)
        (JR/invoke l_display :jm_addFilter_2 (JR/sget 'SWT "MouseDown") (let [ jthis (JR/anon 'Listener this {
            :jm_handleEvent_1 (fn [jthis p_event] (let [ l_event p_event]
                (JR/invoke (JR/enclosing jthis 'GDSwtPointer) :jm_recordButton_1 (JR/fget l_event :button))))} [])] jthis)))))
(JR/signature 'GDSwtPointer :jm_track_1 "Lorg/eclipse/swt/widgets/Display;" 'jm_track_1)

    
(defn jm_updateCursor_1 [this p_show]
  (let [ l_show p_show l_display (volatile! nil)](JR/method
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (if (JR/invoke @l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (JR/invoke @l_display :jm_asyncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let []
                (JR/invoke (JR/enclosing jthis 'GDSwtPointer) :jm_updateShells_2 @l_display l_show)))} [])] jthis)))))
(JR/signature 'GDSwtPointer :jm_updateCursor_1 "Z" 'jm_updateCursor_1)

    
(defn jm_updateShells_2 [this p_display p_show]
  (let [ l_display p_display l_show p_show l_key (volatile! nil) l_ (volatile! nil) l_shell (volatile! nil)]
        (vreset! l_key (JR/invoke (JR/class-literal 'GDSwtPointer) :jm_getName_0))
        (let [jfe_N91716 (JR/invoke (JR/invoke l_display :jm_getShells_0) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N91716 :jm_hasNext_0) (vreset! l_shell (JR/invoke jfe_N91716 :jm_next_0))
            (if (or (JR/invoke @l_shell :jm_isDisposed_0) (some? (JR/invoke @l_shell :jm_getParent_0)))
                (do
                (JR/jcontinue)))
            (if l_show
                (do
                (if (JR/instance-of (JR/invoke @l_shell :jm_getData_1 @l_key) 'Cursor)
                    (do
                    (JR/invoke @l_shell :jm_setCursor_1 (JR/invoke @l_shell :jm_getData_1 (str (JR/s @l_key) (JR/s ".original")))))))
                (do
                (if (not (JR/instance-of (JR/invoke @l_shell :jm_getData_1 @l_key) 'Cursor))
                    (do
                    (JR/invoke @l_shell :jm_setData_2 @l_key (GDSwtPointer/jm_hiddenCursor_2 this l_display @l_shell))))
                (if (not (JR/eq (JR/invoke @l_shell :jm_getCursor_0) (JR/invoke @l_shell :jm_getData_1 @l_key)))
                    (do
                    (JR/invoke @l_shell :jm_setData_2 (str (JR/s @l_key) (JR/s ".original")) (JR/invoke @l_shell :jm_getCursor_0))
                    (JR/invoke @l_shell :jm_setCursor_1 (JR/invoke @l_shell :jm_getData_1 @l_key))))))))))
(JR/signature 'GDSwtPointer :jm_updateShells_2 "Lorg/eclipse/swt/widgets/Display;Z" 'jm_updateShells_2)

    
(defn jm_hiddenCursor_2 [this p_display p_shell]
  (let [ l_display p_display l_shell p_shell l_image (volatile! nil) l_hidden (volatile! nil)]
        (vreset! l_image (ImageData/jnew_4 16 16 24 (PaletteData/jnew_3 (unchecked-int 0xff0000) (unchecked-int 0xff00) (unchecked-int 0xff))))
        (JR/fset @l_image :alphaData (JR/anew "BYTE" 1 256))
        (vreset! l_hidden (Cursor/jnew_4 l_display @l_image 0 0))
        (JR/invoke l_shell :jm_addListener_2 (JR/sget 'SWT "Dispose") (let [ jthis (JR/anon 'Listener this {
            :jm_handleEvent_1 (fn [jthis p_event] (let [ l_event p_event]
                (JR/invoke @l_hidden :jm_dispose_0)))} [])] jthis))
        @l_hidden))
(JR/signature 'GDSwtPointer :jm_hiddenCursor_2 "Lorg/eclipse/swt/widgets/Display;Lorg/eclipse/swt/widgets/Shell;" 'jm_hiddenCursor_2)



