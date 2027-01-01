;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSwtClipboard (GDClipboard)
  ((f_isWatching :initform nil)))

(defun GDSwtClipboard.jnew_0 ()
  (let ((this (make-instance 'GDSwtClipboard)))
    (GDSwtClipboard.jinit_0 this)
    this))

(defun GDSwtClipboard.jinit_0 (this)
  (JR.superInit "GDClipboard" 0 this)
    
  this)

    
(unless (fboundp 'jm_watchPaste_0) (defgeneric jm_watchPaste_0 (this)))
(defmethod jm_watchPaste_0 ((this GDSwtClipboard))
  (declare (ignorable this))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (EclipseDisplay.jm_getDefault_0))
        (if (jm_isDisposed_0 _display)
            (progn
            (return-from jreturn)))
        (jm_asyncExec_1 _display (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtClipboard_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (jm_watch_1 (JR.enclosing this 'GDSwtClipboard) _display)))))) (JR.superInit "Runnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_watch_1) (defgeneric jm_watch_1 (this p1)))
(defmethod jm_watch_1 ((this GDSwtClipboard) _display)
  (declare (ignorable this _display))
  (let ()
    (block jreturn
        (if (or (JR.lexicalField this 'f_isWatching) (jm_isDisposed_0 _display))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_isWatching) t)
        (jm_addFilter_2 _display (SWT.jstatic_KeyDown) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_init_GDSwtClipboard_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _event) (declare (ignorable janonSelf _event)) 
  (let ()
    (block jreturn
                (if (GDSwtClipboard.jm_isTaken_2 _display _event)
                    (progn
                    (setf (slot-value _event 'f_type) (SWT.jstatic_None))
                    (setf (slot-value _event 'f_doit) nil)))))))) (JR.superInit "Listener" 0 janon ) janon)))))

    
(defun GDSwtClipboard.jm_isTaken_2 (_display _event)
  (declare (ignorable _display _event))
  (let (_keys _isControl _text _typed)
  (declare (ignorable _keys _isControl _text _typed))
    (block jreturn
        (setf _keys (logand (slot-value _event 'f_stateMask) (SWT.jstatic_MODIFIER_MASK)))
        (setf _isControl (or (= _keys (SWT.jstatic_MOD1)) (= _keys (logior (SWT.jstatic_MOD1) (SWT.jstatic_SHIFT)))))
        (if (or (and (= _keys (SWT.jstatic_MOD1)) (= (slot-value _event 'f_keyCode) (char-code #\v))) (and (= _keys (SWT.jstatic_SHIFT)) (= (slot-value _event 'f_keyCode) (SWT.jstatic_INSERT))))
            (progn
            (return-from jreturn (GDSwtClipboard.jm_paste_1 _display))))
        (if (and (= _keys (SWT.jstatic_MOD1)) (or (= (slot-value _event 'f_keyCode) (char-code #\c)) (= (slot-value _event 'f_keyCode) (char-code #\x))))
            (progn
            (setf _text (jm_copy_1 (GDTextInputFocus.jm_getInstance_0) (= (slot-value _event 'f_keyCode) (char-code #\x))))
            (if (> (length _text) 0)
                (progn
                (GDSwtClipboard.jm_copy_2 _display _text)
                (return-from jreturn t)))))
        (setf _typed (if (and (and _isControl (> (slot-value _event 'f_keyCode) 31)) (< (slot-value _event 'f_keyCode) 127)) (JR.char16 (slot-value _event 'f_keyCode)) (slot-value _event 'f_character)))
        (return-from jreturn (jm_key_4 (GDTextInputFocus.jm_getInstance_0) (GDSwtClipboard.jm_key_1 (slot-value _event 'f_keyCode)) (if (or (< _typed 32) (= _typed 127)) (JR.char16 0) _typed) (/= (logand _keys (SWT.jstatic_SHIFT)) 0) _isControl)))))

    
(defun GDSwtClipboard.jm_key_1 (_code)
  (declare (ignorable _code))
  (let ()
    (block jreturn
        (if (= _code (SWT.jstatic_BS))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_BACKSPACE))))
        (if (= _code (SWT.jstatic_DEL))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_DELETE))))
        (if (= _code (SWT.jstatic_ARROW_LEFT))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_LEFT))))
        (if (= _code (SWT.jstatic_ARROW_RIGHT))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_RIGHT))))
        (if (= _code (SWT.jstatic_HOME))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_HOME))))
        (if (= _code (SWT.jstatic_END))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_END))))
        (if (or (= _code (SWT.jstatic_CR)) (= _code (SWT.jstatic_KEYPAD_CR)))
            (progn
            (return-from jreturn (GDTextInputFocus.jstatic_KEY_ENTER))))
        (return-from jreturn (if (= _code (SWT.jstatic_ESC)) (GDTextInputFocus.jstatic_KEY_ESCAPE) (GDTextInputFocus.jstatic_KEY_NONE))))))

    
(defun GDSwtClipboard.jm_copy_2 (_display _text)
  (declare (ignorable _display _text))
  (let (_clipboard)
  (declare (ignorable _clipboard))
    (block jreturn
        (setf _clipboard (Clipboard.jnew_1 _display))
        (unwind-protect (progn
            (jm_setContents_2 _clipboard (vector _text) (vector (TextTransfer.jm_getInstance_0))))
            (progn
            (jm_dispose_0 _clipboard))))))

    
(defun GDSwtClipboard.jm_paste_1 (_display)
  (declare (ignorable _display))
  (let (_clipboard _text)
  (declare (ignorable _clipboard _text))
    (block jreturn
        (setf _clipboard (Clipboard.jnew_1 _display))
        (unwind-protect (progn
            (setf _text (jm_getContents_1 _clipboard (TextTransfer.jm_getInstance_0)))
            (return-from jreturn (jm_paste_1 (GDTextInputFocus.jm_getInstance_0) (if (null _text) "" (JR.toString _text)))))
            (progn
            (jm_dispose_0 _clipboard))))))
(JR.inheritStatics "GDSwtClipboard" "GDClipboard")


(JR.classPackage "GDSwtClipboard" "org.allbinary.game.init")

(defclass JAnonymous_org_allbinary_game_init_GDSwtClipboard_1 (Runnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_init_GDSwtClipboard_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_init_GDSwtClipboard_2 (Listener) ((jcallbacks :initform #())))
(JR.defmethod jm_handleEvent_1 ((this JAnonymous_org_allbinary_game_init_GDSwtClipboard_2) _event) (funcall (aref (slot-value this 'jcallbacks) 0) this _event))

