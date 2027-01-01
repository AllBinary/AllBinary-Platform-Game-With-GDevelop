# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/lang/Boolean :as Boolean)

# Preserve contacts that begin and end between two GDevelop event passes. 
# Java class GDPhysicsContacts
(var jproto nil)
(var jnew_0 nil)
(var jm_begin nil)
(var jm_sample nil)
(var jm_touching nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPhysicsContacts" :jname "org.allbinary.game.canvas.GDPhysicsContacts" :f_previous nil :f_current nil} jproto))
    (put this :f_previous (IdentityHashMap/jnew_0))
    (put this :f_current (IdentityHashMap/jnew_0))
    this))

    
(set jm_begin (fn jm_begin [this _body]
        (JR/invoke (this :f_previous) :jm_clear)
        (do
            (var _edge (JR/invoke _body :jm_getContactList))
            (while (not (nil? (let [jv _edge] jv)))
                (do
            (if (JR/invoke (_edge :f_contact) :jm_isTouching)
                (do
                (JR/invoke (this :f_previous) :jm_put (_edge :f_other) true))))
                (do (set _edge ((let [jv _edge] jv) :f_next)))))
        (JR/invoke (this :f_current) :jm_clear)))
    
(set jm_sample (fn jm_sample [this _body]
        (do
            (var _edge (JR/invoke _body :jm_getContactList))
            (while (not (nil? (let [jv _edge] jv)))
                (do
            (if (JR/invoke (_edge :f_contact) :jm_isTouching)
                (do
                (JR/invoke (this :f_current) :jm_put (_edge :f_other) true))))
                (do (set _edge ((let [jv _edge] jv) :f_next)))))))
    
(set jm_touching (fn jm_touching [this _other _started]
        (and (JR/invoke (this :f_current) :jm_containsKey _other) (or (not _started) (not (JR/invoke (this :f_previous) :jm_containsKey _other))))))

(set jproto @{:java-type "GDPhysicsContacts" :java-interfaces [] :jm_begin jm_begin :types_jm_begin_1 ["Any" "Body" ]  :jm_begin_1 jm_begin :jm_sample jm_sample :types_jm_sample_1 ["Any" "Body" ]  :jm_sample_1 jm_sample :jm_touching jm_touching :types_jm_touching_2 ["Any" "Body" "BOOLEAN" ]  :jm_touching_2 jm_touching})


