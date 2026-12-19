# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDGameLayerItemStateListener
(var jproto nil)
(var jnew_0 nil)
(var jm_itemStateChanged nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameLayerItemStateListener" :jname "org.allbinary.game.layer.form.GDGameLayerItemStateListener"} jproto))
    this))

    
(set jm_itemStateChanged (fn jm_itemStateChanged [this _gameLayerAsItem]
    (error (JR/newException "AbstractMethodError" "itemStateChanged"))))

(set jproto @{:java-type "GDGameLayerItemStateListener" :java-interfaces [] :jm_itemStateChanged jm_itemStateChanged :types_jm_itemStateChanged_1 ["Any" "GDGameLayer" ]  :jm_itemStateChanged_1 jm_itemStateChanged})


