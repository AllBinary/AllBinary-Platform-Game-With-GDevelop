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

(ns GDGlobals)

(JR/register 'GDGlobals nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :extensionNodes nil)
  (JR/fdefault this :implicitStructureStrings nil)
  (JR/fdefault this :selectedLeaderboardIndex 0)
  (JR/fdefault this :highScoresTitle nil)
  (JR/fdefault this :highScoresNameArray nil)
  (JR/fdefault this :highScoresLongArray nil)
  (JR/fdefault this :masterVolume 0.0)
  (JR/fdefault this :listenerX 0.0)
  (JR/fdefault this :listenerY 0.0)
  (JR/fdefault this :listenerZ 0.0)
  (JR/fdefault this :pendingSoundPositions nil)
  (JR/fdefault this :songShare 0)
  (JR/fdefault this :soundShare 0)
  (JR/fdefault this :songVolumes nil)
  (JR/fdefault this :soundChannels nil)
  (JR/fdefault this :musicChannels nil)
  (JR/fdefault this :loadedSounds nil)
  (JR/fdefault this :extensionSounds nil)
  (JR/fdefault this :extraChannels nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :groupFactory nil)
  (JR/fdefault this :commonStrings nil)
    (JR/fset this :extensionNodes (JR/jvm-new java.util.HashMap))
    (JR/fset this :implicitStructureStrings (JR/jvm-new java.util.HashMap))
    (JR/fset this :highScoresTitle "")
    (JR/fset this :highScoresNameArray (JR/anew "String" 1 0))
    (JR/fset this :highScoresLongArray (JR/anew "LONG" 1 0))
    (JR/fset this :masterVolume 100.0)
    (JR/fset this :pendingSoundPositions (JR/jvm-new java.util.HashMap))
    (JR/fset this :songShare 100)
    (JR/fset this :soundShare 100)
    (JR/fset this :songVolumes (JR/jvm-new java.util.HashMap))
    (JR/fset this :soundChannels (JR/jvm-new java.util.HashMap))
    (JR/fset this :musicChannels (JR/jvm-new java.util.HashMap))
    (JR/fset this :loadedSounds (JR/jvm-new java.util.HashSet))
    (JR/fset this :extensionSounds (JR/jvm-new java.util.HashMap))
    (JR/fset this :extraChannels (JR/jvm-new java.util.HashMap))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :groupFactory (JR/scall 'GroupFactory :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGlobals)] (jinit_0 o) o))

    
(defn jm_registerExtensionNode_2 [this p_name p_node]
  (let [ l_name p_name l_node p_node]
        (if (some? l_node)
            (do
            (JR/invoke (JR/fget this :extensionNodes) :jm_put_2 l_name l_node)))))
(JR/signature 'GDGlobals :jm_registerExtensionNode_2 "Ljava/lang/String;Lorg/allbinary/game/layout/GDNode;" 'jm_registerExtensionNode_2)

    
(defn jm_extensionNode_2 [this p_name p_registry]
  (let [ l_name p_name l_registry p_registry](JR/method
        (if (JR/invoke (JR/fget this :extensionNodes) :jm_containsKey_1 l_name)
            (do
            (JR/jreturn (JR/invoke (JR/fget this :extensionNodes) :jm_get_1 l_name))))
        (JR/invoke (JR/invoke (JR/class-name l_registry) :jm_getField_1 l_name) :jm_get_1 l_registry))))
(JR/signature 'GDGlobals :jm_extensionNode_2 "Ljava/lang/String;Ljava/lang/Object;" 'jm_extensionNode_2)

    
(defn jm_positionSound_4 [this p_index p_x p_y p_z]
  (let [ l_index p_index l_x p_x l_y p_y l_z p_z l_sound (volatile! nil)](JR/method
        (vreset! l_sound (JR/invoke (JR/fget this :soundChannels) :jm_get_1 l_index))
        (if (nil? @l_sound)
            (do
            (JR/invoke (JR/fget this :pendingSoundPositions) :jm_put_2 l_index (JR/afrom "DOUBLE" 1 [l_x l_y l_z]))
            (JR/jreturn)))
        (JR/fset @l_sound :spatial true)
        (JR/fset @l_sound :x l_x)
        (JR/fset @l_sound :y l_y)
        (JR/fset @l_sound :z l_z)
        (JR/invoke @l_sound :jm_setVolume_1 (JR/fget @l_sound :volume)))))
(JR/signature 'GDGlobals :jm_positionSound_4 "IDDD" 'jm_positionSound_4)

    
(defn jm_moveListener_3 [this p_x p_y p_z]
  (let [ l_x p_x l_y p_y l_z p_z l_ (volatile! nil) l_sound (volatile! nil)](JR/method
        (if (and (and (== (JR/fget this :listenerX) l_x) (== (JR/fget this :listenerY) l_y)) (== (JR/fget this :listenerZ) l_z))
            (do
            (JR/jreturn)))
        (JR/fset this :listenerX l_x)
        (JR/fset this :listenerY l_y)
        (JR/fset this :listenerZ l_z)
        (let [jfe_N84685 (JR/invoke (JR/fget this :soundChannels) :jm_values_0) jfi_N84685 (volatile! 0)]
            (JR/jfor false false (< @jfi_N84685 (JR/alen jfe_N84685)) (vswap! jfi_N84685 inc) (vreset! l_sound (JR/aget* jfe_N84685 @jfi_N84685))
            (if (JR/fget @l_sound :spatial)
                (do
                (JR/invoke @l_sound :jm_setVolume_1 (JR/fget @l_sound :volume)))))))))
(JR/signature 'GDGlobals :jm_moveListener_3 "DDD" 'jm_moveListener_3)

    
(defn jm_masterVolume_0 [this]
  (let []
        (JR/fget this :masterVolume)))

    
(defn jm_setPlaybackVolume_2 [this p_player p_requested]
  (let [ l_player p_player l_requested p_requested l_share (volatile! nil) l_level (volatile! nil)]
        (vreset! l_share (if (JR/invoke (JR/fget this :songVolumes) :jm_containsKey_1 l_player) (JR/fget this :songShare) (JR/fget this :soundShare)))
        (vreset! l_level (JR/i32 (java.lang.Math/round (double (/ (double (* (/ (double (* (double (JR/c2i l_requested)) (JR/fget this :masterVolume))) 100.0) (double (JR/c2i @l_share)))) 100.0)))))
        (JR/invoke l_player :jm_setVolume_2 @l_level @l_level)))
(JR/signature 'GDGlobals :jm_setPlaybackVolume_2 "Lorg/allbinary/media/audio/PlayerComposite;I" 'jm_setPlaybackVolume_2)

    
(defn jm_setSongVolume_2 [this p_player p_requested]
  (let [ l_player p_player l_requested p_requested]
        (JR/invoke (JR/fget this :songVolumes) :jm_put_2 l_player l_requested)
        (JR/invoke this :jm_setPlaybackVolume_2 l_player l_requested)))
(JR/signature 'GDGlobals :jm_setSongVolume_2 "Lorg/allbinary/media/audio/PlayerComposite;I" 'jm_setSongVolume_2)

    
(defn jm_songLevel_1 [this p_requested]
  (let [ l_requested p_requested]
        (JR/idiv (unchecked-int (unchecked-multiply l_requested (JR/fget this :songShare))) 100)))
(JR/signature 'GDGlobals :jm_songLevel_1 "I" 'jm_songLevel_1)

    
(defn jm_setVolumeShares_2 [this p_songShare p_soundShare]
  (let [ l_songShare p_songShare l_soundShare p_soundShare l_ (volatile! nil) l_player (volatile! nil) l_ (volatile! nil) l_channel (volatile! nil) l_ (volatile! nil)](JR/method
        (if (and (== (JR/fget this :songShare) l_songShare) (== (JR/fget this :soundShare) l_soundShare))
            (do
            (JR/jreturn)))
        (JR/fset this :songShare l_songShare)
        (JR/fset this :soundShare l_soundShare)
        (let [jfe_N85762 (JR/invoke (JR/invoke (JR/fget this :songVolumes) :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N85762 :jm_hasNext_0) (vreset! l_player (JR/invoke jfe_N85762 :jm_next_0))
            (JR/invoke this :jm_setPlaybackVolume_2 @l_player (JR/invoke (JR/fget this :songVolumes) :jm_get_1 @l_player))))
        (let [jfe_N85878 (JR/invoke (JR/fget this :soundChannels) :jm_values_0) jfi_N85878 (volatile! 0)]
            (JR/jfor false false (< @jfi_N85878 (JR/alen jfe_N85878)) (vswap! jfi_N85878 inc) (vreset! l_channel (JR/aget* jfe_N85878 @jfi_N85878))
            (JR/invoke @l_channel :jm_setVolume_1 (JR/fget @l_channel :volume))))
        (let [jfe_N85977 (JR/invoke (JR/fget this :musicChannels) :jm_values_0) jfi_N85977 (volatile! 0)]
            (JR/jfor false false (< @jfi_N85977 (JR/alen jfe_N85977)) (vswap! jfi_N85977 inc) (vreset! l_channel (JR/aget* jfe_N85977 @jfi_N85977))
            (JR/invoke @l_channel :jm_setVolume_1 (JR/fget @l_channel :volume)))))))
(JR/signature 'GDGlobals :jm_setVolumeShares_2 "II" 'jm_setVolumeShares_2)

    
(defn jm_setMasterVolume_1 [this p_value]
  (let [ l_value p_value l_ (volatile! nil) l_channel (volatile! nil) l_ (volatile! nil)]
        (JR/fset this :masterVolume (max 0 (min 100 l_value)))
        (let [jfe_N86218 (JR/invoke (JR/fget this :soundChannels) :jm_values_0) jfi_N86218 (volatile! 0)]
            (JR/jfor false false (< @jfi_N86218 (JR/alen jfe_N86218)) (vswap! jfi_N86218 inc) (vreset! l_channel (JR/aget* jfe_N86218 @jfi_N86218))
            (JR/invoke @l_channel :jm_setVolume_1 (JR/fget @l_channel :volume))))
        (let [jfe_N86317 (JR/invoke (JR/fget this :musicChannels) :jm_values_0) jfi_N86317 (volatile! 0)]
            (JR/jfor false false (< @jfi_N86317 (JR/alen jfe_N86317)) (vswap! jfi_N86317 inc) (vreset! l_channel (JR/aget* jfe_N86317 @jfi_N86317))
            (JR/invoke @l_channel :jm_setVolume_1 (JR/fget @l_channel :volume))))))
(JR/signature 'GDGlobals :jm_setMasterVolume_1 "D" 'jm_setMasterVolume_1)

    
(defn jm_playExtensionSound_1 [this p_name]
  (let [ l_name p_name]
        (JR/invoke this :jm_playExtensionSound_2 l_name 100)))
(JR/signature 'GDGlobals :jm_playExtensionSound_1 "Ljava/lang/String;" 'jm_playExtensionSound_1)

    
(defn jm_playExtensionSound_2 [this p_name p_volume]
  (let [ l_name p_name l_volume p_volume l_player (volatile! nil)]
        (if (or (or (or (not (JR/invoke l_name :jm_endsWith_1 ".wav")) (JR/invoke l_name :jm_contains_1 "/")) (JR/invoke l_name :jm_contains_1 "\\")) (JR/invoke l_name :jm_contains_1 ".."))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Expected a packaged WAV resource"))))
        (if (not (JR/invoke (JR/fget this :extensionSounds) :jm_containsKey_1 l_name))
            (do
            (JR/invoke (JR/fget this :extensionSounds) :jm_put_2 l_name (GDExtensionSound/jnew_1 l_name))))
        (vreset! l_player (JR/invoke this :jm_prepareAudio_1 (JR/invoke (JR/fget this :extensionSounds) :jm_get_1 l_name)))
        (JR/invoke this :jm_setPlaybackVolume_2 @l_player l_volume)
        (JR/invoke @l_player :jm_start_0)))
(JR/signature 'GDGlobals :jm_playExtensionSound_2 "Ljava/lang/String;I" 'jm_playExtensionSound_2)

    
(defn jm_prepareAudio_1 [this p_sound]
  (let [ l_sound p_sound]
        (JR/invoke (JR/fget this :loadedSounds) :jm_add_1 l_sound)
        (if (JR/eq (JR/invoke l_sound :jm_getPlayerP_0) (JR/sget 'NoPlayer "NO_PLAYER"))
            (do
            (JR/invoke l_sound :jm_init_0)))
        (JR/invoke l_sound :jm_getPlayerP_0)))
(JR/signature 'GDGlobals :jm_prepareAudio_1 "Lorg/allbinary/media/audio/Sound;" 'jm_prepareAudio_1)

    
(defn jm_includeLoadedAudio_1 [this p_sounds]
  (let [ l_sounds p_sounds l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_sounds :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (JR/invoke (JR/fget this :loadedSounds) :jm_add_1 (JR/invoke l_sounds :jm_get_1 @l_i))))))
(JR/signature 'GDGlobals :jm_includeLoadedAudio_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_includeLoadedAudio_1)

    
(defn jm_unloadAllAudio_1 [this p_channels]
  (let [ l_channels p_channels l_ (volatile! nil) l_sound (volatile! nil) l_ (volatile! nil) l_list (volatile! nil)]
        (let [jfe_N87742 (JR/invoke (JR/jvm-new java.util.HashSet (JR/fget this :loadedSounds)) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N87742 :jm_hasNext_0) (vreset! l_sound (JR/invoke jfe_N87742 :jm_next_0))
            (JR/invoke this :jm_unloadAudio_1 @l_sound)))
        (JR/invoke (JR/fget this :musicChannels) :jm_clear_0)
        (JR/invoke (JR/fget this :pendingSoundPositions) :jm_clear_0)
        (JR/invoke (JR/fget this :soundChannels) :jm_clear_0)
        (JR/invoke (JR/fget this :extraChannels) :jm_clear_0)
        (let [jfe_N87938 l_channels jfi_N87938 (volatile! 0)]
            (JR/jfor false false (< @jfi_N87938 (JR/alen jfe_N87938)) (vswap! jfi_N87938 inc) (vreset! l_list (JR/aget* jfe_N87938 @jfi_N87938))
            (if (some? @l_list)
                (do
                (JR/invoke @l_list :jm_clear_0)))))))
(JR/signature 'GDGlobals :jm_unloadAllAudio_1 "[Lorg/allbinary/util/BasicArrayList;" 'jm_unloadAllAudio_1)

    
(defn jm_removeChannels_2 [p_channels p_player]
  (let [this nil l_channels p_channels l_player p_player l_matching (volatile! nil) l_ (volatile! nil) l_index (volatile! nil) l_ (volatile! nil)]
        (vreset! l_matching (JR/jvm-new java.util.HashSet))
        (let [jfe_N88174 (JR/invoke (JR/invoke l_channels :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N88174 :jm_hasNext_0) (vreset! l_index (JR/invoke jfe_N88174 :jm_next_0))
            (if (JR/eq (JR/fget (JR/invoke l_channels :jm_get_1 @l_index) :player) l_player)
                (do
                (JR/invoke @l_matching :jm_add_1 @l_index)))))
        (let [jfe_N88321 (JR/invoke @l_matching :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N88321 :jm_hasNext_0) (vreset! l_index (JR/invoke jfe_N88321 :jm_next_0))
            (JR/invoke l_channels :jm_remove_1 @l_index)))))

    
(defn jm_unloadAudio_1 [this p_sound]
  (let [ l_sound p_sound l_player (volatile! nil)](JR/method
        (JR/invoke (JR/fget this :loadedSounds) :jm_remove_1 l_sound)
        (if (JR/eq (JR/invoke l_sound :jm_getPlayerP_0) (JR/sget 'NoPlayer "NO_PLAYER"))
            (do
            (JR/jreturn)))
        (vreset! l_player (JR/invoke l_sound :jm_getPlayerP_0))
        (GDGlobals/jm_removeChannels_2 (JR/fget this :soundChannels) @l_player)
        (GDGlobals/jm_removeChannels_2 (JR/fget this :musicChannels) @l_player)
        (JR/invoke (JR/fget this :songVolumes) :jm_remove_1 @l_player)
        (JR/invoke @l_player :jm_stop_0)
        (JR/invoke @l_player :jm_deallocate_0)
        (JR/invoke @l_player :jm_close_0)
        (JR/invoke l_sound :jm_setPlayerP_1 (JR/sget 'NoPlayer "NO_PLAYER")))))
(JR/signature 'GDGlobals :jm_unloadAudio_1 "Lorg/allbinary/media/audio/Sound;" 'jm_unloadAudio_1)

    
(defn jm_musicPaused_1 [this p_index]
  (let [ l_index p_index l_music (volatile! nil)]
        (vreset! l_music (JR/invoke (JR/fget this :musicChannels) :jm_get_1 l_index))
        (and (some? @l_music) (JR/fget @l_music :paused))))
(JR/signature 'GDGlobals :jm_musicPaused_1 "I" 'jm_musicPaused_1)

    
(defn jm_musicPlaying_1 [this p_index]
  (let [ l_index p_index l_music (volatile! nil)]
        (vreset! l_music (JR/invoke (JR/fget this :musicChannels) :jm_get_1 l_index))
        (and (and (some? @l_music) (not (JR/fget @l_music :paused))) (== (JR/invoke (JR/fget @l_music :player) :jm_getState_0) (JR/sget 'Player "STARTED")))))
(JR/signature 'GDGlobals :jm_musicPlaying_1 "I" 'jm_musicPlaying_1)

    
(defn jm_soundPaused_1 [this p_index]
  (let [ l_index p_index l_channel (volatile! nil)]
        (vreset! l_channel (JR/invoke (JR/fget this :soundChannels) :jm_get_1 l_index))
        (and (some? @l_channel) (JR/fget @l_channel :paused))))
(JR/signature 'GDGlobals :jm_soundPaused_1 "I" 'jm_soundPaused_1)

    
(defn jm_soundStopped_1 [this p_index]
  (let [ l_index p_index l_channel (volatile! nil) l_state (volatile! nil)](JR/method
        (vreset! l_channel (JR/invoke (JR/fget this :soundChannels) :jm_get_1 l_index))
        (if (nil? @l_channel)
            (do
            (JR/jreturn true)))
        (if (JR/fget @l_channel :paused)
            (do
            (JR/jreturn false)))
        (vreset! l_state (JR/invoke (JR/fget @l_channel :player) :jm_getState_0))
        (or (== @l_state (JR/sget 'Player "PREFETCHED")) (== @l_state (JR/sget 'Player "CLOSED"))))))
(JR/signature 'GDGlobals :jm_soundStopped_1 "I" 'jm_soundStopped_1)

    
(defn jm_channelIndex_2 [this p_expression p_argument]
  (let [ l_expression p_expression l_argument p_argument l_objects (volatile! nil)]
        (vreset! l_objects (JR/afrom "Object" 1 ["" l_argument]))
        (JR/invoke l_expression :jm_processExtensionParams_4 @l_objects (JR/anew "INT" 1 2) (JR/anew "LONG" 1 2) (JR/anew "FLOAT" 1 2))
        (JR/invoke (JR/invoke l_expression :jm_getReturnValue_0) :jm_intValue_0)))
(JR/signature 'GDGlobals :jm_channelIndex_2 "Lorg/allbinary/game/layout/GDNode;Ljava/lang/String;" 'jm_channelIndex_2)

    
(defn jm_channelList_2 [this p_channels p_index]
  (let [ l_channels p_channels l_index p_index](JR/method
        (if (and (>= l_index 0) (< l_index (JR/alen l_channels)))
            (do
            (JR/jreturn (JR/aget* l_channels l_index))))
        (if (< l_index 0)
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException (str (JR/s "Negative channel ") (JR/s l_index))))))
        (if (not (JR/invoke (JR/fget this :extraChannels) :jm_containsKey_1 l_index))
            (do
            (JR/invoke (JR/fget this :extraChannels) :jm_put_2 l_index (BasicArrayListD/jnew_0))))
        (JR/invoke (JR/fget this :extraChannels) :jm_get_1 l_index))))
(JR/signature 'GDGlobals :jm_channelList_2 "[Lorg/allbinary/util/BasicArrayList;I" 'jm_channelList_2)

    
(defn jm_stopSoundChannel_1 [this p_index]
  (let [ l_index p_index l_channel (volatile! nil)]
        (vreset! l_channel (JR/invoke (JR/fget this :soundChannels) :jm_remove_1 l_index))
        (if (some? @l_channel)
            (do
            (JR/invoke (JR/fget @l_channel :player) :jm_stop_0)))))
(JR/signature 'GDGlobals :jm_stopSoundChannel_1 "I" 'jm_stopSoundChannel_1)

    
(defn jm_stopMusicChannel_1 [this p_index]
  (let [ l_index p_index l_channel (volatile! nil)]
        (vreset! l_channel (JR/invoke (JR/fget this :musicChannels) :jm_remove_1 l_index))
        (if (some? @l_channel)
            (do
            (JR/invoke (JR/fget @l_channel :player) :jm_stop_0)))))
(JR/signature 'GDGlobals :jm_stopMusicChannel_1 "I" 'jm_stopMusicChannel_1)

    
(defn jm_pitch_1 [p_channel]
  (let [this nil l_channel p_channel l_control (volatile! nil)](JR/method
        (if (nil? l_channel)
            (do
            (JR/jreturn 1.0)))
        (vreset! l_control (JR/invoke (JR/fget l_channel :player) :jm_getControl_1 "RateControl"))
        (if (JR/instance-of @l_control 'RateControl)
            (do
            (JR/jreturn (/ (double (double (JR/c2i (JR/invoke @l_control :jm_getRate_0)))) 100000.0))))
        1.0)))

    
(defn jm_applyPitch_2 [p_player p_pitch]
  (let [this nil l_player p_player l_pitch p_pitch l_control (volatile! nil)]
        (vreset! l_control (JR/invoke l_player :jm_getControl_1 "RateControl"))
        (if (JR/instance-of @l_control 'RateControl)
            (do
            (JR/invoke @l_control :jm_setRate_1 (JR/i32 (java.lang.Math/round (double (* (max 0.5 (min 4 l_pitch)) 100000)))))))))

    
(defn jm_trackSound_3 [this p_index p_player p_volume]
  (let [ l_index p_index l_player p_player l_volume p_volume l_pending (volatile! nil)]
        (JR/invoke (JR/fget this :soundChannels) :jm_put_2 l_index (GDGlobals_Channel/jnew_2 this l_player l_volume))
        (vreset! l_pending (JR/invoke (JR/fget this :pendingSoundPositions) :jm_remove_1 l_index))
        (if (some? @l_pending)
            (do
            (JR/invoke this :jm_positionSound_4 l_index (JR/aget* @l_pending 0) (JR/aget* @l_pending 1) (JR/aget* @l_pending 2))))))
(JR/signature 'GDGlobals :jm_trackSound_3 "ILorg/allbinary/media/audio/PlayerComposite;I" 'jm_trackSound_3)

    
(defn jm_trackMusic_3 [this p_index p_player p_volume]
  (let [ l_index p_index l_player p_player l_volume p_volume]
        (JR/invoke (JR/fget this :songVolumes) :jm_put_2 l_player l_volume)
        (JR/invoke (JR/fget this :musicChannels) :jm_put_2 l_index (GDGlobals_Channel/jnew_2 this l_player l_volume))))
(JR/signature 'GDGlobals :jm_trackMusic_3 "ILorg/allbinary/media/audio/PlayerComposite;I" 'jm_trackMusic_3)


;; Sound and music channels have separate identifiers and persist across scenes.
(ns GDGlobals_Channel)

(JR/register 'GDGlobals_Channel nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :player nil)
  (JR/fdefault this :volume 0)
  (JR/fdefault this :volumeFraction 0.0)
  (JR/fdefault this :paused false)
  (JR/fdefault this :spatial false)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :z 0.0)
  this)

        
(defn jm_setVolume_1 [this p_volume]
  (let [ l_volume p_volume l_dx (volatile! nil) l_dy (volatile! nil) l_dz (volatile! nil) l_distance (volatile! nil) l_horizontal (volatile! nil) l_pan (volatile! nil) l_level (volatile! nil) l_angle (volatile! nil)](JR/method
            (JR/fset this :volume l_volume)
            (if (not (JR/fget this :spatial))
                (do
                (JR/invoke (JR/enclosing this 'GDGlobals) :jm_setPlaybackVolume_2 (JR/fget this :player) l_volume)
                (JR/jreturn)))
            (vreset! l_dx (- (JR/fget this :x) (JR/fget (JR/enclosing this 'GDGlobals) :listenerX)))
            (vreset! l_dy (- (JR/fget this :y) (JR/fget (JR/enclosing this 'GDGlobals) :listenerY)))
            (vreset! l_dz (- (JR/fget this :z) (JR/fget (JR/enclosing this 'GDGlobals) :listenerZ)))
            (vreset! l_distance (java.lang.Math/sqrt (double (JR/add (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)) (* @l_dz @l_dz)))))
            (vreset! l_horizontal (java.lang.Math/hypot (double @l_dx) (double @l_dz)))
            (vreset! l_pan (if (== @l_horizontal 0.0) 0 (/ (double @l_dx) @l_horizontal)))
            (vreset! l_level (JR/div (* (* l_volume (JR/fget (JR/enclosing this 'GDGlobals) :masterVolume)) (JR/fget (JR/enclosing this 'GDGlobals) :soundShare)) (* 10000 (max 1 @l_distance))))
            (vreset! l_angle (/ (double (* (JR/add @l_pan 1.0) java.lang.Math/PI)) 4.0))
            (JR/invoke (JR/fget this :player) :jm_setVolume_2 (JR/i32 (java.lang.Math/round (double (* @l_level (java.lang.Math/cos (double @l_angle)))))) (JR/i32 (java.lang.Math/round (double (* @l_level (java.lang.Math/sin (double @l_angle))))))))))
(JR/signature 'GDGlobals_Channel :jm_setVolume_1 "I" 'jm_setVolume_1)

        
(defn jinit_2 [this p_player p_volume]
  (let [ l_player p_player l_volume p_volume]
    nil (jinitfields this)
            (JR/fset this :player l_player)
            (JR/fset this :volume l_volume))
  this)

(defn jnew_2 [jouter p_player p_volume ]
  (let [o (JR/alloc 'GDGlobals_Channel)] (JR/fset o :jouter jouter) (jinit_2 o p_player p_volume) o))



