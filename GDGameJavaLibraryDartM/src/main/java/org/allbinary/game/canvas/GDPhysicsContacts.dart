// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/org/jbox2d/dynamics/Body.dart';
import 'package:allbinary/org/jbox2d/dynamics/contacts/ContactEdge.dart';

// Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts {
    dynamic previous;
    dynamic current;

    // Java field initializers run after the base constructor
    void initFieldsGDPhysicsContacts() {
    this.previous = IdentityHashMap();
    this.current = IdentityHashMap();
    }

    GDPhysicsContacts() {
        this.initFieldsGDPhysicsContacts();
    }
    

    void begin(Body body) {
        this.previous.clear();
        for (dynamic edge = body.getContactList(); edge != null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.previous.put(edge.other, true);
            }
        }
        this.current.clear();
    }
    

    void sample(Body body) {
        for (dynamic edge = body.getContactList(); edge != null; edge = edge.next) {
            if (edge.contact.isTouching()) {
                this.current.put(edge.other, true);
            }
        }
    }
    

    bool touching(Body other, bool started) {
        return this.current.containsKey(other) && (!started || !this.previous.containsKey(other));
    }
}

