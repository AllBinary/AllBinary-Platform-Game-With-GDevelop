// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap : JObjectBase
{
    ArrayList@ lights_GDLightMap;
    ArrayList@ obstacles_GDLightMap;
    int[]@ pixels_GDLightMap;
    int[]@ colors_GDLightMap;
    int width_GDLightMap;
    int height_GDLightMap;
    int ambient_GDLightMap;
    bool ready_GDLightMap;

    // Java field initializers run after the super constructor
    void jfields_GDLightMap()
    {
    @this.lights_GDLightMap = ArrayList().jinit_ArrayList();
    @this.obstacles_GDLightMap = ArrayList().jinit_ArrayList();
    @this.pixels_GDLightMap = array<int>(0);
    @this.colors_GDLightMap = array<int>(0);
    
    
    
    
    }

    GDLightMap@ jinit_GDLightMap()
    {
        this.jfields_GDLightMap();
        return this;
    }
    

    void reset()
    {
        this.ready_GDLightMap = false;
        this.lights_GDLightMap.clear();
        this.obstacles_GDLightMap.clear();
        this.width_GDLightMap = 0;
    }
    

    bool initialized()
    {
        return this.width_GDLightMap > 0;
    }
    

    void begin(int width, int height, int red, int green, int blue)
    {
        this.width_GDLightMap = width;
        this.height_GDLightMap = height;
        this.ambient_GDLightMap = (red << 16) | (green << 8) | blue;
        @this.pixels_GDLightMap = array<int>(width * height);
        @this.colors_GDLightMap = array<int>(width * height);
    }
    

    void addLight(BasicArrayList@ layers, int radius, int red, int green, int blue, string texture)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (this.lights_GDLightMap.isEmpty()) {
                @layer.lightMap = this;
            }
            this.lights_GDLightMap.add(GDLightMap_Light().jinit_GDLightMap_Light(layer, radius, red, green, blue, texture));
        }
    }
    

    void addObstacle(BasicArrayList@ layers, double width, double height, double[]@ points)
    {
        for (int i = 0; i < layers.size(); i++) {
            this.obstacles_GDLightMap.add(GDLightMap_Obstacle().jinit_GDLightMap_Obstacle(cast<GDGameLayer>(layers.get(i)), width, height, points));
        }
    }
    

    void finish()
    {
        this.ready_GDLightMap = true;
    }
    

    void paint(Graphics@ graphics)
    {
        if (!this.ready_GDLightMap || this.width_GDLightMap == 0 || !GDCameraProjection::getInstance().readFrame(graphics, this.pixels_GDLightMap, this.width_GDLightMap, this.height_GDLightMap)) {
            return;
        }
        Arrays::fill(this.colors_GDLightMap, this.ambient_GDLightMap);
        { Iterator@ jeach0 = this.obstacles_GDLightMap.iterator(); while (jeach0.hasNext()) {
            GDLightMap_Obstacle@ obstacle = cast<GDLightMap_Obstacle>(jeach0.next());
            obstacle.update();
        } }
        { Iterator@ jeach1 = this.lights_GDLightMap.iterator(); while (jeach1.hasNext()) {
            GDLightMap_Light@ light = cast<GDLightMap_Light>(jeach1.next());
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            int radius = light.radius;
            Arrays::fill(light.reach, radius * radius);
            { Iterator@ jeach2 = this.obstacles_GDLightMap.iterator(); while (jeach2.hasNext()) {
                GDLightMap_Obstacle@ obstacle = cast<GDLightMap_Obstacle>(jeach2.next());
                if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                    light.shadow(obstacle.world);
                }
            } }
            int cx = light.layer.getXP();
            int cy = light.layer.getYP();
            int angle = (light.textured ? light.layer.gdObject.Angle() : 0);
            double cos = Math::cos(Math::toRadians(angle));
            double sin = Math::sin(Math::toRadians(angle));
            int right = Math::min(cx + radius, this.width_GDLightMap);
            int bottom = Math::min(cy + radius, this.height_GDLightMap);
            int left = Math::max(0, cx - radius);
            for (int y = Math::max(0, cy - radius); y < bottom; y++) {
                int dy = y - cy;
                int index = y * this.width_GDLightMap + left;
                int sample = (dy + radius) * radius * 2 + left - cx + radius;
                for (int x = left; x < right; x++, index++, sample++) {
                    int dx = x - cx;
                    int rgb = 0;
                    if (angle == 0) {
                        rgb = light.tint[sample];
                    } else {
                        int u = radius + int(Math::round(double(dx) * cos + double(dy) * sin));
                        int v = radius + int(Math::round(double(dy) * cos - double(dx) * sin));
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        rgb = light.tint[v * radius * 2 + u];
                    }
                    if (rgb == 0 || light.reach[light.ray[sample]] < dx * dx + dy * dy) {
                        continue;
                    }
                    int old = this.colors_GDLightMap[index];
                    auto jo1 = (Math::min(255, (old >>> 16) + (rgb >>> 16)) << 16); auto jo2 = jo1 | (Math::min(255, ((old >>> 8) & 255) + ((rgb >>> 8) & 255)) << 8); this.colors_GDLightMap[index] = jo2 | Math::min(255, (old & 255) + (rgb & 255));
                }
            }
        } }
        for (int index = 0; index < int(this.pixels_GDLightMap.length()); index++) {
            int pixel = this.pixels_GDLightMap[index];
            int color = this.colors_GDLightMap[index];
            this.pixels_GDLightMap[index] = int(0xff000000) | (((pixel >>> 16 & 255) * (color >>> 16) / 255) << 16) | (((pixel >>> 8 & 255) * (color >>> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255;
        }
        graphics.drawRGB(this.pixels_GDLightMap, 0, this.width_GDLightMap, 0, 0, this.width_GDLightMap, this.height_GDLightMap, false);
    }
}

namespace GDLightMap
{
    const int RAYS = 1024;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = GDLightMap().jinit_GDLightMap();
        
        jcell_ANGLE = 2.0 * Math::PI / double(GDLightMap::RAYS);
    }

    GDLightMap@ jcell_NONE;
    GDLightMap@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDLightMap@ value) property { jclinit(); @jcell_NONE = value; }

    double jcell_ANGLE;
    double get_ANGLE() property { jclinit(); return jcell_ANGLE; }
    void set_ANGLE(double value) property { jclinit(); jcell_ANGLE = value; }
    double jpostAdd_ANGLE(int delta) { jclinit(); double old = jcell_ANGLE; jcell_ANGLE = double(old + delta); return old; }
}

class GDLightMap_Light : JObjectBase
{
    GDGameLayer@ layer;
    bool textured;
    int radius;
    int[]@ tint;
    int16[]@ ray;
    double[]@ reach;
    double[]@ dx;
    double[]@ dy;

    // Java field initializers run after the super constructor
    void jfields_GDLightMap_Light()
    {
        
        
        
        
        
        @this.reach = array<double>(GDLightMap::RAYS);
        @this.dx = array<double>(GDLightMap::RAYS);
        @this.dy = array<double>(GDLightMap::RAYS);
    }
        

        GDLightMap_Light@ jinit_GDLightMap_Light(GDGameLayer@ layer, int radius, int red, int green, int blue, string texture)
        {
            this.jfields_GDLightMap_Light();
            @this.layer = layer;
            this.textured = !texture.isEmpty();
            this.radius = radius;
            int side = radius * 2;
            @this.tint = array<int>(side * side);
            @this.ray = array<int16>(side * side);
            int width = 1;
            int height = 1;
            int[]@ source = array<int> = {-1};
            if (!texture.isEmpty()) {
                Image@ image = GDWorldImage::load(texture);
                width = image.getWidth();
                height = image.getHeight();
                @source = array<int>(width * height);
                image.getRGB(source, 0, width, 0, 0, width, height);
            }
            for (int i = 0; i < GDLightMap::RAYS; i++) {
                this.dx[i] = Math::cos(double(i) * GDLightMap::ANGLE);
                this.dy[i] = Math::sin(double(i) * GDLightMap::ANGLE);
            }
            for (int y = 0; y < side; y++) {
                for (int x = 0; x < side; x++) {
                    int index = y * side + x;
                    double distance = Math::hypot(x - radius, y - radius);
                    if (double(radius) <= distance) {
                        continue;
                    }
                    double angle = Math::atan2(y - radius, x - radius);
                    this.ray[index] = int16((int(Math::round(jdiv(GDLightMap::ANGLE, angle))) & (GDLightMap::RAYS - 1)));
                    int pixel = source[((side == -1 ? jdiv(side, y * height) : y * height / side)) * width + (side == -1 ? jdiv(side, x * width) : x * width / side)];
                    double strength = (1.0 - (double(radius) == 0 ? jdiv(double(radius), distance) : distance / double(radius))) * double((pixel >> 24)) * double((pixel & 255)) / 65025.0;
                    this.tint[index] = (int(jdoubleToInt((double(red) * strength))) << 16) | (int(jdoubleToInt((double(green) * strength))) << 8) | int(jdoubleToInt((double(blue) * strength)));
                }
            }
            return this;
        }
        

        void shadow(double[]@ points)
        {
            int x = this.layer.getXP();
            int y = this.layer.getYP();
            for (int i = 0; i < int(points.length()); i += 2) {
                int j = jrem(int(points.length()), (i + 2));
                double ax = points[i] - double(x);
                double ay = points[i + 1] - double(y);
                double ex = points[j] - points[i];
                double ey = points[j + 1] - points[i + 1];
                double cross = ax * ey - ay * ex;
                for (int rayIndex = 0; rayIndex < GDLightMap::RAYS; rayIndex++) {
                    double determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                    if (Math::abs(determinant) < (4722366482869645.0 / 1125899906842624.0 / 4194304.0)) {
                        continue;
                    }
                    double distance = (determinant == 0 ? jdiv(determinant, cross) : cross / determinant);
                    if (distance < 0.0 || this.reach[rayIndex] <= distance * distance) {
                        continue;
                    }
                    double position = (determinant == 0 ? jdiv(determinant, (ax * this.dy[rayIndex] - ay * this.dx[rayIndex])) : (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant);
                    if (0.0 <= position && position <= 1.0) {
                        this.reach[rayIndex] = distance * distance;
                    }
                }
            }
        }
}

class GDLightMap_Obstacle : JObjectBase
{
    GDGameLayer@ layer;
    double[]@ vertices;
    double[]@ world;
    double width_GDLightMap;
    double height_GDLightMap;
        

        GDLightMap_Obstacle@ jinit_GDLightMap_Obstacle(GDGameLayer@ layer, double width, double height, double[]@ vertices)
        {
            @this.layer = layer;
            this.width_GDLightMap = width;
            this.height_GDLightMap = height;
            @this.vertices = vertices;
            @this.world = array<double>(int(vertices.length()));
            return this;
        }
        

        void update()
        {
            double angle = Math::toRadians(this.layer.gdObject.Angle());
            double cos = Math::cos(angle);
            double sin = Math::sin(angle);
            int w = this.layer.gdObject.width_GDLightMap;
            int h = this.layer.gdObject.height_GDLightMap;
            for (int i = 0; i < int(this.vertices.length()); i += 2) {
                double x = ((this.width_GDLightMap == 0 ? jdiv(this.width_GDLightMap, this.vertices[i]) : this.vertices[i] / this.width_GDLightMap) - 0.5) * w;
                double y = ((this.height_GDLightMap == 0 ? jdiv(this.height_GDLightMap, this.vertices[i + 1]) : this.vertices[i + 1] / this.height_GDLightMap) - 0.5) * h;
                this.world[i] = double(this.layer.getXP()) + double(w) * 0.5 + cos * x - sin * y;
                this.world[i + 1] = double(this.layer.getYP()) + double(h) * 0.5 + sin * x + cos * y;
            }
        }
}

