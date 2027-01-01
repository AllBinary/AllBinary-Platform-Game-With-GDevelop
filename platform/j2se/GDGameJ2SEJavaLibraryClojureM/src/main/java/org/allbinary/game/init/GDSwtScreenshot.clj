;; Generated Code Do Not Modify
;; package org.allbinary.game.init

(ns GDSwtScreenshot)

(JR/register 'GDSwtScreenshot 'GDScreenshot '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDScreenshot/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSwtScreenshot)] (jinit_0 o) o))

    
(defn jm_save_1 [this p_filename]
  (let [ l_filename p_filename l_target (volatile! nil) l_display (volatile! nil) l_loader (volatile! nil)]
        (vreset! l_target (JR/invoke (JR/invoke (java.nio.file.Paths/get l_filename) :jm_toAbsolutePath_0) :jm_normalize_0))
        (vreset! l_display (JR/scall 'Display :jm_getDefault_0))
        (vreset! l_loader (ImageLoader/jnew_0))
        (JR/invoke @l_display :jm_syncExec_1 (let [ jthis (JR/anon java.lang.Runnable this {
            :jm_run_0 (fn [jthis] (let [ l_device (volatile! nil) l_frame (volatile! nil)]
                (vreset! l_device (JR/invoke (JR/scall 'DeviceFactory :jm_getDevice_0) :jm_getDeviceDisplay_0))
                (vreset! l_frame (JR/invoke @l_device :jm_getDisplayImage_0))
                (if (or (nil? @l_frame) (JR/invoke (JR/fget @l_frame :image) :jm_isDisposed_0))
                    (do
                    (JR/jthrow (JR/jvm-new java.lang.IllegalStateException "No game frame available"))))
                (JR/fset @l_loader :data (JR/afrom "Object" 1 [(JR/invoke (JR/fget @l_frame :image) :jm_getImageData_0)]))))} [])] jthis))
        (java.nio.file.Files/createDirectories (JR/invoke @l_target :jm_getParent_0))
        (JR/invoke @l_loader :jm_save_2 (JR/to-string-of @l_target) (JR/sget 'SWT "IMAGE_PNG"))))
(JR/signature 'GDSwtScreenshot :jm_save_1 "Ljava/lang/String;" 'jm_save_1)



