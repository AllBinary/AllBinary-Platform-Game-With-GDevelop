// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// A single optional animation binding per live layer. 
class GDSkeletalSprite {
    static final GDSkeletalSprite EMPTY = GDSkeletalSprite();
    static final HashMap FACTORIES = HashMap();
    double fractionalMillis = 0.0;
    double horizontalAnchor = 0.0;
    double verticalAnchor = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDSkeletalSprite() {
    this.fractionalMillis = 0.0;
    this.horizontalAnchor = 0.0;
    this.verticalAnchor = 0.0;
    }

    GDSkeletalSprite() {
        this.initFieldsGDSkeletalSprite();
    }
    

    int offsetX(int width) {
        return jsaturate(JMath.round(jfloat(jfloat((width).toDouble()) * this.horizontalAnchor)));
    }
    

    int offsetY(int height) {
        return jsaturate(JMath.round(jfloat(jfloat((height).toDouble()) * this.verticalAnchor)));
    }
    

    int scaledMillis(int elapsed, double speed) {
        if (elapsed <= 0 || speed == 0.0) {
            return 0;
        }
        final double scaled = this.fractionalMillis + (elapsed).toDouble() * (speed).abs();
        final int whole = JMath.toInt64(scaled);
        this.fractionalMillis = scaled - (whole).toDouble();
        return whole;
    }
    

    static void register(String key, Factory factory) {
        GDSkeletalSprite.FACTORIES.put(key, factory);
    }
    

    static void update(GDGameLayer layer, String key, int millis) {
        if (identical(layer.skeleton, GDSkeletalSprite.EMPTY)) {
            final dynamic factory = GDSkeletalSprite.FACTORIES.get(key);
            if (factory == null) {
                throw JException('IllegalStateException', "Missing skeletal sprite factory " + jstr(key));
            }
            final int width = layer.gdObject.width;
            final int height = layer.gdObject.height;
            if (width <= 0 || height <= 0) {
                return;
            }
            layer.skeleton = factory.create(width, height);
        }
        final String clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        final List<int> pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        if (pixels.length != 0) {
            if (layer.worldImage.length == 0) {
                final Image first = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true);
                layer.worldImage = <GDWorldImage?>[GDWorldImage.with1_2(first)];
            }
            layer.worldImage[0]!.setFrame(pixels);
        }
    }
    

    void setMixDuration(double seconds) {
    }
    

    List<int> advance(String clip, int millis) {
        return jTagJavaArray('INT', List<int>.filled(0, 0));
    }
}

class Factory {
        

        GDSkeletalSprite create(int width, int height) {
            return GDSkeletalSprite.EMPTY;
        }
}

class Texture {
    int width = 0;
    int height = 0;
    dynamic pixels;

    // Java field initializers run after the base constructor
    void initFieldsTexture() {
        
        
        
    }
        

        Texture(String asset) {
            this.initFieldsTexture();
            final Image source = GDWorldImage.load(asset);
            this.width = source.getWidth();
            this.height = source.getHeight();
            this.pixels = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
            source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
        }
}

