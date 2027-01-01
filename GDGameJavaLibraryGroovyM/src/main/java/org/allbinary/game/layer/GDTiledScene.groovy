/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.HashMap;
import java.util.Arrays;
import javax.microedition.lcdui.Image;

/** Projects the imported Tiled layers and per-cell animation sequences. */
@groovy.transform.CompileStatic
public final class GDTiledScene {
    public static final GDTiledScene EMPTY = new GDTiledScene();

    private static final class MapData {
        @groovy.transform.PackageScope final int[][] layers;

        @groovy.transform.PackageScope final boolean animated;

        @groovy.transform.PackageScope final int tileSize;

        MapData(final int tileSize, final boolean animated, final String[] layers) {
            this.@tileSize = tileSize;
            this.@animated = animated;
            this.@layers = new int[layers.length][];
            for (int i = 0; i < layers.length; i++) {
                final String[] tokens = layers[i].split(',');
                this.layers[i] = new int[tokens.length];
                for (int k = 0; k < tokens.length; k++) {
                    this.layers[i][k] = Integer.parseInt(tokens[k]);
                }
            }
        }

    }

    private final HashMap<String, MapData> maps = new HashMap<>();

    private int[] atlas = new int[0];

    private int[] frame = new int[0];

    private int stride;

    private int width;

    private int height;

    private double fps;

    private double elapsed;

    private int lastIndex = -1;

    private String lastMode = '';

    private String lastFile = '';

    private int lastFrame = -1;

    public int tick;

    public String file = '';

    public String mode = '';

    public int index;

    public double speed;

    private GDTiledScene() {
    }

    public GDTiledScene(final String file, final String mode, final int index, final double fps, final double speed) {
        this.@file = file;
        this.@mode = mode;
        this.@index = index;
        this.@fps = fps;
        this.@speed = speed;
    }

    public void add(final String file, final String texture, final int w, final int h, final int tileSize, final boolean animated, final String[] layers) throws Exception {
        if (this.atlas.length == 0) {
            final Image source = GDWorldImage.load(texture);
            this.@stride = source.getWidth();
            this.@atlas = new int[this.stride * source.getHeight()];
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.@width = w;
            this.@height = h;
            this.@frame = new int[w * h];
        }
        if (this.width != w || this.height != h) {
            throw new IllegalArgumentException('Inconsistent map size ' + file);
        }
        this.maps.put(file, new MapData(tileSize, animated, layers));
    }

    public void update(final GDWorldImage image, final long milliseconds) {
        final MapData map = this.maps.get(this.file);
        if (map == null) {
            throw new IllegalArgumentException('Unknown Tiled map ' + this.file);
        }
        if (map.@animated && this.speed > 0 && this.fps > 0) {
            this.@elapsed += milliseconds * 0.001d * this.fps * this.speed;
            final int frames = ((int) this.elapsed);
            this.@tick += frames;
            this.@elapsed -= frames;
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && this.mode.equals(this.lastMode) && this.file.equals(this.lastFile)) {
            return;
        }
        Arrays.fill(this.frame, 0);
        for (int i = 0; i < map.@layers.length; i++) {
            final int[] layer = map.@layers[i];
            if ('index'.equals(this.mode) ? i != this.index : 'visible'.equals(this.mode) && layer[0] == 0) {
                continue;
            }
            final int size = map.@tileSize;
            int offset = 1;
            while (offset < layer.length) {
                final int x = layer[offset++];
                final int y = layer[offset++];
                final int flags = layer[offset++];
                final int count = layer[offset++];
                final int sample = offset + Math.floorMod(this.tick, count) * 2;
                final int u = layer[sample];
                final int v = layer[sample + 1];
                offset += count * 2;
                for (int dy = 0; dy < size; dy++) {
                    if (y + dy < 0 || y + dy >= this.height) {
                        continue;
                    }
                    final int iy = (flags & 2) == 0 ? dy : size - 1 - dy;
                    for (int dx = 0; dx < size; dx++) {
                        if (x + dx < 0 || x + dx >= this.width) {
                            continue;
                        }
                        final int ix = (flags & 4) == 0 ? dx : size - 1 - dx;
                        final int pixel = (flags & 1) == 0 ? this.atlas[(v + iy) * this.stride + u + ix] : this.atlas[(v + ix) * this.stride + u + iy];
                        if (pixel >>> 24 != 0) {
                            this.frame[(y + dy) * this.width + x + dx] = pixel;
                        }
                    }
                }
            }
        }
        this.@lastFrame = this.tick;
        this.@lastIndex = this.index;
        this.@lastMode = this.mode;
        this.@lastFile = this.file;
        image.setFrame(this.frame);
    }

}


