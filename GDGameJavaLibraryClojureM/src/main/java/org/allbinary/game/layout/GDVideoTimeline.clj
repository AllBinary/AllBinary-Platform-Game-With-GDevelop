;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

;; Playback clock for an imported silent clip with equally sized strips of video frames. 
(ns GDVideoTimeline)

(JR/register 'GDVideoTimeline nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDVideoTimeline/jnew_5 0 1 1 false 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :frames 0)
  (JR/fdefault this :stripSize 0)
  (JR/fdefault this :rate 0.0)
  (JR/fdefault this :time 0.0)
  (JR/fdefault this :playing false)
  (JR/fdefault this :loop false)
  (JR/fdefault this :muted false)
  (JR/fdefault this :toggleHeld false)
  (JR/fdefault this :playingAtToggle false)
  (JR/fdefault this :volume 0.0)
  this)

    
(defn jinit_5 [this p_frames p_stripSize p_rate p_loop p_volume]
  (let [ l_frames p_frames l_stripSize p_stripSize l_rate p_rate l_loop p_loop l_volume p_volume]
    nil (jinitfields this)
        (if (or (or (< l_frames 0) (< l_stripSize 1)) (not (> l_rate 0.0)))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid video dimensions"))))
        (JR/fset this :frames l_frames)
        (JR/fset this :stripSize l_stripSize)
        (JR/fset this :rate l_rate)
        (JR/fset this :loop l_loop)
        (JR/fset this :volume (max 0 (min 100 l_volume))))
  this)

(defn jnew_5 [p_frames p_stripSize p_rate p_loop p_volume ]
  (let [o (JR/alloc 'GDVideoTimeline)] (jinit_5 o p_frames p_stripSize p_rate p_loop p_volume) o))

    
(defn jm_toggleRequested_1 [this p_down]
  (let [ l_down p_down l_edge (volatile! nil)]
        (vreset! l_edge (and (and l_down (not (JR/fget this :toggleHeld))) (> (JR/fget this :frames) 0)))
        (if @l_edge
            (do
            (JR/fset this :playingAtToggle (JR/fget this :playing))))
        (JR/fset this :toggleHeld (and l_down (> (JR/fget this :frames) 0)))
        @l_edge))
(JR/signature 'GDVideoTimeline :jm_toggleRequested_1 "Z" 'jm_toggleRequested_1)

    
(defn jm_play_0 [this]
  (let [](JR/method
        (if (== (JR/fget this :frames) 0)
            (do
            (JR/jreturn)))
        (if (>= (JR/fget this :time) (GDVideoTimeline/jm_duration_0 this))
            (do
            (JR/fset this :time 0.0)))
        (JR/fset this :playing true))))

    
(defn jm_pause_0 [this]
  (let []
        (JR/fset this :playing false)))

    
(defn jm_playing_0 [this]
  (let []
        (JR/fget this :playing)))

    
(defn jm_wasPlaying_0 [this]
  (let []
        (JR/fget this :playingAtToggle)))

    
(defn jm_looping_0 [this]
  (let []
        (JR/fget this :loop)))

    
(defn jm_muted_0 [this]
  (let []
        (JR/fget this :muted)))

    
(defn jm_loop_1 [this p_enabled]
  (let [ l_enabled p_enabled]
        (if (> (JR/fget this :frames) 0)
            (do
            (JR/fset this :loop l_enabled)))))
(JR/signature 'GDVideoTimeline :jm_loop_1 "Z" 'jm_loop_1)

    
(defn jm_mute_1 [this p_enabled]
  (let [ l_enabled p_enabled]
        (if (> (JR/fget this :frames) 0)
            (do
            (JR/fset this :muted l_enabled)))))
(JR/signature 'GDVideoTimeline :jm_mute_1 "Z" 'jm_mute_1)

    
(defn jm_volume_1 [this p_value]
  (let [ l_value p_value]
        (if (> (JR/fget this :frames) 0)
            (do
            (JR/fset this :volume (max 0 (min 100 l_value)))))))
(JR/signature 'GDVideoTimeline :jm_volume_1 "D" 'jm_volume_1)

    
(defn jm_volume_0 [this]
  (let []
        (JR/fget this :volume)))

    
(defn jm_duration_0 [this]
  (let []
        (/ (double (double (JR/c2i (JR/fget this :frames)))) (JR/fget this :rate))))

    
(defn jm_time_0 [this]
  (let []
        (JR/fget this :time)))

    
(defn jm_seek_1 [this p_seconds]
  (let [ l_seconds p_seconds]
        (if (and (> (JR/fget this :frames) 0) (not (java.lang.Double/isNaN l_seconds)))
            (do
            (JR/fset this :time (max 0 (min (GDVideoTimeline/jm_duration_0 this) l_seconds)))))))
(JR/signature 'GDVideoTimeline :jm_seek_1 "D" 'jm_seek_1)

    
(defn jm_advance_1 [this p_milliseconds]
  (let [ l_milliseconds p_milliseconds](JR/method
        (if (or (not (JR/fget this :playing)) (<= l_milliseconds 0))
            (do
            (JR/jreturn)))
        (JR/fset this :time (JR/add (JR/fget this :time) (* (double (JR/c2i l_milliseconds)) 0.001)))
        (if (>= (JR/fget this :time) (GDVideoTimeline/jm_duration_0 this))
            (do
            (if (JR/fget this :loop)
                (do
                (JR/fset this :time (rem (JR/fget this :time) (GDVideoTimeline/jm_duration_0 this))))
                (do
                (JR/fset this :time (GDVideoTimeline/jm_duration_0 this))
                (JR/fset this :playing false))))))))
(JR/signature 'GDVideoTimeline :jm_advance_1 "J" 'jm_advance_1)

    
(defn jm_frame_0 [this]
  (let []
        (max 0 (min (unchecked-int (unchecked-subtract (JR/fget this :frames) 1)) (JR/d2i (* (JR/fget this :time) (JR/fget this :rate)))))))

    
(defn jm_strip_0 [this]
  (let []
        (JR/idiv (GDVideoTimeline/jm_frame_0 this) (JR/fget this :stripSize))))

    
(defn jm_offset_0 [this]
  (let []
        (rem (GDVideoTimeline/jm_frame_0 this) (JR/fget this :stripSize))))



