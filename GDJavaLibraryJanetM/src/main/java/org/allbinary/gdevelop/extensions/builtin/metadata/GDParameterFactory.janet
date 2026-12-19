# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDParameterFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)
(var jm_isObject nil)
(var jm_isBehavior nil)
(var jm_isExpression nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDParameterFactory" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory" :f_OBJECT nil :f_OBJECT_PTR nil :f_OBJECT_LIST nil :f_OBJECT_LIST_WITHOUT_PICKING nil :f_BEHAVIOR nil :f_NUMBER nil :f_EXPRESSION nil :f_CAMERA nil :f_FORCE_MULTIPLIER nil :f_STRING nil :f_LAYER nil :f_COLOR nil :f_FILE nil :f_JOY_AXIS nil :f_STRING_WITH_SELECTOR nil :f_SCENE_NAME nil :f_OBJECT_POINT_NAME nil :f_OBJECT_ANIMATION_NAME nil :f_VARIABLE nil :f_OBJECT_VAR nil :f_GLOBAL_VAR nil :f_SCENE_VAR nil :f_RELATIONAL_OPERATOR nil :f_OPERATOR nil :f_TRUE_OR_FALSE nil :f_YES_OR_NO nil} jproto))
    (put this :f_OBJECT "anyType")
    (put this :f_OBJECT_PTR "objectPtr")
    (put this :f_OBJECT_LIST "objectList")
    (put this :f_OBJECT_LIST_WITHOUT_PICKING "objectListWithoutPicking")
    (put this :f_BEHAVIOR "behavior")
    (put this :f_NUMBER "number")
    (put this :f_EXPRESSION "expression")
    (put this :f_CAMERA "camera")
    (put this :f_FORCE_MULTIPLIER "forceMultiplier")
    (put this :f_STRING "string")
    (put this :f_LAYER "layer")
    (put this :f_COLOR "color")
    (put this :f_FILE "file")
    (put this :f_JOY_AXIS "joyaxis")
    (put this :f_STRING_WITH_SELECTOR "stringWithSelector")
    (put this :f_SCENE_NAME "sceneName")
    (put this :f_OBJECT_POINT_NAME "objectPointName")
    (put this :f_OBJECT_ANIMATION_NAME "objectAnimationName")
    (put this :f_VARIABLE "variable")
    (put this :f_OBJECT_VAR "objectvar")
    (put this :f_GLOBAL_VAR "globalvar")
    (put this :f_SCENE_VAR "scenevar")
    (put this :f_RELATIONAL_OPERATOR "relationalOperator")
    (put this :f_OPERATOR "operator")
    (put this :f_TRUE_OR_FALSE "trueorfale")
    (put this :f_YES_OR_NO "yesorno")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_get (fn jm_get [this _parameterType]
        (if (= (JR/compareTo _parameterType (this :f_OBJECT)) 0)
            (do
            (break (this :f_OBJECT)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_PTR)) 0)
            (do
            (break (this :f_OBJECT_PTR)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_LIST)) 0)
            (do
            (break (this :f_OBJECT_LIST)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_LIST_WITHOUT_PICKING)) 0)
            (do
            (break (this :f_OBJECT_LIST_WITHOUT_PICKING)))
            (if (= (JR/compareTo _parameterType (this :f_BEHAVIOR)) 0)
            (do
            (break (this :f_BEHAVIOR)))
            (if (= (JR/compareTo _parameterType (this :f_NUMBER)) 0)
            (do
            (break (this :f_NUMBER)))
            (if (= (JR/compareTo _parameterType (this :f_EXPRESSION)) 0)
            (do
            (break (this :f_EXPRESSION)))
            (if (= (JR/compareTo _parameterType (this :f_CAMERA)) 0)
            (do
            (break (this :f_CAMERA)))
            (if (= (JR/compareTo _parameterType (this :f_FORCE_MULTIPLIER)) 0)
            (do
            (break (this :f_FORCE_MULTIPLIER)))
            (if (= (JR/compareTo _parameterType (this :f_STRING)) 0)
            (do
            (break (this :f_STRING)))
            (if (= (JR/compareTo _parameterType (this :f_LAYER)) 0)
            (do
            (break (this :f_LAYER)))
            (if (= (JR/compareTo _parameterType (this :f_COLOR)) 0)
            (do
            (break (this :f_COLOR)))
            (if (= (JR/compareTo _parameterType (this :f_FILE)) 0)
            (do
            (break (this :f_FILE)))
            (if (= (JR/compareTo _parameterType (this :f_JOY_AXIS)) 0)
            (do
            (break (this :f_JOY_AXIS)))
            (if (= (JR/compareTo _parameterType (this :f_STRING_WITH_SELECTOR)) 0)
            (do
            (break (this :f_STRING_WITH_SELECTOR)))
            (if (= (JR/compareTo _parameterType (this :f_SCENE_NAME)) 0)
            (do
            (break (this :f_SCENE_NAME)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_POINT_NAME)) 0)
            (do
            (break (this :f_OBJECT_POINT_NAME)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_ANIMATION_NAME)) 0)
            (do
            (break (this :f_OBJECT_ANIMATION_NAME)))
            (if (= (JR/compareTo _parameterType (this :f_VARIABLE)) 0)
            (do
            (break (this :f_VARIABLE)))
            (if (= (JR/compareTo _parameterType (this :f_OBJECT_VAR)) 0)
            (do
            (break (this :f_OBJECT_VAR)))
            (if (= (JR/compareTo _parameterType (this :f_GLOBAL_VAR)) 0)
            (do
            (break (this :f_GLOBAL_VAR)))
            (if (= (JR/compareTo _parameterType (this :f_SCENE_VAR)) 0)
            (do
            (break (this :f_SCENE_VAR)))
            (if (= (JR/compareTo _parameterType (this :f_RELATIONAL_OPERATOR)) 0)
            (do
            (break (this :f_RELATIONAL_OPERATOR)))
            (do
            (error (JR/newException "RuntimeException"))))))))))))))))))))))))))))
    
(set jm_isObject (fn jm_isObject [this _parameterType]
        (or (or (or (= _parameterType (this :f_OBJECT)) (= _parameterType (this :f_OBJECT_PTR))) (= _parameterType (this :f_OBJECT_LIST))) (= _parameterType (this :f_OBJECT_LIST_WITHOUT_PICKING)))))
    
(set jm_isBehavior (fn jm_isBehavior [this _parameterType]
        (= _parameterType (this :f_BEHAVIOR))))
    
(set jm_isExpression (fn jm_isExpression [this _type _parameterType]
        (if (= _type (this :f_NUMBER))
            (do
            (break (or (or (= _parameterType (this :f_EXPRESSION)) (= _parameterType (this :f_CAMERA))) (= _parameterType (this :f_FORCE_MULTIPLIER)))))
            (if (= _type "string")
            (do
            (break (or (or (or (or (or (or (or (or (= _parameterType (this :f_STRING)) (= _parameterType (this :f_LAYER))) (= _parameterType (this :f_COLOR))) (= _parameterType (this :f_FILE))) (= _parameterType (this :f_JOY_AXIS))) (= _parameterType (this :f_STRING_WITH_SELECTOR))) (= _parameterType (this :f_SCENE_NAME))) (= _parameterType (this :f_OBJECT_POINT_NAME))) (= _parameterType (this :f_OBJECT_ANIMATION_NAME)))))
            (if (= _type (this :f_VARIABLE))
            (do
            (break (or (or (= _parameterType (this :f_OBJECT_VAR)) (= _parameterType (this :f_GLOBAL_VAR))) (= _parameterType (this :f_SCENE_VAR))))))))
        (break false)))

(set jproto @{:java-type "GDParameterFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get :jm_isObject jm_isObject :types_jm_isObject_1 ["Any" "String" ]  :jm_isObject_1 jm_isObject :jm_isBehavior jm_isBehavior :types_jm_isBehavior_1 ["Any" "String" ]  :jm_isBehavior_1 jm_isBehavior :jm_isExpression jm_isExpression :types_jm_isExpression_2 ["Any" "String" "String" ]  :jm_isExpression_2 jm_isExpression})


