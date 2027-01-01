// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu {
    static final GDTitleMenu EMPTY = GDTitleMenu(false, false, List<String?>.filled(0, null), jTagJavaArray('INT', List<int>.filled(0, 0)));
    bool horizontal = false;
    bool keyboard = false;
    late List<String?> names;
    late List<bool> disabled;
    dynamic bounds;
    int selected = 0;
    late String clicked_jfield;
    int lastFrame = 0;
    bool focused = false;
    bool initialized = false;
    bool initialVisibility = false;

    // Java field initializers run after the base constructor
    void initFieldsGDTitleMenu() {
    
    
    
    
    
    this.selected = 0;
    this.clicked_jfield = "";
    this.lastFrame = -1;
    this.focused = false;
    this.initialized = false;
    this.initialVisibility = false;
    }
    

    GDTitleMenu(bool horizontal, bool keyboard, List<String?> names, List<int> bounds) {
        this.initFieldsGDTitleMenu();
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = jTagJavaArray('BOOLEAN', List<bool>.filled(names.length, false));
        this.bounds = bounds;
    }
    

    String clicked() {
        return this.clicked_jfield;
    }
    

    void move(int step) {
        for (int i = 0; i < this.names.length; i++) {
            this.selected = (jint((this.selected + step + (this.names.length as int)))).remainder((this.names.length as int));
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }
    

    void enable(dynamic name, bool enabled) {
        for (int i = 0; i < this.names.length; i++) {
            if ((this.names[i]! == name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected == i) {
                    this.move(1);
                }
            }
        }
    }
    

    void show(GDGameLayer layer, bool visible) {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible(visible);
        this.clicked_jfield = "";
        this.focused = false;
        this.selected = 0;
        if (this.disabled.length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }
    

    void reset(GDGameLayer layer) {
        this.lastFrame = -1;
        for (int i = 0; i < this.disabled.length; i++) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }
    

    bool input(dynamic state, GDGameLayer layer) {
        if (!layer.isVisible() || this.names.length == 0) {
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            return !this.clicked_jfield.isEmpty;
        }
        this.lastFrame = state.frameIndex();
        this.clicked_jfield = "";
        final int hit = state.titleHit(layer, this.bounds);
        if (hit >= 0 && !this.disabled[hit]) {
            this.selected = hit;
            this.focused = true;
            this.clicked_jfield = (this.names[hit] as dynamic);
        } else if (this.keyboard) {
            final bool next = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));
            final bool previous = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused = true;
            }
            if (!this.disabled[this.selected] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clicked_jfield = (this.names[this.selected] as dynamic);
            }
        }
        return !this.clicked_jfield.isEmpty;
    }
    

    void paint(dynamic graphics, int x, int y) {
        for (int i = 0; i < this.names.length; i++) {
            final int index = jint(2 + 4 * i);
            final int left = jint(x + (this.bounds[index] as int));
            final int top = jint(y + (this.bounds[index + 1] as int));
            final int width = this.bounds[index + 2];
            final int height = this.bounds[index + 3];
            if (this.disabled[i]) {
                graphics.setColor(0x393939);
                for (int row = 0; row < height; row = jint(row + 3)) {
                    graphics.fillRect(left, jint(top + row), width, 1);
                }
            } else if (this.focused && i == this.selected) {
                graphics.setColor(0xffffff);
                graphics.drawRect(jint(left - 2), jint(top - 2), jint(width + 3), jint(height + 3));
            }
        }
    }
}

