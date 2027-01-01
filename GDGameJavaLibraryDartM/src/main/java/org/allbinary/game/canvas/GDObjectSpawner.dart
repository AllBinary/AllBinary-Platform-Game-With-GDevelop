// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner {
    dynamic children;
    int maximum = 0;
    int offsetX = 0;
    int offsetY = 0;
    int last = 0;
    bool full = false;
    bool unlimited = false;
    int capacity_jfield = 0;
    double period_jfield = 0.0;
    bool spawned = false;

    // Java field initializers run after the base constructor
    void initFieldsGDObjectSpawner() {
    this.children = ArrayList();
    this.maximum = 0;
    this.offsetX = 0;
    this.offsetY = 0;
    this.last = 0;
    this.full = false;
    this.unlimited = false;
    this.capacity_jfield = 0;
    this.period_jfield = 0.0;
    this.spawned = false;
    }

    GDObjectSpawner() {
        this.initFieldsGDObjectSpawner();
    }
    

    void configure(double period, int capacity, int maximum, int offsetX, int offsetY, bool unlimited) {
        this.period_jfield = period;
        this.capacity_jfield = capacity;
        this.maximum = maximum;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.unlimited = unlimited;
    }
    

    int capacity() {
        return this.capacity_jfield;
    }
    

    double period() {
        return this.period_jfield;
    }
    

    int active() {
        return this.children.size();
    }
    

    void spawn(GDInstructionState state, dynamic owner, GDExtensionObjectList target) {
        this.spawned = false;
        final int now = state.sceneTime();
        for (int i = this.children.size() - 1; i >= 0; i--) {
            final GDGameLayer child = this.children.get(i);
            if (child.isDestroyed() || !target.instances.contains(child)) {
                this.children.removeIndex(i);
            }
        }
        if (this.maximum > 0 && this.children.size() >= this.maximum) {
            this.full = true;
            return;
        }
        if (this.full || now < this.last) {
            this.last = now;
            this.full = false;
        }
        if ((!this.unlimited && this.capacity_jfield <= 0) || (now - this.last).toDouble() <= 1000.0 * this.period_jfield) {
            return;
        }
        final GDGameLayer child = target.create(state, jint(owner.gdObject.BoundingBoxCenterX() + this.offsetX), jint(owner.gdObject.BoundingBoxCenterY() + this.offsetY), owner.gdObject.gdLayerName);
        child.linkedGDGameLayerList.add(owner);
        owner.linkedGDGameLayerList.add(child);
        this.children.add(child);
        if (!this.unlimited) {
            this.capacity_jfield = jint(this.capacity_jfield - 1);
        }
        this.last = now;
        this.spawned = true;
    }
}

