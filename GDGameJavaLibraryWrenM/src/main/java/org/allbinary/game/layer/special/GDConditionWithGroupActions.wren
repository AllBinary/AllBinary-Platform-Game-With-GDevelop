/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR

class GDConditionWithGroupActions is JObject {
  javaClassName { "org.allbinary.game.layer.special.GDConditionWithGroupActions" }

    static NULL_GD_CONDITION_WITH_GROUP_ACTIONS {
    if (__NULL_GD_CONDITION_WITH_GROUP_ACTIONS_set == null) {
      __NULL_GD_CONDITION_WITH_GROUP_ACTIONS_set = true
      __NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions.new()
    }
    return __NULL_GD_CONDITION_WITH_GROUP_ACTIONS
  }
  static NULL_GD_CONDITION_WITH_GROUP_ACTIONS=(value) {
    __NULL_GD_CONDITION_WITH_GROUP_ACTIONS_set = true
    __NULL_GD_CONDITION_WITH_GROUP_ACTIONS = value
  }
  groupWithActionsList { _groupWithActionsList }
  groupWithActionsList=(value) { _groupWithActionsList = value }
  actionForGroupsList { _actionForGroupsList }
  actionForGroupsList=(value) { _actionForGroupsList = value }

  initZeroes_GDConditionWithGroupActions() {
    _groupWithActionsList = null
    _actionForGroupsList = null
  }
  initFields_GDConditionWithGroupActions() {
        _groupWithActionsList = BasicArrayListD.new()
        _actionForGroupsList = BasicArrayListD.new()
  }
    
    construct new() {
    initZeroes_GDConditionWithGroupActions()
        super()
        initFields_GDConditionWithGroupActions()
    }
    

    append(stringBuilder) {
        stringBuilder.append("GDConditionWithGroupActions: ")
        var size = _groupWithActionsList.size()
        stringBuilder.appendint(size)
        stringBuilder.append(CommonSeps.getInstance().SPACE)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            stringBuilder.append(JR.objectString(_groupWithActionsList.get(index)))
            }
        }
    }
}

import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

