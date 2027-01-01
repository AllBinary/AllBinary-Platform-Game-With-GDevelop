// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView {
    static final GDScrollView EMPTY = GDScrollView();
    int width = 0;
    int height = 0;
    int track = 0;
    int thumb = 0;
    int stride = 0;
    int limit = 0;
    dynamic pixels;
    late List<int> view;
    int pointer = 0;
    int start = 0;
    int initial = 0;
    bool thumbDrag = false;
    bool page = false;
    int offset = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDScrollView() {
    
    
    
    
    
    
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.view = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.pointer = -1;
    this.start = 0;
    this.initial = 0;
    this.thumbDrag = false;
    this.page = false;
    this.offset = 0;
    }
    

    GDScrollView() {
        this.initFieldsGDScrollView();
    }
    

    GDScrollView.with5(String asset, int width, int height, int track, int thumb) {
        this.initFieldsGDScrollView();
        final Image atlas = GDWorldImage.load(asset);
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth();
        this.limit = jint(atlas.getHeight() - height);
        if (this.limit < 0 || this.stride < jint(width + track) || thumb > height) {
            throw JException('IllegalArgumentException', asset);
        }
        this.pixels = jTagJavaArray('INT', List<int>.filled(jint(this.stride * (atlas.getHeight() as int)), 0));
        this.view = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }
    

    int position() {
        return this.offset;
    }
    

    int range() {
        return this.limit;
    }
    

    int thumbY(int position) {
        return (this.limit == 0 ? 0 : jsaturate(JMath.round(jfloat(jfloat(jfloat((position).toDouble()) * jfloat((jint((this.height - this.thumb))).toDouble())) / jfloat((this.limit).toDouble())))));
    }
    

    void drag(int id, int x, int y, int currentY, bool released) {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return;
        }
        if (this.pointer == -1) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = this.track > 0 && x >= jint(this.width - this.track);
            final int top = this.thumbY(this.offset);
            this.page = this.thumbDrag && (y < top || y >= jint(top + this.thumb));
        }
        if (this.pointer != id) {
            return;
        }
        if (this.page) {
            if (released) {
                this.offset = (currentY < this.thumbY(this.initial) ? 0 : this.limit);
            }
        } else {
            final int delta = jint(currentY - this.start);
            final int change = (this.thumbDrag ? jsaturate(JMath.round(jfloat(jfloat(jfloat((delta).toDouble()) * jfloat((this.limit).toDouble())) / jfloat((JMath.maxInt(1, jint(this.height - this.thumb))).toDouble())))) : jint(-delta));
            this.offset = JMath.maxInt(0, JMath.minInt(this.limit, jint(this.initial + change)));
        }
        if (released) {
            this.pointer = -1;
        }
    }
    

    void end() {
        this.pointer = -1;
    }
    

    void paint(dynamic graphics, int x, int y) {
        final int position = this.offset;
        final int top = this.thumbY(position);
        final int textWidth = jint(this.width - this.track);
        for (int row = 0; row < this.height; row++) {
            final int dest = jint(row * this.width);
            JSystem.arraycopy(this.pixels, jint((position + row) * this.stride), this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            JSystem.arraycopy(this.pixels, jint(row * this.stride + textWidth), this.view, jint(dest + textWidth), this.track);
            if (row >= top && row < jint(top + this.thumb)) {
                final int start = jint((row - top) * this.stride + this.width);
                for (int col = 0; col < this.track; col++) {
                    final int color = this.pixels[start + col];
                    if ((((color) & 0xFFFFFFFF) >> 24) > 127) {
                        this.view[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    }
}

