// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDVoiceRecognition" }

  status { _status }
  status=(value) { _status = value }
  error { _error }
  error=(value) { _error = value }
  result { _result }
  result=(value) { _result = value }
  success { _success }
  success=(value) { _success = value }
  failed { _failed }
  failed=(value) { _failed = value }

  initZeroes_GDVoiceRecognition() {
    _status = null
    _error = null
    _result = null
    _success = false
    _failed = false
  }
  initFields_GDVoiceRecognition() {
        _status = ""
        _error = ""
        _result = ""
        
        
  }

  construct new() {
    initZeroes_GDVoiceRecognition()
    super()
    initFields_GDVoiceRecognition()
  }
    

    listen(language) {
        this.reject("Speech recognition unavailable")
    }
    

    begin(message) {
        _success = false
        _failed = false
        _error = ""
        _result = ""
        _status = message
    }
    

    reject(message) {
        this.begin(message)
        _error = message
        _failed = true
    }
    

    recognized(text) {
        this.begin("Recognized")
        _result = text
        _success = true
    }
    

    success() {
        return _success
    }
    

    failed() {
        return _failed
    }
    

    status() {
        return _status
    }
    

    error() {
        return _error
    }
    

    result() {
        return _result
    }
}


