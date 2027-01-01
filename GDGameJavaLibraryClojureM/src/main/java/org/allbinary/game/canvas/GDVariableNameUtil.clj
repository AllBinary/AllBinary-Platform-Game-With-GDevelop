;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDVariableNameUtil)

(JR/register 'GDVariableNameUtil nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDVariableNameUtil/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :NOT_FOUND nil)
    (JR/fset this :NOT_FOUND (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDVariableNameUtil/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDVariableNameUtil)] (jinit_0 o) o))

    
(defn jm_convert_2_oILjava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (if (JR/instance-of l_value java.lang.Number) (JR/invoke l_value :jm_intValue_0) l_old)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "ILjava/lang/Object;" 'jm_convert_2_oILjava_lang_Object_)

(declare jm_convert_2_oILjava_lang_Object_ jm_convert_2_oJLjava_lang_Object_ jm_convert_2_oFLjava_lang_Object_ jm_convert_2_oDLjava_lang_Object_ jm_convert_2_oZLjava_lang_Object_ jm_convert_2_oLjava_lang_String_Ljava_lang_Object_)
(defn jm_convert_2 [& jargs]
  (JR/overload "jm_convert_2" [["ILjava/lang/Object;" jm_convert_2_oILjava_lang_Object_]["JLjava/lang/Object;" jm_convert_2_oJLjava_lang_Object_]["FLjava/lang/Object;" jm_convert_2_oFLjava_lang_Object_]["DLjava/lang/Object;" jm_convert_2_oDLjava_lang_Object_]["ZLjava/lang/Object;" jm_convert_2_oZLjava_lang_Object_]["Ljava/lang/String;Ljava/lang/Object;" jm_convert_2_oLjava_lang_String_Ljava_lang_Object_]] (rest jargs) jargs))

    
(defn jm_convert_2_oJLjava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (if (JR/instance-of l_value java.lang.Number) (JR/invoke l_value :jm_longValue_0) l_old)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "JLjava/lang/Object;" 'jm_convert_2_oJLjava_lang_Object_)

    
(defn jm_convert_2_oFLjava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (if (JR/instance-of l_value java.lang.Number) (JR/invoke l_value :jm_floatValue_0) l_old)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "FLjava/lang/Object;" 'jm_convert_2_oFLjava_lang_Object_)

    
(defn jm_convert_2_oDLjava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (if (JR/instance-of l_value java.lang.Number) (JR/invoke l_value :jm_doubleValue_0) l_old)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "DLjava/lang/Object;" 'jm_convert_2_oDLjava_lang_Object_)

    
(defn jm_convert_2_oZLjava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (if (JR/instance-of l_value java.lang.Boolean) (JR/invoke l_value :jm_booleanValue_0) l_old)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "ZLjava/lang/Object;" 'jm_convert_2_oZLjava_lang_Object_)

    
(defn jm_arrayValue_2 [this p_current p_value]
  (let [ l_current p_current l_value p_value](JR/method
        (if (and (some? l_value) (JR/eq (JR/class-name l_current) (JR/class-name l_value)))
            (do
            (JR/jreturn l_value)))
        l_current)))
(JR/signature 'GDVariableNameUtil :jm_arrayValue_2 "Lorg/allbinary/game/canvas/T;Ljava/lang/Object;" 'jm_arrayValue_2)

    
(defn jm_convert_2_oLjava_lang_String_Ljava_lang_Object_ [this p_old p_value]
  (let [ l_old p_old l_value p_value]
        (JR/to-string-of l_value)))
(JR/signature 'GDVariableNameUtil :jm_convert_2 "Ljava/lang/String;Ljava/lang/Object;" 'jm_convert_2_oLjava_lang_String_Ljava_lang_Object_)



