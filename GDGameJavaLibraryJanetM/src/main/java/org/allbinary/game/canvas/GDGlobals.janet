# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/HashSet :as HashSet)
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- Player/jstatic_STARTED [& args] (JR/call jfile "../../../../javax/microedition/media/Player" "jstatic_STARTED" args))
(defn- Player/jstatic_PREFETCHED [& args] (JR/call jfile "../../../../javax/microedition/media/Player" "jstatic_PREFETCHED" args))
(defn- Player/jstatic_CLOSED [& args] (JR/call jfile "../../../../javax/microedition/media/Player" "jstatic_CLOSED" args))
(defn- NoPlayer/jstatic_NO_PLAYER [& args] (JR/call jfile "../../../../org/allbinary/media/audio/NoPlayer" "jstatic_NO_PLAYER" args))
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDExtensionSound/jnew_1 [& args] (JR/call jfile "./GDExtensionSound" "jnew_1" args))

# Java class GDGlobals
(var jproto nil)
(var jnew_0 nil)
(var jm_registerExtensionNode nil)
(var jm_extensionNode nil)
(var jm_positionSound nil)
(var jm_moveListener nil)
(var jm_masterVolume nil)
(var jm_setPlaybackVolume nil)
(var jm_setSongVolume nil)
(var jm_songLevel nil)
(var jm_setVolumeShares nil)
(var jm_setMasterVolume nil)
(var jm_playExtensionSound_1 nil)
(var jm_playExtensionSound_2 nil)
(var jm_prepareAudio nil)
(var jm_includeLoadedAudio nil)
(var jm_unloadAllAudio nil)
(var jm_removeChannels nil)
(var jm_unloadAudio nil)
(var jm_musicPaused nil)
(var jm_musicPlaying nil)
(var jm_soundPaused nil)
(var jm_soundStopped nil)
(var jm_channelIndex nil)
(var jm_channelList nil)
(var jm_stopSoundChannel nil)
(var jm_stopMusicChannel nil)
(var jm_pitch nil)
(var jm_applyPitch nil)
(var jm_trackSound nil)
(var jm_trackMusic nil)
(JR/aliasClass (curenv) "GDGlobals/")
(var Channel/jproto nil)
(var Channel/jnew_2 nil)
(var Channel/jm_setVolume nil)

# Java member class Channel
(def- jenv_Channel (make-env (curenv)))
(each jform '[
# Sound and music channels have separate identifiers and persist across scenes.
# Java class Channel
(var jproto nil)
(var jnew_2 nil)
(var jm_setVolume nil)

        
(set jm_setVolume (fn jm_setVolume [this _volume]
            (set (this :f_volume) _volume)
            (if (not (this :f_spatial))
                (do
                (JR/invoke (JR/enclosing this "GDGlobals") :jm_setPlaybackVolume (this :f_player) _volume)
                (break)))
            (var _dx (- (this :f_x) ((JR/enclosing this "GDGlobals") :f_listenerX)))
            (var _dy (- (this :f_y) ((JR/enclosing this "GDGlobals") :f_listenerY)))
            (var _dz (- (this :f_z) ((JR/enclosing this "GDGlobals") :f_listenerZ)))
            (var _distance (math/sqrt (+ (+ (* _dx _dx) (* _dy _dy)) (* _dz _dz))))
            (var _horizontal (JR/math_hypot _dx _dz))
            (var _pan (if (= _horizontal 0) 0 (/ _dx _horizontal)))
            (var _level (/ (JR/i32 (* (JR/i32 (* _volume ((JR/enclosing this "GDGlobals") :f_masterVolume))) ((JR/enclosing this "GDGlobals") :f_soundShare))) (* 10000 (max 1 _distance))))
            (var _angle (/ (* (+ _pan 1) (Math/jstatic_PI)) 4))
            (JR/invoke (this :f_player) :jm_setVolume (JR/l2i (JR/javaRound (* _level (math/cos _angle)) false)) (JR/l2i (JR/javaRound (* _level (math/sin _angle)) false)))))
        
(set jnew_2 (fn jnew_2 [_player _volume]
    (var this (JR/constructorTable @{:jclass "Channel" :jname "org.allbinary.game.canvas.Channel" :f_player nil :f_volume 0 :f_volumeFraction 0.0 :f_paused false :f_spatial false :f_x 0.0 :f_y 0.0 :f_z 0.0 :java-outer (dyn :java-outer)} jproto))
        
        
        
        
        
        
        
        
            (set (this :f_player) _player)
            (set (this :f_volume) _volume)
    this))

(set jproto @{:java-type "Channel" :java-interfaces [] :jm_setVolume jm_setVolume :jm_setVolume_1 jm_setVolume})

] (eval jform jenv_Channel))
(JR/mergeClass (curenv) jenv_Channel "Channel/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobals" :jname "org.allbinary.game.canvas.GDGlobals" :f_extensionNodes nil :f_implicitStructureStrings nil :f_selectedLeaderboardIndex 0 :f_highScoresTitle nil :f_highScoresNameArray nil :f_highScoresLongArray nil :f_masterVolume 0.0 :f_listenerX 0.0 :f_listenerY 0.0 :f_listenerZ 0.0 :f_pendingSoundPositions nil :f_songShare 0 :f_soundShare 0 :f_songVolumes nil :f_soundChannels nil :f_musicChannels nil :f_loadedSounds nil :f_extensionSounds nil :f_extraChannels nil :f_nullUtil nil :f_arrayUtil nil :f_groupFactory nil :f_commonStrings nil} jproto))
    (put this :f_extensionNodes (HashMap/jnew_0))
    (put this :f_implicitStructureStrings (HashMap/jnew_0))
    
    (put this :f_highScoresTitle "")
    (put this :f_highScoresNameArray (array/new-filled 0 nil))
    (put this :f_highScoresLongArray (JR/tagArray "J" (array/new-filled 0 0)))
    (put this :f_masterVolume 100)
    
    
    
    (put this :f_pendingSoundPositions (HashMap/jnew_0))
    (put this :f_songShare 100)
    (put this :f_soundShare 100)
    (put this :f_songVolumes (HashMap/jnew_0))
    (put this :f_soundChannels (HashMap/jnew_0))
    (put this :f_musicChannels (HashMap/jnew_0))
    (put this :f_loadedSounds (HashSet/jnew_0))
    (put this :f_extensionSounds (HashMap/jnew_0))
    (put this :f_extraChannels (HashMap/jnew_0))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_groupFactory (GroupFactory/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    this))

    
(set jm_registerExtensionNode (fn jm_registerExtensionNode [this _name _node]
        (if (not (nil? _node))
            (do
            (JR/invoke (this :f_extensionNodes) :jm_put _name _node)))))
    
(set jm_extensionNode (fn jm_extensionNode [this _name _registry]
        (if (JR/invoke (this :f_extensionNodes) :jm_containsKey _name)
            (do
            (break (JR/invoke (this :f_extensionNodes) :jm_get _name))))
        (break (JR/invoke (JR/invoke (JR/classOf _registry) :jm_getField _name) :jm_get _registry))))
    
(set jm_positionSound (fn jm_positionSound [this _index _x _y _z]
        (var _sound (JR/invoke (this :f_soundChannels) :jm_get _index))
        (if (nil? _sound)
            (do
            (JR/invoke (this :f_pendingSoundPositions) :jm_put _index @[_x _y _z])
            (break)))
        (set (_sound :f_spatial) true)
        (set (_sound :f_x) _x)
        (set (_sound :f_y) _y)
        (set (_sound :f_z) _z)
        (JR/invoke _sound :jm_setVolume (_sound :f_volume))))
    
(set jm_moveListener (fn jm_moveListener [this _x _y _z]
    (label jreturn
        (if (and (and (= (this :f_listenerX) _x) (= (this :f_listenerY) _y)) (= (this :f_listenerZ) _z))
            (do
            (return jreturn)))
        (set (this :f_listenerX) _x)
        (set (this :f_listenerY) _y)
        (set (this :f_listenerZ) _z)
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_soundChannels) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _sound (jeach jindex)) (++ jindex)
                (do
            (if (_sound :f_spatial)
                (do
                (JR/invoke _sound :jm_setVolume (_sound :f_volume))))))))))
    
(set jm_masterVolume (fn jm_masterVolume [this]
        (this :f_masterVolume)))
    
(set jm_setPlaybackVolume (fn jm_setPlaybackVolume [this _player _requested]
        (var _share (if (JR/invoke (this :f_songVolumes) :jm_containsKey _player) (this :f_songShare) (this :f_soundShare)))
        (var _level (JR/l2i (JR/javaRound (/ (* (/ (* _requested (this :f_masterVolume)) 100) _share) 100) false)))
        (JR/invoke _player :jm_setVolume _level _level)))
    
(set jm_setSongVolume (fn jm_setSongVolume [this _player _requested]
        (JR/invoke (this :f_songVolumes) :jm_put _player _requested)
        (JR/invoke this :jm_setPlaybackVolume _player _requested)))
    
(set jm_songLevel (fn jm_songLevel [this _requested]
        (JR/idiv (JR/imul _requested (this :f_songShare)) 100)))
    
(set jm_setVolumeShares (fn jm_setVolumeShares [this _songShare _soundShare]
    (label jreturn
        (if (and (= (this :f_songShare) _songShare) (= (this :f_soundShare) _soundShare))
            (do
            (return jreturn)))
        (set (this :f_songShare) _songShare)
        (set (this :f_soundShare) _soundShare)
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_songVolumes) :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _player (jeach jindex)) (++ jindex)
                (do
            (JR/invoke this :jm_setPlaybackVolume _player (JR/invoke (this :f_songVolumes) :jm_get _player)))))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_soundChannels) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _channel (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _channel :jm_setVolume (_channel :f_volume)))))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_musicChannels) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _channel (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _channel :jm_setVolume (_channel :f_volume))))))))
    
(set jm_setMasterVolume (fn jm_setMasterVolume [this _value]
        (set (this :f_masterVolume) (max 0 (min 100 _value)))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_soundChannels) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _channel (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _channel :jm_setVolume (_channel :f_volume)))))
        (do (def jeach (JR/iterableValues (JR/invoke (this :f_musicChannels) :jm_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _channel (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _channel :jm_setVolume (_channel :f_volume)))))))
    
(set jm_playExtensionSound_1 (fn jm_playExtensionSound_1 [this _name]
        (JR/invoke this :jm_playExtensionSound _name 100)))
    
(set jm_playExtensionSound_2 (fn jm_playExtensionSound_2 [this _name _volume]
        (if (or (or (or (not (JR/endsWith _name ".wav")) (JR/contains _name "/")) (JR/contains _name "\\")) (JR/contains _name ".."))
            (do
            (error (JR/newException "IllegalArgumentException" "Expected a packaged WAV resource"))))
        (if (not (JR/invoke (this :f_extensionSounds) :jm_containsKey _name))
            (do
            (JR/invoke (this :f_extensionSounds) :jm_put _name (GDExtensionSound/jnew_1 _name))))
        (var _player (JR/invoke this :jm_prepareAudio (JR/invoke (this :f_extensionSounds) :jm_get _name)))
        (JR/invoke this :jm_setPlaybackVolume _player _volume)
        (JR/invoke _player :jm_start)))
    
(set jm_prepareAudio (fn jm_prepareAudio [this _sound]
        (JR/invoke (this :f_loadedSounds) :jm_add _sound)
        (if (= (JR/invoke _sound :jm_getPlayerP) (NoPlayer/jstatic_NO_PLAYER))
            (do
            (JR/invoke _sound :jm_init)))
        (JR/invoke _sound :jm_getPlayerP)))
    
(set jm_includeLoadedAudio (fn jm_includeLoadedAudio [this _sounds]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _sounds :jm_size))
                (do
            (JR/invoke (this :f_loadedSounds) :jm_add (JR/invoke _sounds :jm_get _i)))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_unloadAllAudio (fn jm_unloadAllAudio [this _channels]
        (do (def jeach (JR/iterableValues (HashSet/jnew_1 (this :f_loadedSounds)))) (var jindex 0)
            (while (< jindex (length jeach)) (var _sound (jeach jindex)) (++ jindex)
                (do
            (JR/invoke this :jm_unloadAudio _sound))))
        (JR/invoke (this :f_musicChannels) :jm_clear)
        (JR/invoke (this :f_pendingSoundPositions) :jm_clear)
        (JR/invoke (this :f_soundChannels) :jm_clear)
        (JR/invoke (this :f_extraChannels) :jm_clear)
        (do (def jeach (JR/iterableValues _channels)) (var jindex 0)
            (while (< jindex (length jeach)) (var _list (jeach jindex)) (++ jindex)
                (do
            (if (not (nil? _list))
                (do
                (JR/invoke _list :jm_clear))))))))
    
(set jm_removeChannels (fn jm_removeChannels [_channels _player]
        (var _matching (HashSet/jnew_0))
        (do (def jeach (JR/iterableValues (JR/invoke _channels :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _index (jeach jindex)) (++ jindex)
                (do
            (if (= ((JR/invoke _channels :jm_get _index) :f_player) _player)
                (do
                (JR/invoke _matching :jm_add _index))))))
        (do (def jeach (JR/iterableValues _matching)) (var jindex 0)
            (while (< jindex (length jeach)) (var _index (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _channels :jm_remove _index))))))
    
(set jm_unloadAudio (fn jm_unloadAudio [this _sound]
        (JR/invoke (this :f_loadedSounds) :jm_remove _sound)
        (if (= (JR/invoke _sound :jm_getPlayerP) (NoPlayer/jstatic_NO_PLAYER))
            (do
            (break)))
        (var _player (JR/invoke _sound :jm_getPlayerP))
        (jm_removeChannels (this :f_soundChannels) _player)
        (jm_removeChannels (this :f_musicChannels) _player)
        (JR/invoke (this :f_songVolumes) :jm_remove _player)
        (JR/invoke _player :jm_stop)
        (JR/invoke _player :jm_deallocate)
        (JR/invoke _player :jm_close)
        (JR/invoke _sound :jm_setPlayerP (NoPlayer/jstatic_NO_PLAYER))))
    
(set jm_musicPaused (fn jm_musicPaused [this _index]
        (var _music (JR/invoke (this :f_musicChannels) :jm_get _index))
        (and (not (nil? _music)) (_music :f_paused))))
    
(set jm_musicPlaying (fn jm_musicPlaying [this _index]
        (var _music (JR/invoke (this :f_musicChannels) :jm_get _index))
        (and (and (not (nil? _music)) (not (_music :f_paused))) (= (JR/invoke (_music :f_player) :jm_getState) (Player/jstatic_STARTED)))))
    
(set jm_soundPaused (fn jm_soundPaused [this _index]
        (var _channel (JR/invoke (this :f_soundChannels) :jm_get _index))
        (and (not (nil? _channel)) (_channel :f_paused))))
    
(set jm_soundStopped (fn jm_soundStopped [this _index]
        (var _channel (JR/invoke (this :f_soundChannels) :jm_get _index))
        (if (nil? _channel)
            (do
            (break true)))
        (if (_channel :f_paused)
            (do
            (break false)))
        (var _state (JR/invoke (_channel :f_player) :jm_getState))
        (break (or (= _state (Player/jstatic_PREFETCHED)) (= _state (Player/jstatic_CLOSED))))))
    
(set jm_channelIndex (fn jm_channelIndex [this _expression _argument]
        (var _objects @["" _argument])
        (JR/invoke _expression :jm_processExtensionParams _objects (JR/tagArray "I" (array/new-filled 2 0)) (JR/tagArray "J" (array/new-filled 2 0)) (JR/tagArray "F" (array/new-filled 2 0.0)))
        (JR/invoke (JR/invoke _expression :jm_getReturnValue) :jm_intValue)))
    
(set jm_channelList (fn jm_channelList [this _channels _index]
        (if (and (>= _index 0) (< _index (length _channels)))
            (do
            (break (_channels _index))))
        (if (< _index 0)
            (do
            (error (JR/newException "IllegalArgumentException" (string "Negative channel " (JR/str _index))))))
        (if (not (JR/invoke (this :f_extraChannels) :jm_containsKey _index))
            (do
            (JR/invoke (this :f_extraChannels) :jm_put _index (BasicArrayListD/jnew_0))))
        (break (JR/invoke (this :f_extraChannels) :jm_get _index))))
    
(set jm_stopSoundChannel (fn jm_stopSoundChannel [this _index]
        (var _channel (JR/invoke (this :f_soundChannels) :jm_remove _index))
        (if (not (nil? _channel))
            (do
            (JR/invoke (_channel :f_player) :jm_stop)))))
    
(set jm_stopMusicChannel (fn jm_stopMusicChannel [this _index]
        (var _channel (JR/invoke (this :f_musicChannels) :jm_remove _index))
        (if (not (nil? _channel))
            (do
            (JR/invoke (_channel :f_player) :jm_stop)))))
    
(set jm_pitch (fn jm_pitch [_channel]
        (if (nil? _channel)
            (do
            (break 1)))
        (var _control (JR/invoke (_channel :f_player) :jm_getControl "RateControl"))
        (if (JR/instanceOf _control "RateControl")
            (do
            (break (/ (JR/invoke _control :jm_getRate) 100000.0))))
        (break 1)))
    
(set jm_applyPitch (fn jm_applyPitch [_player _pitch]
        (var _control (JR/invoke _player :jm_getControl "RateControl"))
        (if (JR/instanceOf _control "RateControl")
            (do
            (JR/invoke _control :jm_setRate (JR/l2i (JR/javaRound (* (max 0.5 (min 4 _pitch)) 100000) false)))))))
    
(set jm_trackSound (fn jm_trackSound [this _index _player _volume]
        (JR/invoke (this :f_soundChannels) :jm_put _index (JR/newInner (JR/enclosing this "GDGlobals") Channel/jnew_2 _player _volume))
        (var _pending (JR/invoke (this :f_pendingSoundPositions) :jm_remove _index))
        (if (not (nil? _pending))
            (do
            (JR/invoke this :jm_positionSound _index (_pending 0) (_pending 1) (_pending 2))))))
    
(set jm_trackMusic (fn jm_trackMusic [this _index _player _volume]
        (JR/invoke (this :f_songVolumes) :jm_put _player _volume)
        (JR/invoke (this :f_musicChannels) :jm_put _index (JR/newInner (JR/enclosing this "GDGlobals") Channel/jnew_2 _player _volume))))

(set jproto @{:java-type "GDGlobals" :java-interfaces [] :jm_registerExtensionNode jm_registerExtensionNode :types_jm_registerExtensionNode_2 ["Any" "String" "GDNode" ]  :jm_registerExtensionNode_2 jm_registerExtensionNode :jm_extensionNode jm_extensionNode :types_jm_extensionNode_2 ["Any" "String" "Any" ]  :jm_extensionNode_2 jm_extensionNode :jm_positionSound jm_positionSound :jm_positionSound_4 jm_positionSound :jm_moveListener jm_moveListener :jm_moveListener_3 jm_moveListener :jm_masterVolume jm_masterVolume :jm_masterVolume_0 jm_masterVolume :jm_setPlaybackVolume jm_setPlaybackVolume :types_jm_setPlaybackVolume_2 ["Any" "PlayerComposite" "INT" ]  :jm_setPlaybackVolume_2 jm_setPlaybackVolume :jm_setSongVolume jm_setSongVolume :types_jm_setSongVolume_2 ["Any" "PlayerComposite" "INT" ]  :jm_setSongVolume_2 jm_setSongVolume :jm_songLevel jm_songLevel :jm_songLevel_1 jm_songLevel :jm_setVolumeShares jm_setVolumeShares :jm_setVolumeShares_2 jm_setVolumeShares :jm_setMasterVolume jm_setMasterVolume :jm_setMasterVolume_1 jm_setMasterVolume :jm_playExtensionSound_1 jm_playExtensionSound_1 :types_jm_playExtensionSound_1 ["Any" "String" ]  :jm_playExtensionSound_2 jm_playExtensionSound_2 :types_jm_playExtensionSound_2 ["Any" "String" "INT" ]  :jm_prepareAudio jm_prepareAudio :types_jm_prepareAudio_1 ["Any" "Sound" ]  :jm_prepareAudio_1 jm_prepareAudio :jm_includeLoadedAudio jm_includeLoadedAudio :types_jm_includeLoadedAudio_1 ["Any" "BasicArrayList" ]  :jm_includeLoadedAudio_1 jm_includeLoadedAudio :jm_unloadAllAudio jm_unloadAllAudio :jm_unloadAllAudio_1 jm_unloadAllAudio :jm_unloadAudio jm_unloadAudio :types_jm_unloadAudio_1 ["Any" "Sound" ]  :jm_unloadAudio_1 jm_unloadAudio :jm_musicPaused jm_musicPaused :jm_musicPaused_1 jm_musicPaused :jm_musicPlaying jm_musicPlaying :jm_musicPlaying_1 jm_musicPlaying :jm_soundPaused jm_soundPaused :jm_soundPaused_1 jm_soundPaused :jm_soundStopped jm_soundStopped :jm_soundStopped_1 jm_soundStopped :jm_channelIndex jm_channelIndex :types_jm_channelIndex_2 ["Any" "GDNode" "String" ]  :jm_channelIndex_2 jm_channelIndex :jm_channelList jm_channelList :jm_channelList_2 jm_channelList :jm_stopSoundChannel jm_stopSoundChannel :jm_stopSoundChannel_1 jm_stopSoundChannel :jm_stopMusicChannel jm_stopMusicChannel :jm_stopMusicChannel_1 jm_stopMusicChannel :jm_trackSound jm_trackSound :types_jm_trackSound_3 ["Any" "INT" "PlayerComposite" "INT" ]  :jm_trackSound_3 jm_trackSound :jm_trackMusic jm_trackMusic :types_jm_trackMusic_3 ["Any" "INT" "PlayerComposite" "INT" ]  :jm_trackMusic_3 jm_trackMusic})


