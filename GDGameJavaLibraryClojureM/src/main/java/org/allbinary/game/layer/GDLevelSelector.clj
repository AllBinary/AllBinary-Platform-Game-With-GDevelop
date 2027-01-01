;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Grid and map buttons use the authored tile order, including snake layouts. 
(ns GDLevelSelector)

(JR/register 'GDLevelSelector nil '[])

(def jsv_NONE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (GDLevelSelector/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :positions nil)
  (JR/fdefault this :total 0)
  (JR/fdefault this :slots 0)
  (JR/fdefault this :atlas nil)
  (JR/fdefault this :showStars false)
  (JR/fdefault this :stars nil)
  (JR/fdefault this :unlocked 0)
  (JR/fdefault this :chosen 0)
  (JR/fdefault this :page 0)
    (JR/fset this :stars (JR/anew "Object" 1 0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (JR/fset this :positions (JR/anew "INT" 1 0))
        (JR/fset this :total 0)
        (JR/fset this :slots 0)
        (JR/fset this :atlas (JR/anew "Object" 1 0))
        (JR/fset this :showStars false))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDLevelSelector)] (jinit_0 o) o))

    
(defn jinit_5 [this p_resource p_count p_available p_showStars p_positions]
  (let [ l_resource p_resource l_count p_count l_available p_available l_showStars p_showStars l_positions p_positions]
    nil (jinitfields this)
        (JR/fset this :positions l_positions)
        (JR/fset this :total l_count)
        (JR/fset this :unlocked l_available)
        (JR/fset this :slots (unchecked-int (unchecked-subtract (JR/idiv (JR/alen l_positions) 2) 3)))
        (JR/fset this :showStars l_showStars)
        (JR/fset this :atlas (JR/afrom "Object" 1 [(JR/scall 'GDWorldImage :jm_load_1 l_resource)])))
  this)

(defn jnew_5 [p_resource p_count p_available p_showStars p_positions ]
  (let [o (JR/alloc 'GDLevelSelector)] (jinit_5 o p_resource p_count p_available p_showStars p_positions) o))

    
(defn jm_setStars_1 [this p_values]
  (let [ l_values p_values]
        (JR/fset this :stars l_values)))
(JR/signature 'GDLevelSelector :jm_setStars_1 "[Ljava/lang/Object;" 'jm_setStars_1)

    
(defn jm_goToLevel_1 [this p_level]
  (let [ l_level p_level]
        (if (> (JR/fget this :slots) 0)
            (do
            (JR/fset this :page (JR/div (max 0 (- (min l_level (JR/fget this :total)) 1)) (JR/fget this :slots)))))))
(JR/signature 'GDLevelSelector :jm_goToLevel_1 "I" 'jm_goToLevel_1)

    
(defn jm_click_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_dx (volatile! nil) l_dy (volatile! nil) l_size (volatile! nil) l_level (volatile! nil) l_i (volatile! nil)](JR/method
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (unchecked-int (unchecked-add (JR/fget this :slots) 2))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_dx (unchecked-int (unchecked-subtract l_x (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-multiply @l_i 2))))))
            (vreset! l_dy (unchecked-int (unchecked-subtract l_y (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_i 2)) 1))))))
            (vreset! l_size (if (< @l_i (JR/fget this :slots)) 96 64))
            (if (or (or (or (< @l_dx 0) (< @l_dy 0)) (>= @l_dx @l_size)) (>= @l_dy @l_size))
                (do
                (JR/jcontinue)))
            (if (== @l_i (JR/fget this :slots))
                (do
                (JR/fset this :page (max 0 (unchecked-int (unchecked-subtract (JR/fget this :page) 1)))))
                (if (> @l_i (JR/fget this :slots))
                (do
                (if (< (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/fget this :page) 1)) (JR/fget this :slots))) (JR/fget this :total))
                    (do
                    (JR/finc this :page 1 :int false))))
                (do
                (vreset! l_level (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/fget this :page) (JR/fget this :slots))) @l_i)) 1)))
                (if (and (<= @l_level (JR/fget this :unlocked)) (<= @l_level (JR/fget this :total)))
                    (do
                    (JR/fset this :chosen @l_level))))))
            (JR/jreturn))))))
(JR/signature 'GDLevelSelector :jm_click_2 "II" 'jm_click_2)

    
(defn jm_region_6 [this p_graphics p_index p_width p_height p_x p_y]
  (let [ l_graphics p_graphics l_index p_index l_width p_width l_height p_height l_x p_x l_y p_y]
        (JR/invoke l_graphics :jm_drawRegion_9 (JR/aget* (JR/fget this :atlas) 0) (unchecked-int (unchecked-multiply (rem l_index 10) 96)) (unchecked-int (unchecked-multiply (JR/idiv l_index 10) 96)) l_width l_height 0 l_x l_y (bit-or (JR/sget 'Graphics "TOP") (JR/sget 'Graphics "LEFT")))))
(JR/signature 'GDLevelSelector :jm_region_6 "Ljavax/microedition/lcdui/Graphics;IIIII" 'jm_region_6)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_level (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_score (volatile! nil) l_i (volatile! nil) l_offset (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor true false (< @l_i (JR/fget this :slots)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_level (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/fget this :page) (JR/fget this :slots))) @l_i)) 1)))
            (if (> @l_level (JR/fget this :total))
                (do
                (JR/jbreak)))
            (vreset! l_left (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-multiply 2 @l_i))))))
            (vreset! l_top (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply 2 @l_i)) 1))))))
            (GDLevelSelector/jm_region_6 this l_graphics (if (<= @l_level (JR/fget this :unlocked)) @l_level 0) 96 96 @l_left @l_top)
            (if (JR/fget this :showStars)
                (do
                (vreset! l_score (if (and (<= @l_level (JR/alen (JR/fget this :stars))) (JR/instance-of (JR/aget* (JR/fget this :stars) (unchecked-int (unchecked-subtract @l_level 1))) java.lang.Number)) (JR/invoke (JR/aget* (JR/fget this :stars) (unchecked-int (unchecked-subtract @l_level 1))) :jm_intValue_0) 0))
                (GDLevelSelector/jm_region_6 this l_graphics (JR/add (unchecked-int (unchecked-add (JR/fget this :total) 1)) (max 0 (min 3 @l_score))) 91 35 (unchecked-int (unchecked-add @l_left 2)) (unchecked-int (unchecked-add @l_top 98)))))))
        (if (> (JR/fget this :total) (JR/fget this :slots))
            (do
            (GDLevelSelector/jm_region_6 this l_graphics (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/fget this :total) 7)) (JR/fget this :page))) 96 40 (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :positions)) 2))))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :positions)) 1))))))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i 2) (do (JR/vinc l_i 1 :int false))
                (vreset! l_offset (unchecked-int (unchecked-multiply 2 (unchecked-int (unchecked-add (JR/fget this :slots) @l_i)))))
                (GDLevelSelector/jm_region_6 this l_graphics (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/fget this :total) 5)) @l_i)) 64 64 (unchecked-int (unchecked-add l_x (JR/aget* (JR/fget this :positions) @l_offset))) (unchecked-int (unchecked-add l_y (JR/aget* (JR/fget this :positions) (unchecked-int (unchecked-add @l_offset 1))))))))))))
(JR/signature 'GDLevelSelector :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



