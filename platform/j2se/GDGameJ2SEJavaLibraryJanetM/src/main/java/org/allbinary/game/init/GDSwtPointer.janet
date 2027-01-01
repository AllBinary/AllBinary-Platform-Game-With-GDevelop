# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/layout/GDPointer :as GDPointer)
(defn- SWT/jstatic_MouseDown [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_MouseDown" args))
(defn- SWT/jstatic_Dispose [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_Dispose" args))
(defn- Cursor/jnew_4 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/Cursor" "jnew_4" args))
(defn- ImageData/jnew_4 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/ImageData" "jnew_4" args))
(defn- PaletteData/jnew_3 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/PaletteData" "jnew_3" args))
(defn- Display/jm_getDefault [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Display" "jm_getDefault" args))
(defn- Listener/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Listener" "jnew_0" args))
(import ../../../../java/lang/Runnable :as Runnable)

# Java class GDSwtPointer
(var jproto nil)
(var jnew_0 nil)
(var jm_watchButtons nil)
(var jm_track nil)
(var jm_updateCursor nil)
(var jm_updateShells nil)
(var jm_hiddenCursor nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtPointer" :jname "org.allbinary.game.init.GDSwtPointer" :f_tracking false} jproto))
    (JR/initReceiver this GDPointer/jproto GDPointer/jnew_0)
    
    this))

    
(set jm_watchButtons (fn jm_watchButtons [this]
    (label jreturn
        (var _display (Display/jm_getDefault))
        (if (JR/invoke _display :jm_isDisposed)
            (do
            (return jreturn)))
        (JR/invoke _display :jm_asyncExec (let [janonymousThis (Runnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (JR/invoke this :jm_track _display))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)))))
    
(set jm_track (fn jm_track [this _display]
    (label jreturn
        (if (or (this :f_tracking) (JR/invoke _display :jm_isDisposed))
            (do
            (return jreturn)))
        (set (this :f_tracking) true)
        (JR/invoke _display :jm_addFilter (SWT/jstatic_MouseDown) (let [janonymousThis (Listener/jnew_0)] (put janonymousThis :jm_handleEvent_1 (fn [janonymousThis _event]
                (JR/invoke this :jm_recordButton (_event :f_button)))) (put janonymousThis :jm_handleEvent (get janonymousThis :jm_handleEvent_1)) janonymousThis)))))
    
(set jm_updateCursor (fn jm_updateCursor [this _show]
    (label jreturn
        (var _display (Display/jm_getDefault))
        (if (JR/invoke _display :jm_isDisposed)
            (do
            (return jreturn)))
        (JR/invoke _display :jm_asyncExec (let [janonymousThis (Runnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (JR/invoke this :jm_updateShells _display _show))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)))))
    
(set jm_updateShells (fn jm_updateShells [this _display _show]
        (var _key (JR/invoke (JR/classForName "org.allbinary.game.init.GDSwtPointer") :jm_getName))
        (do (def jeach (JR/iterableValues (JR/invoke _display :jm_getShells))) (var jindex 0)
            (while (< jindex (length jeach)) (var _shell (jeach jindex)) (++ jindex)
                (while true
            (if (or (JR/invoke _shell :jm_isDisposed) (not (nil? (JR/invoke _shell :jm_getParent))))
                (do
                (break)))
            (if _show
                (do
                (if (JR/instanceOf (JR/invoke _shell :jm_getData _key) "Cursor")
                    (do
                    (JR/invoke _shell :jm_setCursor (JR/invoke _shell :jm_getData (string (JR/str _key) ".original"))))))
                (do
                (if (not (JR/instanceOf (JR/invoke _shell :jm_getData _key) "Cursor"))
                    (do
                    (JR/invoke _shell :jm_setData _key (JR/invoke this :jm_hiddenCursor _display _shell))))
                (if (not= (JR/invoke _shell :jm_getCursor) (JR/invoke _shell :jm_getData _key))
                    (do
                    (JR/invoke _shell :jm_setData (string (JR/str _key) ".original") (JR/invoke _shell :jm_getCursor))
                    (JR/invoke _shell :jm_setCursor (JR/invoke _shell :jm_getData _key)))))) (break))))))
    
(set jm_hiddenCursor (fn jm_hiddenCursor [this _display _shell]
        (var _image (ImageData/jnew_4 16 16 24 (PaletteData/jnew_3 0xff0000 0xff00 0xff)))
        (set (_image :f_alphaData) (JR/tagArray "B" (array/new-filled 256 0)))
        (var _hidden (Cursor/jnew_4 _display _image 0 0))
        (JR/invoke _shell :jm_addListener (SWT/jstatic_Dispose) (let [janonymousThis (Listener/jnew_0)] (put janonymousThis :jm_handleEvent_1 (fn [janonymousThis _event]
                (JR/invoke _hidden :jm_dispose))) (put janonymousThis :jm_handleEvent (get janonymousThis :jm_handleEvent_1)) janonymousThis))
        _hidden))

(set jproto (table/setproto @{:java-type "GDSwtPointer" :java-interfaces [] :jm_watchButtons jm_watchButtons :jm_watchButtons_0 jm_watchButtons :jm_track jm_track :types_jm_track_1 ["Any" "Display" ]  :jm_track_1 jm_track :jm_updateCursor jm_updateCursor :jm_updateCursor_1 jm_updateCursor :jm_updateShells jm_updateShells :types_jm_updateShells_2 ["Any" "Display" "BOOLEAN" ]  :jm_updateShells_2 jm_updateShells :jm_hiddenCursor jm_hiddenCursor :types_jm_hiddenCursor_2 ["Any" "Display" "Shell" ]  :jm_hiddenCursor_2 jm_hiddenCursor} GDPointer/jproto))


