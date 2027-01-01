// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera {
    late ArrayList active;
    double centerX = 0.0;
    double centerY = 0.0;
    bool changed = false;
    bool moving = false;
    bool zooming = false;

    // Java field initializers run after the base constructor
    void initFieldsGDRoomCamera() {
    this.active = ArrayList();
    this.centerX = 0.0;
    this.centerY = 0.0;
    this.changed = false;
    this.moving = false;
    this.zooming = false;
    }

    GDRoomCamera() {
        this.initFieldsGDRoomCamera();
    }
    

    void reset() {
        this.active.clear();
        this.changed = false;
        this.moving = false;
        this.zooming = false;
    }
    

    static double target(double position, int start, int size, int view, double margin) {
        if ((size).toDouble() + 2.0 * margin <= (view).toDouble()) {
            return (start).toDouble() + (size).toDouble() * 0.5;
        }
        return JMath.maxDouble((start).toDouble() - margin + (view).toDouble() * 0.5, JMath.minDouble(position, (jint(start + size)).toDouble() + margin - (view).toDouble() * 0.5));
    }
    

    void follow(GDInstructionState state, ArrayList rooms, GDObject trigger, dynamic camera, double speed, double maxZoom, double minZoom, double margin, int width, int height) {
        this.changed = false;
        this.moving = false;
        this.zooming = false;
        final int x = trigger.CenterX();
        final int y = trigger.CenterY();
        for (GDGameLayer layer in jiterate<GDGameLayer>(rooms)) {
            final GDObject room = layer.gdObject;
            if (layer.isDestroyed() || x < room.X() || x >= jint(room.X() + (room.width as int)) || y < room.Y() || y >= jint(room.Y() + (room.height as int))) {
                continue;
            }
            if (this.active.isEmpty()) {
                this.centerX = (state.cameraLeft(camera)).toDouble() + (width).toDouble() * 0.5;
                this.centerY = (state.cameraTop(camera)).toDouble() + (height).toDouble() * 0.5;
            } else if (!identical(this.active.get(0), layer)) {
                this.changed = true;
            }
            this.active.clear();
            this.active.add(layer);
            final double goalX = GDRoomCamera.target((x).toDouble(), room.X(), room.width, width, margin);
            final double goalY = GDRoomCamera.target((y).toDouble(), room.Y(), room.height, height, margin);
            final double fit = JMath.minDouble((width).toDouble() / ((room.width).toDouble() + 2.0 * margin), (height).toDouble() / ((room.height).toDouble() + 2.0 * margin));
            final double goalZoom = JMath.maxDouble(minZoom, JMath.minDouble((maxZoom > 0.0 ? maxZoom : 1.0), fit));
            final double ratio = (speed > 0.0 ? speed : 0.1);
            final double zoom = state.cameraZoom(camera);
            final double nextZoom = JMath.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0;
            final double nextX = JMath.ceil((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100.0;
            final double nextY = JMath.ceil((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100.0;
            this.moving = nextX != this.centerX || nextY != this.centerY;
            this.zooming = nextZoom != zoom;
            this.centerX = nextX;
            this.centerY = nextY;
            state.easeView(camera, nextX - (width).toDouble() * 0.5, nextY - (height).toDouble() * 0.5, nextZoom, 1.0);
            return;
        }
    }
}

