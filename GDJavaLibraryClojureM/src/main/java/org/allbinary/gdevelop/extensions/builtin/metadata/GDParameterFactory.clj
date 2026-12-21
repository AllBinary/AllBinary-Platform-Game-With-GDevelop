;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDParameterFactory)

(JR/register 'GDParameterFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDParameterFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :OBJECT nil)
  (JR/fdefault this :OBJECT_PTR nil)
  (JR/fdefault this :OBJECT_LIST nil)
  (JR/fdefault this :OBJECT_LIST_WITHOUT_PICKING nil)
  (JR/fdefault this :BEHAVIOR nil)
  (JR/fdefault this :NUMBER nil)
  (JR/fdefault this :EXPRESSION nil)
  (JR/fdefault this :CAMERA nil)
  (JR/fdefault this :FORCE_MULTIPLIER nil)
  (JR/fdefault this :STRING nil)
  (JR/fdefault this :LAYER nil)
  (JR/fdefault this :COLOR nil)
  (JR/fdefault this :FILE nil)
  (JR/fdefault this :JOY_AXIS nil)
  (JR/fdefault this :STRING_WITH_SELECTOR nil)
  (JR/fdefault this :SCENE_NAME nil)
  (JR/fdefault this :OBJECT_POINT_NAME nil)
  (JR/fdefault this :OBJECT_ANIMATION_NAME nil)
  (JR/fdefault this :VARIABLE nil)
  (JR/fdefault this :OBJECT_VAR nil)
  (JR/fdefault this :GLOBAL_VAR nil)
  (JR/fdefault this :SCENE_VAR nil)
  (JR/fdefault this :RELATIONAL_OPERATOR nil)
  (JR/fdefault this :OPERATOR nil)
  (JR/fdefault this :TRUE_OR_FALSE nil)
  (JR/fdefault this :YES_OR_NO nil)
    (JR/fset this :OBJECT "anyType")
    (JR/fset this :OBJECT_PTR "objectPtr")
    (JR/fset this :OBJECT_LIST "objectList")
    (JR/fset this :OBJECT_LIST_WITHOUT_PICKING "objectListWithoutPicking")
    (JR/fset this :BEHAVIOR "behavior")
    (JR/fset this :NUMBER "number")
    (JR/fset this :EXPRESSION "expression")
    (JR/fset this :CAMERA "camera")
    (JR/fset this :FORCE_MULTIPLIER "forceMultiplier")
    (JR/fset this :STRING "string")
    (JR/fset this :LAYER "layer")
    (JR/fset this :COLOR "color")
    (JR/fset this :FILE "file")
    (JR/fset this :JOY_AXIS "joyaxis")
    (JR/fset this :STRING_WITH_SELECTOR "stringWithSelector")
    (JR/fset this :SCENE_NAME "sceneName")
    (JR/fset this :OBJECT_POINT_NAME "objectPointName")
    (JR/fset this :OBJECT_ANIMATION_NAME "objectAnimationName")
    (JR/fset this :VARIABLE "variable")
    (JR/fset this :OBJECT_VAR "objectvar")
    (JR/fset this :GLOBAL_VAR "globalvar")
    (JR/fset this :SCENE_VAR "scenevar")
    (JR/fset this :RELATIONAL_OPERATOR "relationalOperator")
    (JR/fset this :OPERATOR "operator")
    (JR/fset this :TRUE_OR_FALSE "trueorfale")
    (JR/fset this :YES_OR_NO "yesorno")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDParameterFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDParameterFactory/jstatic_instance)))

    
(defn jm_get_1 [this p_parameterType]
  (let [ l_parameterType p_parameterType]
        (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT)) 0)
            (do
            (JR/fget this :OBJECT))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_PTR)) 0)
            (do
            (JR/fget this :OBJECT_PTR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_LIST)) 0)
            (do
            (JR/fget this :OBJECT_LIST))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_LIST_WITHOUT_PICKING)) 0)
            (do
            (JR/fget this :OBJECT_LIST_WITHOUT_PICKING))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :BEHAVIOR)) 0)
            (do
            (JR/fget this :BEHAVIOR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :NUMBER)) 0)
            (do
            (JR/fget this :NUMBER))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :EXPRESSION)) 0)
            (do
            (JR/fget this :EXPRESSION))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :CAMERA)) 0)
            (do
            (JR/fget this :CAMERA))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :FORCE_MULTIPLIER)) 0)
            (do
            (JR/fget this :FORCE_MULTIPLIER))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :STRING)) 0)
            (do
            (JR/fget this :STRING))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :LAYER)) 0)
            (do
            (JR/fget this :LAYER))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :COLOR)) 0)
            (do
            (JR/fget this :COLOR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :FILE)) 0)
            (do
            (JR/fget this :FILE))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :JOY_AXIS)) 0)
            (do
            (JR/fget this :JOY_AXIS))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :STRING_WITH_SELECTOR)) 0)
            (do
            (JR/fget this :STRING_WITH_SELECTOR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :SCENE_NAME)) 0)
            (do
            (JR/fget this :SCENE_NAME))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_POINT_NAME)) 0)
            (do
            (JR/fget this :OBJECT_POINT_NAME))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_ANIMATION_NAME)) 0)
            (do
            (JR/fget this :OBJECT_ANIMATION_NAME))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :VARIABLE)) 0)
            (do
            (JR/fget this :VARIABLE))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :OBJECT_VAR)) 0)
            (do
            (JR/fget this :OBJECT_VAR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :GLOBAL_VAR)) 0)
            (do
            (JR/fget this :GLOBAL_VAR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :SCENE_VAR)) 0)
            (do
            (JR/fget this :SCENE_VAR))
            (if (JR/eq (JR/invoke l_parameterType :jm_compareTo_1 (JR/fget this :RELATIONAL_OPERATOR)) 0)
            (do
            (JR/fget this :RELATIONAL_OPERATOR))
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))))))))))))))))))))))))))
(JR/signature 'GDParameterFactory :jm_get_1 "Ljava/lang/String;" 'jm_get_1)

    
(defn jm_isObject_1 [this p_parameterType]
  (let [ l_parameterType p_parameterType]
        (or (or (or (JR/eq l_parameterType (JR/fget this :OBJECT)) (JR/eq l_parameterType (JR/fget this :OBJECT_PTR))) (JR/eq l_parameterType (JR/fget this :OBJECT_LIST))) (JR/eq l_parameterType (JR/fget this :OBJECT_LIST_WITHOUT_PICKING)))))
(JR/signature 'GDParameterFactory :jm_isObject_1 "Ljava/lang/String;" 'jm_isObject_1)

    
(defn jm_isBehavior_1 [this p_parameterType]
  (let [ l_parameterType p_parameterType]
        (JR/eq l_parameterType (JR/fget this :BEHAVIOR))))
(JR/signature 'GDParameterFactory :jm_isBehavior_1 "Ljava/lang/String;" 'jm_isBehavior_1)

    
(defn jm_isExpression_2 [this p_type p_parameterType]
  (let [ l_type p_type l_parameterType p_parameterType](JR/method
        (if (JR/eq l_type (JR/fget this :NUMBER))
            (do
            (JR/jreturn (or (or (JR/eq l_parameterType (JR/fget this :EXPRESSION)) (JR/eq l_parameterType (JR/fget this :CAMERA))) (JR/eq l_parameterType (JR/fget this :FORCE_MULTIPLIER)))))
            (if (JR/eq l_type "string")
            (do
            (JR/jreturn (or (or (or (or (or (or (or (or (JR/eq l_parameterType (JR/fget this :STRING)) (JR/eq l_parameterType (JR/fget this :LAYER))) (JR/eq l_parameterType (JR/fget this :COLOR))) (JR/eq l_parameterType (JR/fget this :FILE))) (JR/eq l_parameterType (JR/fget this :JOY_AXIS))) (JR/eq l_parameterType (JR/fget this :STRING_WITH_SELECTOR))) (JR/eq l_parameterType (JR/fget this :SCENE_NAME))) (JR/eq l_parameterType (JR/fget this :OBJECT_POINT_NAME))) (JR/eq l_parameterType (JR/fget this :OBJECT_ANIMATION_NAME)))))
            (if (JR/eq l_type (JR/fget this :VARIABLE))
            (do
            (JR/jreturn (or (or (JR/eq l_parameterType (JR/fget this :OBJECT_VAR)) (JR/eq l_parameterType (JR/fget this :GLOBAL_VAR))) (JR/eq l_parameterType (JR/fget this :SCENE_VAR))))))))
        false)))
(JR/signature 'GDParameterFactory :jm_isExpression_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_isExpression_2)



