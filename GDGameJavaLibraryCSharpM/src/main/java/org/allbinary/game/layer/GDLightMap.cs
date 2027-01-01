// Generated Code Do Not Modify

using System;
using System.Linq;
using System.Runtime.CompilerServices;
using java.util;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer;

// Additive colored lights with a polar depth buffer for polygon shadows. 
public class GDLightMap
{
    public static readonly GDLightMap NONE = new GDLightMap();
    private const int RAYS = 1024;
    private static readonly double ANGLE = JavaOps.div(2 * Math.PI, GDLightMap.RAYS);
    private readonly ArrayList<Light> lights = new ArrayList<Light>();
    private readonly ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
    private int[] pixels = new int[0];
    private int[] colors = new int[0];
    private int width;
    private int height;
    private int ambient = 0;
    private bool ready = false;
    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void reset()
    {
        this.ready = false;
        this.lights.clear();
        this.obstacles.clear();
        this.width = 0;
    }

    public virtual bool initialized()
    {
        return this.width > 0;
    }

    public virtual void begin(int width, int height, int red, int green, int blue)
    {
        this.width = width;
        this.height = height;
        this.ambient = (red << 16) | (green << 8) | blue;
        this.pixels = new int[width * height];
        this.colors = new int[width * height];
    }

    // throws Exception
    public virtual void addLight(BasicArrayList layers, int radius, int red, int green, int blue, string texture)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (this.lights.isEmpty()) {
                layer.lightMap = this;
            }
            this.lights.add(new Light(layer, radius, red, green, blue, texture));
        }
    }

    public virtual void addObstacle(BasicArrayList layers, double width, double height, double[] points)
    {
        for (int i = 0; i < layers.size(); i++) {
            this.obstacles.add(new Obstacle(((GDGameLayer) layers.get(i)), width, height, points));
        }
    }

    public virtual void finish()
    {
        this.ready = true;
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void paint(Graphics graphics)
    {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        foreach (Obstacle obstacle_swtLocal0 in this.obstacles) {
            obstacle_swtLocal0.update();
        }
        foreach (Light light in this.lights) {
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            int radius = light.radius;
            Arrays.fill(light.reach, radius * radius);
            foreach (Obstacle obstacle_swtLocal1 in this.obstacles) {
                if (obstacle_swtLocal1.layer.isVisible() && obstacle_swtLocal1.layer.sceneLayerVisible) {
                    light.shadow(obstacle_swtLocal1.world);
                }
            }
            int cx = light.layer.getXP();
            int cy = light.layer.getYP();
            int angle = (light.textured ? light.layer.gdObject.Angle() : 0);
            double cos = Math.Cos(((angle) * 0.017453292519943295));
            double sin = Math.Sin(((angle) * 0.017453292519943295));
            int right = Math.Min(cx + radius, this.width);
            int bottom = Math.Min(cy + radius, this.height);
            int left = Math.Max(0, cx - radius);
            for (int y = Math.Max(0, cy - radius); y < bottom; y++) {
                int dy = y - cy;
                int index_swtLocal2 = y * this.width + left;
                int sample = (dy + radius) * radius * 2 + left - cx + radius;
                for (int x = left; x < right; x++, index_swtLocal2++, sample++) {
                    int dx = x - cx;
                    int rgb = 0;
                    if (angle == 0) {
                        rgb = light.tint[sample];
                    } else {
                        int u = radius + ((int) global::java.lang.JavaMath.round(((double) dx) * cos + ((double) dy) * sin));
                        int v = radius + ((int) global::java.lang.JavaMath.round(((double) dy) * cos - ((double) dx) * sin));
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        rgb = light.tint[v * radius * 2 + u];
                    }
                    if (rgb == 0 || dx * dx + dy * dy > light.reach[light.ray[sample]]) {
                        continue;
                    }
                    int old = this.colors[index_swtLocal2];
                    this.colors[index_swtLocal2] = (Math.Min(255, (old >> 16) + (rgb >> 16)) << 16) | (Math.Min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | Math.Min(255, (old & 255) + (rgb & 255));
                }
            }
        }
        for (int index_swtLocal3 = 0; index_swtLocal3 < this.pixels.Length; index_swtLocal3++) {
            int pixel = this.pixels[index_swtLocal3];
            int color = this.colors[index_swtLocal3];
            this.pixels[index_swtLocal3] = unchecked((int) 0xff000000) | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255;
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }

    public class Light
    {
        public readonly GDGameLayer layer;
        public readonly bool textured;
        public readonly int radius;
        public readonly int[] tint;
        public readonly short[] ray;
        public readonly double[] reach = new double[GDLightMap.RAYS];
        public readonly double[] dx = new double[GDLightMap.RAYS];
        public readonly double[] dy = new double[GDLightMap.RAYS];
        public Light(GDGameLayer layer, int radius, int red, int green, int blue, string texture)
        {
            this.layer = layer;
            this.textured = !(texture.Length == 0);
            this.radius = radius;
            int side = radius * 2;
            this.tint = new int[side * side];
            this.ray = new short[side * side];
            int width = 1;
            int height = 1;
            int[] source = new int[] { -1 };
            if (!(texture.Length == 0)) {
                Image image = GDWorldImage.load(texture);
                width = image.getWidth();
                height = image.getHeight();
                source = new int[width * height];
                image.getRGB(source, 0, width, 0, 0, width, height);
            }
            for (int i = 0; i < GDLightMap.RAYS; i++) {
                this.dx[i] = Math.Cos(i * GDLightMap.ANGLE);
                this.dy[i] = Math.Sin(i * GDLightMap.ANGLE);
            }
            for (int y = 0; y < side; y++) {
                for (int x = 0; x < side; x++) {
                    int index = y * side + x;
                    double distance = global::java.lang.JavaMath.hypot(x - radius, y - radius);
                    if (distance >= ((double) radius)) {
                        continue;
                    }
                    double angle = Math.Atan2(y - radius, x - radius);
                    this.ray[index] = ((short) (((int) global::java.lang.JavaMath.round(angle / GDLightMap.ANGLE)) & (GDLightMap.RAYS - 1)));
                    int pixel = source[(JavaOps.div(y * height, side)) * width + JavaOps.div(x * width, side)];
                    double strength = (1.0 - distance / ((double) radius)) * ((double) (pixel >>> 24)) * ((double) (pixel & 255)) / 65025.0;
                    this.tint[index] = (((int) (((double) red) * strength)) << 16) | (((int) (((double) green) * strength)) << 8) | ((int) (((double) blue) * strength));
                }
            }
        }

        public virtual void shadow(double[] points)
        {
            int x = this.layer.getXP();
            int y = this.layer.getYP();
            for (int i = 0; i < points.Length; i += 2) {
                int j = JavaOps.rem((i + 2), points.Length);
                double ax = points[i] - ((double) x);
                double ay = points[i + 1] - ((double) y);
                double ex = points[j] - points[i];
                double ey = points[j + 1] - points[i + 1];
                double cross = ax * ey - ay * ex;
                for (int rayIndex = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                    double determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                    if (JavaOps.abs(determinant) < 0.000001) {
                        continue;
                    }
                    double distance = cross / determinant;
                    if (distance < 0.0 || distance * distance >= this.reach[rayIndex]) {
                        continue;
                    }
                    double position = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant;
                    if (position >= 0.0 && position <= 1.0) {
                        this.reach[rayIndex] = distance * distance;
                    }
                }
            }
        }

    }
    public class Obstacle
    {
        public readonly GDGameLayer layer;
        public readonly double[] vertices;
        public readonly double[] world;
        public readonly double width;
        public readonly double height;
        public Obstacle(GDGameLayer layer, double width, double height, double[] vertices)
        {
            this.layer = layer;
            this.width = width;
            this.height = height;
            this.vertices = vertices;
            this.world = new double[vertices.Length];
        }

        public virtual void update()
        {
            double angle = ((this.layer.gdObject.Angle()) * 0.017453292519943295);
            double cos = Math.Cos(angle);
            double sin = Math.Sin(angle);
            int w = this.layer.gdObject.width;
            int h = this.layer.gdObject.height;
            for (int i = 0; i < this.vertices.Length; i += 2) {
                double x = (this.vertices[i] / this.width - 0.5) * w;
                double y = (this.vertices[i + 1] / this.height - 0.5) * h;
                this.world[i] = this.layer.getXP() + ((double) w) * 0.5 + cos * x - sin * y;
                this.world[i + 1] = this.layer.getYP() + ((double) h) * 0.5 + sin * x + cos * y;
            }
        }

    }
}

