# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDTextInputFocus/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jm_getInstance" args))
(defn- GDTextInputFocus/jstatic_KEY_BACKSPACE [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_BACKSPACE" args))
(defn- GDTextInputFocus/jstatic_KEY_DELETE [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_DELETE" args))
(defn- GDTextInputFocus/jstatic_KEY_LEFT [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_LEFT" args))
(defn- GDTextInputFocus/jstatic_KEY_RIGHT [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_RIGHT" args))
(defn- GDTextInputFocus/jstatic_KEY_HOME [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_HOME" args))
(defn- GDTextInputFocus/jstatic_KEY_END [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_END" args))
(defn- GDTextInputFocus/jstatic_KEY_ENTER [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_ENTER" args))
(defn- GDTextInputFocus/jstatic_KEY_NONE [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_NONE" args))
(defn- GDTextInputFocus/jstatic_KEY_ESCAPE [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDTextInputFocus" "jstatic_KEY_ESCAPE" args))
(import ../../../../org/allbinary/game/layout/GDClipboard :as GDClipboard)
(defn- SWT/jstatic_KeyDown [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_KeyDown" args))
(defn- SWT/jstatic_None [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_None" args))
(defn- SWT/jstatic_MODIFIER_MASK [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_MODIFIER_MASK" args))
(defn- SWT/jstatic_INSERT [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_INSERT" args))
(defn- SWT/jstatic_MOD1 [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_MOD1" args))
(defn- SWT/jstatic_SHIFT [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_SHIFT" args))
(defn- SWT/jstatic_BS [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_BS" args))
(defn- SWT/jstatic_DEL [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_DEL" args))
(defn- SWT/jstatic_ARROW_LEFT [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_ARROW_LEFT" args))
(defn- SWT/jstatic_ARROW_RIGHT [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_ARROW_RIGHT" args))
(defn- SWT/jstatic_HOME [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_HOME" args))
(defn- SWT/jstatic_END [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_END" args))
(defn- SWT/jstatic_CR [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_CR" args))
(defn- SWT/jstatic_KEYPAD_CR [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_KEYPAD_CR" args))
(defn- SWT/jstatic_ESC [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_ESC" args))
(defn- Clipboard/jnew_1 [& args] (JR/call jfile "../../../../org/eclipse/swt/dnd/Clipboard" "jnew_1" args))
(defn- TextTransfer/jm_getInstance [& args] (JR/call jfile "../../../../org/eclipse/swt/dnd/TextTransfer" "jm_getInstance" args))
(defn- Display/jm_getDefault [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Display" "jm_getDefault" args))
(defn- Listener/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Listener" "jnew_0" args))
(import ../../../../java/lang/Runnable :as Runnable)

# Java class GDSwtClipboard
(var jproto nil)
(var jnew_0 nil)
(var jm_watchPaste nil)
(var jm_watch nil)
(var jm_isTaken nil)
(var jm_key nil)
(var jm_copy nil)
(var jm_paste nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtClipboard" :jname "org.allbinary.game.init.GDSwtClipboard" :f_isWatching false} jproto))
    (JR/initReceiver this GDClipboard/jproto GDClipboard/jnew_0)
    
    this))

    
(set jm_watchPaste (fn jm_watchPaste [this]
    (label jreturn
        (var _display (Display/jm_getDefault))
        (if (JR/invoke _display :jm_isDisposed)
            (do
            (return jreturn)))
        (JR/invoke _display :jm_asyncExec (let [janonymousThis (Runnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (JR/invoke this :jm_watch _display))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)))))
    
(set jm_watch (fn jm_watch [this _display]
    (label jreturn
        (if (or (this :f_isWatching) (JR/invoke _display :jm_isDisposed))
            (do
            (return jreturn)))
        (set (this :f_isWatching) true)
        (JR/invoke _display :jm_addFilter (SWT/jstatic_KeyDown) (let [janonymousThis (Listener/jnew_0)] (put janonymousThis :jm_handleEvent_1 (fn [janonymousThis _event]
                (if (jm_isTaken _display _event)
                    (do
                    (set (_event :f_type) (SWT/jstatic_None))
                    (set (_event :f_doit) false))))) (put janonymousThis :jm_handleEvent (get janonymousThis :jm_handleEvent_1)) janonymousThis)))))
    
(set jm_isTaken (fn jm_isTaken [_display _event]
        (var _keys (JR/bitAnd (_event :f_stateMask) (SWT/jstatic_MODIFIER_MASK)))
        (var _isControl (or (= _keys (SWT/jstatic_MOD1)) (= _keys (JR/bitOr (SWT/jstatic_MOD1) (SWT/jstatic_SHIFT)))))
        (if (or (and (= _keys (SWT/jstatic_MOD1)) (= (_event :f_keyCode) (get "v" 0))) (and (= _keys (SWT/jstatic_SHIFT)) (= (_event :f_keyCode) (SWT/jstatic_INSERT))))
            (do
            (break (jm_paste _display))))
        (if (and (= _keys (SWT/jstatic_MOD1)) (or (= (_event :f_keyCode) (get "c" 0)) (= (_event :f_keyCode) (get "x" 0))))
            (do
            (var _text (JR/invoke (GDTextInputFocus/jm_getInstance) :jm_copy (= (_event :f_keyCode) (get "x" 0))))
            (if (> (length _text) 0)
                (do
                (jm_copy _display _text)
                (break true)))))
        (var _typed (if (and (and _isControl (> (_event :f_keyCode) 31)) (< (_event :f_keyCode) 127)) (JR/char16 (_event :f_keyCode)) (_event :f_character)))
        (break (JR/invoke (GDTextInputFocus/jm_getInstance) :jm_key (jm_key (_event :f_keyCode)) (if (or (< _typed 32) (= _typed 127)) (JR/char16 0) _typed) (not= (JR/bitAnd _keys (SWT/jstatic_SHIFT)) 0) _isControl))))
    
(set jm_key (fn jm_key [_code]
        (if (= _code (SWT/jstatic_BS))
            (do
            (break (GDTextInputFocus/jstatic_KEY_BACKSPACE))))
        (if (= _code (SWT/jstatic_DEL))
            (do
            (break (GDTextInputFocus/jstatic_KEY_DELETE))))
        (if (= _code (SWT/jstatic_ARROW_LEFT))
            (do
            (break (GDTextInputFocus/jstatic_KEY_LEFT))))
        (if (= _code (SWT/jstatic_ARROW_RIGHT))
            (do
            (break (GDTextInputFocus/jstatic_KEY_RIGHT))))
        (if (= _code (SWT/jstatic_HOME))
            (do
            (break (GDTextInputFocus/jstatic_KEY_HOME))))
        (if (= _code (SWT/jstatic_END))
            (do
            (break (GDTextInputFocus/jstatic_KEY_END))))
        (if (or (= _code (SWT/jstatic_CR)) (= _code (SWT/jstatic_KEYPAD_CR)))
            (do
            (break (GDTextInputFocus/jstatic_KEY_ENTER))))
        (break (if (= _code (SWT/jstatic_ESC)) (GDTextInputFocus/jstatic_KEY_ESCAPE) (GDTextInputFocus/jstatic_KEY_NONE)))))
    
(set jm_copy (fn jm_copy [_display _text]
        (var _clipboard (Clipboard/jnew_1 _display))
        (defer (do
            (JR/invoke _clipboard :jm_dispose))
            (try
            (do
            (JR/invoke _clipboard :jm_setContents @[_text] @[(TextTransfer/jm_getInstance)]))
            ([jerror jfiber] (propagate jerror jfiber))))))
    
(set jm_paste (fn jm_paste [_display]
    (label jreturn
        (var _clipboard (Clipboard/jnew_1 _display))
        (defer (do
            (JR/invoke _clipboard :jm_dispose))
            (try
            (do
            (var _text (JR/invoke _clipboard :jm_getContents (TextTransfer/jm_getInstance)))
            (return jreturn (JR/invoke (GDTextInputFocus/jm_getInstance) :jm_paste (if (nil? _text) "" (JR/toString _text)))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto (table/setproto @{:java-type "GDSwtClipboard" :java-interfaces [] :jm_watchPaste jm_watchPaste :jm_watchPaste_0 jm_watchPaste :jm_watch jm_watch :types_jm_watch_1 ["Any" "Display" ]  :jm_watch_1 jm_watch} GDClipboard/jproto))


