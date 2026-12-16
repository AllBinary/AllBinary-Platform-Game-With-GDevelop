/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.metadata


/**  *  * @author User  */
class GDParameterFactory {
    import _root_.org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory.{*}

    val OBJECT : String = "anyType"

    val OBJECT_PTR : String = "objectPtr"

    val OBJECT_LIST : String = "objectList"

    val OBJECT_LIST_WITHOUT_PICKING : String = "objectListWithoutPicking"

    val BEHAVIOR : String = "behavior"

    val NUMBER : String = "number"

    val EXPRESSION : String = "expression"

    val CAMERA : String = "camera"

    val FORCE_MULTIPLIER : String = "forceMultiplier"

    val STRING : String = "string"

    val LAYER : String = "layer"

    val COLOR : String = "color"

    val FILE : String = "file"

    val JOY_AXIS : String = "joyaxis"

    val STRING_WITH_SELECTOR : String = "stringWithSelector"

    val SCENE_NAME : String = "sceneName"

    val OBJECT_POINT_NAME : String = "objectPointName"

    val OBJECT_ANIMATION_NAME : String = "objectAnimationName"

    val VARIABLE : String = "variable"

    val OBJECT_VAR : String = "objectvar"

    val GLOBAL_VAR : String = "globalvar"

    val SCENE_VAR : String = "scenevar"

    val RELATIONAL_OPERATOR : String = "relationalOperator"

    val OPERATOR : String = "operator"

    val TRUE_OR_FALSE : String = "trueorfale"

    val YES_OR_NO : String = "yesorno"

    final def get(parameterType : String) : String = {
        if (parameterType.compareTo(this.OBJECT) == 0) {
            return this.OBJECT
        } else if (parameterType.compareTo(this.OBJECT_PTR) == 0) {
            return this.OBJECT_PTR
        } else if (parameterType.compareTo(this.OBJECT_LIST) == 0) {
            return this.OBJECT_LIST
        } else if (parameterType.compareTo(this.OBJECT_LIST_WITHOUT_PICKING) == 0) {
            return this.OBJECT_LIST_WITHOUT_PICKING
        } else if (parameterType.compareTo(this.BEHAVIOR) == 0) {
            return this.BEHAVIOR
        } else if (parameterType.compareTo(this.NUMBER) == 0) {
            return this.NUMBER
        } else if (parameterType.compareTo(this.EXPRESSION) == 0) {
            return this.EXPRESSION
        } else if (parameterType.compareTo(this.CAMERA) == 0) {
            return this.CAMERA
        } else if (parameterType.compareTo(this.FORCE_MULTIPLIER) == 0) {
            return this.FORCE_MULTIPLIER
        } else if (parameterType.compareTo(this.STRING) == 0) {
            return this.STRING
        } else if (parameterType.compareTo(this.LAYER) == 0) {
            return this.LAYER
        } else if (parameterType.compareTo(this.COLOR) == 0) {
            return this.COLOR
        } else if (parameterType.compareTo(this.FILE) == 0) {
            return this.FILE
        } else if (parameterType.compareTo(this.JOY_AXIS) == 0) {
            return this.JOY_AXIS
        } else if (parameterType.compareTo(this.STRING_WITH_SELECTOR) == 0) {
            return this.STRING_WITH_SELECTOR
        } else if (parameterType.compareTo(this.SCENE_NAME) == 0) {
            return this.SCENE_NAME
        } else if (parameterType.compareTo(this.OBJECT_POINT_NAME) == 0) {
            return this.OBJECT_POINT_NAME
        } else if (parameterType.compareTo(this.OBJECT_ANIMATION_NAME) == 0) {
            return this.OBJECT_ANIMATION_NAME
        } else if (parameterType.compareTo(this.VARIABLE) == 0) {
            return this.VARIABLE
        } else if (parameterType.compareTo(this.OBJECT_VAR) == 0) {
            return this.OBJECT_VAR
        } else if (parameterType.compareTo(this.GLOBAL_VAR) == 0) {
            return this.GLOBAL_VAR
        } else if (parameterType.compareTo(this.SCENE_VAR) == 0) {
            return this.SCENE_VAR
        } else if (parameterType.compareTo(this.RELATIONAL_OPERATOR) == 0) {
            return this.RELATIONAL_OPERATOR
        } else {
            throw new RuntimeException()
        }
        throw new IllegalStateException()
    }

    def isObject(parameterType : String) : Boolean = {
        return (((parameterType eq this.OBJECT) || (parameterType eq this.OBJECT_PTR)) || (parameterType eq this.OBJECT_LIST)) || (parameterType eq this.OBJECT_LIST_WITHOUT_PICKING)
    }

    def isBehavior(parameterType : String) : Boolean = {
        return parameterType eq this.BEHAVIOR
    }

    def isExpression(`type` : String, parameterType : String) : Boolean = {
        if (`type` eq this.NUMBER) {
            return ((parameterType eq this.EXPRESSION) || (parameterType eq this.CAMERA)) || (parameterType eq this.FORCE_MULTIPLIER)
        } else if (`type` eq "string") {
            return ((((((((parameterType eq this.STRING) || (parameterType eq this.LAYER)) || (parameterType eq this.COLOR)) || (parameterType eq this.FILE)) || (parameterType eq this.JOY_AXIS)) || (parameterType eq this.STRING_WITH_SELECTOR)) || (parameterType eq this.SCENE_NAME)) || (parameterType eq this.OBJECT_POINT_NAME)) || (parameterType eq this.OBJECT_ANIMATION_NAME)
        } else if (`type` eq this.VARIABLE) {
            return ((parameterType eq this.OBJECT_VAR) || (parameterType eq this.GLOBAL_VAR)) || (parameterType eq this.SCENE_VAR)
        }
        return false
    }

}

object GDParameterFactory {
    private val instance : GDParameterFactory = new GDParameterFactory()

    /**      * @return the instance      */
    def getInstance() : GDParameterFactory = {
        return GDParameterFactory.instance
    }

}


