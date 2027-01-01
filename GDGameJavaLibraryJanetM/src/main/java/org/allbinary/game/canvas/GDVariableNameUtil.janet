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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ../../../../java/lang/Boolean :as Boolean)

# Java class GDVariableNameUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_convert_2 nil)
(var jm_convert_2 nil)
(var jm_convert_2 nil)
(var jm_convert_2 nil)
(var jm_convert_2 nil)
(var jm_arrayValue nil)
(var jm_convert_2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDVariableNameUtil" :jname "org.allbinary.game.canvas.GDVariableNameUtil" :f_NOT_FOUND nil} jproto))
    (put this :f_NOT_FOUND ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
    this))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "INT" "Any" ] (fn  [this _old _value]
        (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_intValue) _old))))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "LONG" "Any" ] (fn  [this _old _value]
        (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_longValue) _old))))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "FLOAT" "Any" ] (fn  [this _old _value]
        (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_floatValue) _old))))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "DOUBLE" "Any" ] (fn  [this _old _value]
        (if (JR/instanceOf _value "Number") (JR/invoke _value :jm_doubleValue) _old))))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "BOOLEAN" "Any" ] (fn  [this _old _value]
        (if (JR/instanceOf _value "Boolean") (JR/invoke _value :jm_booleanValue) _old))))
    
(set jm_arrayValue (fn jm_arrayValue [this _current _value]
        (if (and (not (nil? _value)) (= (JR/classOf _current) (JR/classOf _value)))
            (do
            (break _value)))
        (break _current)))
    
(set jm_convert_2 (JR/overload jm_convert_2 ["Any" "String" "Any" ] (fn  [this _old _value]
        (JR/toString _value))))

(set jproto @{:java-type "GDVariableNameUtil" :java-interfaces [] :jm_convert_2 jm_convert_2 :jm_convert_2 jm_convert_2 :jm_convert_2 jm_convert_2 :jm_convert_2 jm_convert_2 :jm_convert_2 jm_convert_2 :jm_arrayValue jm_arrayValue :types_jm_arrayValue_2 ["Any" "T" "Any" ]  :jm_arrayValue_2 jm_arrayValue :jm_convert_2 jm_convert_2})


