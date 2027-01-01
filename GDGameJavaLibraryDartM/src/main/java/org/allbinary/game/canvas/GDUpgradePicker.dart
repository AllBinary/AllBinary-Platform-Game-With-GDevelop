// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker {
    static final GDUpgradePicker EMPTY = GDUpgradePicker("", "", "", 0, 0, false, false, false);
    late ArrayList cards;
    late String originalTitle;
    late String originalSubtitle;
    late String originalRerollText;
    int originalCount = 0;
    int spacing = 0;
    bool pause = false;
    bool darken = false;
    bool escape = false;
    int lastFrame = 0;
    int pickedFrame = 0;
    int rerollFrame = 0;
    late String picked_jfield;
    int focused = 0;
    dynamic bounds;
    bool opened = false;
    double previousScale = 0.0;
    late String title;
    late String subtitle;
    dynamic rerollText;
    int rerolls = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDUpgradePicker() {
    this.cards = ArrayList();
    
    
    
    
    
    
    
    
    this.lastFrame = -1;
    this.pickedFrame = -1;
    this.rerollFrame = -1;
    this.picked_jfield = "";
    this.focused = 0;
    this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.opened = false;
    this.previousScale = 1.0;
    
    
    
    this.rerolls = 0;
    }
    

    GDUpgradePicker(String title, String subtitle, String rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape) {
        this.initFieldsGDUpgradePicker();
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = (0 > rerolls ? 0 : rerolls);
        this.spacing = (0 > spacing ? 0 : spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset();
    }
    

    void reset() {
        this.clear();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = -1;
        this.pickedFrame = -1;
        this.rerollFrame = -1;
        this.picked_jfield = "";
    }
    

    void clear() {
        this.cards.clear();
        this.focused = 0;
        this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    void add(dynamic id, dynamic title, dynamic description, dynamic icon, dynamic rarity, dynamic badge, dynamic stat) {
        this.cards.add(Card(id, title, description, icon, rarity, badge, stat));
    }
    

    int count() {
        return this.cards.size();
    }
    

    bool isOpen() {
        return this.opened;
    }
    

    bool rerolled(int frame) {
        return this.rerollFrame == frame;
    }
    

    bool wasPicked(int frame) {
        return this.pickedFrame == frame;
    }
    

    bool picked(int frame, dynamic id) {
        return this.wasPicked(frame) && (this.picked_jfield == id);
    }
    

    void open(GDInstructionState state) {
        if (!this.opened && this.pause) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex();
        this.focused = 0;
    }
    

    void close(dynamic state) {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }
    

    void layout(int width, int height) {
        final int count = this.cards.size();
        final int length = jint(2 + 4 * (count + 1));
        if (this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height) {
            return;
        }
        this.bounds = jTagJavaArray('INT', List<int>.filled(length, 0));
        this.bounds[0] = width;
        this.bounds[1] = height;
        final int gap = JMath.minInt(this.spacing, jint(width ~/ jint((3 * (count + 1)))));
        final int cardWidth = jint((width - (count + 1) * gap)) ~/ (1 > count ? 1 : count);
        for (int i = 0; i < count; i++) {
            final int start = jint(2 + 4 * i);
            this.bounds[start] = jint(gap + i * (cardWidth + gap));
            this.bounds[start + 1] = height ~/ 5;
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = jint(height * 3) ~/ 5;
        }
        this.bounds[length - 4] = width ~/ 3;
        this.bounds[length - 3] = jint(height * 5) ~/ 6;
        this.bounds[length - 2] = width ~/ 3;
        this.bounds[length - 1] = height ~/ 8;
    }
    

    void input(dynamic state, GDGameLayer layer) {
        final int frame = state.frameIndex();
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.lastFrame = frame;
        this.layout(layer.gdObject.width, layer.gdObject.height);
        final int hit = state.titleHit(layer, this.bounds);
        final int count = this.cards.size();
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        int selection = hit;
        if (selection < 0) {
            for (int i = 0; i < (4 < count ? 4 : count); i++) {
                if (state.justPressed("Num" + jstr((i + 1)))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls = jint(this.rerolls - 1);
            this.rerollFrame = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused = (jint((this.focused + 1))).remainder(count);
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused = (jint((this.focused + count - 1))).remainder(count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused;
            }
        }
        if (selection >= 0 && selection < count) {
            this.picked_jfield = this.cards.get(selection).id;
            this.pickedFrame = frame;
            this.close(state);
        }
    }
    

    static void description(dynamic graphics, String text, int center, int y, int width) {
        final dynamic font = graphics.getFont();
        int start = 0;
        for (int row = 0; row < 3 && start < text.length; row = jint(row + 1)) {
            int end = text.length;
            while (end > jint(start + 1) && font.stringWidth(text.substring(start, end)) > width) {
                end = jint(end - 1);
            }
            if (end < text.length) {
                final int space = JString.lastIndexOf(text, 32, end);
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, text.substring(start, end), center, jint(y + row * (font.getHeight() as int)));
            start = end;
            while (start < text.length && text.codeUnitAt(start) == 32) {
                start = jint(start + 1);
            }
        }
    }
    

    void paint(dynamic graphics, int x, int y, int width, int height) {
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        final dynamic font = graphics.getFont();
        final int color = graphics.getColor();
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.maxInt(12, height ~/ 16)));
            GDSettingsDialog.center(graphics, this.title, jint(x + width ~/ 2), jint(y + height ~/ 15));
            final Font regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.maxInt(10, height ~/ 30));
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, jint(x + width ~/ 2), jint(y + height ~/ 7));
            for (int i = 0; i < this.cards.size(); i++) {
                final Card card = this.cards.get(i);
                final int offset = jint(2 + 4 * i);
                final int left = jint(x + (this.bounds[offset] as int));
                final int top = jint(y + (this.bounds[offset + 1] as int));
                final int w = this.bounds[offset + 2];
                final int h = this.bounds[offset + 3];
                final int center = jint(left + w ~/ 2);
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card.color()));
                GDSettingsDialog.box(graphics, jint(left + 4), jint(top + 4), jint(w - 8), jint(h - 8), (i == this.focused ? 0x394575 : 0x283253));
                GDSettingsDialog.text(graphics, jstr((i + 1)) + "  " + jfieldstr(() => card.rarity), jint(left + 14), jint(top + h ~/ 10), card.color());
                GDSettingsDialog.center(graphics, card.badge, center, jint(top + h ~/ 4));
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.maxInt(11, JMath.minInt(w ~/ 10, h ~/ 13))));
                GDSettingsDialog.center(graphics, card.title, center, jint(top + jint(h * 2) ~/ 5));
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.description, center, jint(top + jint(h * 11) ~/ 20), jint(w - 26));
                GDSettingsDialog.center(graphics, card.stat, center, jint(top + jint(h * 7) ~/ 8));
            }
            final int button = this.bounds.length - 4;
            GDSettingsDialog.box(graphics, jint(x + (this.bounds[button] as int)), jint(y + (this.bounds[button + 1] as int)), this.bounds[button + 2], this.bounds[button + 3], (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
            GDSettingsDialog.center(graphics, jstr(this.rerollText) + " (" + jstr(this.rerolls) + ")", jint(x + width ~/ 2), jint(y + (this.bounds[button + 1] as int) + (this.bounds[button + 3] ~/ 2 as int)));
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }
}

class Card {
    dynamic id;
    dynamic title;
    dynamic description;
    dynamic icon;
    dynamic rarity;
    dynamic badge;
    dynamic stat;

    // Java field initializers run after the base constructor
    void initFieldsCard() {
        
        
        
        
        
        
        
    }
        

        Card(dynamic id, dynamic title, dynamic description, dynamic icon, dynamic rarity, dynamic badge, dynamic stat) {
            this.initFieldsCard();
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
        }
        

        int color() {
            if (("Legendary".toLowerCase() == this.rarity.toLowerCase())) {
                return 0xffbd42;
            }
            if (("Epic".toLowerCase() == this.rarity.toLowerCase())) {
                return 0xc48aff;
            }
            if (("Rare".toLowerCase() == this.rarity.toLowerCase())) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }
}

