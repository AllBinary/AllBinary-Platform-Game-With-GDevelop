;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Preserve contacts that begin and end between two GDevelop event passes. 
(ns GDPhysicsContacts)

(JR/register 'GDPhysicsContacts nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :previous nil)
  (JR/fdefault this :current nil)
    (JR/fset this :previous (JR/jvm-new java.util.IdentityHashMap))
    (JR/fset this :current (JR/jvm-new java.util.IdentityHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsContacts)] (jinit_0 o) o))

    
(defn jm_begin_1 [this p_body]
  (let [ l_body p_body l_edge (volatile! nil)]
        (JR/invoke (JR/fget this :previous) :jm_clear_0)
        (do (vreset! l_edge (JR/invoke l_body :jm_getContactList_0))
            (JR/jfor false false (some? @l_edge) (do (vreset! l_edge (JR/fget @l_edge :next)))
            (if (JR/invoke (JR/fget @l_edge :contact) :jm_isTouching_0)
                (do
                (JR/invoke (JR/fget this :previous) :jm_put_2 (JR/fget @l_edge :other) true)))))
        (JR/invoke (JR/fget this :current) :jm_clear_0)))
(JR/signature 'GDPhysicsContacts :jm_begin_1 "Lorg/jbox2d/dynamics/Body;" 'jm_begin_1)

    
(defn jm_sample_1 [this p_body]
  (let [ l_body p_body l_edge (volatile! nil)]
        (do (vreset! l_edge (JR/invoke l_body :jm_getContactList_0))
            (JR/jfor false false (some? @l_edge) (do (vreset! l_edge (JR/fget @l_edge :next)))
            (if (JR/invoke (JR/fget @l_edge :contact) :jm_isTouching_0)
                (do
                (JR/invoke (JR/fget this :current) :jm_put_2 (JR/fget @l_edge :other) true)))))))
(JR/signature 'GDPhysicsContacts :jm_sample_1 "Lorg/jbox2d/dynamics/Body;" 'jm_sample_1)

    
(defn jm_touching_2 [this p_other p_started]
  (let [ l_other p_other l_started p_started]
        (and (JR/invoke (JR/fget this :current) :jm_containsKey_1 l_other) (or (not l_started) (not (JR/invoke (JR/fget this :previous) :jm_containsKey_1 l_other))))))
(JR/signature 'GDPhysicsContacts :jm_touching_2 "Lorg/jbox2d/dynamics/Body;Z" 'jm_touching_2)



