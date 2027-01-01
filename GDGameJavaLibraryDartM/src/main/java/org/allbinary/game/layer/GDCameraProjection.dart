// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDCameraProjection {
    static GDCameraProjection instance = GDCameraProjection();
    

    static GDCameraProjection getInstance() {
        return GDCameraProjection.instance;
    }
    

    static void install(GDCameraProjection projection) {
        GDCameraProjection.instance = projection;
    }
    

    void prepareSprite(IndexedAnimation animation) {
    }
    

    double beginOpacity(dynamic graphics, double fraction) {
        return 1.0;
    }
    

    void endOpacity(dynamic graphics, double previous) {
    }
    

    void textBackdrop(GDGameLayer layer, String resource) {
    }
    

    void labelButtons(BasicArrayList buttons) {
    }
    

    Graphics beginLighting(Graphics graphics) {
        return graphics;
    }
    

    void finishLighting(Graphics screen, Graphics scene) {
    }
    

    void publishFrame(Graphics scene) {
    }
    

    bool readFrame(dynamic graphics, List<int> pixels, int width, int height) {
        return false;
    }
    

    int clipViewport(dynamic graphics, int x, int y, int width, int height) {
        graphics.clipRect(x, y, width, height);
        return 0;
    }
    

    void restoreViewport(dynamic graphics, int saved, int x, int y, int width, int height) {
        graphics.setClip(x, y, width, height);
    }
    

    bool viewport(dynamic graphics, int x, int y, double scaleX, double scaleY) {
        return false;
    }
    

    bool supportsSliderRotation() {
        return false;
    }
    

    void rotateSlider(dynamic graphics, double zoom, int angle, int centerX, int centerY) {
    }
    

    bool supportsWidthScale() {
        return false;
    }
    

    dynamic scaleWidth(dynamic graphics, double widthScale, int originX) {
        return graphics;
    }
    

    void reflect(dynamic graphics, double zoom, int y, int height) {
        this.transform(graphics, zoom);
    }
    

    void transform(dynamic graphics, double zoom) {
    }
}

