// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector {
    static final GDCharacterSelector EMPTY = GDCharacterSelector(List<String?>.filled(0, null), jTagJavaArray('INT', List<int>.filled(0, 0)), List<List<String?>?>.filled(0, null));
    late ArrayList cards;
    late List<String?> labels;
    dynamic bounds;
    late List<List<String?>?> animations;
    int focused_jfield = 0;
    late String selected_jfield;
    late String lockedChoice_jfield;
    int selectedFrame = 0;
    int lockedFrame = 0;
    int inputFrame = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDCharacterSelector() {
    this.cards = ArrayList();
    
    
    
    this.focused_jfield = 0;
    this.selected_jfield = "";
    this.lockedChoice_jfield = "";
    this.selectedFrame = -1;
    this.lockedFrame = -1;
    this.inputFrame = -1;
    }
    

    GDCharacterSelector(List<String?> labels, List<int> bounds, List<List<String?>?> animations) {
        this.initFieldsGDCharacterSelector();
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
    }
    

    void reset() {
        this.cards.clear();
        this.focused_jfield = 0;
        this.selected_jfield = "";
        this.lockedChoice_jfield = "";
        this.selectedFrame = -1;
        this.lockedFrame = -1;
        this.inputFrame = -1;
    }
    

    int find(String id) {
        for (int index = 0; index < this.cards.size(); index++) {
            if ((id == this.cards.get(index).id)) {
                return index;
            }
        }
        return -1;
    }
    

    void add(dynamic state, dynamic card) {
        for (List<String?> frames in jiterate<List<String?>>(this.animations)) {
            if (frames.length > 1 && (frames[0]! == card.animation)) {
                card.images = List<GDWorldImage?>.filled(frames.length - 1, null);
                for (int i = 1; i < frames.length; i++) {
                    card.images[i - 1] = (state.worldImage((frames[i] as dynamic))[0] as dynamic);
                }
                break;
            }
        }
        final int index = this.find(card.id);
        if (index < 0) {
            this.cards.add(card);
        } else {
            this.cards.set(index, card);
        }
    }
    

    void confirm(dynamic card, int frame) {
        if (card.locked) {
            this.lockedChoice_jfield = card.id;
            this.lockedFrame = frame;
        } else {
            this.selected_jfield = card.id;
            this.selectedFrame = frame;
        }
    }
    

    void input(dynamic state, GDGameLayer layer) {
        final int frame = state.frameIndex();
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.inputFrame = frame;
        final int hit = state.titleHit(layer, this.bounds);
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focused_jfield = (jint((this.focused_jfield + (this.cards.size() as int) - 1))).remainder((this.cards.size() as int));
        } else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focused_jfield = (jint((this.focused_jfield + 1))).remainder((this.cards.size() as int));
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focused_jfield), frame);
        }
    }
    

    bool process(dynamic data, GDGameLayer layer, String operation) {
        final int frame = data.state.frameIndex();
        if (("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)) {
            this.input(data.state, layer);
            return (("WasItemSelected" == operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        }
        final String id = data.text(data.p(1));
        if (("AddItem" == operation)) {
            this.add(data.state, Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            return true;
        }
        final int index = this.find(id);
        if (index < 0) {
            return false;
        }
        final Card card = this.cards.get(index);
        switch (operation) {
            case "SetItemStats":
                for (int i = 0; i < card.stats.length; i++) {
                    card.stats[i] = JMath.maxInt(0, JMath.minInt(100, jint(JMath.round(data.n(jint(i + 2))))));
                }
                break;
            case "LockItem":
                card.locked = ("yes".toLowerCase() == data.p(2).toLowerCase()) || ("true".toLowerCase() == data.p(2).toLowerCase());
                card.price = JMath.toInt32(data.n(3));
                break;
            case "SelectItem":
                this.selected_jfield = id;
                this.focused_jfield = index;
                break;
            case "FocusItem":
                this.focused_jfield = index;
                break;
            case "ChooseItem":
                this.confirm(card, frame);
                break;
            case "IsItemLocked":
                return card.locked;
            default:
                return false;
        }
        return true;
    }
    

    String selected() {
        return this.selected_jfield;
    }
    

    String lockedChoice() {
        return this.lockedChoice_jfield;
    }
    

    String focused() {
        return (this.cards.isEmpty() ? "" : this.cards.get(this.focused_jfield).id);
    }
    

    static void button(dynamic g, List<int> bounds, int index, int x, int y, String label) {
        final int start = jint(2 + index * 4);
        final int left = jint(x + (bounds[start] as int));
        final int top = jint(y + (bounds[start + 1] as int));
        final int width = bounds[start + 2];
        final int height = bounds[start + 3];
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, jint(left + width ~/ 2), jint(top + height ~/ 2));
    }
    

    void paint(dynamic g, int x, int y) {
        if (this.cards.isEmpty()) {
            return;
        }
        final dynamic original = g.getFont();
        final int color = g.getColor();
        try {
            final int center = jint(x + (this.bounds[0] ~/ 2 as int));
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, (this.labels[0] as dynamic), center, jint(y + 66));
            for (int delta = -1; delta <= 1; delta++) {
                if ((delta).abs() >= this.cards.size()) {
                    continue;
                }
                final Card card = this.cards.get(JMath.floorMod(jint(this.focused_jfield + delta), this.cards.size()));
                final int mid = jint(center + delta * 258);
                final int top = jint(y + 128 + 28 * ((delta).abs() as int));
                final int width = (delta == 0 ? 268 : 190);
                final int height = (delta == 0 ? 362 : 304);
                GDSettingsDialog.box(g, jint(mid - width ~/ 2 - 3), jint(top - 3), width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869));
                GDSettingsDialog.box(g, jint(mid - width ~/ 2), top, width, height, 0x223957);
                if (card.images.length > 0) {
                    final GDWorldImage image = card.images[(((JSystem.currentTimeMillis() ~/ 120)).remainder((card.images.length as int)))]!;
                    final int size = (delta == 0 ? 128 : 92);
                    final int imageWidth = image.getSource().getWidth();
                    final int imageHeight = image.getSource().getHeight();
                    final int largest = JMath.maxInt(1, (imageWidth > imageHeight ? imageWidth : imageHeight));
                    final int w = jint(imageWidth * size) ~/ largest;
                    final int h = jint(imageHeight * size) ~/ largest;
                    image.draw(g, jint(mid - w ~/ 2), jint(top + 20 + jint((size - h)) ~/ 2), 0, w, h);
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.name, mid, jint(top + height - 176));
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.description, mid, jint(top + height - 148));
                for (int i = 0; i < card.stats.length; i++) {
                    final int row = jint(top + height - 112 + 27 * i);
                    final int start = jint(mid - width ~/ 2 + 82);
                    GDSettingsDialog.center(g, (this.labels[i + 1] as dynamic), jint(mid - width ~/ 2 + 44), row);
                    GDSettingsDialog.box(g, start, jint(row - 5), width - 100, 10, 0x14263e);
                    GDSettingsDialog.box(g, start, jint(row - 5), jint((width - 100) * (card.stats[i] as int)) ~/ 100, 10, 0x50d6bc);
                }
                if (card.locked || (this.selected_jfield == card.id)) {
                    GDSettingsDialog.center(g, (card.locked ? jstr(this.labels[6]) + " " + jstr(card.price) : (this.labels[5] as dynamic)), mid, jint(top + height - 24));
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (this.cards.get(this.focused_jfield).locked ? (this.labels[6] as dynamic) : (this.labels[4] as dynamic)));
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }
}

class Card {
    dynamic id;
    dynamic name;
    dynamic description;
    dynamic animation;
    late List<int> stats;
    dynamic images;
    bool locked = false;
    int price = 0;

    // Java field initializers run after the base constructor
    void initFieldsCard() {
        
        
        
        
        this.stats = jTagJavaArray('INT', List<int>.filled(3, 0));
        this.images = List<GDWorldImage?>.filled(0, null);
        this.locked = false;
        this.price = 0;
    }
        

        Card(String id, dynamic name, dynamic description, dynamic animation) {
            this.initFieldsCard();
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
        }
}

