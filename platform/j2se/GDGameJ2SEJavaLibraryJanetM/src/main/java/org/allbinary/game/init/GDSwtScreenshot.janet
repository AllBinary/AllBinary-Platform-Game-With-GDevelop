# Generated Code Do Not Modify
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/nio/file/Files :as Files)
(import ../../../../java/nio/file/Path :as Path)
(import ../../../../java/nio/file/Paths :as Paths)
(import ../../../../org/allbinary/game/layout/GDScreenshot :as GDScreenshot)
(defn- SWT/jstatic_IMAGE_PNG [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_IMAGE_PNG" args))
(defn- ImageLoader/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/ImageLoader" "jnew_0" args))
(defn- Display/jm_getDefault [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Display" "jm_getDefault" args))
(defn- DeviceFactory/jm_getDevice [& args] (JR/call jfile "../../../../org/microemu/device/DeviceFactory" "jm_getDevice" args))
(import ../../../../java/lang/Runnable :as Runnable)

# Java class GDSwtScreenshot
(var jproto nil)
(var jnew_0 nil)
(var jm_save nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSwtScreenshot" :jname "org.allbinary.game.init.GDSwtScreenshot"} jproto))
    (JR/initReceiver this GDScreenshot/jproto GDScreenshot/jnew_0)
    this))

    
(set jm_save (fn jm_save [this _filename]
        (var _target (JR/invoke (JR/invoke (Paths/jm_get _filename) :jm_toAbsolutePath) :jm_normalize))
        (var _display (Display/jm_getDefault))
        (var _loader (ImageLoader/jnew_0))
        (JR/invoke _display :jm_syncExec (let [janonymousThis (Runnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (var _device (JR/invoke (DeviceFactory/jm_getDevice) :jm_getDeviceDisplay))
                (var _frame (JR/invoke _device :jm_getDisplayImage))
                (if (or (nil? _frame) (JR/invoke (_frame :f_image) :jm_isDisposed))
                    (do
                    (error (JR/newException "IllegalStateException" "No game frame available"))))
                (set (_loader :f_data) @[(JR/invoke (_frame :f_image) :jm_getImageData)]))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis))
        (Files/jm_createDirectories (JR/invoke _target :jm_getParent))
        (JR/invoke _loader :jm_save (JR/invoke _target :jm_toString) (SWT/jstatic_IMAGE_PNG))))

(set jproto (table/setproto @{:java-type "GDSwtScreenshot" :java-interfaces [] :jm_save jm_save :types_jm_save_1 ["Any" "String" ]  :jm_save_1 jm_save} GDScreenshot/jproto))


