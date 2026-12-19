# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/layer/waypoint/FlagGameResources :as FlagGameResources)
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))

# Java class GDFlagResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDFlagResources" :jname "org.allbinary.game.layer.GDFlagResources"} jproto))
    (JR/initReceiver this FlagGameResources/jproto FlagGameResources/jnew_0)
        (var _ROOT "/gd_flag")
        (var _SMALL "_64_by_64.png")
        (var _MEDIUM _SMALL)
        (var _SIZE_FOUR _SMALL)
        (var _SIZE_FIVE _SMALL)
        (var _SIZE_SIX _SMALL)
        (var _SIZE @[_SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX])
        (JR/invokeFrom FlagGameResources/jproto this :jm_init _ROOT _SIZE)
        (set (this :f_NAME) "Player Waypoint")
    this))

(set jproto (table/setproto @{:java-type "GDFlagResources" :java-interfaces [] } FlagGameResources/jproto))


