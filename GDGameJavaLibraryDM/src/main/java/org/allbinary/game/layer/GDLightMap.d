// Generated Code Do Not Modify
module org_allbinary_game_layer_GDLightMap;

import jall;
static import java_util_ArrayList;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDCameraProjection;
static import org_allbinary_game_layer_GDWorldImage;

//Additive colored lights with a polar depth buffer for polygon shadows.
final class GDLightMap : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDCameraProjection = org_allbinary_game_layer_GDCameraProjection.GDCameraProjection;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private ArrayList lights; alias lights_jfield = lights;
    private ArrayList obstacles; alias obstacles_jfield = obstacles;
    private int[] pixels; alias pixels_jfield = pixels;
    private int[] colors; alias colors_jfield = colors;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int ambient; alias ambient_jfield = ambient;
    private bool ready; alias ready_jfield = ready;
    private static __gshared GDLightMap jcell_NONE;
    static ref GDLightMap NONE() { jclinit(); return jcell_NONE; }
    enum int RAYS = 1024;
    static if (__traits(compiles, { enum double jconst_ = 2.0 * Math.PI / cast(double) (GDLightMap.RAYS); })) enum double ANGLE = 2.0 * Math.PI / cast(double) (GDLightMap.RAYS); else {private static __gshared double jcell_ANGLE = 0;
    private static ref double ANGLE() { jclinit(); return jcell_ANGLE; } }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GDLightMap();
    static if (is(typeof(jcell_ANGLE))) jcell_ANGLE = 2.0 * Math.PI / cast(double) (GDLightMap.RAYS);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLightMap()
{
    this.lights = new ArrayList();
    this.obstacles_jfield = new ArrayList();
    this.pixels = jnewArray!(int[])(0);
    this.colors = jnewArray!(int[])(0);
}

this()
{
    this.jfields_GDLightMap();
}
    

    void reset()
    {
        this.ready = false;
        this.lights.clear();
        this.obstacles_jfield.clear();
        this.width_jfield = 0;
    }
    

    bool initialized()
    {
        return this.width_jfield > 0;
    }
    

    void begin(int width, int height, int red, int green, int blue)
    {
        this.width_jfield = width;
        this.height_jfield = height;
        this.ambient = (red << 16) | (green << 8) | blue;
        this.pixels = jnewArray!(int[])(width * height);
        this.colors = jnewArray!(int[])(width * height);
    }
    

    void addLight(BasicArrayList layers, int radius, int red, int green, int blue, string texture)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (this.lights.isEmpty()) {
                layer.lightMap = this;
            }
            this.lights.add(new GDLightMap.Light(layer, radius, red, green, blue, texture));
        }
    }
    

    void addObstacle(BasicArrayList layers, double width, double height, double[] points)
    {
        for (int i = 0; i < layers.size(); i++) {
            this.obstacles_jfield.add(new GDLightMap.Obstacle(jcast!(GDGameLayer)(layers.get(i)), width, height, points));
        }
    }
    

    void finish()
    {
        this.ready = true;
    }
    

    void paint(Graphics graphics)
    {
        if (!this.ready || this.width_jfield == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width_jfield, this.height_jfield)) {
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        foreach (GDLightMap.Obstacle obstacle; jiterableOf!(GDLightMap.Obstacle)(this.obstacles_jfield)) {
            obstacle.update();
        }
        foreach (GDLightMap.Light light; jiterableOf!(GDLightMap.Light)(this.lights)) {
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            int radius = light.radius;
            Arrays.fill(light.reach, radius * radius);
            foreach (GDLightMap.Obstacle obstacle; jiterableOf!(GDLightMap.Obstacle)(this.obstacles_jfield)) {
                if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                    light.shadow(obstacle.world);
                }
            }
            int cx = light.layer.getXP();
            int cy = light.layer.getYP();
            int angle = (light.textured ? light.layer.gdObject.Angle() : 0);
            double cos = Math.cos(Math.toRadians(angle));
            double sin = Math.sin(Math.toRadians(angle));
            int right = Math.min(cx + radius, this.width_jfield);
            int bottom = Math.min(cy + radius, this.height_jfield);
            int left = Math.max(0, cx - radius);
            for (int y = Math.max(0, cy - radius); y < bottom; y++) {
                int dy = y - cy;
                int index = y * this.width_jfield + left;
                int sample = (dy + radius) * radius * 2 + left - cx + radius;
                for (int x = left; x < right; x++, index++, sample++) {
                    int dx = x - cx;
                    int rgb;
                    if (angle == 0) {
                        rgb = light.tint_jfield[sample];
                    } else {
                        int u = radius + jprim!(int)(Math.round(cast(double) (dx) * cos + cast(double) (dy) * sin));
                        int v = radius + jprim!(int)(Math.round(cast(double) (dy) * cos - cast(double) (dx) * sin));
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        rgb = light.tint_jfield[v * radius * 2 + u];
                    }
                    if (rgb == 0 || dx * dx + dy * dy > light.reach[light.ray[sample]]) {
                        continue;
                    }
                    int old = this.colors[index];
                    this.colors[index] = (Math.min(255, (old >> 16) + (rgb >> 16)) << 16) | (Math.min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | Math.min(255, (old & 255) + (rgb & 255));
                }
            }
        }
        for (int index = 0; index < cast(int) this.pixels.length; index++) {
            int pixel = this.pixels[index];
            int color = this.colors[index];
            this.pixels[index] = cast(int) 0xff000000 | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255;
        }
        graphics.drawRGB(this.pixels, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield, false);
    }

    static final class Light : JObjectBase
    {
        GDGameLayer layer; alias layer_jfield = layer;
        bool textured; alias textured_jfield = textured;
        int radius; alias radius_jfield = radius;
        int[] tint; alias tint_jfield = tint;
        short[] ray; alias ray_jfield = ray;
        double[] reach; alias reach_jfield = reach;
        double[] dx; alias dx_jfield = dx;
        double[] dy; alias dy_jfield = dy;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Light()
    {
        this.reach = jnewArray!(double[])(GDLightMap.RAYS);
        this.dx = jnewArray!(double[])(GDLightMap.RAYS);
        this.dy = jnewArray!(double[])(GDLightMap.RAYS);
    }
        

        this(GDGameLayer layer, int radius, int red, int green, int blue, string texture)
        {
            this.jfields_Light();
            this.layer = layer;
            this.textured = !jstring_isEmpty(texture);
            this.radius = radius;
            int side = radius * 2;
            this.tint_jfield = jnewArray!(int[])(side * side);
            this.ray = jnewArray!(short[])(side * side);
            int width = 1;
            int height = 1;
            int[] source = jtyped(cast(int[])[-1]);
            if (!jstring_isEmpty(texture)) {
                Image image = GDWorldImage.load(texture);
                width = image.getWidth();
                height = image.getHeight();
                source = jnewArray!(int[])(width * height);
                image.getRGB(source, 0, width, 0, 0, width, height);
            }
            for (int i = 0; i < GDLightMap.RAYS; i++) {
                this.dx[i] = Math.cos(cast(double) (i) * GDLightMap.ANGLE);
                this.dy[i] = Math.sin(cast(double) (i) * GDLightMap.ANGLE);
            }
            for (int y = 0; y < side; y++) {
                for (int x = 0; x < side; x++) {
                    int index = y * side + x;
                    double distance = Math.hypot(x - radius, y - radius);
                    if (distance >= cast(double) (radius)) {
                        continue;
                    }
                    double angle = Math.atan2(y - radius, x - radius);
                    this.ray[index] = cast(short) ((jprim!(int)(Math.round(angle / GDLightMap.ANGLE)) & (GDLightMap.RAYS - 1)));
                    int pixel = source[(jdiv(y * height, side)) * width + jdiv(x * width, side)];
                    double strength = (1.0 - distance / cast(double) (radius)) * cast(double) ((pixel >>> 24)) * cast(double) ((pixel & 255)) / 65025.0;
                    this.tint_jfield[index] = (jdoubleToInt((cast(double) (red) * strength)) << 16) | (jdoubleToInt((cast(double) (green) * strength)) << 8) | jdoubleToInt((cast(double) (blue) * strength));
                }
            }
        }
        

        void shadow(double[] points)
        {
            int x = this.layer.getXP();
            int y = this.layer.getYP();
            for (int i = 0; i < cast(int) points.length; i += 2) {
                int j = jrem((i + 2), cast(int) points.length);
                double ax = points[i] - cast(double) (x);
                double ay = points[i + 1] - cast(double) (y);
                double ex = points[j] - points[i];
                double ey = points[j + 1] - points[i + 1];
                double cross = ax * ey - ay * ex;
                for (int rayIndex = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                    double determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                    if (Math.abs(determinant) < 0.000001) {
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

    static final class Obstacle : JObjectBase
    {
        GDGameLayer layer; alias layer_jfield = layer;
        double[] vertices; alias vertices_jfield = vertices;
        double[] world; alias world_jfield = world;
        double width = 0; alias width_jfield = width;
        double height = 0; alias height_jfield = height;
        

        this(GDGameLayer layer, double width, double height, double[] vertices)
        {
            this.layer = layer;
            this.width_jfield = width;
            this.height_jfield = height;
            this.vertices = vertices;
            this.world = jnewArray!(double[])(cast(int) vertices.length);
        }
        

        void update()
        {
            double angle = Math.toRadians(this.layer.gdObject.Angle());
            double cos = Math.cos(angle);
            double sin = Math.sin(angle);
            int w = this.layer.gdObject.width_jfield;
            int h = this.layer.gdObject.height_jfield;
            for (int i = 0; i < cast(int) this.vertices.length; i += 2) {
                double x = (this.vertices[i] / this.width_jfield - 0.5) * w;
                double y = (this.vertices[i + 1] / this.height_jfield - 0.5) * h;
                this.world[i] = cast(double) (this.layer.getXP()) + cast(double) (w) * 0.5 + cos * x - sin * y;
                this.world[i + 1] = cast(double) (this.layer.getYP()) + cast(double) (h) * 0.5 + sin * x + cos * y;
            }
        }
    }
}

