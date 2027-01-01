/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.ArrayList;
import java.util.Arrays;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.util.BasicArrayList;

/** Additive colored lights with a polar depth buffer for polygon shadows. */
@groovy.transform.CompileStatic
public final class GDLightMap {
    public static final GDLightMap NONE = new GDLightMap();

    private static final int RAYS = 1024;

    private static final double ANGLE = 2 * Math.PI / GDLightMap.RAYS;

    private final ArrayList<Light> lights = new ArrayList<>();

    private final ArrayList<Obstacle> obstacles = new ArrayList<>();

    private int[] pixels = new int[0];

    private int[] colors = new int[0];

    private int width;

    private int height;

    private int ambient;

    private volatile boolean ready;

    public synchronized void reset() {
        this.@ready = false;
        this.lights.clear();
        this.obstacles.clear();
        this.@width = 0;
    }

    public boolean initialized() {
        return this.width > 0;
    }

    public void begin(final int width, final int height, final int red, final int green, final int blue) {
        this.@width = width;
        this.@height = height;
        this.@ambient = (red << 16) | (green << 8) | blue;
        this.@pixels = new int[width * height];
        this.@colors = new int[width * height];
    }

    public void addLight(final BasicArrayList layers, final int radius, final int red, final int green, final int blue, final String texture) throws Exception {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (this.lights.isEmpty()) {
                layer.@lightMap = this;
            }
            this.lights.add(new Light(layer, radius, red, green, blue, texture));
        }
    }

    public void addObstacle(final BasicArrayList layers, final double width, final double height, final double[] points) {
        for (int i = 0; i < layers.size(); i++) {
            this.obstacles.add(new Obstacle(((GDGameLayer) layers.get(i)), width, height, points));
        }
    }

    public void finish() {
        this.@ready = true;
    }

    public synchronized void paint(final Graphics graphics) {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        for (final Obstacle obstacle : this.obstacles) {
            obstacle.update();
        }
        for (final Light light : this.lights) {
            if (!light.@layer.isVisible() || !light.@layer.@sceneLayerVisible) {
                continue;
            }
            final int radius = light.@radius;
            Arrays.fill(light.@reach, radius * radius);
            for (final Obstacle obstacle : this.obstacles) {
                if (obstacle.@layer.isVisible() && obstacle.@layer.@sceneLayerVisible) {
                    light.shadow(obstacle.@world);
                }
            }
            final int cx = light.@layer.getXP();
            final int cy = light.@layer.getYP();
            // the world and must remain aligned with the obstacle geometry.
            final int angle = light.@textured ? light.@layer.@gdObject.Angle() : 0;
            final double cos = Math.cos(Math.toRadians(angle));
            final double sin = Math.sin(Math.toRadians(angle));
            final int right = Math.min(cx + radius, this.width);
            final int bottom = Math.min(cy + radius, this.height);
            final int left = Math.max(0, cx - radius);
            for (int y = Math.max(0, cy - radius); y < bottom; y++) {
                final int dy = y - cy;
                int index = y * this.width + left;
                int sample = (dy + radius) * radius * 2 + left - cx + radius;
                for (int x = left; x < right; x++, index++, sample++) {
                    final int dx = x - cx;
                    final int rgb;
                    if (angle == 0) {
                        rgb = light.@tint[sample];
                    } else {
                        final int u = radius + ((int) Math.round(dx * cos + dy * sin));
                        final int v = radius + ((int) Math.round(dy * cos - dx * sin));
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        rgb = light.@tint[v * radius * 2 + u];
                    }
                    if (rgb == 0 || dx * dx + dy * dy > light.@reach[light.@ray[sample]]) {
                        continue;
                    }
                    final int old = this.colors[index];
                    this.colors[index] = (Math.min(255, (old >> 16) + (rgb >> 16)) << 16) | (Math.min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | Math.min(255, (old & 255) + (rgb & 255));
                }
            }
        }
        for (int index = 0; index < this.pixels.length; index++) {
            final int pixel = this.pixels[index];
            final int color = this.colors[index];
            this.pixels[index] = ((int) 0xff000000L) | ((Math.divideExact((pixel >> 16 & 255) * (color >> 16), 255)) << 16) | ((Math.divideExact((pixel >> 8 & 255) * (color >> 8 & 255), 255)) << 8) | Math.divideExact((pixel & 255) * (color & 255), 255);
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }

    private static final class Light {
        @groovy.transform.PackageScope final GDGameLayer layer;

        @groovy.transform.PackageScope final boolean textured;

        @groovy.transform.PackageScope final int radius;

        @groovy.transform.PackageScope final int[] tint;

        @groovy.transform.PackageScope final short[] ray;

        @groovy.transform.PackageScope final double[] reach = new double[GDLightMap.RAYS];

        @groovy.transform.PackageScope final double[] dx = new double[GDLightMap.RAYS];

        @groovy.transform.PackageScope final double[] dy = new double[GDLightMap.RAYS];

        Light(final GDGameLayer layer, final int radius, final int red, final int green, final int blue, final String texture) throws Exception {
            this.@layer = layer;
            this.@textured = !texture.isEmpty();
            this.@radius = radius;
            final int side = radius * 2;
            this.@tint = new int[side * side];
            this.@ray = new short[side * side];
            int width = 1;
            int height = 1;
            int[] source = new int[] {-1};
            if (!texture.isEmpty()) {
                final Image image = GDWorldImage.load(texture);
                width = image.getWidth();
                height = image.getHeight();
                source = new int[width * height];
                image.getRGB(source, 0, width, 0, 0, width, height);
            }
            for (int i = 0; i < GDLightMap.RAYS; i++) {
                this.dx[i] = Math.cos(i * GDLightMap.ANGLE);
                this.dy[i] = Math.sin(i * GDLightMap.ANGLE);
            }
            for (int y = 0; y < side; y++) {
                for (int x = 0; x < side; x++) {
                    final int index = y * side + x;
                    final double distance = Math.hypot(x - radius, y - radius);
                    if (distance >= radius) {
                        continue;
                    }
                    final double angle = Math.atan2(y - radius, x - radius);
                    this.ray[index] = ((short) (((int) Math.round(angle / GDLightMap.ANGLE)) & (GDLightMap.RAYS - 1)));
                    final int pixel = source[(Math.divideExact(y * height, side)) * width + Math.divideExact(x * width, side)];
                    final double strength = (1 - distance / radius) * (pixel >>> 24) * (pixel & 255) / 65025.0d;
                    this.tint[index] = (((int) (red * strength)) << 16) | (((int) (green * strength)) << 8) | ((int) (blue * strength));
                }
            }
        }

        @groovy.transform.PackageScope void shadow(final double[] points) {
            final int x = this.layer.getXP();
            final int y = this.layer.getYP();
            for (int i = 0; i < points.length; i += 2) {
                final int j = (i + 2) % points.length;
                final double ax = points[i] - x;
                final double ay = points[i + 1] - y;
                final double ex = points[j] - points[i];
                final double ey = points[j + 1] - points[i + 1];
                final double cross = ax * ey - ay * ex;
                for (int rayIndex = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                    final double determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                    if (Math.abs(determinant) < 0.000001d) {
                        continue;
                    }
                    final double distance = cross / determinant;
                    if (distance < 0 || distance * distance >= this.reach[rayIndex]) {
                        continue;
                    }
                    final double position = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant;
                    if (position >= 0 && position <= 1) {
                        this.reach[rayIndex] = distance * distance;
                    }
                }
            }
        }

    }

    private static final class Obstacle {
        @groovy.transform.PackageScope final GDGameLayer layer;

        @groovy.transform.PackageScope final double[] vertices;

        @groovy.transform.PackageScope final double[] world;

        @groovy.transform.PackageScope final double width;

        @groovy.transform.PackageScope final double height;

        Obstacle(final GDGameLayer layer, final double width, final double height, final double[] vertices) {
            this.@layer = layer;
            this.@width = width;
            this.@height = height;
            this.@vertices = vertices;
            this.@world = new double[vertices.length];
        }

        @groovy.transform.PackageScope void update() {
            final double angle = Math.toRadians(this.layer.@gdObject.Angle());
            final double cos = Math.cos(angle);
            final double sin = Math.sin(angle);
            final int w = this.layer.@gdObject.@width;
            final int h = this.layer.@gdObject.@height;
            for (int i = 0; i < this.vertices.length; i += 2) {
                final double x = (this.vertices[i] / this.width - 0.5d) * w;
                final double y = (this.vertices[i + 1] / this.height - 0.5d) * h;
                this.world[i] = this.layer.getXP() + w * 0.5d + cos * x - sin * y;
                this.world[i + 1] = this.layer.getYP() + h * 0.5d + sin * x + cos * y;
            }
        }

    }

}


