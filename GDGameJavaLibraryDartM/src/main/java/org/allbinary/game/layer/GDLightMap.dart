// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCameraProjection.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap {
    static final GDLightMap NONE = GDLightMap();
    static const int RAYS = 1024;
    static final double ANGLE = 2.0 * JMath.PI / (GDLightMap.RAYS).toDouble();
    late ArrayList lights;
    late ArrayList obstacles;
    dynamic pixels;
    late List<int> colors;
    int width = 0;
    int height = 0;
    int ambient = 0;
    bool ready = false;

    // Java field initializers run after the base constructor
    void initFieldsGDLightMap() {
    this.lights = ArrayList();
    this.obstacles = ArrayList();
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.colors = jTagJavaArray('INT', List<int>.filled(0, 0));
    
    
    this.ambient = 0;
    this.ready = false;
    }

    GDLightMap() {
        this.initFieldsGDLightMap();
    }
    

    void reset() {
        this.ready = false;
        this.lights.clear();
        this.obstacles.clear();
        this.width = 0;
    }
    

    bool initialized() {
        return this.width > 0;
    }
    

    void begin(int width, int height, int red, int green, int blue) {
        this.width = width;
        this.height = height;
        this.ambient = jint((red << 16) | (green << 8) | blue);
        this.pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
        this.colors = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
    }
    

    void addLight(BasicArrayList layers, int radius, int red, int green, int blue, String texture) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (this.lights.isEmpty()) {
                layer.lightMap = this;
            }
            this.lights.add(Light(layer, radius, red, green, blue, texture));
        }
    }
    

    void addObstacle(BasicArrayList layers, double width, double height, List<double> points) {
        for (int i = 0; i < layers.size(); i++) {
            this.obstacles.add(Obstacle(jJavaCast<GDGameLayer>(layers.get(i)), width, height, points));
        }
    }
    

    void finish() {
        this.ready = true;
    }
    

    void paint(dynamic graphics) {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        for (Obstacle obstacle in jiterate<Obstacle>(this.obstacles)) {
            obstacle.update();
        }
        for (Light light in jiterate<Light>(this.lights)) {
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            final int radius = light.radius;
            Arrays.fill(light.reach, (jint(radius * radius)).toDouble());
            for (Obstacle obstacle in jiterate<Obstacle>(this.obstacles)) {
                if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                    light.shadow(obstacle.world);
                }
            }
            final int cx = light.layer.getXP();
            final int cy = light.layer.getYP();
            final int angle = (light.textured ? light.layer.gdObject.Angle_Method() : 0);
            final double cos = JMath.cos(JMath.toRadians((angle).toDouble()));
            final double sin = JMath.sin(JMath.toRadians((angle).toDouble()));
            final int right = JMath.minInt(jint(cx + radius), this.width);
            final int bottom = JMath.minInt(jint(cy + radius), this.height);
            final int left = JMath.maxInt(0, jint(cx - radius));
            for (int y = JMath.maxInt(0, jint(cy - radius)); y < bottom; y++) {
                final int dy = jint(y - cy);
                int index = jint(y * this.width + left);
                int sample = jint((dy + radius) * radius * 2 + left - cx + radius);
                for (int x = left; x < right; x++, index = jint(index + 1), sample = jint(sample + 1)) {
                    final int dx = jint(x - cx);
                    int rgb = 0;
                    if (angle == 0) {
                        rgb = light.tint[sample];
                    } else {
                        final int u = jint(radius + jint(JMath.round((dx).toDouble() * cos + (dy).toDouble() * sin)));
                        final int v = jint(radius + jint(JMath.round((dy).toDouble() * cos - (dx).toDouble() * sin)));
                        if (u < 0 || v < 0 || u >= jint(radius * 2) || v >= jint(radius * 2)) {
                            continue;
                        }
                        rgb = light.tint[v * radius * 2 + u];
                    }
                    if (rgb == 0 || (jint(dx * dx + dy * dy)).toDouble() > light.reach[light.ray[sample]]) {
                        continue;
                    }
                    final int old = this.colors[index];
                    this.colors[index] = jint((JMath.minInt(255, (old >> 16) + (rgb >> 16)) << 16) | (JMath.minInt(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | JMath.minInt(255, (old & 255) + (rgb & 255)));
                }
            }
        }
        for (int index = 0; index < this.pixels.length; index++) {
            final int pixel = this.pixels[index];
            final int color = this.colors[index];
            this.pixels[index] = -16777216 | (((pixel >> 16 & 255) * (color >> 16) ~/ 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) ~/ 255) << 8) | (pixel & 255) * (color & 255) ~/ 255;
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }
}

class Light {
    late GDGameLayer layer;
    bool textured = false;
    int radius = 0;
    late List<int> tint;
    late List<int> ray;
    late List<double> reach;
    late List<double> dx;
    late List<double> dy;

    // Java field initializers run after the base constructor
    void initFieldsLight() {
        
        
        
        
        
        this.reach = jTagJavaArray('DOUBLE', List<double>.filled(GDLightMap.RAYS, 0.0));
        this.dx = jTagJavaArray('DOUBLE', List<double>.filled(GDLightMap.RAYS, 0.0));
        this.dy = jTagJavaArray('DOUBLE', List<double>.filled(GDLightMap.RAYS, 0.0));
    }
        

        Light(GDGameLayer layer, int radius, int red, int green, int blue, String texture) {
            this.initFieldsLight();
            this.layer = layer;
            this.textured = !texture.isEmpty;
            this.radius = radius;
            final int side = jint(radius * 2);
            this.tint = jTagJavaArray('INT', List<int>.filled(jint(side * side), 0));
            this.ray = jTagJavaArray('SHORT', List<int>.filled(jint(side * side), 0));
            int width = 1;
            int height = 1;
            List<int> source = jTagJavaArray('INT', <int>[-1]);
            if (!texture.isEmpty) {
                final Image image = GDWorldImage.load(texture);
                width = image.getWidth();
                height = image.getHeight();
                source = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
                image.getRGB(source, 0, width, 0, 0, width, height);
            }
            for (int i = 0; i < GDLightMap.RAYS; i++) {
                this.dx[i] = JMath.cos((i).toDouble() * GDLightMap.ANGLE);
                this.dy[i] = JMath.sin((i).toDouble() * GDLightMap.ANGLE);
            }
            for (int y = 0; y < side; y++) {
                for (int x = 0; x < side; x++) {
                    final int index = jint(y * side + x);
                    final double distance = JMath.hypot((jint(x - radius)).toDouble(), (jint(y - radius)).toDouble());
                    if (distance >= (radius).toDouble()) {
                        continue;
                    }
                    final double angle = JMath.atan2((jint(y - radius)).toDouble(), (jint(x - radius)).toDouble());
                    this.ray[index] = (jint(JMath.round(angle / GDLightMap.ANGLE)) & (GDLightMap.RAYS - 1));
                    final int pixel = source[(jint(y * height) ~/ side) * width + jint(x * width) ~/ side];
                    final double strength = (1.0 - distance / (radius).toDouble()) * ((((pixel) & 0xFFFFFFFF) >> 24)).toDouble() * ((pixel & 255)).toDouble() / 65025.0;
                    this.tint[index] = jint((JMath.toInt32(((red).toDouble() * strength)) << 16) | (JMath.toInt32(((green).toDouble() * strength)) << 8) | JMath.toInt32(((blue).toDouble() * strength)));
                }
            }
        }
        

        void shadow(List<double> points) {
            final int x = this.layer.getXP();
            final int y = this.layer.getYP();
            for (int i = 0; i < points.length; i = jint(i + 2)) {
                final int j = (jint((i + 2))).remainder((points.length as int));
                final double ax = points[i] - (x).toDouble();
                final double ay = points[i + 1] - (y).toDouble();
                final double ex = points[j] - points[i];
                final double ey = points[j + 1] - points[i + 1];
                final double cross = ax * ey - ay * ex;
                for (int rayIndex = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                    final double determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                    if ((determinant).abs() < 0.000001) {
                        continue;
                    }
                    final double distance = cross / determinant;
                    if (distance < 0.0 || distance * distance >= this.reach[rayIndex]) {
                        continue;
                    }
                    final double position = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant;
                    if (position >= 0.0 && position <= 1.0) {
                        this.reach[rayIndex] = distance * distance;
                    }
                }
            }
        }
}

class Obstacle {
    late GDGameLayer layer;
    late List<double> vertices;
    late List<double> world;
    double width = 0.0;
    double height = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsObstacle() {
        
        
        
        
        
    }
        

        Obstacle(GDGameLayer layer, double width, double height, List<double> vertices) {
            this.initFieldsObstacle();
            this.layer = layer;
            this.width = width;
            this.height = height;
            this.vertices = vertices;
            this.world = jTagJavaArray('DOUBLE', List<double>.filled(vertices.length, 0.0));
        }
        

        void update() {
            final double angle = JMath.toRadians((this.layer.gdObject.Angle_Method()).toDouble());
            final double cos = JMath.cos(angle);
            final double sin = JMath.sin(angle);
            final int w = this.layer.gdObject.width;
            final int h = this.layer.gdObject.height;
            for (int i = 0; i < this.vertices.length; i = jint(i + 2)) {
                final double x = (this.vertices[i] / this.width - 0.5) * (w).toDouble();
                final double y = (this.vertices[i + 1] / this.height - 0.5) * (h).toDouble();
                this.world[i] = (this.layer.getXP()).toDouble() + (w).toDouble() * 0.5 + cos * x - sin * y;
                this.world[i + 1] = (this.layer.getYP()).toDouble() + (h).toDouble() * 0.5 + sin * x + cos * y;
            }
        }
}

