;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameInputProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_gameInputStrings :initform nil)
   (f_heldLetters :initform nil)
   (f_currentLetters :initform nil)
   (f_digitEvents :initform nil)
   (f_physicalSpace :initform nil)
   (f_physicalControl :initform nil)
   (f_gameKeyEventList :initform nil)
   (f_removalGameKeyEventList :initform nil)
   (f_keyEventList :initform nil)
   (f_removalKeyEventList :initform nil)
   (f_playerGameInput :initform nil)))

; Deliver physical keys to the active scene, one edge per game tick.
(defclass GDGameInputProcessor_PhysicalKey (JObject)
  ((f_code :initform 0)
   (f_edges :initform nil)
   (f_bound :initform nil)
   (f_held :initform nil)))

        
(defun GDGameInputProcessor_PhysicalKey.jnew_1 (_code)
  (declare (ignorable _code))
  (let ((this (make-instance 'GDGameInputProcessor_PhysicalKey)))
    (JR.rememberOuter this)
    (GDGameInputProcessor_PhysicalKey.jinit_1 this _code)
    this))

(defun GDGameInputProcessor_PhysicalKey.jinit_1 (this _code)
  (declare (ignorable this _code))
        
        (setf (slot-value this 'f_edges) (ConcurrentLinkedQueue.jnew_0))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_code) _code)))
  this)

        
(unless (fboundp 'jm_enqueue_1) (defgeneric jm_enqueue_1 (this p1)))
(defmethod jm_enqueue_1 ((this GDGameInputProcessor_PhysicalKey) _down)
  (declare (ignorable this _down))
  (let ()
    (block jreturn
            (if (not (JR.lexicalField this 'f_bound))
                (progn
                (return-from jreturn nil)))
            (jm_offer_1 (JR.lexicalField this 'f_edges) _down)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this GDGameInputProcessor_PhysicalKey) _globals _manager _key)
  (declare (ignorable this _globals _manager _key))
  (let (_hasHandler _edge)
  (declare (ignorable _hasHandler _edge))
    (block jreturn
            (setf _hasHandler (typep (aref (slot-value _globals 'f_inputProcessorArray) (JR.lexicalField this 'f_code)) 'GDRGameInputProcessor))
            (if (and (not _hasHandler) (not (jm_pollsPhysicalKey_1 (slot-value _globals 'f_instructions) (JR.lexicalField this 'f_code))))
                (progn
                (if (JR.lexicalField this 'f_bound)
                    (progn
                    (setf (JR.lexicalField this 'f_bound) nil)
                    (jm_clear_0 (JR.lexicalField this 'f_edges))))
                (setf (JR.lexicalField this 'f_held) nil)
                (return-from jreturn)))
            (setf (JR.lexicalField this 'f_bound) t)
            (setf _edge (jm_poll_0 (JR.lexicalField this 'f_edges)))
            (if (not (null _edge))
                (progn
                (setf (JR.lexicalField this 'f_held) _edge)
                (jm_key_2 (slot-value _globals 'f_instructions) (JR.lexicalField this 'f_code) (JR.lexicalField this 'f_held))
                (if (and (not (JR.lexicalField this 'f_held)) _hasHandler)
                    (progn
                    (jm_processReleasedEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) (JR.lexicalField this 'f_code)) _manager _key)))))
            (if (and (JR.lexicalField this 'f_held) _hasHandler)
                (progn
                (jm_processEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) (JR.lexicalField this 'f_code)) _manager _key))))))


(defvar GDGameInputProcessor.jcell_LETTER_SCENES :jnone)
(defun GDGameInputProcessor.jstatic_LETTER_SCENES ()
  (when (eq GDGameInputProcessor.jcell_LETTER_SCENES :jnone) (setf GDGameInputProcessor.jcell_LETTER_SCENES (WeakHashMap.jnew_0)))
  GDGameInputProcessor.jcell_LETTER_SCENES)
(defun (setf GDGameInputProcessor.jstatic_LETTER_SCENES) (value) (setf GDGameInputProcessor.jcell_LETTER_SCENES value))

(defvar GDGameInputProcessor.jcell_NO_LETTERS :jnone)
(defun GDGameInputProcessor.jstatic_NO_LETTERS ()
  (when (eq GDGameInputProcessor.jcell_NO_LETTERS :jnone) (setf GDGameInputProcessor.jcell_NO_LETTERS (ConcurrentLinkedQueue.jnew_0)))
  GDGameInputProcessor.jcell_NO_LETTERS)
(defun (setf GDGameInputProcessor.jstatic_NO_LETTERS) (value) (setf GDGameInputProcessor.jcell_NO_LETTERS value))

(defvar GDGameInputProcessor.jcell_activeLetters :jnone)
(defun GDGameInputProcessor.jstatic_activeLetters ()
  (when (eq GDGameInputProcessor.jcell_activeLetters :jnone) (setf GDGameInputProcessor.jcell_activeLetters (GDGameInputProcessor.jstatic_NO_LETTERS)))
  GDGameInputProcessor.jcell_activeLetters)
(defun (setf GDGameInputProcessor.jstatic_activeLetters) (value) (setf GDGameInputProcessor.jcell_activeLetters value))

(defvar GDGameInputProcessor.jcell_boundLetters :jnone)
(defun GDGameInputProcessor.jstatic_boundLetters ()
  (when (eq GDGameInputProcessor.jcell_boundLetters :jnone) (setf GDGameInputProcessor.jcell_boundLetters 0))
  GDGameInputProcessor.jcell_boundLetters)
(defun (setf GDGameInputProcessor.jstatic_boundLetters) (value) (setf GDGameInputProcessor.jcell_boundLetters value))

(defvar GDGameInputProcessor.jcell_SPACE :jnone)
(defun GDGameInputProcessor.jstatic_SPACE ()
  (when (eq GDGameInputProcessor.jcell_SPACE :jnone) (setf GDGameInputProcessor.jcell_SPACE (GDGameInputProcessor_PhysicalKey.jnew_1 32)))
  GDGameInputProcessor.jcell_SPACE)
(defun (setf GDGameInputProcessor.jstatic_SPACE) (value) (setf GDGameInputProcessor.jcell_SPACE value))

(defvar GDGameInputProcessor.jcell_CONTROL :jnone)
(defun GDGameInputProcessor.jstatic_CONTROL ()
  (when (eq GDGameInputProcessor.jcell_CONTROL :jnone) (setf GDGameInputProcessor.jcell_CONTROL (GDGameInputProcessor_PhysicalKey.jnew_1 17)))
  GDGameInputProcessor.jcell_CONTROL)
(defun (setf GDGameInputProcessor.jstatic_CONTROL) (value) (setf GDGameInputProcessor.jcell_CONTROL value))

(defvar GDGameInputProcessor.jcell_RETURN :jnone)
(defun GDGameInputProcessor.jstatic_RETURN ()
  (when (eq GDGameInputProcessor.jcell_RETURN :jnone) (setf GDGameInputProcessor.jcell_RETURN (GDGameInputProcessor_PhysicalKey.jnew_1 (Canvas.jstatic_KEY_NUM0))))
  GDGameInputProcessor.jcell_RETURN)
(defun (setf GDGameInputProcessor.jstatic_RETURN) (value) (setf GDGameInputProcessor.jcell_RETURN value))

(defvar GDGameInputProcessor.jcell_DIGITS :jnone)
(defun GDGameInputProcessor.jstatic_DIGITS ()
  (when (eq GDGameInputProcessor.jcell_DIGITS :jnone) (setf GDGameInputProcessor.jcell_DIGITS (GDGameInputProcessor.jm_createDigitKeys_0)))
  GDGameInputProcessor.jcell_DIGITS)
(defun (setf GDGameInputProcessor.jstatic_DIGITS) (value) (setf GDGameInputProcessor.jcell_DIGITS value))

(defun GDGameInputProcessor.jnew_0 ()
  (let ((this (make-instance 'GDGameInputProcessor)))
    (GDGameInputProcessor.jinit_0 this)
    this))

(defun GDGameInputProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    (setf (slot-value this 'f_heldLetters) (JR.tagArray "Z" (JR.newArray nil 26)))
    (setf (slot-value this 'f_currentLetters) (GDGameInputProcessor.jstatic_NO_LETTERS))
    (setf (slot-value this 'f_digitEvents) (jm_createDigitEvents_0 this))
    (setf (slot-value this 'f_physicalSpace) (GameKeyEvent.jm_createEvent_3 this 0 (slot-value (GDGameInputProcessor.jstatic_SPACE) 'f_code)))
    (setf (slot-value this 'f_physicalControl) (GameKeyEvent.jm_createEvent_3 this 0 (slot-value (GDGameInputProcessor.jstatic_CONTROL) 'f_code)))
    (setf (slot-value this 'f_gameKeyEventList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_removalGameKeyEventList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_keyEventList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_removalKeyEventList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_playerGameInput) (PlayerInput.jnew_5 (JR.lexicalField this 'f_keyEventList) (JR.lexicalField this 'f_removalKeyEventList) (JR.lexicalField this 'f_gameKeyEventList) (JR.lexicalField this 'f_removalGameKeyEventList) 0))
  this)

    
(defun GDGameInputProcessor.jm_enqueueBoundLetter_2 (_letter _down)
  (declare (ignorable _letter _down))
  (let ()
    (block jreturn
        (if (or (or (< _letter (char-code #\A)) (> _letter (char-code #\Z))) (= (logand (GDGameInputProcessor.jstatic_boundLetters) (JR.i32 (ash 1 (logand (JR.i32 (- _letter (char-code #\A))) 31)))) 0))
            (progn
            (return-from jreturn nil)))
        (return-from jreturn (GDGameInputProcessor.jm_enqueueLetter_2 _letter _down)))))

    
(defun GDGameInputProcessor.jm_registerLetterInput_1 (_scene)
  (declare (ignorable _scene))
  (let ()
    (block jreturn
        (JR.withMonitor ((GDGameInputProcessor.jstatic_LETTER_SCENES))
            (if (not (jm_containsKey_1 (GDGameInputProcessor.jstatic_LETTER_SCENES) _scene))
                (progn
                (jm_put_2 (GDGameInputProcessor.jstatic_LETTER_SCENES) _scene (ConcurrentLinkedQueue.jnew_0))))))))

    
(defun GDGameInputProcessor.jm_enqueueLetter_2 (_letter _down)
  (declare (ignorable _letter _down))
  (let (_events)
  (declare (ignorable _events))
    (block jreturn
        (setf _events (GDGameInputProcessor.jstatic_activeLetters))
        (if (or (or (eq _events (GDGameInputProcessor.jstatic_NO_LETTERS)) (< _letter (char-code #\A))) (> _letter (char-code #\Z)))
            (progn
            (return-from jreturn nil)))
        (jm_offer_1 _events (if _down _letter (JR.i32 (- _letter))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processLetters_2) (defgeneric jm_processLetters_2 (this p1 p2)))
(defmethod jm_processLetters_2 ((this GDGameInputProcessor) _globals _manager)
  (declare (ignorable this _globals _manager))
  (let (_events _polled _key _i _edge _letter _bindings _code _released)
  (declare (ignorable _events _polled _key _i _edge _letter _bindings _code _released))
    (block jreturn
        (setf _events nil)
        (setf _polled (jm_polledLetterMask_0 (slot-value _globals 'f_instructions)))
        (JR.withMonitor ((GDGameInputProcessor.jstatic_LETTER_SCENES))
            (if (and (/= _polled 0) (not (jm_containsKey_1 (GDGameInputProcessor.jstatic_LETTER_SCENES) _globals)))
                (progn
                (GDGameInputProcessor.jm_registerLetterInput_1 _globals)))
            (if (not (jm_containsKey_1 (GDGameInputProcessor.jstatic_LETTER_SCENES) _globals))
                (progn
                (progn
                    (setf _key (JR.i32 (char-code #\a)))
                    (block jbreak (loop while (and (<= _key (char-code #\z)) (< _key (length (slot-value _globals 'f_inputProcessorArray)))) do
                        (block jcontinue
                    (if (typep (aref (slot-value _globals 'f_inputProcessorArray) _key) 'GDRGameInputProcessor)
                        (progn
                        (GDGameInputProcessor.jm_registerLetterInput_1 _globals)
                        (return-from jbreak))))
                        (setf _key (JR.i32 (+ _key 1))))))))
            (setf _events (jm_getOrDefault_2 (GDGameInputProcessor.jstatic_LETTER_SCENES) _globals (GDGameInputProcessor.jstatic_NO_LETTERS))))
        (if (not (eq (JR.lexicalField this 'f_currentLetters) _events))
            (progn
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_heldLetters))) do
                    (block jcontinue
                (setf (aref (JR.lexicalField this 'f_heldLetters) _i) nil))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf (JR.lexicalField this 'f_currentLetters) _events)))
        (setf (GDGameInputProcessor.jstatic_activeLetters) _events)
        (if (eq _events (GDGameInputProcessor.jstatic_NO_LETTERS))
            (progn
            (setf (GDGameInputProcessor.jstatic_boundLetters) 0)
            (return-from jreturn)))
        (setf _edge (jm_poll_0 _events))
        (if (not (null _edge))
            (progn
            (setf _letter (abs _edge))
            (jm_key_2 (slot-value _globals 'f_instructions) _letter (> _edge 0))
            (setf (aref (JR.lexicalField this 'f_heldLetters) (JR.i32 (- _letter (char-code #\A)))) (> _edge 0))))
        (setf _bindings _polled)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_heldLetters))) do
                (block jcontinue
            (setf _code (JR.i32 (+ (char-code #\a) _i)))
            (if (or (>= _code (length (slot-value _globals 'f_inputProcessorArray))) (not (typep (aref (slot-value _globals 'f_inputProcessorArray) _code) 'GDRGameInputProcessor)))
                (progn
                (return-from jcontinue)))
            (setf _bindings (logior _bindings (JR.i32 (ash 1 (logand _i 31)))))
            (setf _released (and (not (null _edge)) (eq _edge (JR.i32 (- (JR.i32 (+ (char-code #\A) _i)))))))
            (if (and (not (aref (JR.lexicalField this 'f_heldLetters) _i)) (not _released))
                (progn
                (return-from jcontinue)))
            (setf _key (GameKeyEvent.jm_createEvent_3 this 0 _code))
            (if _released
                (progn
                (jm_processReleasedEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) _code) _manager _key))
                (progn
                (jm_processEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) _code) _manager _key))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (GDGameInputProcessor.jstatic_boundLetters) _bindings))))

    
(defun GDGameInputProcessor.jm_createDigitKeys_0 ()
  (let (_keys _digit)
  (declare (ignorable _keys _digit))
    (block jreturn
        (setf _keys (JR.newArray nil 10))
        (setf (aref _keys 0) (GDGameInputProcessor.jstatic_RETURN))
        (progn
            (setf _digit 1)
            (block jbreak (loop while (< _digit (length _keys)) do
                (block jcontinue
            (setf (aref _keys _digit) (GDGameInputProcessor_PhysicalKey.jnew_1 (JR.i32 (+ (Canvas.jstatic_KEY_NUM0) _digit)))))
                (setf _digit (JR.i32 (+ _digit 1))))))
        (return-from jreturn _keys))))

    
(unless (fboundp 'jm_createDigitEvents_0) (defgeneric jm_createDigitEvents_0 (this)))
(defmethod jm_createDigitEvents_0 ((this GDGameInputProcessor))
  (declare (ignorable this))
  (let (_events _digit)
  (declare (ignorable _events _digit))
    (block jreturn
        (setf _events (JR.newArray nil (length (GDGameInputProcessor.jstatic_DIGITS))))
        (progn
            (setf _digit 0)
            (block jbreak (loop while (< _digit (length _events)) do
                (block jcontinue
            (setf (aref _events _digit) (GameKeyEvent.jm_createEvent_3 this 0 (slot-value (aref (GDGameInputProcessor.jstatic_DIGITS) _digit) 'f_code))))
                (setf _digit (JR.i32 (+ _digit 1))))))
        (return-from jreturn _events))))

    
(defun GDGameInputProcessor.jm_enqueueDigit_2 (_digit _down)
  (declare (ignorable _digit _down))
  (let ()
    (block jreturn
        (return-from jreturn (jm_enqueue_1 (aref (GDGameInputProcessor.jstatic_DIGITS) _digit) _down)))))

    
(defun GDGameInputProcessor.jm_enqueueControl_1 (_down)
  (declare (ignorable _down))
  (let ()
    (block jreturn
        (return-from jreturn (jm_enqueue_1 (GDGameInputProcessor.jstatic_CONTROL) _down)))))

    
(defun GDGameInputProcessor.jm_enqueueSpace_1 (_down)
  (declare (ignorable _down))
  (let ()
    (block jreturn
        (return-from jreturn (jm_enqueue_1 (GDGameInputProcessor.jstatic_SPACE) _down)))))

    
(defun GDGameInputProcessor.jm_enqueueReturn_1 (_down)
  (declare (ignorable _down))
  (let ()
    (block jreturn
        (return-from jreturn (jm_enqueue_1 (GDGameInputProcessor.jstatic_RETURN) _down)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this GDGameInputProcessor) _allbinaryLayerManager _specialAnimation)
  (declare (ignorable this _allbinaryLayerManager _specialAnimation))
  (let (_globals _digit _gameKeyEvent _size _index _size2 _keyAsInteger _size3 _size4)
  (declare (ignorable _globals _digit _gameKeyEvent _size _index _size2 _keyAsInteger _size3 _size4))
    (block jreturn
        (if (eq _specialAnimation (SpecialAnimation.jm_getInstance_0))
            (progn
            (return-from jreturn)))
        (setf _globals (jm_getGlobals_0 _specialAnimation))
        (jm_processLetters_2 this _globals _allbinaryLayerManager)
        (jm_process_3 (GDGameInputProcessor.jstatic_SPACE) _globals _allbinaryLayerManager (JR.lexicalField this 'f_physicalSpace))
        (jm_process_3 (GDGameInputProcessor.jstatic_CONTROL) _globals _allbinaryLayerManager (JR.lexicalField this 'f_physicalControl))
        (progn
            (setf _digit 0)
            (block jbreak (loop while (< _digit (length (GDGameInputProcessor.jstatic_DIGITS))) do
                (block jcontinue
            (jm_process_3 (aref (GDGameInputProcessor.jstatic_DIGITS) _digit) _globals _allbinaryLayerManager (aref (JR.lexicalField this 'f_digitEvents) _digit)))
                (setf _digit (JR.i32 (+ _digit 1))))))
        (setf _gameKeyEvent nil)
        (setf _size (jm_size_0 (JR.lexicalField this 'f_gameKeyEventList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _gameKeyEvent (jm_get_1 (JR.lexicalField this 'f_gameKeyEventList) _index))
            (jm_key_2 (slot-value _globals 'f_instructions) (jm_getKey_0 _gameKeyEvent) t)
            (jm_processEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) (jm_getKey_0 _gameKeyEvent)) _allbinaryLayerManager _gameKeyEvent))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _size2 (jm_size_0 (JR.lexicalField this 'f_removalGameKeyEventList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size2) do
                (block jcontinue
            (setf _gameKeyEvent (jm_get_1 (JR.lexicalField this 'f_removalGameKeyEventList) _index))
            (jm_key_2 (slot-value _globals 'f_instructions) (jm_getKey_0 _gameKeyEvent) nil)
            (jm_processReleasedEvent_2 (aref (slot-value _globals 'f_inputProcessorArray) (jm_getKey_0 _gameKeyEvent)) _allbinaryLayerManager _gameKeyEvent))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _keyAsInteger nil)
        (setf _size3 (jm_size_0 (JR.lexicalField this 'f_keyEventList)))
        (if (> _size3 0)
            (progn
            (setf _keyAsInteger (jm_get_1 (JR.lexicalField this 'f_keyEventList) 0))
            (jm_process_2 (aref (slot-value _globals 'f_anyKeyProcessorArray) 0) _allbinaryLayerManager _keyAsInteger)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size3) do
                (block jcontinue
            (setf _keyAsInteger (jm_get_1 (JR.lexicalField this 'f_keyEventList) _index))
            (jm_process_2 (aref (slot-value _globals 'f_unmappedInputProcessorArray) (jm_intValue_0 _keyAsInteger)) _allbinaryLayerManager _keyAsInteger))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _size4 (jm_size_0 (JR.lexicalField this 'f_removalKeyEventList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size4) do
                (block jcontinue
            (setf _keyAsInteger (jm_get_1 (JR.lexicalField this 'f_removalKeyEventList) _index))
            (jm_processReleased_2 (aref (slot-value _globals 'f_unmappedInputProcessorArray) (jm_intValue_0 _keyAsInteger)) _allbinaryLayerManager _keyAsInteger))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_processInput_1 this _allbinaryLayerManager))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this GDGameInputProcessor) _allbinaryLayerManager)
  (declare (ignorable this _allbinaryLayerManager))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (handler-case (progn
            (jm_update_0 (JR.lexicalField this 'f_playerGameInput))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_INPUT)))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (defgeneric jm_getPlayerGameInput_0 (this)))
(defmethod jm_getPlayerGameInput_0 ((this GDGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_playerGameInput)))))

    
(unless (fboundp 'jm_getGameKeyEventList_0) (defgeneric jm_getGameKeyEventList_0 (this)))
(defmethod jm_getGameKeyEventList_0 ((this GDGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_gameKeyEventList)))))


(JR.classPackage "GDGameInputProcessor" "org.allbinary.game.canvas")

