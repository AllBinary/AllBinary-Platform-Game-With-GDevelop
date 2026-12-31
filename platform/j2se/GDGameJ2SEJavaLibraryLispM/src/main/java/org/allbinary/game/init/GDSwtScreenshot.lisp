;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSwtScreenshot (GDScreenshot)
  ())

(defun GDSwtScreenshot.jnew_0 ()
  (let ((this (make-instance 'GDSwtScreenshot)))
    (GDSwtScreenshot.jinit_0 this)
    this))

(defun GDSwtScreenshot.jinit_0 (this)
  (JR.superInit "GDScreenshot" 0 this)
  this)

    
(unless (fboundp 'jm_save_1) (defgeneric jm_save_1 (this p1)))
(defmethod jm_save_1 ((this GDSwtScreenshot) _filename)
  (declare (ignorable this _filename))
  (let (_target _display _loader _device _frame)
  (declare (ignorable _target _display _loader _device _frame))
    (block jreturn
        (setf _target (jm_normalize_0 (jm_toAbsolutePath_0 (Paths.jm_get_1 _filename))))
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (setf _loader (ImageLoader.jnew_0))
        (jm_syncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let (_device _frame)
  (declare (ignorable _device _frame))
    (block jreturn
                (setf _device (jm_getDeviceDisplay_0 (DeviceFactory.jm_getDevice_0)))
                (setf _frame (jm_getDisplayImage_0 _device))
                (if (or (null _frame) (jm_isDisposed_0 (slot-value _frame 'f_image)))
                    (progn
                    (JR.throw (JR.newException "IllegalStateException" "No game frame available"))))
                (setf (slot-value _loader 'f_data) (vector (jm_getImageData_0 (slot-value _frame 'f_image))))))))) (JR.superInit "Runnable" 0 janon ) janon))
        (Files.jm_createDirectories_1 (jm_getParent_0 _target))
        (jm_save_2 _loader (jm_toString_0 _target) (SWT.jstatic_IMAGE_PNG)))))
(JR.inheritStatics "GDSwtScreenshot" "GDScreenshot")


(JR.classPackage "GDSwtScreenshot" "org.allbinary.game.init")

(defclass JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

