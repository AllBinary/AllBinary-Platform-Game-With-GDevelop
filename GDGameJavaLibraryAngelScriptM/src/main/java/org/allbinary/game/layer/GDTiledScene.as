// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Projects the imported Tiled layers and per-cell animation sequences. 
class GDTiledScene : JObjectBase
{
    HashMap@ maps_GDTiledScene;
    int[]@ atlas_GDTiledScene;
    int[]@ frame_GDTiledScene;
    int stride_GDTiledScene;
    int width_GDTiledScene;
    int height_GDTiledScene;
    double fps_GDTiledScene;
    double elapsed_GDTiledScene;
    int lastIndex_GDTiledScene;
    string lastMode_GDTiledScene;
    string lastFile_GDTiledScene;
    int lastFrame_GDTiledScene;
    int tick;
    string file;
    string mode;
    int index;
    double speed;

    // Java field initializers run after the super constructor
    void jfields_GDTiledScene()
    {
    @this.maps_GDTiledScene = HashMap().jinit_HashMap();
    @this.atlas_GDTiledScene = array<int>(0);
    @this.frame_GDTiledScene = array<int>(0);
    
    
    
    
    
    this.lastIndex_GDTiledScene = -1;
    this.lastMode_GDTiledScene = "";
    this.lastFile_GDTiledScene = "";
    this.lastFrame_GDTiledScene = -1;
    
    this.file = "";
    this.mode = "";
    
    
    }
    

    GDTiledScene@ jinit_GDTiledScene()
    {
        this.jfields_GDTiledScene();
        return this;
    }
    

    GDTiledScene@ jinit_GDTiledScene(string file, string mode, int index, double fps, double speed)
    {
        this.jfields_GDTiledScene();
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps_GDTiledScene = fps;
        this.speed = speed;
        return this;
    }
    

    void add(string file, string texture, int w, int h, int tileSize, bool animated, string[]@ layers)
    {
        if (int(this.atlas_GDTiledScene.length()) == 0) {
            Image@ source = GDWorldImage::load(texture);
            this.stride_GDTiledScene = source.getWidth();
            @this.atlas_GDTiledScene = array<int>(this.stride_GDTiledScene * source.getHeight());
            auto jo1 = this.atlas_GDTiledScene; source.getRGB(jo1, 0, this.stride_GDTiledScene, 0, 0, this.stride_GDTiledScene, source.getHeight());
            this.width_GDTiledScene = w;
            this.height_GDTiledScene = h;
            @this.frame_GDTiledScene = array<int>(w * h);
        }
        if (this.width_GDTiledScene != w || this.height_GDTiledScene != h) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Inconsistent map size " + file));
        }
        this.maps_GDTiledScene.put(jbox(file), GDTiledScene_MapData().jinit_GDTiledScene_MapData(tileSize, animated, layers));
    }
    

    void update(GDWorldImage@ image, int64 milliseconds)
    {
        GDTiledScene_MapData@ map = cast<GDTiledScene_MapData>(this.maps_GDTiledScene.get(jbox(this.file)));
        if (map is null) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unknown Tiled map " + this.file));
        }
        if (map.animated && 0.0 < this.speed && 0.0 < this.fps_GDTiledScene) {
            this.elapsed_GDTiledScene += double(milliseconds) * (4611686018427388.0 / 1125899906842624.0 / 4096.0) * this.fps_GDTiledScene * this.speed;
            int frames = int(jdoubleToInt(this.elapsed_GDTiledScene));
            this.tick += frames;
            this.elapsed_GDTiledScene -= double(frames);
        }
        if (this.tick == this.lastFrame_GDTiledScene && this.index == this.lastIndex_GDTiledScene && (this.mode == this.lastMode_GDTiledScene) && (this.file == this.lastFile_GDTiledScene)) {
            return;
        }
        Arrays::fill(this.frame_GDTiledScene, 0);
        for (int i = 0; i < int(map.layers.length()); i++) {
            int[]@ layer = map.layers[i];
            if ((("index" == this.mode) ? i != this.index : ("visible" == this.mode) && layer[0] == 0)) {
                continue;
            }
            int size = map.tileSize;
            int offset = 1;
            while (offset < int(layer.length())) {
                int x = layer[offset++];
                int y = layer[offset++];
                int flags = layer[offset++];
                int count = layer[offset++];
                int sample = offset + Math::floorMod(this.tick, count) * 2;
                int u = layer[sample];
                int v = layer[sample + 1];
                offset += count * 2;
                for (int dy = 0; dy < size; dy++) {
                    if (y + dy < 0 || y + dy >= this.height_GDTiledScene) {
                        continue;
                    }
                    int iy = ((flags & 2) == 0 ? dy : size - 1 - dy);
                    for (int dx = 0; dx < size; dx++) {
                        if (x + dx < 0 || x + dx >= this.width_GDTiledScene) {
                            continue;
                        }
                        int ix = ((flags & 4) == 0 ? dx : size - 1 - dx);
                        int pixel = ((flags & 1) == 0 ? this.atlas_GDTiledScene[(v + iy) * this.stride_GDTiledScene + u + ix] : this.atlas_GDTiledScene[(v + ix) * this.stride_GDTiledScene + u + iy]);
                        if (pixel >> 24 != 0) {
                            this.frame_GDTiledScene[(y + dy) * this.width_GDTiledScene + x + dx] = pixel;
                        }
                    }
                }
            }
        }
        this.lastFrame_GDTiledScene = this.tick;
        this.lastIndex_GDTiledScene = this.index;
        this.lastMode_GDTiledScene = this.mode;
        this.lastFile_GDTiledScene = this.file;
        image.setFrame(this.frame_GDTiledScene);
    }
}

namespace GDTiledScene
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDTiledScene().jinit_GDTiledScene();
    }

    GDTiledScene@ jcell_EMPTY;
    GDTiledScene@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDTiledScene@ value) property { jclinit(); @jcell_EMPTY = value; }
}

class GDTiledScene_MapData : JObjectBase
{
    int[]@[]@ layers;
    bool animated;
    int tileSize;
        

        GDTiledScene_MapData@ jinit_GDTiledScene_MapData(int tileSize, bool animated, string[]@ layers)
        {
            this.tileSize = tileSize;
            this.animated = animated;
            @this.layers = array<int[]@>(int(layers.length()));
            for (int i = 0; i < int(layers.length()); i++) {
                string[]@ tokens = String::split(layers[i], ",");
                @this.layers[i] = array<int>(int(tokens.length()));
                for (int k = 0; k < int(tokens.length()); k++) {
                    this.layers[i][k] = Integer::parseInt(tokens[k]);
                }
            }
            return this;
        }
}

