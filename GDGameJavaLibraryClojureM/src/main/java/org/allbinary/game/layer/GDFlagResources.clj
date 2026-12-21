;; 
;; To change this template, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDFlagResources)

(JR/register 'GDFlagResources 'FlagGameResources '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GDFlagResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GDFlagResources/jstatic_set_instance (GDFlagResources/jnew_0))))
        (GDFlagResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_ROOT (volatile! nil) l_SMALL (volatile! nil) l_MEDIUM (volatile! nil) l_SIZE_FOUR (volatile! nil) l_SIZE_FIVE (volatile! nil) l_SIZE_SIX (volatile! nil) l_SIZE (volatile! nil)]
    (FlagGameResources/jinit_0 this) (jinitfields this)
        (vreset! l_ROOT "/gd_flag")
        (vreset! l_SMALL "_64_by_64.png")
        (vreset! l_MEDIUM @l_SMALL)
        (vreset! l_SIZE_FOUR @l_SMALL)
        (vreset! l_SIZE_FIVE @l_SMALL)
        (vreset! l_SIZE_SIX @l_SMALL)
        (vreset! l_SIZE (JR/afrom "String" 1 [@l_SMALL @l_MEDIUM @l_SIZE_FOUR @l_SIZE_FIVE @l_SIZE_SIX]))
        (JR/invoke-super 'FlagGameResources this :jm_init_2 @l_ROOT @l_SIZE)
        (JR/fset this :NAME "Player Waypoint"))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDFlagResources)] (jinit_0 o) o))



