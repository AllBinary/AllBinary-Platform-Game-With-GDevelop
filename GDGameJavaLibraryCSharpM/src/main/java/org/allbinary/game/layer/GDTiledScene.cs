// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Arrays = java.util.Arrays;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Projects the imported Tiled layers and per-cell animation sequences. 
public class GDTiledScene
{
    public static readonly GDTiledScene EMPTY = new GDTiledScene();
    public class MapData
    {
        public readonly int[][] layers;
        public readonly bool animated;
        public readonly int tileSize;
        public MapData(int tileSize, bool animated, string[] layers)
        {
            this.tileSize = tileSize;
            this.animated = animated;
            this.layers = new int[layers.Length][];
            for (int i = 0; i < layers.Length; i++) {
                string[] tokens = layers[i].split(",");
                this.layers[i] = new int[tokens.Length];
                for (int k = 0; k < tokens.Length; k++) {
                    this.layers[i][k] = JavaOps.parseInt(tokens[k]);
                }
            }
        }

    }
    private readonly HashMap<string, MapData> maps = new HashMap<string, MapData>();
    private int[] atlas = new int[0];
    private int[] frame = new int[0];
    private int stride = 0;
    private int width = 0;
    private int height = 0;
    private double fps;
    private double elapsed = 0.0;
    private int lastIndex = -1;
    private string lastMode = "";
    private string lastFile = "";
    private int lastFrame = -1;
    public int tick = 0;
    public string file = "";
    public string mode = "";
    public int index;
    public double speed;
    private GDTiledScene()
    {
    }

    public GDTiledScene(string file, string mode, int index, double fps, double speed)
    {
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }

    // throws Exception
    public virtual void add(string file, string texture, int w, int h, int tileSize, bool animated, string[] layers)
    {
        if (this.atlas.Length == 0) {
            Image source = GDWorldImage.load(texture);
            this.stride = source.getWidth();
            this.atlas = new int[this.stride * source.getHeight()];
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.width = w;
            this.height = h;
            this.frame = new int[w * h];
        }
        if (this.width != w || this.height != h) {
            throw new ArgumentException("Inconsistent map size " + JavaText.of(file));
        }
        this.maps.put(file, new MapData(tileSize, animated, layers));
    }

    public virtual void update(GDWorldImage image, long milliseconds)
    {
        MapData map = this.maps.get(this.file);
        if (map == null) {
            throw new ArgumentException("Unknown Tiled map " + JavaText.of(this.file));
        }
        if (map.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += ((double) milliseconds) * 0.001 * this.fps * this.speed;
            int frames = ((int) this.elapsed);
            this.tick += frames;
            this.elapsed -= frames;
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && this.mode.Equals(this.lastMode) && this.file.Equals(this.lastFile)) {
            return;
        }
        Arrays.fill(this.frame, 0);
        for (int i = 0; i < map.layers.Length; i++) {
            int[] layer = map.layers[i];
            if (("index".Equals(this.mode) ? i != this.index : "visible".Equals(this.mode) && layer[0] == 0)) {
                continue;
            }
            int size = map.tileSize;
            int offset = 1;
            while (offset < layer.Length) {
                int x = layer[offset++];
                int y = layer[offset++];
                int flags = layer[offset++];
                int count = layer[offset++];
                int sample = offset + global::java.lang.JavaMath.floorMod(this.tick, count) * 2;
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

}

