// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector {
    static final GDLevelSelector NONE = GDLevelSelector();
    late List<int> positions;
    int total = 0;
    int slots = 0;
    late List<Image?> atlas;
    bool showStars = false;
    late List<Object?> stars;
    int unlocked = 0;
    int chosen = 0;
    int page = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDLevelSelector() {
    
    
    
    
    
    this.stars = List<Object?>.filled(0, null);
    
    this.chosen = 0;
    this.page = 0;
    }
    

    GDLevelSelector() {
        this.initFieldsGDLevelSelector();
        this.positions = jTagJavaArray('INT', List<int>.filled(0, 0));
        this.total = 0;
        this.slots = 0;
        this.atlas = List<Image?>.filled(0, null);
        this.showStars = false;
    }
    

    GDLevelSelector.with5(String resource, int count, int available, bool showStars, List<int> positions) {
        this.initFieldsGDLevelSelector();
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = positions.length ~/ 2 - 3;
        this.showStars = showStars;
        this.atlas = <Image?>[GDWorldImage.load(resource)];
    }
    

    void setStars(List<Object?> values) {
        this.stars = values;
    }
    

    void goToLevel(int level) {
        if (this.slots > 0) {
            this.page = JMath.maxInt(0, jint((level < this.total ? level : this.total) - 1)) ~/ this.slots;
        }
    }
    

    void click(int x, int y) {
        for (int i = 0; i < jint(this.slots + 2); i++) {
            final int dx = jint(x - (this.positions[i * 2] as int));
            final int dy = jint(y - (this.positions[i * 2 + 1] as int));
            final int size = (i < this.slots ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.page = JMath.maxInt(0, jint(this.page - 1));
            } else if (i > this.slots) {
                if (jint((this.page + 1) * this.slots) < this.total) {
                    this.page = jint(this.page + 1);
                }
            } else {
                final int level = jint(this.page * this.slots + i + 1);
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level;
                }
            }
            return;
        }
    }
    

    void region(dynamic graphics, int index, int width, int height, int x, int y) {
        graphics.drawRegion((this.atlas[0] as dynamic), (index).remainder(10) * 96, jint(index ~/ 10 * 96), width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    }
    

    void paint(dynamic graphics, int x, int y) {
        for (int i = 0; i < this.slots; i++) {
            final int level = jint(this.page * this.slots + i + 1);
            if (level > this.total) {
                break;
            }
            final int left = jint(x + (this.positions[2 * i] as int));
            final int top = jint(y + (this.positions[2 * i + 1] as int));
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                final int score = (level <= this.stars.length && ((this.stars[level - 1] as dynamic) is num) ? JBox.intValue((((this.stars[level - 1] as dynamic) as num))) : 0);
                this.region(graphics, jint(this.total + 1 + (JMath.maxInt(0, (3 < score ? 3 : score)) as int)), 91, 35, jint(left + 2), jint(top + 98));
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, jint(this.total + 7 + this.page), 96, 40, jint(x + (this.positions[this.positions.length - 2] as int)), jint(y + (this.positions[this.positions.length - 1] as int)));
            for (int i = 0; i < 2; i++) {
                final int offset = jint(2 * (this.slots + i));
                this.region(graphics, jint(this.total + 5 + i), 64, 64, jint(x + (this.positions[offset] as int)), jint(y + (this.positions[offset + 1] as int)));
            }
        }
    }
}

