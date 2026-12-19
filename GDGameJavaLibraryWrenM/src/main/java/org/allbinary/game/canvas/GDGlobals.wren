/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

class GDGlobals is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGlobals" }

  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  groupFactory { _groupFactory }
  groupFactory=(value) { _groupFactory = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }

  initZeroes_GDGlobals() {
    _nullUtil = null
    _arrayUtil = null
    _groupFactory = null
    _commonStrings = null
  }
  initFields_GDGlobals() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _groupFactory = GroupFactory.getInstance()
        _commonStrings = CommonStrings.getInstance()
  }

  construct new() {
    initZeroes_GDGlobals()
    super()
    initFields_GDGlobals()
  }
}

import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil

