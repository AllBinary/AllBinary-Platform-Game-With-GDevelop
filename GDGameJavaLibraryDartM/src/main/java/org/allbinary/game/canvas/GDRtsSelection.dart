// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashSet.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Tracks the drag preview independently of the committed selection. 
class GDRtsSelection {
    late HashSet selected;
    late HashSet preview;
    int startX = 0;
    int startY = 0;
    bool dragging = false;
    bool additive = false;
    bool subtractive = false;

    // Java field initializers run after the base constructor
    void initFieldsGDRtsSelection() {
    this.selected = HashSet();
    this.preview = HashSet();
    this.startX = 0;
    this.startY = 0;
    this.dragging = false;
    this.additive = false;
    this.subtractive = false;
    }

    GDRtsSelection() {
        this.initFieldsGDRtsSelection();
    }
    

    void reset() {
        this.selected.clear();
        this.preview.clear();
        this.dragging = false;
    }
    

    bool contains(dynamic unit, bool pending) {
        return ((pending ? this.preview : this.selected)).contains(unit);
    }
    

    void update(GDInstructionState state, ArrayList units, GDGameLayer painter, int x, int y, String button, String add, String subtract, int color) {
        painter.control().beginFrame();
        final bool pressed = state.pointerDown(button);
        if (pressed && !this.dragging) {
            this.dragging = true;
            this.startX = x;
            this.startY = y;
            this.additive = state.held(add);
            this.subtractive = state.held(subtract);
            if (!this.additive && !this.subtractive) {
                this.selected.clear();
            }
        }
        if (!this.dragging) {
            return;
        }
        final int left = (this.startX < x ? this.startX : x);
        final int right = (this.startX > x ? this.startX : x);
        final int top = (this.startY < y ? this.startY : y);
        final int bottom = (this.startY > y ? this.startY : y);
        final bool box = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        for (GDGameLayer unit in jiterate<GDGameLayer>(units)) {
            if (unit.isDestroyed()) {
                this.selected.remove(unit);
                continue;
            }
            final GDObject anyType = unit.gdObject;
            final int centerX = jint(anyType.CenterX() - (unit.spriteOriginX() as int));
            final int centerY = jint(anyType.CenterY() - (unit.spriteOriginY() as int));
            final bool contains = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));
            if (contains) {
                this.preview.add(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview);
            } else {
                this.selected.addAll(this.preview);
            }
            this.preview.clear();
            this.dragging = false;
        }
    }
}

