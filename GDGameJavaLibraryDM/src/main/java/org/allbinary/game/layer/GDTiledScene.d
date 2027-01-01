// Generated Code Do Not Modify
module org_allbinary_game_layer_GDTiledScene;

import jall;
static import java_util_HashMap;
static import java_util_Arrays;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;

//Projects the imported Tiled layers and per-cell animation sequences.
final class GDTiledScene : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Arrays = java_util_Arrays.Arrays;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private HashMap maps; alias maps_jfield = maps;
    private int[] atlas; alias atlas_jfield = atlas;
    private int[] frame; alias frame_jfield = frame;
    private int stride; alias stride_jfield = stride;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private double fps = 0; alias fps_jfield = fps;
    private double elapsed = 0; alias elapsed_jfield = elapsed;
    private int lastIndex = -1; alias lastIndex_jfield = lastIndex;
    private string lastMode = ""; alias lastMode_jfield = lastMode;
    private string lastFile = ""; alias lastFile_jfield = lastFile;
    private int lastFrame = -1; alias lastFrame_jfield = lastFrame;
    int tick; alias tick_jfield = tick;
    string file = ""; alias file_jfield = file;
    string mode = ""; alias mode_jfield = mode;
    int index; alias index_jfield = index;
    double speed = 0; alias speed_jfield = speed;
    private static __gshared GDTiledScene jcell_EMPTY;
    static ref GDTiledScene EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDTiledScene();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDTiledScene()
{
    this.maps = new HashMap();
    this.atlas = jnewArray!(int[])(0);
    this.frame = jnewArray!(int[])(0);
}
    

    this()
    {
        this.jfields_GDTiledScene();
    }
    

    this(string file, string mode, int index, double fps, double speed)
    {
        this.jfields_GDTiledScene();
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }
    

    void add(string file, string texture, int w, int h, int tileSize, bool animated, string[] layers)
    {
        if (cast(int) this.atlas.length == 0) {
            Image source = GDWorldImage.load(texture);
            this.stride = source.getWidth();
            this.atlas = jnewArray!(int[])(this.stride * source.getHeight());
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.width = w;
            this.height = h;
            this.frame = jnewArray!(int[])(w * h);
        }
        if (this.width != w || this.height != h) {
            throw jthrowable(new JIllegalArgumentException("Inconsistent map size " ~ jstr(file)));
        }
        this.maps.put(jbox(file), new GDTiledScene.MapData(tileSize, animated, layers));
    }
    

    void update(GDWorldImage image, long milliseconds)
    {
        GDTiledScene.MapData map = jcast!(GDTiledScene.MapData)(this.maps.get(jbox(this.file)));
        if (map is null) {
            throw jthrowable(new JIllegalArgumentException("Unknown Tiled map " ~ jstr(this.file)));
        }
        if (map.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += cast(double) (milliseconds) * 0.001 * this.fps * this.speed;
            int frames = jdoubleToInt(this.elapsed);
            this.tick += frames;
            this.elapsed -= frames;
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && jstring_equals(this.mode, this.lastMode) && jstring_equals(this.file, this.lastFile)) {
            return;
        }
        Arrays.fill(this.frame, 0);
        for (int i = 0; i < cast(int) map.layers.length; i++) {
            int[] layer = map.layers[i];
            if ((jstring_equals("index", this.mode) ? i != this.index : jstring_equals("visible", this.mode) && layer[0] == 0)) {
                continue;
            }
            int size = map.tileSize;
            int offset = 1;
            while (offset < cast(int) layer.length) {
                int x = layer[offset++];
                int y = layer[offset++];
                int flags = layer[offset++];
                int count = layer[offset++];
                int sample = offset + Math.floorMod(this.tick, count) * 2;
                int u = layer[sample];
                int v = layer[sample + 1];
                offset += count * 2;
                for (int dy = 0; dy < size; dy++) {
                    if (y + dy < 0 || y + dy >= this.height) {
                        continue;
                    }
                    int iy = ((flags & 2) == 0 ? dy : size - 1 - dy);
                    for (int dx = 0; dx < size; dx++) {
                        if (x + dx < 0 || x + dx >= this.width) {
                            continue;
                        }
                        int ix = ((flags & 4) == 0 ? dx : size - 1 - dx);
                        int pixel = ((flags & 1) == 0 ? this.atlas[(v + iy) * this.stride + u + ix] : this.atlas[(v + ix) * this.stride + u + iy]);
                        if (pixel >>> 24 != 0) {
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

    static final class MapData : JObjectBase
    {
        int[][] layers; alias layers_jfield = layers;
        bool animated; alias animated_jfield = animated;
        int tileSize; alias tileSize_jfield = tileSize;
        

        this(int tileSize, bool animated, string[] layers)
        {
            this.tileSize = tileSize;
            this.animated = animated;
            this.layers = jnewArray!(int[][])(cast(int) layers.length);
            for (int i = 0; i < cast(int) layers.length; i++) {
                string[] tokens = jstring_split(layers[i], ",");
                this.layers[i] = jnewArray!(int[])(cast(int) tokens.length);
                for (int k = 0; k < cast(int) tokens.length; k++) {
                    this.layers[i][k] = Integer.parseInt(tokens[k]);
                }
            }
        }
    }
}

