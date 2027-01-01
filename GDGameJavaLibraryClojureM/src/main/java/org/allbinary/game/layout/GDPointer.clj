;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(ns GDPointer)

(JR/register 'GDPointer nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDPointer/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :visible false)
  (JR/fdefault this :latestButton 0)
  (JR/fdefault this :rightPresses 0)
    (JR/fset this :visible true)
    (JR/fset this :latestButton 1)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPointer)] (jinit_0 o) o))

    
(defn jm_watchButtons_0 [this]
  (let []
        nil))

    
(defn jm_recordButton_1 [this p_button]
  (let [ l_button p_button]
        (if (== l_button 3)
            (do
            (JR/fset this :rightPresses (unchecked-int (unchecked-add (JR/fget this :rightPresses) 1)))))
        (JR/fset this :latestButton l_button)))
(JR/signature 'GDPointer :jm_recordButton_1 "I" 'jm_recordButton_1)

    
(defn jm_rightPresses_0 [this]
  (let []
        (JR/fget this :rightPresses)))

    
(defn jm_latestButton_0 [this]
  (let []
        (JR/fget this :latestButton)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDPointer/jstatic_instance)))

    
(defn jm_install_1 [p_pointer]
  (let [this nil l_pointer p_pointer]
        (GDPointer/jstatic_set_instance l_pointer)))

    
(defn jm_setVisible_1 [this p_show]
  (let [ l_show p_show]
        (if (not= (JR/fget this :visible) l_show)
            (do
            (JR/fset this :visible l_show)
            (JR/invoke this :jm_updateCursor_1 l_show)))))
(JR/signature 'GDPointer :jm_setVisible_1 "Z" 'jm_setVisible_1)

    
(defn jm_updateCursor_1 [this p_show]
  (let [ l_show p_show]
        nil))
(JR/signature 'GDPointer :jm_updateCursor_1 "Z" 'jm_updateCursor_1)



