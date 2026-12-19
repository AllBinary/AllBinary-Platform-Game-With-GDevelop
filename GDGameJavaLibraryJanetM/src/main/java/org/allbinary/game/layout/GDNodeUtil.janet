# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GDNode/jnew_1 [& args] (JR/call jfile "./GDNode" "jnew_1" args))
(defn- GDNodes/jnew_0 [& args] (JR/call jfile "./GDNodes" "jnew_0" args))

# Java class GDNodeUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getOrCreateInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDNodeUtil" :jname "org.allbinary.game.layout.GDNodeUtil" :f_NULL_GDNODE nil :f_gdNodesList nil} jproto))
    (put this :f_NULL_GDNODE (GDNode/jnew_1 (Integer/jstatic_MIN_VALUE)))
    (put this :f_gdNodesList (BasicArrayListD/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getOrCreateInstance (fn jm_getOrCreateInstance [this _index]
        (do
            (while (> _index (JR/i32 (- (JR/invoke (this :f_gdNodesList) :jm_size) 1)))
                (do
            (JR/invoke (this :f_gdNodesList) :jm_add (GDNodes/jnew_0)))))
        (JR/invoke (this :f_gdNodesList) :jm_get _index)))

(set jproto @{:java-type "GDNodeUtil" :java-interfaces [] :jm_getOrCreateInstance jm_getOrCreateInstance :jm_getOrCreateInstance_1 jm_getOrCreateInstance})


