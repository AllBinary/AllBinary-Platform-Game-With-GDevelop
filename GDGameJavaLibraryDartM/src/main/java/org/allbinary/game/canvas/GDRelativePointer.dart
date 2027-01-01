// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer {
    static const double DEFAULT_TOUCH_SPEED = 2.0;
    bool active_jfield = false;
    bool contact = false;
    bool releaseWithContact = false;
    int contactId = 0;
    int x = 0;
    int y = 0;
    bool sampled = false;
    double dx = 0.0;
    double dy = 0.0;
    double touchSpeed = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDRelativePointer() {
    this.active_jfield = false;
    this.contact = false;
    this.releaseWithContact = false;
    this.contactId = 0;
    this.x = 0;
    this.y = 0;
    this.sampled = false;
    this.dx = 0.0;
    this.dy = 0.0;
    this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }

    GDRelativePointer() {
        this.initFieldsGDRelativePointer();
    }
    

    bool active() {
        return this.active_jfield;
    }
    

    void request(int mouseX, int mouseY) {
        if (this.active_jfield) {
            return;
        }
        this.active_jfield = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void exit() {
        this.active_jfield = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    void reset() {
        this.exit();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    

    void pressed(int id, GPoint point) {
        if (this.contact && this.contactId != id) {
            return;
        }
        this.contact = true;
        this.contactId = id;
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
    }
    

    void moved(int id, GPoint point, bool ended) {
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.active_jfield) {
            this.dx += (jint((point.getX() - this.x))).toDouble() * this.touchSpeed;
            this.dy += (jint((point.getY() - this.y))).toDouble() * this.touchSpeed;
        }
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
        if (ended) {
            this.contact = false;
            if (this.releaseWithContact) {
                this.exit();
            }
        }
    }
    

    void hover(int mouseX, int mouseY) {
        if (!this.active_jfield || this.contact || this.sampled) {
            return;
        }
        this.dx += (jint(mouseX - this.x)).toDouble();
        this.dy += (jint(mouseY - this.y)).toDouble();
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }
    

    void finishFrame() {
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
}

