;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSwtPointer (GDPointer)
  ((f_tracking :initform nil)))

(defun GDSwtPointer.jnew_0 ()
  (let ((this (make-instance 'GDSwtPointer)))
    (GDSwtPointer.jinit_0 this)
    this))

(defun GDSwtPointer.jinit_0 (this)
  (JR.superInit "GDPointer" 0 this)
    
  this)

    
(unless (fboundp 'jm_watchButtons_0) (defgeneric jm_watchButtons_0 (this)))
(defmethod jm_watchButtons_0 ((this GDSwtPointer))
  (declare (ignorable this))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (jm_asyncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtPointer_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (jm_track_1 (JR.enclosing this 'GDSwtPointer) _display)))))) (JR.superInit "Runnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_track_1) (defgeneric jm_track_1 (this p1)))
(defmethod jm_track_1 ((this GDSwtPointer) _display)
  (declare (ignorable this _display))
  (let ()
    (block jreturn
        (if (or (JR.lexicalField this 'f_tracking) (jm_isDisposed_0 _display))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_tracking) t)
        (jm_addFilter_2 _display (SWT.jstatic_MouseDown) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtPointer_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _event) (declare (ignorable janonSelf _event)) 
  (let ()
    (block jreturn
                (jm_recordButton_1 (JR.enclosing this 'GDSwtPointer) (slot-value _event 'f_button))))))) (JR.superInit "Listener" 0 janon ) janon)))))

    
(unless (fboundp 'jm_updateCursor_1) (defgeneric jm_updateCursor_1 (this p1)))
(defmethod jm_updateCursor_1 ((this GDSwtPointer) _show)
  (declare (ignorable this _show))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (jm_asyncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtPointer_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (jm_updateShells_2 (JR.enclosing this 'GDSwtPointer) _display _show)))))) (JR.superInit "Runnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_updateShells_2) (defgeneric jm_updateShells_2 (this p1 p2)))
(defmethod jm_updateShells_2 ((this GDSwtPointer) _display _show)
  (declare (ignorable this _display _show))
  (let (_key _shell)
  (declare (ignorable _key _shell))
    (block jreturn
        (setf _key (jm_getName_0 "GDSwtPointer"))
        (let* ((jitems (jm_getShells_0 _display)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_shell (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (jm_isDisposed_0 _shell) (not (null (jm_getParent_0 _shell))))
                (progn
                (return-from jcontinue)))
            (if _show
                (progn
                (if (typep (jm_getData_1 _shell _key) 'Cursor)
                    (progn
                    (jm_setCursor_1 _shell (jm_getData_1 _shell (JR.concat _key ".original"))))))
                (progn
                (if (not (typep (jm_getData_1 _shell _key) 'Cursor))
                    (progn
                    (jm_setData_2 _shell _key (jm_hiddenCursor_2 this _display _shell))))
                (if (not (eq (jm_getCursor_0 _shell) (jm_getData_1 _shell _key)))
                    (progn
                    (jm_setData_2 _shell (JR.concat _key ".original") (jm_getCursor_0 _shell))
                    (jm_setCursor_1 _shell (jm_getData_1 _shell _key))))))))))))))

    
(unless (fboundp 'jm_hiddenCursor_2) (defgeneric jm_hiddenCursor_2 (this p1 p2)))
(defmethod jm_hiddenCursor_2 ((this GDSwtPointer) _display _shell)
  (declare (ignorable this _display _shell))
  (let (_image _hidden)
  (declare (ignorable _image _hidden))
    (block jreturn
        (setf _image (EclipseImageData.jnew_4 16 16 24 (PaletteData.jnew_3 #xff0000 #xff00 #xff)))
        (setf (slot-value _image 'f_alphaData) (JR.tagArray "B" (JR.newArray 0 256)))
        (setf _hidden (Cursor.jnew_4 _display _image 0 0))
        (jm_addListener_2 _shell (SWT.jstatic_Dispose) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtPointer_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _event) (declare (ignorable janonSelf _event)) 
  (let ()
    (block jreturn
                (jm_dispose_0 _hidden)))))) (JR.superInit "Listener" 0 janon ) janon))
        (return-from jreturn _hidden))))
(JR.inheritStatics "GDSwtPointer" "GDPointer")


(JR.classPackage "GDSwtPointer" "org.allbinary.game.init")

(defclass JAnonymous_org_allbinary_game_init_GDSwtPointer_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtPointer_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_init_GDSwtPointer_2 (Listener) ((jcallbacks :initform #())))
(JR.defmethod jm_handleEvent_1 ((this JAnonymous_org_allbinary_game_init_GDSwtPointer_2) _event) (funcall (aref (slot-value this 'jcallbacks) 0) this _event))

(defclass JAnonymous_org_allbinary_game_init_GDSwtPointer_3 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtPointer_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_init_GDSwtPointer_4 (Listener) ((jcallbacks :initform #())))
(JR.defmethod jm_handleEvent_1 ((this JAnonymous_org_allbinary_game_init_GDSwtPointer_4) _event) (funcall (aref (slot-value this 'jcallbacks) 0) this _event))

