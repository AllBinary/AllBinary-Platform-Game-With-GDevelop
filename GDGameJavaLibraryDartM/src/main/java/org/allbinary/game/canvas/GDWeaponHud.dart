// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud {
    static final GDWeaponHud EMPTY = GDWeaponHud(0, 0, false);
    static const int PANEL = 0x142231;
    static const int TEXT = 0xf3f6ff;
    static const int ACTIVE = 0x52dcff;
    static const int LOW = 0xff9455;
    static const int DISABLED = 0x405063;
    static const int FLASH_MILLIS = 120;
    late ArrayList slots;
    bool hotkeys = false;
    int width = 0;
    int height = 0;
    dynamic bounds;
    int selected_jfield = 0;
    int changedFrame = 0;
    int lastInput = 0;
    int flashUntil = 0;
    int flashColor = 0;
    double remaining = 0.0;
    double duration = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDWeaponHud() {
    this.slots = ArrayList();
    
    
    
    this.bounds = jTagJavaArray('INT', List<int>.filled(2, 0));
    this.selected_jfield = 0;
    this.changedFrame = -1;
    this.lastInput = -1;
    this.flashUntil = 0;
    this.flashColor = 0;
    this.remaining = 0.0;
    this.duration = 0.0;
    }
    

    GDWeaponHud(int width, int height, bool hotkeys) {
        this.initFieldsGDWeaponHud();
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
    }
    

    void setSlot(int index, dynamic name, int magazine, int capacity, int reserve, bool locked) {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots.size() < index) {
            this.slots.add(Slot());
        }
        final Slot slot = this.slots.get(jint(index - 1));
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud.ammo$4(slot, magazine, capacity, reserve);
        if (this.selected_jfield == 0 && !locked) {
            this.selected_jfield = index;
        }
        this.bounds = jTagJavaArray('INT', List<int>.filled(jint(2 + (this.slots.size() * 4 as int)), 0));
        final int step = this.width ~/ this.slots.size();
        for (int i = 0; i < this.slots.size(); i++) {
            final int at = jint(2 + 4 * i);
            this.bounds[at] = jint(step * i);
            this.bounds[at + 1] = jint(this.height * 2) ~/ 3;
            this.bounds[at + 2] = jint(step - 2);
            this.bounds[at + 3] = this.height ~/ 3;
        }
    }
    

    void ammo([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p3, jnone) && jMatchesJavaReference<Slot>(p0) && p1 is int && p2 is int && p3 is int) {
            GDWeaponHud.ammo$4(p0, p1, p2, p3);
            return;
        }
        if (!identical(p2, jnone) && identical(p3, jnone) && p0 is int && p1 is int && p2 is int) {
            this.ammo$3(p0, p1, p2);
            return;
        }
        throw JException('NoSuchMethodError', 'ammo');
    }

    static void ammo$4(dynamic slot, int magazine, int capacity, int reserve) {
        slot.capacity = (1 > capacity ? 1 : capacity);
        slot.magazine = JMath.minInt(slot.capacity, magazine);
        slot.reserve = reserve;
    }
    

    void select(int index, int frame) {
        if (index < 1 || index > this.slots.size() || this.selected_jfield == index || this.slots.get(jint(index - 1)).locked) {
            return;
        }
        this.selected_jfield = index;
        this.changedFrame = frame;
    }
    

    int selected() {
        return this.selected_jfield;
    }
    

    bool changed(GDInstructionState state, GDGameLayer layer) {
        final int frame = state.frameIndex();
        if (this.lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame;
            final int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.select(jint(hit + 1), frame);
            } else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select((this.selected_jfield).remainder((this.slots.size() as int)) + 1, frame);
                }
                for (int i = 1; i <= this.slots.size(); i = jint(i + 1)) {
                    if (state.justPressed("Num" + jstr(i))) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return this.changedFrame == frame;
    }
    

    void ammo$3(int magazine, int capacity, int reserve) {
        if (this.selected_jfield > 0) {
            GDWeaponHud.ammo$4(this.slots.get(jint(this.selected_jfield - 1)), magazine, capacity, reserve);
        }
    }
    

    void reload(double remaining, double duration) {
        this.remaining = JMath.maxDouble(0.0, remaining);
        this.duration = JMath.maxDouble(0.0, duration);
    }
    

    void flash(int now, bool empty) {
        this.flashUntil = now + GDWeaponHud.FLASH_MILLIS;
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }
    

    void paint(dynamic graphics, int x, int y, int now) {
        if (this.selected_jfield == 0) {
            return;
        }
        final Slot slot = this.slots.get(jint(this.selected_jfield - 1));
        final int color = graphics.getColor();
        final int accent = (now < this.flashUntil ? this.flashColor : (slot.magazine >= 0 && jint(slot.magazine * 4) <= slot.capacity ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL);
        final String label = (slot.magazine < 0 ? "Unlimited" : jstr(slot.magazine) + " / " + jstr(((slot.reserve < 0 ? "Unlimited" : slot.reserve))));
        GDSettingsDialog.text(graphics, slot.name, jint(x + 8), jint(y + this.height ~/ 6), GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, jint(x + 8), jint(y + jint(this.height * 2) ~/ 5), accent);
        final double fill = (this.remaining > 0.0 && this.duration > 0.0 ? JMath.maxDouble(0.0, 1.0 - this.remaining / this.duration) : (slot.magazine < 0 ? 1.0 : (slot.magazine).toDouble() / (slot.capacity).toDouble()));
        graphics.setColor(-16777216 | accent);
        graphics.fillRect(jint(x + 8), jint(y + jint(this.height * 11) ~/ 20), JMath.toInt32(((jint((this.width - 16))).toDouble() * fill)), 4);
        for (int i = 0; i < this.slots.size(); i++) {
            final int at = jint(2 + 4 * i);
            final int left = jint(x + (this.bounds[at] as int));
            final int top = jint(y + (this.bounds[at + 1] as int));
            final int w = this.bounds[at + 2];
            final int h = this.bounds[at + 3];
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selected_jfield == i + 1 ? accent : GDWeaponHud.DISABLED));
            GDSettingsDialog.text(graphics, (this.slots.get(i).locked ? "-" : jstr(i + 1)), jint(left + w ~/ 2 - 4), jint(top + h ~/ 2), (this.selected_jfield == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT));
        }
        graphics.setColor(color);
    }
}

class Slot {
    dynamic name;
    int magazine = 0;
    int capacity = 0;
    int reserve = 0;
    bool locked = false;

    // Java field initializers run after the base constructor
    void initFieldsSlot() {
        this.name = "";
        this.magazine = 0;
        this.capacity = 0;
        this.reserve = 0;
        this.locked = false;
    }

    Slot() {
        this.initFieldsSlot();
    }
}

