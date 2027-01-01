// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid {
    static final GDMutableGrid EMPTY = GDMutableGrid();
    int columns = 0;
    int rows = 0;
    int size = 0;
    int stride = 0;
    dynamic ids;
    late List<int> source;
    late List<int> picture;
    late List<bool> solid;
    dynamic bounds;

    // Java field initializers run after the base constructor
    void initFieldsGDMutableGrid() {
    
    
    
    
    this.ids = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.source = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.picture = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.solid = jTagJavaArray('BOOLEAN', List<bool>.filled(0, false));
    this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    GDMutableGrid() {
        this.initFieldsGDMutableGrid();
    }
    

    GDMutableGrid.with7(GDGameLayer map, String resource, int columns, int rows, int size, String cells, String collision) {
        this.initFieldsGDMutableGrid();
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        final Image image = GDWorldImage.load(resource);
        this.stride = image.getWidth();
        this.source = jTagJavaArray('INT', List<int>.filled(jint(this.stride * (image.getHeight() as int)), 0));
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
        this.solid = jTagJavaArray('BOOLEAN', List<bool>.filled(jint(this.stride ~/ size * ((image.getHeight() ~/ size) as int)), false));
        for (String token in jiterate<String>(JString.split(collision, ","))) {
            if (!token.trim().isEmpty) {
                this.solid[Integer.parseInt(token.trim())] = true;
            }
        }
        this.picture = jTagJavaArray('INT', List<int>.filled(jint(columns * rows * size * size), 0));
        final List<String?> tokens = JString.split(cells, ",");
        if (tokens.length != jint(columns * rows)) {
            throw JException('IllegalArgumentException', "Bad grid length");
        }
        this.ids = jTagJavaArray('INT', List<int>.filled(tokens.length, 0));
        for (int i = 0; i < this.ids.length; i++) {
            this.ids[i] = Integer.parseInt((tokens[i] as dynamic));
            this.copyCell(i);
        }
        this.rebuild(map);
    }
    

    void copyCell(int at) {
        final int id = this.ids[at];
        final int across = jint(this.stride ~/ this.size);
        final int from = jint((id ~/ across * this.stride + (id).remainder(across)) * this.size);
        final int width = jint(this.columns * this.size);
        final int to = jint((at ~/ this.columns * width + (at).remainder(this.columns)) * this.size);
        for (int y = 0; y < this.size; y++) {
            if (id < 0) {
                Arrays.fill(this.picture, jint(to + y * width), jint(to + y * width + this.size), 0);
            } else {
                JSystem.arraycopy(this.source, jint(from + y * this.stride), this.picture, jint(to + y * width), this.size);
            }
        }
    }
    

    void rebuild(dynamic map) {
        map.worldImage[0]!.setFrame(this.picture);
        final List<int> rectangles = jTagJavaArray('INT', List<int>.filled(jint(this.ids.length * 4), 0));
        int used = 0;
        for (int i = 0; i < this.ids.length; i++) {
            final int id = this.ids[i];
            if (id < 0 || !this.solid[id]) {
                continue;
            }
            final int x = i % this.columns;
            final int y = i ~/ this.columns;
            final int left = jint(jint(x * (map.gdObject.width as int)) ~/ this.columns);
            final int top = jint(jint(y * (map.gdObject.height as int)) ~/ this.rows);
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = jint(jint((x + 1) * (map.gdObject.width as int)) ~/ this.columns - left);
            rectangles[used++] = jint(jint((y + 1) * (map.gdObject.height as int)) ~/ this.rows - top);
        }
        this.bounds = Arrays.copyOf(rectangles, used);
        map.tileSurfaces = Arrays.copyOf(this.bounds, this.bounds.length);
        for (int r = 0; r < used; r = jint(r + 4)) {
            map.tileSurfaces[r + 2] = jint(map.tileSurfaces[r + 2] + (map.tileSurfaces[r] as int));
            map.tileSurfaces[r + 3] = jint(map.tileSurfaces[r + 3] + (map.tileSurfaces[r + 1] as int));
        }
    }
    

    int at(GDGameLayer map, GDGameLayer cursor) {
        final int x = jint(cursor.gdObject.CenterX() - (map.gdObject.X() as int));
        final int y = jint(cursor.gdObject.CenterY() - (map.gdObject.Y() as int));
        if (x < 0 || y < 0 || x >= map.gdObject.width || y >= map.gdObject.height) {
            return -1;
        }
        return jint((jint(y * this.rows) ~/ map.gdObject.height) * this.columns + jint(x * this.columns) ~/ map.gdObject.width);
    }
    

    int id(int cell) {
        return (cell < 0 || cell >= this.ids.length ? -1 : this.ids[cell]);
    }
    

    void set(dynamic map, int cell, int value) {
        if (cell < 0 || cell >= this.ids.length || value < -1 || value >= this.solid.length || this.ids[cell] == value) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }
    

    void snap(GDGameLayer map, GDGameLayer cursor, int cell) {
        if (cell < 0) {
            return;
        }
        final int x = jint(map.gdObject.X() + jint((2 * ((cell).remainder(this.columns)) + 1) * (map.gdObject.width as int)) ~/ jint((2 * this.columns)));
        final int y = jint(map.gdObject.Y() + jint((2 * (cell ~/ this.columns) + 1) * (map.gdObject.height as int)) ~/ jint((2 * this.rows)));
        cursor.setPosition(jint(x - (cursor.gdObject.width ~/ 2 as int)), jint(y - (cursor.gdObject.height ~/ 2 as int)), cursor.getZP());
        cursor.updateGDObject(0);
    }
}

