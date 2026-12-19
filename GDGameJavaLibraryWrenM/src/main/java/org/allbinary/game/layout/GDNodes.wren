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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class GDNodes is JObject {
  javaClassName { "org.allbinary.game.layout.GDNodes" }

  runnableList { _runnableList }
  runnableList=(value) { _runnableList = value }

  initZeroes_GDNodes() {
    _runnableList = null
  }
  initFields_GDNodes() {
        _runnableList = BasicArrayListD.new()
  }

  construct new() {
    initZeroes_GDNodes()
    super()
    initFields_GDNodes()
  }
    

    process() {
        var gdNode = null
        var size2 = _runnableList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size2))) break
            gdNode = _runnableList.get(index)
            gdNode.currentRunnable.run()
            }
        }
    }
    

    clear() {
        var gdNode = null
        var size2 = _runnableList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size2))) break
            gdNode = _runnableList.get(index)
            gdNode.currentRunnable = NullRunnable.getInstance()
            }
        }
    }
}

import "../../../../org/allbinary/thread/NullRunnable" for NullRunnable
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

