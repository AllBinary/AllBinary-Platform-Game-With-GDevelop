# The desktop module set keeps a larger live heap than the default Janet interval: a full collection marks the whole
# heap (the module image too), so collect after 128 MB of new allocations instead of 32 MB.
(gcsetinterval (max (gcinterval) (* 128 1024 1024)))
# Precompiled modules (allbinary_modules.jimage, made at package time by allbinary_image_build.janet): the image keys
# are canonical paths, so this file is the canonical current file before any module is imported.
(import ./allbinary_image)
(setdyn :current-file (allbinary_image/canonical-file (dyn :current-file)))
(allbinary_image/load (string/slice (dyn :current-file) 0 (- (length (dyn :current-file)) (length "/run.janet"))))
(import ./allbinary_swt_fast)
(import ./org/microemu/app/BareMain)
(defn main [& args]
  # GDI+ image decode for SwtDeviceComponent.createImage (ALLBINARY_JANET_NO_FAST_IMAGES=1 turns it off)
  (allbinary_swt_fast/install)
  (BareMain/jm_main2_7 @[] "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 false false))
