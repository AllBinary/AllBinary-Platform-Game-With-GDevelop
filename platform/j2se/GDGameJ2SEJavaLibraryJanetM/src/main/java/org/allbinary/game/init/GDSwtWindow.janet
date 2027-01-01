# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectEditor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDProjectEditor" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layout/GDWindow :as GDWindow)
(defn- SWT/jstatic_Close [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_Close" args))
(defn- SWT/jstatic_None [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_None" args))
(defn- Display/jm_getDefault [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Display" "jm_getDefault" args))
(defn- Listener/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Listener" "jnew_0" args))
(import ../../../../java/lang/Runnable :as Runnable)

# Java class GDSwtWindow
(var jproto nil)
(var jnew_0 nil)
(var jm_watchClose nil)
(var jm_watch nil)
(var jm_close nil)
(var jm_closeShells nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtWindow" :jname "org.allbinary.game.init.GDSwtWindow" :f_isWatching false} jproto))
    (JR/initReceiver this GDWindow/jproto GDWindow/jnew_0)
    
    this))

    
(set jm_watchClose (fn jm_watchClose [this]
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
        (JR/invoke _display :jm_addFilter (SWT/jstatic_Close) (let [janonymousThis (Listener/jnew_0)] (put janonymousThis :jm_handleEvent_1 (fn [janonymousThis _event]
    (label jreturn
                (if (not (JR/instanceOf (_event :f_widget) "Shell"))
                    (do
                    (return jreturn)))
                (var _shell (_event :f_widget))
                (if (or (not (nil? (JR/invoke _shell :jm_getParent))) (JR/invoke (GDProjectEditor/jm_getInstance) :jm_mayClose))
                    (do
                    (return jreturn)))
                (set (_event :f_doit) false)
                (set (_event :f_type) (SWT/jstatic_None))
                (if (JR/invoke _shell :jm_getMinimized)
                    (do
                    (JR/invoke _shell :jm_setMinimized false)))
                (JR/invoke _shell :jm_setActive)))) (put janonymousThis :jm_handleEvent (get janonymousThis :jm_handleEvent_1)) janonymousThis)))))
    
(set jm_close (fn jm_close [this]
    (label jreturn
        (var _display (Display/jm_getDefault))
        (if (JR/invoke _display :jm_isDisposed)
            (do
            (return jreturn)))
        (JR/invoke _display :jm_asyncExec (let [janonymousThis (Runnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (jm_closeShells _display))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)))))
    
(set jm_closeShells (fn jm_closeShells [_display]
    (label jreturn
        (if (JR/invoke _display :jm_isDisposed)
            (do
            (return jreturn)))
        (var _shells (JR/invoke _display :jm_getShells))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (length _shells))
                (do
            (if (and (not (JR/invoke (_shells _index) :jm_isDisposed)) (nil? (JR/invoke (_shells _index) :jm_getParent)))
                (do
                (JR/invoke (_shells _index) :jm_dispose))))
                (do (set _index (JR/i32 (+ _index 1)))))))))

(set jproto (table/setproto @{:java-type "GDSwtWindow" :java-interfaces [] :jm_watchClose jm_watchClose :jm_watchClose_0 jm_watchClose :jm_watch jm_watch :types_jm_watch_1 ["Any" "Display" ]  :jm_watch_1 jm_watch :jm_close jm_close :jm_close_0 jm_close} GDWindow/jproto))


