# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Playback clock for an imported silent clip with equally sized strips of video frames. 
# Java class GDVideoTimeline
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_5 nil)
(var jm_toggleRequested nil)
(var jm_play nil)
(var jm_pause nil)
(var jm_playing nil)
(var jm_wasPlaying nil)
(var jm_looping nil)
(var jm_muted nil)
(var jm_loop nil)
(var jm_mute nil)
(var jm_volume_1 nil)
(var jm_volume_0 nil)
(var jm_duration nil)
(var jm_time nil)
(var jm_seek nil)
(var jm_advance nil)
(var jm_frame nil)
(var jm_strip nil)
(var jm_offset nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_5 0 1 1 false 0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_5 (fn jnew_5 [_frames _stripSize _rate _loop _volume]
    (var this (JR/constructorTable @{:jclass "GDVideoTimeline" :jname "org.allbinary.game.layout.GDVideoTimeline" :f_frames 0 :f_stripSize 0 :f_rate 0.0 :f_time 0.0 :f_playing false :f_loop false :f_muted false :f_toggleHeld false :f_playingAtToggle false :f_volume 0.0} jproto))
    
    
    
    
    
    
    
    
    
    
        (if (or (or (< _frames 0) (< _stripSize 1)) (not (> _rate 0)))
            (do
            (error (JR/newException "IllegalArgumentException" "Invalid video dimensions"))))
        (set (this :f_frames) _frames)
        (set (this :f_stripSize) _stripSize)
        (set (this :f_rate) _rate)
        (set (this :f_loop) _loop)
        (set (this :f_volume) (max 0 (min 100 _volume)))
    this))
    
(set jm_toggleRequested (fn jm_toggleRequested [this _down]
        (var _edge (and (and _down (not (this :f_toggleHeld))) (> (this :f_frames) 0)))
        (if _edge
            (do
            (set (this :f_playingAtToggle) (this :f_playing))))
        (set (this :f_toggleHeld) (and _down (> (this :f_frames) 0)))
        _edge))
    
(set jm_play (fn jm_play [this]
        (if (= (this :f_frames) 0)
            (do
            (break)))
        (if (>= (this :f_time) (JR/invoke this :jm_duration))
            (do
            (set (this :f_time) 0)))
        (set (this :f_playing) true)))
    
(set jm_pause (fn jm_pause [this]
        (set (this :f_playing) false)))
    
(set jm_playing (fn jm_playing [this]
        (this :f_playing)))
    
(set jm_wasPlaying (fn jm_wasPlaying [this]
        (this :f_playingAtToggle)))
    
(set jm_looping (fn jm_looping [this]
        (this :f_loop)))
    
(set jm_muted (fn jm_muted [this]
        (this :f_muted)))
    
(set jm_loop (fn jm_loop [this _enabled]
        (if (> (this :f_frames) 0)
            (do
            (set (this :f_loop) _enabled)))))
    
(set jm_mute (fn jm_mute [this _enabled]
        (if (> (this :f_frames) 0)
            (do
            (set (this :f_muted) _enabled)))))
    
(set jm_volume_1 (fn jm_volume_1 [this _value]
        (if (> (this :f_frames) 0)
            (do
            (set (this :f_volume) (max 0 (min 100 _value)))))))
    
(set jm_volume_0 (fn jm_volume_0 [this]
        (this :f_volume)))
    
(set jm_duration (fn jm_duration [this]
        (/ (this :f_frames) (this :f_rate))))
    
(set jm_time (fn jm_time [this]
        (this :f_time)))
    
(set jm_seek (fn jm_seek [this _seconds]
        (if (and (> (this :f_frames) 0) (not (Double/jm_isNaN _seconds)))
            (do
            (set (this :f_time) (max 0 (min (JR/invoke this :jm_duration) _seconds)))))))
    
(set jm_advance (fn jm_advance [this _milliseconds]
        (if (or (not (this :f_playing)) (JR/lle _milliseconds 0))
            (do
            (break)))
        (set (this :f_time) (+ (this :f_time) (* (JR/l2d _milliseconds) 0.001)))
        (if (>= (this :f_time) (JR/invoke this :jm_duration))
            (do
            (if (this :f_loop)
                (do
                (set (this :f_time) (% (this :f_time) (JR/invoke this :jm_duration))))
                (do
                (set (this :f_time) (JR/invoke this :jm_duration))
                (set (this :f_playing) false)))))))
    
(set jm_frame (fn jm_frame [this]
        (max 0 (min (JR/i32 (- (this :f_frames) 1)) (JR/d2i (* (this :f_time) (this :f_rate)))))))
    
(set jm_strip (fn jm_strip [this]
        (JR/idiv (JR/invoke this :jm_frame) (this :f_stripSize))))
    
(set jm_offset (fn jm_offset [this]
        (JR/irem (JR/invoke this :jm_frame) (this :f_stripSize))))

(set jproto @{:java-type "GDVideoTimeline" :java-interfaces [] :jm_toggleRequested jm_toggleRequested :jm_toggleRequested_1 jm_toggleRequested :jm_play jm_play :jm_play_0 jm_play :jm_pause jm_pause :jm_pause_0 jm_pause :jm_playing jm_playing :jm_playing_0 jm_playing :jm_wasPlaying jm_wasPlaying :jm_wasPlaying_0 jm_wasPlaying :jm_looping jm_looping :jm_looping_0 jm_looping :jm_muted jm_muted :jm_muted_0 jm_muted :jm_loop jm_loop :jm_loop_1 jm_loop :jm_mute jm_mute :jm_mute_1 jm_mute :jm_volume_1 jm_volume_1 :jm_volume_0 jm_volume_0 :jm_duration jm_duration :jm_duration_0 jm_duration :jm_time jm_time :jm_time_0 jm_time :jm_seek jm_seek :jm_seek_1 jm_seek :jm_advance jm_advance :jm_advance_1 jm_advance :jm_frame jm_frame :jm_frame_0 jm_frame :jm_strip jm_strip :jm_strip_0 jm_strip :jm_offset jm_offset :jm_offset_0 jm_offset})


