// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsContacts" }

  previous { _previous }
  previous=(value) { _previous = value }
  current { _current }
  current=(value) { _current = value }

  initZeroes_GDPhysicsContacts() {
    _previous = null
    _current = null
  }
  initFields_GDPhysicsContacts() {
        _previous = IdentityHashMap.new()
        _current = IdentityHashMap.new()
  }

  construct new() {
    initZeroes_GDPhysicsContacts()
    super()
    initFields_GDPhysicsContacts()
  }
    

    begin(body) {
        _previous.clear()
        if (true) {
            var edge = body.getContactList()
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    edge = edge.next
                }
                jfirst = false
                if (!((edge != null))) break
            if (edge.contact.isTouching()) {
                _previous.put(edge.other, true)
            }
            }
        }
        _current.clear()
    }
    

    sample(body) {
        if (true) {
            var edge = body.getContactList()
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    edge = edge.next
                }
                jfirst = false
                if (!((edge != null))) break
            if (edge.contact.isTouching()) {
                _current.put(edge.other, true)
            }
            }
        }
    }
    

    touching(other, started) {
        return (_current.containsKey(other) && ((!started || !_previous.containsKey(other))))
    }
}

import "../../../../java/util/IdentityHashMap" for IdentityHashMap

