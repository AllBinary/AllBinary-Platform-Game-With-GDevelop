// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar {
    static final GDAbilityBar EMPTY = GDAbilityBar();
    late ArrayList slots;
    late ArrayList icons;
    int startX = 0;
    int startY = 0;
    int stepX = 0;
    int stepY = 0;
    int size = 0;
    int width = 0;
    int height = 0;
    int stride = 0;
    dynamic pixels;
    bool useKeys = false;
    int time = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDAbilityBar() {
    this.slots = ArrayList();
    this.icons = ArrayList();
    
    
    
    
    
    
    
    
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    
    this.time = 0;
    }
    

    GDAbilityBar() {
        this.initFieldsGDAbilityBar();
    }
    

    GDAbilityBar.with10(String atlas, String names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys) {
        this.initFieldsGDAbilityBar();
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : jint(size + spacing));
        this.stepY = (vertical ? jint(size + spacing) : 0);
        this.useKeys = keys;
        for (String icon in jiterate<String>(JString.split(names, ","))) {
            this.icons.add(icon);
        }
        final Image image = GDWorldImage.load(atlas);
        this.stride = image.getWidth();
        this.pixels = jTagJavaArray('INT', List<int>.filled(jint(this.stride * (image.getHeight() as int)), 0));
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }
    

    Slot slot(dynamic id) {
        for (Slot slot in jiterate<Slot>(this.slots)) {
            if ((slot.id == id)) {
                return slot;
            }
        }
        throw JException('IllegalArgumentException', "Unknown ability " + jstr(id));
    }
    

    void add(dynamic id, dynamic name, dynamic icon, dynamic key, double seconds, int maximum) {
        if (identical(this, GDAbilityBar.EMPTY)) {
            throw JException('IllegalStateException', "Uninitialized ability bar");
        }
        bool found = false;
        for (Slot existing in jiterate<Slot>(this.slots)) {
            if ((existing.id == id)) {
                found = true;
                break;
            }
        }
        final Slot slot = (found ? this.slot(id) : Slot());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons.indexOf(icon);
        if (slot.icon < 0) {
            throw JException('IllegalArgumentException', "Missing ability icon " + jstr(icon));
        }
        slot.interval = JMath.maxInt(0, JMath.round(seconds * 1000.0));
        slot.maximum = (0 > maximum ? 0 : maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }
    

    void reset() {
        for (Slot item in jiterate<Slot>(this.slots)) {
            item.reset();
        }
    }
    

    void lock(dynamic id, bool locked) {
        this.slot(id).locked = locked;
    }
    

    void highlight(dynamic id, bool active) {
        this.slot(id).highlighted = active;
    }
    

    bool triggered(dynamic id) {
        return this.slot(id).triggered;
    }
    

    bool locked(String id) {
        return this.slot(id).locked;
    }
    

    int charges(dynamic id) {
        return this.slot(id).charges;
    }
    

    int count() {
        return this.slots.size();
    }
    

    String key(int index) {
        return this.slots.get(index).key;
    }
    

    bool keys() {
        return this.useKeys;
    }
    

    int remaining(String id) {
        return JMath.maxInt(0, this.slot(id).deadline - this.time);
    }
    

    void begin(int now) {
        this.time = now;
        for (Slot item in jiterate<Slot>(this.slots)) {
            item.advance(now);
        }
    }
    

    void input(int index, bool held, bool pressed) {
        final Slot slot = this.slots.get(index);
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time);
        }
        slot.held = held;
    }
    

    int at(int x, int y) {
        for (int index = 0; index < this.slots.size(); index++) {
            final int dx = jint(x - this.startX - index * this.stepX);
            final int dy = jint(y - this.startY - index * this.stepY);
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index;
            }
        }
        return -1;
    }
    

    void click(int x1, int y1, int x2, int y2) {
        final int index = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index).trigger(this.time);
        }
    }
    

    void draw(dynamic graphics, int index, int x, int y, int rows) {
        final int start = jint(this.size - rows);
        if (rows > 0) {
            final int offset = jint((this.height + index ~/ 4 * this.size + start) * this.stride + (index).remainder(4) * this.size);
            graphics.drawRGB(this.pixels, offset, this.stride, x, jint(y + start), this.size, rows, true);
        }
    }
    

    void label(dynamic graphics, dynamic value, int kind, int x, int y) {
        final int first = jint(this.height + this.size * (jint((this.icons.size() + 6)) ~/ 4));
        for (int i = 0; i < value.length; i++) {
            final int glyph = JString.indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", Character.toUpperCase(value.codeUnitAt(i)));
            if (glyph < 0) {
                continue;
            }
            final int offset = jint((first + (kind + glyph ~/ 10) * 30) * this.stride + (glyph).remainder(10) * 28);
            graphics.drawRGB(this.pixels, offset, this.stride, jint(x + i * 16), y, 28, 30, true);
        }
    }
    

    void paint(dynamic graphics, int x, int y) {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (int index = 0; index < this.slots.size(); index++) {
            final Slot slot = this.slots.get(index);
            final int left = jint(x + this.startX + index * this.stepX);
            final int top = jint(y + this.startY + index * this.stepY);
            this.draw(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw(graphics, jint(this.icons.size() + 1), left, top, this.size);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons.size(), left, top, this.size);
            }
            final int remaining = JMath.maxInt(0, slot.deadline - this.time);
            if (remaining > 0 && slot.interval > 0) {
                this.draw(graphics, jint(this.icons.size() + 2), left, top, jint(JMath.minInt(this.size, remaining * this.size ~/ slot.interval)));
                this.label(graphics, jstr((remaining + 999) ~/ 1000), 5, jint(left + this.size ~/ 2 - 14), jint(top + this.size ~/ 2 - 12));
            }
            if (this.useKeys) {
                this.label(graphics, slot.key, 0, left, jint(top - 3));
            }
            if (slot.maximum > 0) {
                this.label(graphics, jstr(slot.charges), 4, jint(left + this.size - 29), jint(top + this.size - 31));
            }
        }
    }
}

class Slot {
    dynamic id;
    dynamic name;
    late String key;
    int icon = 0;
    int interval = 0;
    int deadline = 0;
    int maximum = 0;
    int charges = 0;
    bool locked = false;
    bool highlighted = false;
    bool triggered = false;
    bool held = false;

    // Java field initializers run after the base constructor
    void initFieldsSlot() {
        this.id = "";
        this.name = "";
        this.key = "";
        this.icon = 0;
        this.interval = 0;
        this.deadline = 0;
        this.maximum = 0;
        this.charges = 0;
        this.locked = false;
        this.highlighted = false;
        this.triggered = false;
        this.held = false;
    }

    Slot() {
        this.initFieldsSlot();
    }
        

        void reset() {
            this.deadline = 0;
            this.charges = this.maximum;
        }
        

        void advance(int now) {
            this.triggered = false;
            if (this.deadline == 0 || this.deadline > now) {
                return;
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges = jint(this.charges + 1);
            }
            this.deadline = (this.charges < this.maximum ? now + this.interval : 0);
        }
        

        void trigger(int now) {
            if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
                return;
            }
            if (this.maximum > 0) {
                this.charges = jint(this.charges - 1);
            }
            if (this.interval > 0 && this.deadline == 0) {
                this.deadline = now + this.interval;
            }
            this.triggered = true;
        }
}

