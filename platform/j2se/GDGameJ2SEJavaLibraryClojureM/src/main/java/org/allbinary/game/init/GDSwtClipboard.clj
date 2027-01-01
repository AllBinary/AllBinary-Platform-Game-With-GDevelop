;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(ns GDSwtClipboard)

(JR/register 'GDSwtClipboard 'GDClipboard '[])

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
  (GDClipboard/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtClipboard)] (jinit_0 o) o))

    
(defn jm_watchPaste_0 [this]
  (let [ l_display (volatile! nil)](JR/method
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (if (JR/invoke @l_display :jm_isDisposed_0)
            (do
            (JR/jreturn)))
        (JR/invoke @l_display :jm_asyncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let []
                (JR/invoke (JR/enclosing jthis 'GDSwtClipboard) :jm_watch_1 @l_display)))} [])] jthis)))))

    
(defn jm_watch_1 [this p_display]
  (let [ l_display p_display](JR/method
        (if (or (JR/fget this :isWatching) (JR/invoke l_display :jm_isDisposed_0))
            (do
            (JR/jreturn)))
        (JR/fset this :isWatching true)
        (JR/invoke l_display :jm_addFilter_2 (JR/sget 'SWT "KeyDown") (let [ jthis (JR/anon 'Listener this {
            :jm_handleEvent_1 (fn [jthis p_event] (let [ l_event p_event]
                (if (GDSwtClipboard/jm_isTaken_2 l_display l_event)
                    (do
                    (JR/fset l_event :type (JR/sget 'SWT "None"))
                    (JR/fset l_event :doit false)))))} [])] jthis)))))
(JR/signature 'GDSwtClipboard :jm_watch_1 "Lorg/eclipse/swt/widgets/Display;" 'jm_watch_1)

    
(defn jm_isTaken_2 [p_display p_event]
  (let [this nil l_display p_display l_event p_event l_keys (volatile! nil) l_isControl (volatile! nil) l_text (volatile! nil) l_typed (volatile! nil)](JR/method
        (vreset! l_keys (bit-and (JR/fget l_event :stateMask) (JR/sget 'SWT "MODIFIER_MASK")))
        (vreset! l_isControl (or (== @l_keys (JR/sget 'SWT "MOD1")) (== @l_keys (bit-or (JR/sget 'SWT "MOD1") (JR/sget 'SWT "SHIFT")))))
        (if (or (and (== @l_keys (JR/sget 'SWT "MOD1")) (== (JR/fget l_event :keyCode) (JR/c2i \v))) (and (== @l_keys (JR/sget 'SWT "SHIFT")) (== (JR/fget l_event :keyCode) (JR/sget 'SWT "INSERT"))))
            (do
            (JR/jreturn (GDSwtClipboard/jm_paste_1 l_display))))
        (if (and (== @l_keys (JR/sget 'SWT "MOD1")) (or (== (JR/fget l_event :keyCode) (JR/c2i \c)) (== (JR/fget l_event :keyCode) (JR/c2i \x))))
            (do
            (vreset! l_text (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_copy_1 (== (JR/fget l_event :keyCode) (JR/c2i \x))))
            (if (> (JR/slength @l_text) 0)
                (do
                (GDSwtClipboard/jm_copy_2 l_display @l_text)
                (JR/jreturn true)))))
        (vreset! l_typed (if (and (and @l_isControl (> (JR/fget l_event :keyCode) 31)) (< (JR/fget l_event :keyCode) 127)) (JR/i2c (JR/fget l_event :keyCode)) (JR/fget l_event :character)))
        (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_key_4 (GDSwtClipboard/jm_key_1 (JR/fget l_event :keyCode)) (if (or (< (JR/c2i @l_typed) 32) (== (JR/c2i @l_typed) 127)) (JR/i2c 0) @l_typed) (not (== (bit-and @l_keys (JR/sget 'SWT "SHIFT")) 0)) @l_isControl))))

    
(defn jm_key_1 [p_code]
  (let [this nil l_code p_code](JR/method
        (if (== l_code (JR/c2i (JR/sget 'SWT "BS")))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_BACKSPACE"))))
        (if (== l_code (JR/c2i (JR/sget 'SWT "DEL")))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_DELETE"))))
        (if (== l_code (JR/sget 'SWT "ARROW_LEFT"))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_LEFT"))))
        (if (== l_code (JR/sget 'SWT "ARROW_RIGHT"))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_RIGHT"))))
        (if (== l_code (JR/sget 'SWT "HOME"))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_HOME"))))
        (if (JR/eq l_code (JR/sget 'SWT "END"))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_END"))))
        (if (or (== l_code (JR/c2i (JR/sget 'SWT "CR"))) (== l_code (JR/sget 'SWT "KEYPAD_CR")))
            (do
            (JR/jreturn (JR/sget 'GDTextInputFocus "KEY_ENTER"))))
        (if (== l_code (JR/c2i (JR/sget 'SWT "ESC"))) (JR/sget 'GDTextInputFocus "KEY_ESCAPE") (JR/sget 'GDTextInputFocus "KEY_NONE")))))

    
(defn jm_copy_2 [p_display p_text]
  (let [this nil l_display p_display l_text p_text l_clipboard (volatile! nil)]
        (vreset! l_clipboard (Clipboard/jnew_1 l_display))
        (try (do
            (JR/invoke @l_clipboard :jm_setContents_2 (JR/afrom "Object" 1 [l_text]) (JR/afrom "Object" 1 [(JR/scall 'TextTransfer :jm_getInstance_0)])))
            (finally
            (JR/invoke @l_clipboard :jm_dispose_0)))))

    
(defn jm_paste_1 [p_display]
  (let [this nil l_display p_display l_clipboard (volatile! nil) l_text (volatile! nil)](JR/method
        (vreset! l_clipboard (Clipboard/jnew_1 l_display))
        (try (do
            (vreset! l_text (JR/invoke @l_clipboard :jm_getContents_1 (JR/scall 'TextTransfer :jm_getInstance_0)))
            (JR/jreturn (JR/invoke (JR/scall 'GDTextInputFocus :jm_getInstance_0) :jm_paste_1 (if (nil? @l_text) "" (JR/to-string-of @l_text)))))
            (finally
            (JR/invoke @l_clipboard :jm_dispose_0))))))



