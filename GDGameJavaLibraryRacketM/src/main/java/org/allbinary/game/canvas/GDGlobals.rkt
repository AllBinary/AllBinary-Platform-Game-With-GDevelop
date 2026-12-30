#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/HashSet.rkt"
  "../../../../javax/microedition/media/control/RateControl.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../javax/microedition/media/Player.rkt" (Player.jstatic_STARTED Player.jstatic_PREFETCHED Player.jstatic_CLOSED)])
(lazy-require ["../../../../org/allbinary/media/audio/NoPlayer.rkt" (NoPlayer.jstatic_NO_PLAYER)])
(lazy-require ["../../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDExtensionSound.rkt" (GDExtensionSound.jnew_1)])
(provide (all-defined-out))

(define GDGlobals%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobals")
    (field [f_extensionNodes JR.null])
    (field [f_implicitStructureStrings JR.null])
    (field [f_selectedLeaderboardIndex 0])
    (field [f_highScoresTitle JR.null])
    (field [f_highScoresNameArray JR.null])
    (field [f_highScoresLongArray JR.null])
    (field [f_masterVolume 0.0])
    (field [f_listenerX 0.0])
    (field [f_listenerY 0.0])
    (field [f_listenerZ 0.0])
    (field [f_pendingSoundPositions JR.null])
    (field [f_songShare 0])
    (field [f_soundShare 0])
    (field [f_songVolumes JR.null])
    (field [f_soundChannels JR.null])
    (field [f_musicChannels JR.null])
    (field [f_loadedSounds JR.null])
    (field [f_extensionSounds JR.null])
    (field [f_extraChannels JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_groupFactory JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_registerExtensionNode_2 _name _node)
    (let ()
      (let/ec jreturn
        (when (not (JR.null? _node))
            (begin
            (JR.send (JR.get-field f_extensionNodes this) jm_put_2 _name _node))))))
    (define/public (jm_extensionNode_2 _name _registry)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_extensionNodes this) jm_containsKey_1 _name)
            (begin
            (jreturn (JR.send (JR.get-field f_extensionNodes this) jm_get_1 _name))))
        (jreturn (JR.send (JR.send (JR.javaClass _registry) jm_getField_1 _name) jm_get_1 _registry)))))
    (define/public (jm_positionSound_4 _index _x _y _z)
    (let ([_sound JR.null])
      (let/ec jreturn
        (set! _sound (JR.send (JR.get-field f_soundChannels this) jm_get_1 _index))
        (when (JR.null? _sound)
            (begin
            (JR.send (JR.get-field f_pendingSoundPositions this) jm_put_2 _index (JR.typedArray #\D (vector _x _y _z)))
            (jreturn (void))))
        (JR.set-field! f_spatial _sound #t)
        (JR.set-field! f_x _sound _x)
        (JR.set-field! f_y _sound _y)
        (JR.set-field! f_z _sound _z)
        (JR.send _sound jm_setVolume_1 (JR.get-field f_volume _sound)))))
    (define/public (jm_moveListener_3 _x _y _z)
    (let ([_sound JR.null])
      (let/ec jreturn
        (when (and (and (= (JR.get-field f_listenerX this) _x) (= (JR.get-field f_listenerY this) _y)) (= (JR.get-field f_listenerZ this) _z))
            (begin
            (jreturn (void))))
        (JR.set-field! f_listenerX this _x)
        (JR.set-field! f_listenerY this _y)
        (JR.set-field! f_listenerZ this _z)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_soundChannels this) jm_values_0) (lambda (_sound)
                (let/ec jcontinue
            (when (JR.get-field f_spatial _sound)
                (begin
                (JR.send _sound jm_setVolume_1 (JR.get-field f_volume _sound)))))))))))
    (define/public (jm_masterVolume_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_masterVolume this)))))
    (define/public (jm_setPlaybackVolume_2 _player _requested)
    (let ([_share JR.null][_level JR.null])
      (let/ec jreturn
        (set! _share (if (JR.send (JR.get-field f_songVolumes this) jm_containsKey_1 _player) (JR.get-field f_songShare this) (JR.get-field f_soundShare this)))
        (set! _level (JR.castIntegral 'INT (JR.round JR.d2l (/ (* (/ (* (JR.toDouble _requested) (JR.get-field f_masterVolume this)) 100.0) (JR.toDouble _share)) 100.0))))
        (JR.send _player jm_setVolume_2 _level _level))))
    (define/public (jm_setSongVolume_2 _player _requested)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_songVolumes this) jm_put_2 _player _requested)
        (JR.send this jm_setPlaybackVolume_2 _player _requested))))
    (define/public (jm_songLevel_1 _requested)
    (let ()
      (let/ec jreturn
        (jreturn (JR.idiv (JR.i32 (* _requested (JR.get-field f_songShare this))) 100)))))
    (define/public (jm_setVolumeShares_2 _songShare _soundShare)
    (let ([_player JR.null][_channel JR.null])
      (let/ec jreturn
        (when (and (= (JR.get-field f_songShare this) _songShare) (= (JR.get-field f_soundShare this) _soundShare))
            (begin
            (jreturn (void))))
        (JR.set-field! f_songShare this _songShare)
        (JR.set-field! f_soundShare this _soundShare)
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_songVolumes this) jm_keySet_0) (lambda (_player)
                (let/ec jcontinue
            (JR.send this jm_setPlaybackVolume_2 _player (JR.send (JR.get-field f_songVolumes this) jm_get_1 _player))))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_soundChannels this) jm_values_0) (lambda (_channel)
                (let/ec jcontinue
            (JR.send _channel jm_setVolume_1 (JR.get-field f_volume _channel))))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_musicChannels this) jm_values_0) (lambda (_channel)
                (let/ec jcontinue
            (JR.send _channel jm_setVolume_1 (JR.get-field f_volume _channel)))))))))
    (define/public (jm_setMasterVolume_1 _value)
    (let ([_channel JR.null])
      (let/ec jreturn
        (JR.set-field! f_masterVolume this (JR.toDouble (max 0 (min 100 _value))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_soundChannels this) jm_values_0) (lambda (_channel)
                (let/ec jcontinue
            (JR.send _channel jm_setVolume_1 (JR.get-field f_volume _channel))))))
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_musicChannels this) jm_values_0) (lambda (_channel)
                (let/ec jcontinue
            (JR.send _channel jm_setVolume_1 (JR.get-field f_volume _channel)))))))))
    (define/public (jm_playExtensionSound_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send this jm_playExtensionSound_2 _name 100))))
    (define/public (jm_playExtensionSound_2 _name _volume)
    (let ([_player JR.null])
      (let/ec jreturn
        (when (or (or (or (not (JR.endsWith _name ".wav")) (JR.contains _name "/")) (JR.contains _name "\\")) (JR.contains _name ".."))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Expected a packaged WAV resource"))))
        (when (not (JR.send (JR.get-field f_extensionSounds this) jm_containsKey_1 _name))
            (begin
            (JR.send (JR.get-field f_extensionSounds this) jm_put_2 _name (GDExtensionSound.jnew_1 _name))))
        (set! _player (JR.send this jm_prepareAudio_1 (JR.send (JR.get-field f_extensionSounds this) jm_get_1 _name)))
        (JR.send this jm_setPlaybackVolume_2 _player _volume)
        (JR.send _player jm_start_0))))
    (define/public (jm_prepareAudio_1 _sound)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_loadedSounds this) jm_add_1 _sound)
        (when (eq? (JR.send _sound jm_getPlayerP_0) (NoPlayer.jstatic_NO_PLAYER))
            (begin
            (JR.send _sound jm_init_0)))
        (jreturn (JR.send _sound jm_getPlayerP_0)))))
    (define/public (jm_includeLoadedAudio_1 _sounds)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _sounds jm_size_0))
                (let/ec jcontinue
            (JR.send (JR.get-field f_loadedSounds this) jm_add_1 (JR.send _sounds jm_get_1 _i)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_unloadAllAudio_1 _channels)
    (let ([_sound JR.null][_list JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (HashSet.jnew_1 (JR.get-field f_loadedSounds this)) (lambda (_sound)
                (let/ec jcontinue
            (JR.send this jm_unloadAudio_1 _sound)))))
        (JR.send (JR.get-field f_musicChannels this) jm_clear_0)
        (JR.send (JR.get-field f_pendingSoundPositions this) jm_clear_0)
        (JR.send (JR.get-field f_soundChannels this) jm_clear_0)
        (JR.send (JR.get-field f_extraChannels this) jm_clear_0)
        (let/ec jbreak (JR.forEach _channels (lambda (_list)
                (let/ec jcontinue
            (when (not (JR.null? _list))
                (begin
                (JR.send _list jm_clear_0))))))))))
    (define/public (jm_unloadAudio_1 _sound)
    (let ([_player JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_loadedSounds this) jm_remove_1 _sound)
        (when (eq? (JR.send _sound jm_getPlayerP_0) (NoPlayer.jstatic_NO_PLAYER))
            (begin
            (jreturn (void))))
        (set! _player (JR.send _sound jm_getPlayerP_0))
        (GDGlobals.jm_removeChannels_2 (JR.get-field f_soundChannels this) _player)
        (GDGlobals.jm_removeChannels_2 (JR.get-field f_musicChannels this) _player)
        (JR.send (JR.get-field f_songVolumes this) jm_remove_1 _player)
        (JR.send _player jm_stop_0)
        (JR.send _player jm_deallocate_0)
        (JR.send _player jm_close_0)
        (JR.send _sound jm_setPlayerP_1 (NoPlayer.jstatic_NO_PLAYER)))))
    (define/public (jm_musicPaused_1 _index)
    (let ([_music JR.null])
      (let/ec jreturn
        (set! _music (JR.send (JR.get-field f_musicChannels this) jm_get_1 _index))
        (jreturn (and (not (JR.null? _music)) (JR.get-field f_paused _music))))))
    (define/public (jm_musicPlaying_1 _index)
    (let ([_music JR.null])
      (let/ec jreturn
        (set! _music (JR.send (JR.get-field f_musicChannels this) jm_get_1 _index))
        (jreturn (and (and (not (JR.null? _music)) (not (JR.get-field f_paused _music))) (= (JR.send (JR.get-field f_player _music) jm_getState_0) (Player.jstatic_STARTED)))))))
    (define/public (jm_soundPaused_1 _index)
    (let ([_channel JR.null])
      (let/ec jreturn
        (set! _channel (JR.send (JR.get-field f_soundChannels this) jm_get_1 _index))
        (jreturn (and (not (JR.null? _channel)) (JR.get-field f_paused _channel))))))
    (define/public (jm_soundStopped_1 _index)
    (let ([_channel JR.null][_state JR.null])
      (let/ec jreturn
        (set! _channel (JR.send (JR.get-field f_soundChannels this) jm_get_1 _index))
        (when (JR.null? _channel)
            (begin
            (jreturn #t)))
        (when (JR.get-field f_paused _channel)
            (begin
            (jreturn #f)))
        (set! _state (JR.send (JR.get-field f_player _channel) jm_getState_0))
        (jreturn (or (= _state (Player.jstatic_PREFETCHED)) (= _state (Player.jstatic_CLOSED)))))))
    (define/public (jm_channelIndex_2 _expression _argument)
    (let ([_objects JR.null])
      (let/ec jreturn
        (set! _objects (vector "" _argument))
        (JR.send _expression jm_processExtensionParams_4 _objects (JR.newTypedArray #\I 0 2) (JR.newTypedArray #\J 0 2) (JR.newTypedArray #\F 0.0 2))
        (jreturn (JR.i32 (JR.toIntegral (JR.send _expression jm_getReturnValue_0)))))))
    (define/public (jm_channelList_2 _channels _index)
    (let ()
      (let/ec jreturn
        (when (and (>= _index 0) (< _index (JR.length _channels)))
            (begin
            (jreturn (vector-ref _channels _index))))
        (when (< _index 0)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Negative channel " (JR.str _index))))))
        (when (not (JR.send (JR.get-field f_extraChannels this) jm_containsKey_1 _index))
            (begin
            (JR.send (JR.get-field f_extraChannels this) jm_put_2 _index (BasicArrayListD.jnew_0))))
        (jreturn (JR.send (JR.get-field f_extraChannels this) jm_get_1 _index)))))
    (define/public (jm_stopSoundChannel_1 _index)
    (let ([_channel JR.null])
      (let/ec jreturn
        (set! _channel (JR.send (JR.get-field f_soundChannels this) jm_remove_1 _index))
        (when (not (JR.null? _channel))
            (begin
            (JR.send (JR.get-field f_player _channel) jm_stop_0))))))
    (define/public (jm_stopMusicChannel_1 _index)
    (let ([_channel JR.null])
      (let/ec jreturn
        (set! _channel (JR.send (JR.get-field f_musicChannels this) jm_remove_1 _index))
        (when (not (JR.null? _channel))
            (begin
            (JR.send (JR.get-field f_player _channel) jm_stop_0))))))
    (define/public (jm_trackSound_3 _index _player _volume)
    (let ([_pending JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_soundChannels this) jm_put_2 _index (GDGlobals_Channel.jnew_3 this _player _volume))
        (set! _pending (JR.send (JR.get-field f_pendingSoundPositions this) jm_remove_1 _index))
        (when (not (JR.null? _pending))
            (begin
            (JR.send this jm_positionSound_4 _index (vector-ref _pending 0) (vector-ref _pending 1) (vector-ref _pending 2)))))))
    (define/public (jm_trackMusic_3 _index _player _volume)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_songVolumes this) jm_put_2 _player _volume)
        (JR.send (JR.get-field f_musicChannels this) jm_put_2 _index (GDGlobals_Channel.jnew_3 this _player _volume)))))))
(define (GDGlobals.jclassValue) GDGlobals%)
(JR.registerType "GDGlobals" GDGlobals%)

(define (GDGlobals.jinit_0 this)
    (set-field! f_extensionNodes this (HashMap.jnew_0))
    (set-field! f_implicitStructureStrings this (HashMap.jnew_0))
    
    (set-field! f_highScoresTitle this "")
    (set-field! f_highScoresNameArray this (JR.newArray JR.null 0))
    (set-field! f_highScoresLongArray this (JR.newTypedArray #\J 0 0))
    (set-field! f_masterVolume this 100.0)
    
    
    
    (set-field! f_pendingSoundPositions this (HashMap.jnew_0))
    (set-field! f_songShare this 100)
    (set-field! f_soundShare this 100)
    (set-field! f_songVolumes this (HashMap.jnew_0))
    (set-field! f_soundChannels this (HashMap.jnew_0))
    (set-field! f_musicChannels this (HashMap.jnew_0))
    (set-field! f_loadedSounds this (HashSet.jnew_0))
    (set-field! f_extensionSounds this (HashMap.jnew_0))
    (set-field! f_extraChannels this (HashMap.jnew_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_groupFactory this (GroupFactory.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (GDGlobals.jnew_0)
  (define this (new GDGlobals% [jclass "GDGlobals"]))
  (GDGlobals.jinit_0 this)
  this)

(define (GDGlobals.jm_removeChannels_2 _channels _player)
    (let ([_matching JR.null][_index JR.null])
      (let/ec jreturn
        (set! _matching (HashSet.jnew_0))
        (let/ec jbreak (JR.forEach (JR.send _channels jm_keySet_0) (lambda (_index)
                (let/ec jcontinue
            (when (eq? (JR.get-field f_player (JR.send _channels jm_get_1 _index)) _player)
                (begin
                (JR.send _matching jm_add_1 _index)))))))
        (let/ec jbreak (JR.forEach _matching (lambda (_index)
                (let/ec jcontinue
            (JR.send _channels jm_remove_1 _index))))))))

(define (GDGlobals.jm_pitch_1 _channel)
    (let ([_control JR.null])
      (let/ec jreturn
        (when (JR.null? _channel)
            (begin
            (jreturn 1.0)))
        (set! _control (JR.send (JR.get-field f_player _channel) jm_getControl_1 "RateControl"))
        (when (is-a? _control RateControl%)
            (begin
            (jreturn (/ (JR.toDouble (JR.send _control jm_getRate_0)) 100000.0))))
        (jreturn 1.0))))

(define (GDGlobals.jm_applyPitch_2 _player _pitch)
    (let ([_control JR.null])
      (let/ec jreturn
        (set! _control (JR.send _player jm_getControl_1 "RateControl"))
        (when (is-a? _control RateControl%)
            (begin
            (JR.send _control jm_setRate_1 (JR.castIntegral 'INT (JR.round JR.d2i (JR.i32 (* (max 0.5 (min 4 _pitch)) 100000))))))))))

; Sound and music channels have separate identifiers and persist across scenes.
(define GDGlobals_Channel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobals_Channel")
    (field [f_jouter JR.null])
    (field [f_player JR.null])
    (field [f_volume 0])
    (field [f_volumeFraction 0.0])
    (field [f_paused #f])
    (field [f_spatial #f])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_z 0.0])
    (define/public (jm_setVolume_1 _volume)
    (let ([_dx JR.null][_dy JR.null][_dz JR.null][_distance JR.null][_horizontal JR.null][_pan JR.null][_level JR.null][_angle JR.null])
      (let/ec jreturn
            (JR.set-field! f_volume this _volume)
            (when (not (JR.get-field f_spatial this))
                (begin
                (JR.send (JR.get-field f_jouter this) jm_setPlaybackVolume_2 (JR.get-field f_player this) _volume)
                (jreturn (void))))
            (set! _dx (- (JR.get-field f_x this) (JR.get-field f_listenerX (JR.get-field f_jouter this))))
            (set! _dy (- (JR.get-field f_y this) (JR.get-field f_listenerY (JR.get-field f_jouter this))))
            (set! _dz (- (JR.get-field f_z this) (JR.get-field f_listenerZ (JR.get-field f_jouter this))))
            (set! _distance (sqrt (+ (+ (* _dx _dx) (* _dy _dy)) (* _dz _dz))))
            (set! _horizontal (hypot _dx _dz))
            (set! _pan (if (= _horizontal 0.0) (JR.toDouble 0) (JR.fdiv _dx _horizontal)))
            (set! _level (JR.idiv (JR.i32 (* (* _volume (JR.get-field f_masterVolume (JR.get-field f_jouter this))) (JR.get-field f_soundShare (JR.get-field f_jouter this)))) (JR.i32 (* 10000 (max 1 _distance)))))
            (set! _angle (/ (* (+ _pan 1.0) (Math.jstatic_PI)) 4.0))
            (JR.send (JR.get-field f_player this) jm_setVolume_2 (JR.castIntegral 'INT (JR.round JR.d2l (* _level (cos _angle)))) (JR.castIntegral 'INT (JR.round JR.d2l (* _level (sin _angle))))))))))
(define (GDGlobals_Channel.jclassValue) GDGlobals_Channel%)
(JR.registerType "GDGlobals_Channel" GDGlobals_Channel%)

(define (GDGlobals_Channel.jinit_3 this _jouter _player _volume)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_player this _player)
            (JR.set-field! f_volume this _volume))))
(define (GDGlobals_Channel.jnew_3 _jouter _player _volume)
  (define this (new GDGlobals_Channel% [jclass "GDGlobals_Channel"]))
  (GDGlobals_Channel.jinit_3 this _jouter _player _volume)
  this)




