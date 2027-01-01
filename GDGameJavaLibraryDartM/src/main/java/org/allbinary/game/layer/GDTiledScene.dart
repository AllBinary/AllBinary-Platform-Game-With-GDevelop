// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Projects the imported Tiled layers and per-cell animation sequences. 
class GDTiledScene {
    static final GDTiledScene EMPTY = GDTiledScene();
    late HashMap maps;
    late List<int> atlas;
    dynamic frame;
    int stride = 0;
    int width = 0;
    int height = 0;
    double fps = 0.0;
    double elapsed = 0.0;
    int lastIndex = 0;
    late String lastMode;
    late String lastFile;
    int lastFrame = 0;
    int tick = 0;
    dynamic file;
    late String mode;
    int index = 0;
    double speed = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDTiledScene() {
    this.maps = HashMap();
    this.atlas = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.frame = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.stride = 0;
    this.width = 0;
    this.height = 0;
    
    this.elapsed = 0.0;
    this.lastIndex = -1;
    this.lastMode = "";
    this.lastFile = "";
    this.lastFrame = -1;
    this.tick = 0;
    this.file = "";
    this.mode = "";
    
    
    }
    

    GDTiledScene() {
        this.initFieldsGDTiledScene();
    }
    

    GDTiledScene.with5(String file, String mode, int index, double fps, double speed) {
        this.initFieldsGDTiledScene();
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }
    

    void add(dynamic file, dynamic texture, int w, int h, int tileSize, bool animated, dynamic layers) {
        if (this.atlas.length == 0) {
            final Image source = GDWorldImage.load(texture);
            this.stride = source.getWidth();
            this.atlas = jTagJavaArray('INT', List<int>.filled(jint(this.stride * (source.getHeight() as int)), 0));
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.width = w;
            this.height = h;
            this.frame = jTagJavaArray('INT', List<int>.filled(jint(w * h), 0));
        }
        if (this.width != w || this.height != h) {
            throw JException('IllegalArgumentException', "Inconsistent map size " + jstr(file));
        }
        this.maps.put(file, MapData(tileSize, animated, layers));
    }
    

    void update(dynamic image, int milliseconds) {
        final dynamic map = this.maps.get(this.file);
        if (map == null) {
            throw JException('IllegalArgumentException', "Unknown Tiled map " + jstr(this.file));
        }
        if (map.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += (milliseconds).toDouble() * 0.001 * this.fps * this.speed;
            final int frames = JMath.toInt32(this.elapsed);
            this.tick = jint(this.tick + frames);
            this.elapsed -= (frames).toDouble();
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && (this.mode == this.lastMode) && (this.file == this.lastFile)) {
            return;
        }
        Arrays.fill(this.frame, 0);
        for (int i = 0; i < map.layers.length; i++) {
            final List<int> layer = map.layers[i]!;
            if ((("index" == this.mode) ? i != this.index : ("visible" == this.mode) && layer[0] == 0)) {
                continue;
            }
            final int size = map.tileSize;
            int offset = 1;
            while (offset < layer.length) {
                final int x = layer[offset++];
                final int y = layer[offset++];
                final int flags = layer[offset++];
                final int count = layer[offset++];
                final int sample = jint(offset + (JMath.floorMod(this.tick, count) * 2 as int));
                final int u = layer[sample];
                final int v = layer[sample + 1];
                offset = jint(offset + (count * 2));
                for (int dy = 0; dy < size; dy++) {
                    if (jint(y + dy) < 0 || jint(y + dy) >= this.height) {
                        continue;
                    }
                    final int iy = ((flags & 2) == 0 ? dy : jint(size - 1 - dy));
                    for (int dx = 0; dx < size; dx++) {
                        if (jint(x + dx) < 0 || jint(x + dx) >= this.width) {
                            continue;
                        }
                        final int ix = ((flags & 4) == 0 ? dx : jint(size - 1 - dx));
                        final int pixel = ((flags & 1) == 0 ? this.atlas[(v + iy) * this.stride + u + ix] : this.atlas[(v + ix) * this.stride + u + iy]);
                        if (((pixel) & 0xFFFFFFFF) >> 24 != 0) {
                            this.frame[(y + dy) * this.width + x + dx] = pixel;
                        }
                    }
                }
            }
        }
        this.lastFrame = this.tick;
        this.lastIndex = this.index;
        this.lastMode = this.mode;
        this.lastFile = this.file;
        image.setFrame(this.frame);
    }
}

class MapData {
    late List<List<int>?> layers;
    bool animated = false;
    int tileSize = 0;

    // Java field initializers run after the base constructor
    void initFieldsMapData() {
        
        
        
    }
        

        MapData(int tileSize, bool animated, dynamic layers) {
            this.initFieldsMapData();
            this.tileSize = tileSize;
            this.animated = animated;
            this.layers = List<List<int>?>.filled(layers.length, null);
            for (int i = 0; i < layers.length; i++) {
                final List<String?> tokens = JString.split(layers[i]!, ",");
                this.layers[i] = jTagJavaArray('INT', List<int>.filled(tokens.length, 0));
                for (int k = 0; k < tokens.length; k++) {
                    this.layers[i]![k] = Integer.parseInt((tokens[k] as dynamic));
                }
            }
        }
}

