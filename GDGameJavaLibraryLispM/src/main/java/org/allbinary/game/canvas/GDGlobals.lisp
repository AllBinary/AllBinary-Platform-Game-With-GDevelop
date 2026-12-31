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

(defclass GDGlobals (JObject)
  ((f_extensionNodes :initform nil)
   (f_implicitStructureStrings :initform nil)
   (f_selectedLeaderboardIndex :initform 0)
   (f_highScoresTitle :initform nil)
   (f_highScoresNameArray :initform nil)
   (f_highScoresLongArray :initform nil)
   (f_masterVolume :initform 0.0d0)
   (f_listenerX :initform 0.0d0)
   (f_listenerY :initform 0.0d0)
   (f_listenerZ :initform 0.0d0)
   (f_pendingSoundPositions :initform nil)
   (f_songShare :initform 0)
   (f_soundShare :initform 0)
   (f_songVolumes :initform nil)
   (f_soundChannels :initform nil)
   (f_musicChannels :initform nil)
   (f_loadedSounds :initform nil)
   (f_extensionSounds :initform nil)
   (f_extraChannels :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_groupFactory :initform nil)
   (f_commonStrings :initform nil)))

; Sound and music channels have separate identifiers and persist across scenes.
(defclass GDGlobals_Channel (JObject)
  ((f_player :initform nil)
   (f_volume :initform 0)
   (f_volumeFraction :initform 0.0d0)
   (f_paused :initform nil)
   (f_spatial :initform nil)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_z :initform 0.0d0)))

        
(unless (fboundp 'jm_setVolume_1) (defgeneric jm_setVolume_1 (this p1)))
(defmethod jm_setVolume_1 ((this GDGlobals_Channel) _volume)
  (declare (ignorable this _volume))
  (let (_dx _dy _dz _distance _horizontal _pan _level _angle)
  (declare (ignorable _dx _dy _dz _distance _horizontal _pan _level _angle))
    (block jreturn
            (setf (JR.lexicalField this 'f_volume) _volume)
            (if (not (JR.lexicalField this 'f_spatial))
                (progn
                (jm_setPlaybackVolume_2 (JR.enclosing this 'GDGlobals) (JR.lexicalField this 'f_player) _volume)
                (return-from jreturn)))
            (setf _dx (- (JR.lexicalField this 'f_x) (slot-value (JR.enclosing this 'GDGlobals) 'f_listenerX)))
            (setf _dy (- (JR.lexicalField this 'f_y) (slot-value (JR.enclosing this 'GDGlobals) 'f_listenerY)))
            (setf _dz (- (JR.lexicalField this 'f_z) (slot-value (JR.enclosing this 'GDGlobals) 'f_listenerZ)))
            (setf _distance (sqrt (+ (+ (* _dx _dx) (* _dy _dy)) (* _dz _dz))))
            (setf _horizontal (JR.hypot _dx _dz))
            (setf _pan (if (= _horizontal 0.0d0) 0 (/ _dx _horizontal)))
            (setf _level (JR.idiv (JR.i32 (* (JR.i32 (* _volume (slot-value (JR.enclosing this 'GDGlobals) 'f_masterVolume))) (slot-value (JR.enclosing this 'GDGlobals) 'f_soundShare))) (JR.i32 (* 10000 (max 1 _distance)))))
            (setf _angle (/ (* (+ _pan 1.0d0) (Math.jstatic_PI)) 4.0d0))
            (jm_setVolume_2 (JR.lexicalField this 'f_player) (JR.i32 (JR.round (* _level (cos _angle)))) (JR.i32 (JR.round (* _level (sin _angle))))))))

        
(defun GDGlobals_Channel.jnew_2 (_player _volume)
  (declare (ignorable _player _volume))
  (let ((this (make-instance 'GDGlobals_Channel)))
    (JR.rememberOuter this)
    (GDGlobals_Channel.jinit_2 this _player _volume)
    this))

(defun GDGlobals_Channel.jinit_2 (this _player _volume)
  (declare (ignorable this _player _volume))
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_player) _player)
            (setf (JR.lexicalField this 'f_volume) _volume)))
  this)


(defun GDGlobals.jnew_0 ()
  (let ((this (make-instance 'GDGlobals)))
    (GDGlobals.jinit_0 this)
    this))

(defun GDGlobals.jinit_0 (this)
    (setf (slot-value this 'f_extensionNodes) (HashMap.jnew_0))
    (setf (slot-value this 'f_implicitStructureStrings) (HashMap.jnew_0))
    
    (setf (slot-value this 'f_highScoresTitle) "")
    (setf (slot-value this 'f_highScoresNameArray) (JR.newArray nil 0))
    (setf (slot-value this 'f_highScoresLongArray) (JR.tagArray "J" (JR.newArray 0 0)))
    (setf (slot-value this 'f_masterVolume) 100.0d0)
    
    
    
    (setf (slot-value this 'f_pendingSoundPositions) (HashMap.jnew_0))
    (setf (slot-value this 'f_songShare) 100)
    (setf (slot-value this 'f_soundShare) 100)
    (setf (slot-value this 'f_songVolumes) (HashMap.jnew_0))
    (setf (slot-value this 'f_soundChannels) (HashMap.jnew_0))
    (setf (slot-value this 'f_musicChannels) (HashMap.jnew_0))
    (setf (slot-value this 'f_loadedSounds) (HashSet.jnew_0))
    (setf (slot-value this 'f_extensionSounds) (HashMap.jnew_0))
    (setf (slot-value this 'f_extraChannels) (HashMap.jnew_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupFactory) (GroupFactory.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_registerExtensionNode_2) (defgeneric jm_registerExtensionNode_2 (this p1 p2)))
(defmethod jm_registerExtensionNode_2 ((this GDGlobals) _name _node)
  (declare (ignorable this _name _node))
  (let ()
    (block jreturn
        (if (not (null _node))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_extensionNodes) _name _node))))))

    
(unless (fboundp 'jm_extensionNode_2) (defgeneric jm_extensionNode_2 (this p1 p2)))
(defmethod jm_extensionNode_2 ((this GDGlobals) _name _registry)
  (declare (ignorable this _name _registry))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_extensionNodes) _name)
            (progn
            (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_extensionNodes) _name))))
        (return-from jreturn (jm_get_1 (jm_getField_1 (JR.className _registry) _name) _registry)))))

    
(unless (fboundp 'jm_positionSound_4) (defgeneric jm_positionSound_4 (this p1 p2 p3 p4)))
(defmethod jm_positionSound_4 ((this GDGlobals) _index _x _y _z)
  (declare (ignorable this _index _x _y _z))
  (let (_sound)
  (declare (ignorable _sound))
    (block jreturn
        (setf _sound (jm_get_1 (JR.lexicalField this 'f_soundChannels) _index))
        (if (null _sound)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_pendingSoundPositions) _index (vector _x _y _z))
            (return-from jreturn)))
        (setf (slot-value _sound 'f_spatial) t)
        (setf (slot-value _sound 'f_x) _x)
        (setf (slot-value _sound 'f_y) _y)
        (setf (slot-value _sound 'f_z) _z)
        (jm_setVolume_1 _sound (slot-value _sound 'f_volume)))))

    
(unless (fboundp 'jm_moveListener_3) (defgeneric jm_moveListener_3 (this p1 p2 p3)))
(defmethod jm_moveListener_3 ((this GDGlobals) _x _y _z)
  (declare (ignorable this _x _y _z))
  (let (_sound)
  (declare (ignorable _sound))
    (block jreturn
        (if (and (and (= (JR.lexicalField this 'f_listenerX) _x) (= (JR.lexicalField this 'f_listenerY) _y)) (= (JR.lexicalField this 'f_listenerZ) _z))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_listenerX) _x)
        (setf (JR.lexicalField this 'f_listenerY) _y)
        (setf (JR.lexicalField this 'f_listenerZ) _z)
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_soundChannels))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_sound (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (slot-value _sound 'f_spatial)
                (progn
                (jm_setVolume_1 _sound (slot-value _sound 'f_volume))))))))))))

    
(unless (fboundp 'jm_masterVolume_0) (defgeneric jm_masterVolume_0 (this)))
(defmethod jm_masterVolume_0 ((this GDGlobals))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_masterVolume)))))

    
(unless (fboundp 'jm_setPlaybackVolume_2) (defgeneric jm_setPlaybackVolume_2 (this p1 p2)))
(defmethod jm_setPlaybackVolume_2 ((this GDGlobals) _player _requested)
  (declare (ignorable this _player _requested))
  (let (_share _level)
  (declare (ignorable _share _level))
    (block jreturn
        (setf _share (if (jm_containsKey_1 (JR.lexicalField this 'f_songVolumes) _player) (JR.lexicalField this 'f_songShare) (JR.lexicalField this 'f_soundShare)))
        (setf _level (JR.i32 (JR.round (/ (* (/ (* (coerce _requested 'double-float) (JR.lexicalField this 'f_masterVolume)) 100.0d0) (coerce _share 'double-float)) 100.0d0))))
        (jm_setVolume_2 _player _level _level))))

    
(unless (fboundp 'jm_setSongVolume_2) (defgeneric jm_setSongVolume_2 (this p1 p2)))
(defmethod jm_setSongVolume_2 ((this GDGlobals) _player _requested)
  (declare (ignorable this _player _requested))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_songVolumes) _player _requested)
        (jm_setPlaybackVolume_2 this _player _requested))))

    
(unless (fboundp 'jm_songLevel_1) (defgeneric jm_songLevel_1 (this p1)))
(defmethod jm_songLevel_1 ((this GDGlobals) _requested)
  (declare (ignorable this _requested))
  (let ()
    (block jreturn
        (return-from jreturn (JR.idiv (JR.i32 (* _requested (JR.lexicalField this 'f_songShare))) 100)))))

    
(unless (fboundp 'jm_setVolumeShares_2) (defgeneric jm_setVolumeShares_2 (this p1 p2)))
(defmethod jm_setVolumeShares_2 ((this GDGlobals) _songShare _soundShare)
  (declare (ignorable this _songShare _soundShare))
  (let (_player _channel)
  (declare (ignorable _player _channel))
    (block jreturn
        (if (and (= (JR.lexicalField this 'f_songShare) _songShare) (= (JR.lexicalField this 'f_soundShare) _soundShare))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_songShare) _songShare)
        (setf (JR.lexicalField this 'f_soundShare) _soundShare)
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_songVolumes))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_player (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setPlaybackVolume_2 this _player (jm_get_1 (JR.lexicalField this 'f_songVolumes) _player)))))))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_soundChannels))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_channel (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setVolume_1 _channel (slot-value _channel 'f_volume)))))))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_musicChannels))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_channel (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setVolume_1 _channel (slot-value _channel 'f_volume))))))))))

    
(unless (fboundp 'jm_setMasterVolume_1) (defgeneric jm_setMasterVolume_1 (this p1)))
(defmethod jm_setMasterVolume_1 ((this GDGlobals) _value)
  (declare (ignorable this _value))
  (let (_channel)
  (declare (ignorable _channel))
    (block jreturn
        (setf (JR.lexicalField this 'f_masterVolume) (coerce (max 0 (min 100 _value)) 'double-float))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_soundChannels))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_channel (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setVolume_1 _channel (slot-value _channel 'f_volume)))))))
        (let* ((jitems (jm_values_0 (JR.lexicalField this 'f_musicChannels))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_channel (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_setVolume_1 _channel (slot-value _channel 'f_volume))))))))))

    
(unless (fboundp 'jm_playExtensionSound_1) (defgeneric jm_playExtensionSound_1 (this p1)))
(defmethod jm_playExtensionSound_1 ((this GDGlobals) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (jm_playExtensionSound_2 this _name 100))))

    
(unless (fboundp 'jm_playExtensionSound_2) (defgeneric jm_playExtensionSound_2 (this p1 p2)))
(defmethod jm_playExtensionSound_2 ((this GDGlobals) _name _volume)
  (declare (ignorable this _name _volume))
  (let (_player)
  (declare (ignorable _player))
    (block jreturn
        (if (or (or (or (not (JR.endsWith _name ".wav")) (JR.contains _name "/")) (JR.contains _name (JR.unescape "\\\\"))) (JR.contains _name ".."))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Expected a packaged WAV resource"))))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_extensionSounds) _name))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_extensionSounds) _name (GDExtensionSound.jnew_1 _name))))
        (setf _player (jm_prepareAudio_1 this (jm_get_1 (JR.lexicalField this 'f_extensionSounds) _name)))
        (jm_setPlaybackVolume_2 this _player _volume)
        (jm_start_0 _player))))

    
(unless (fboundp 'jm_prepareAudio_1) (defgeneric jm_prepareAudio_1 (this p1)))
(defmethod jm_prepareAudio_1 ((this GDGlobals) _sound)
  (declare (ignorable this _sound))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_loadedSounds) _sound)
        (if (eq (jm_getPlayerP_0 _sound) (NoPlayer.jstatic_NO_PLAYER))
            (progn
            (jm_init_0 _sound)))
        (return-from jreturn (jm_getPlayerP_0 _sound)))))

    
(unless (fboundp 'jm_includeLoadedAudio_1) (defgeneric jm_includeLoadedAudio_1 (this p1)))
(defmethod jm_includeLoadedAudio_1 ((this GDGlobals) _sounds)
  (declare (ignorable this _sounds))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _sounds)) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_loadedSounds) (jm_get_1 _sounds _i)))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_unloadAllAudio_1) (defgeneric jm_unloadAllAudio_1 (this p1)))
(defmethod jm_unloadAllAudio_1 ((this GDGlobals) _channels)
  (declare (ignorable this _channels))
  (let (_sound _list)
  (declare (ignorable _sound _list))
    (block jreturn
        (let* ((jitems (HashSet.jnew_1 (JR.lexicalField this 'f_loadedSounds))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_sound (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_unloadAudio_1 this _sound))))))
        (jm_clear_0 (JR.lexicalField this 'f_musicChannels))
        (jm_clear_0 (JR.lexicalField this 'f_pendingSoundPositions))
        (jm_clear_0 (JR.lexicalField this 'f_soundChannels))
        (jm_clear_0 (JR.lexicalField this 'f_extraChannels))
        (let* ((jitems _channels) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_list (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (null _list))
                (progn
                (jm_clear_0 _list)))))))))))

    
(defun GDGlobals.jm_removeChannels_2 (_channels _player)
  (declare (ignorable _channels _player))
  (let (_matching _index)
  (declare (ignorable _matching _index))
    (block jreturn
        (setf _matching (HashSet.jnew_0))
        (let* ((jitems (jm_keySet_0 _channels)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_index (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (eq (slot-value (jm_get_1 _channels _index) 'f_player) _player)
                (progn
                (jm_add_1 _matching _index))))))))
        (let* ((jitems _matching) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_index (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_remove_1 _channels _index)))))))))

    
(unless (fboundp 'jm_unloadAudio_1) (defgeneric jm_unloadAudio_1 (this p1)))
(defmethod jm_unloadAudio_1 ((this GDGlobals) _sound)
  (declare (ignorable this _sound))
  (let (_player)
  (declare (ignorable _player))
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_loadedSounds) _sound)
        (if (eq (jm_getPlayerP_0 _sound) (NoPlayer.jstatic_NO_PLAYER))
            (progn
            (return-from jreturn)))
        (setf _player (jm_getPlayerP_0 _sound))
        (GDGlobals.jm_removeChannels_2 (JR.lexicalField this 'f_soundChannels) _player)
        (GDGlobals.jm_removeChannels_2 (JR.lexicalField this 'f_musicChannels) _player)
        (jm_remove_1 (JR.lexicalField this 'f_songVolumes) _player)
        (jm_stop_0 _player)
        (jm_deallocate_0 _player)
        (jm_close_0 _player)
        (jm_setPlayerP_1 _sound (NoPlayer.jstatic_NO_PLAYER)))))

    
(unless (fboundp 'jm_musicPaused_1) (defgeneric jm_musicPaused_1 (this p1)))
(defmethod jm_musicPaused_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_music)
  (declare (ignorable _music))
    (block jreturn
        (setf _music (jm_get_1 (JR.lexicalField this 'f_musicChannels) _index))
        (return-from jreturn (and (not (null _music)) (slot-value _music 'f_paused))))))

    
(unless (fboundp 'jm_musicPlaying_1) (defgeneric jm_musicPlaying_1 (this p1)))
(defmethod jm_musicPlaying_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_music)
  (declare (ignorable _music))
    (block jreturn
        (setf _music (jm_get_1 (JR.lexicalField this 'f_musicChannels) _index))
        (return-from jreturn (and (and (not (null _music)) (not (slot-value _music 'f_paused))) (= (jm_getState_0 (slot-value _music 'f_player)) (Player.jstatic_STARTED)))))))

    
(unless (fboundp 'jm_soundPaused_1) (defgeneric jm_soundPaused_1 (this p1)))
(defmethod jm_soundPaused_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_channel)
  (declare (ignorable _channel))
    (block jreturn
        (setf _channel (jm_get_1 (JR.lexicalField this 'f_soundChannels) _index))
        (return-from jreturn (and (not (null _channel)) (slot-value _channel 'f_paused))))))

    
(unless (fboundp 'jm_soundStopped_1) (defgeneric jm_soundStopped_1 (this p1)))
(defmethod jm_soundStopped_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_channel _state)
  (declare (ignorable _channel _state))
    (block jreturn
        (setf _channel (jm_get_1 (JR.lexicalField this 'f_soundChannels) _index))
        (if (null _channel)
            (progn
            (return-from jreturn t)))
        (if (slot-value _channel 'f_paused)
            (progn
            (return-from jreturn nil)))
        (setf _state (jm_getState_0 (slot-value _channel 'f_player)))
        (return-from jreturn (or (= _state (Player.jstatic_PREFETCHED)) (= _state (Player.jstatic_CLOSED)))))))

    
(unless (fboundp 'jm_channelIndex_2) (defgeneric jm_channelIndex_2 (this p1 p2)))
(defmethod jm_channelIndex_2 ((this GDGlobals) _expression _argument)
  (declare (ignorable this _expression _argument))
  (let (_objects)
  (declare (ignorable _objects))
    (block jreturn
        (setf _objects (vector "" _argument))
        (jm_processExtensionParams_4 _expression _objects (JR.tagArray "I" (JR.newArray 0 2)) (JR.tagArray "J" (JR.newArray 0 2)) (JR.tagArray "F" (JR.newArray 0.0f0 2)))
        (return-from jreturn (jm_intValue_0 (jm_getReturnValue_0 _expression))))))

    
(unless (fboundp 'jm_channelList_2) (defgeneric jm_channelList_2 (this p1 p2)))
(defmethod jm_channelList_2 ((this GDGlobals) _channels _index)
  (declare (ignorable this _channels _index))
  (let ()
    (block jreturn
        (if (and (>= _index 0) (< _index (length _channels)))
            (progn
            (return-from jreturn (aref _channels _index))))
        (if (< _index 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Negative channel " (JR.str _index))))))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_extraChannels) _index))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_extraChannels) _index (BasicArrayListD.jnew_0))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_extraChannels) _index)))))

    
(unless (fboundp 'jm_stopSoundChannel_1) (defgeneric jm_stopSoundChannel_1 (this p1)))
(defmethod jm_stopSoundChannel_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_channel)
  (declare (ignorable _channel))
    (block jreturn
        (setf _channel (jm_remove_1 (JR.lexicalField this 'f_soundChannels) _index))
        (if (not (null _channel))
            (progn
            (jm_stop_0 (slot-value _channel 'f_player)))))))

    
(unless (fboundp 'jm_stopMusicChannel_1) (defgeneric jm_stopMusicChannel_1 (this p1)))
(defmethod jm_stopMusicChannel_1 ((this GDGlobals) _index)
  (declare (ignorable this _index))
  (let (_channel)
  (declare (ignorable _channel))
    (block jreturn
        (setf _channel (jm_remove_1 (JR.lexicalField this 'f_musicChannels) _index))
        (if (not (null _channel))
            (progn
            (jm_stop_0 (slot-value _channel 'f_player)))))))

    
(defun GDGlobals.jm_pitch_1 (_channel)
  (declare (ignorable _channel))
  (let (_control)
  (declare (ignorable _control))
    (block jreturn
        (if (null _channel)
            (progn
            (return-from jreturn 1.0d0)))
        (setf _control (jm_getControl_1 (slot-value _channel 'f_player) "RateControl"))
        (if (typep _control 'RateControl)
            (progn
            (return-from jreturn (/ (coerce (jm_getRate_0 _control) 'double-float) 100000.0d0))))
        (return-from jreturn 1.0d0))))

    
(defun GDGlobals.jm_applyPitch_2 (_player _pitch)
  (declare (ignorable _player _pitch))
  (let (_control)
  (declare (ignorable _control))
    (block jreturn
        (setf _control (jm_getControl_1 _player "RateControl"))
        (if (typep _control 'RateControl)
            (progn
            (jm_setRate_1 _control (JR.i32 (JR.round (JR.i32 (* (max 0.5d0 (min 4 _pitch)) 100000))))))))))

    
(unless (fboundp 'jm_trackSound_3) (defgeneric jm_trackSound_3 (this p1 p2 p3)))
(defmethod jm_trackSound_3 ((this GDGlobals) _index _player _volume)
  (declare (ignorable this _index _player _volume))
  (let (_pending)
  (declare (ignorable _pending))
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_soundChannels) _index (let ((*JR.enclosingInstance* this)) (GDGlobals_Channel.jnew_2 _player _volume)))
        (setf _pending (jm_remove_1 (JR.lexicalField this 'f_pendingSoundPositions) _index))
        (if (not (null _pending))
            (progn
            (jm_positionSound_4 this _index (aref _pending 0) (aref _pending 1) (aref _pending 2)))))))

    
(unless (fboundp 'jm_trackMusic_3) (defgeneric jm_trackMusic_3 (this p1 p2 p3)))
(defmethod jm_trackMusic_3 ((this GDGlobals) _index _player _volume)
  (declare (ignorable this _index _player _volume))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_songVolumes) _player _volume)
        (jm_put_2 (JR.lexicalField this 'f_musicChannels) _index (let ((*JR.enclosingInstance* this)) (GDGlobals_Channel.jnew_2 _player _volume))))))


(JR.classPackage "GDGlobals" "org.allbinary.game.canvas")

