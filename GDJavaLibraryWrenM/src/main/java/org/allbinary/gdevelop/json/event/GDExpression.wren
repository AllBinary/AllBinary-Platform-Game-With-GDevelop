/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

import "../../../../../allbinary_java" for JObject, JException, JR

class GDExpression is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.GDExpression" }

  plainString { _plainString }
  plainString=(value) { _plainString = value }

  initZeroes_GDExpression() {
    _plainString = null
  }
  initFields_GDExpression() {
        
  }
    
    construct new(plainString) {
    initZeroes_GDExpression()
        super()
        initFields_GDExpression()
        _plainString = plainString
    }
    

    toString() {
        return _plainString
    }
}


