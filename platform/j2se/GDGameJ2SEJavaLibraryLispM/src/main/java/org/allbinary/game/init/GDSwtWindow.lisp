;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSwtWindow (GDWindow)
  ((f_isWatching :initform nil)))

(defun GDSwtWindow.jnew_0 ()
  (let ((this (make-instance 'GDSwtWindow)))
    (GDSwtWindow.jinit_0 this)
    this))

(defun GDSwtWindow.jinit_0 (this)
  (JR.superInit "GDWindow" 0 this)
    
  this)

    
(unless (fboundp 'jm_watchClose_0) (defgeneric jm_watchClose_0 (this)))
(defmethod jm_watchClose_0 ((this GDSwtWindow))
  (declare (ignorable this))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (jm_asyncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtWindow_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (jm_watch_1 (JR.enclosing this 'GDSwtWindow) _display)))))) (JR.superInit "Runnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_watch_1) (defgeneric jm_watch_1 (this p1)))
(defmethod jm_watch_1 ((this GDSwtWindow) _display)
  (declare (ignorable this _display))
  (let (_shell)
  (declare (ignorable _shell))
    (block jreturn
        (if (or (JR.lexicalField this 'f_isWatching) (jm_isDisposed_0 _display))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_isWatching) t)
        (jm_addFilter_2 _display (SWT.jstatic_Close) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtWindow_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _event) (declare (ignorable janonSelf _event)) 
  (let (_shell)
  (declare (ignorable _shell))
    (block jreturn
                (if (not (typep (slot-value _event 'f_widget) 'Shell))
                    (progn
                    (return-from jreturn)))
                (setf _shell (slot-value _event 'f_widget))
                (if (or (not (null (jm_getParent_0 _shell))) (jm_mayClose_0 (GDProjectEditor.jm_getInstance_0)))
                    (progn
                    (return-from jreturn)))
                (setf (slot-value _event 'f_doit) nil)
                (setf (slot-value _event 'f_type) (SWT.jstatic_None))
                (if (jm_getMinimized_0 _shell)
                    (progn
                    (jm_setMinimized_1 _shell nil)))
                (jm_setActive_0 _shell)))))) (JR.superInit "Listener" 0 janon ) janon)))))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDSwtWindow))
  (declare (ignorable this))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (jm_asyncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtWindow_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (GDSwtWindow.jm_closeShells_1 _display)))))) (JR.superInit "Runnable" 0 janon ) janon)))))

    
(defun GDSwtWindow.jm_closeShells_1 (_display)
  (declare (ignorable _display))
  (let (_shells _index)
  (declare (ignorable _shells _index))
    (block jreturn
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (setf _shells (jm_getShells_0 _display))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (length _shells)) do
                (block jcontinue
            (if (and (not (jm_isDisposed_0 (aref _shells _index))) (null (jm_getParent_0 (aref _shells _index))))
                (progn
                (jm_dispose_0 (aref _shells _index)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GDSwtWindow" "GDWindow")


(JR.classPackage "GDSwtWindow" "org.allbinary.game.init")

(defclass JAnonymous_org_allbinary_game_init_GDSwtWindow_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtWindow_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_init_GDSwtWindow_2 (Listener) ((jcallbacks :initform #())))
(JR.defmethod jm_handleEvent_1 ((this JAnonymous_org_allbinary_game_init_GDSwtWindow_2) _event) (funcall (aref (slot-value this 'jcallbacks) 0) this _event))

(defclass JAnonymous_org_allbinary_game_init_GDSwtWindow_3 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtWindow_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

