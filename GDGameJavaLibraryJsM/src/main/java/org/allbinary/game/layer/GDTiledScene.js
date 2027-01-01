/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
//import { MapData } from './MapData.js';
//sameFolderImports - not GWT import - same folder const MapData
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
function jr$regex(a, flags, isWhole) { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0].length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$split(a, b, limit = 0) { const c = jr$regex(b, 'g'); const d = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) {
    if (m[0].length === 0) {
        c.lastIndex++;
        if (m.index === 0 || m.index >= a.length)
            continue;
    }
    d.push(a.substring(start, m.index));
    start = m.index + m[0].length;
} if (d.length === 0)
    return [a]; d.push(a.substring(start)); if (limit === 0)
    while (d.length > 0 && d[d.length - 1] === '')
        d.pop(); return d; }
// Projects the imported Tiled layers and per-cell animation sequences. 
export class GDTiledScene extends Object {
    constructor(...args) {
        super();
        this.maps = new HashMap();
        this.atlas = [];
        this.frame = [];
        this.stride = 0;
        this.width = 0;
        this.height = 0;
        this.fps = 0.0;
        this.elapsed = 0.0;
        this.lastIndex = -1;
        this.lastMode = "";
        this.lastFile = "";
        this.lastFrame = -1;
        this.tick = 0;
        this.file = "";
        this.mode = "";
        this.index = 0;
        this.speed = 0.0;
        if (args.length === 0) {
            this.constructor$GDTiledScene$0();
        }
        else if (args.length === 5) {
            this.constructor$GDTiledScene$1(args[0], args[1], args[2], args[3], args[4]);
        }
    }
    constructor$GDTiledScene$0() {
    }
    constructor$GDTiledScene$1(file, mode, index, fps, speed) {
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }
    //@Throws(Exception.constructor)
    add(file, texture, w, h, tileSize, animated, layers) {
        if (this.atlas.length == 0) {
            let source = GDWorldImage.load(texture);
            ;
            this.stride = source.getWidth();
            this.atlas = new Array(jr$imul(this.stride, source.getHeight())).fill(0);
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.width = w;
            this.height = h;
            this.frame = new Array(jr$imul(w, h)).fill(0);
        }
        if (this.width != w || this.height != h) {
            throw new IllegalArgumentException("Inconsistent map size " + file);
        }
        this.maps.put(file, new GDTiledScene.MapData(tileSize, animated, layers));
    }
    update(image, milliseconds) {
        let map = this.maps.get(this.file);
        ;
        if (map ==
            null) {
            throw new IllegalArgumentException("Unknown Tiled map " + this.file);
        }
        if (map.animated && this.speed > 0 && this.fps > 0) {
            this.elapsed += Number(milliseconds) * 0.001 * this.fps * this.speed;
            let frames = jr$d2i(this.elapsed);
            ;
            this.tick = this.tick + frames | 0;
            this.elapsed -= frames;
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && (this.mode === this.lastMode) && (this.file === this.lastFile)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        Arrays.fill(this.frame, 0);
        for (let i = 0; i < map.layers.length; i++) {
            let layer = map.layers[i];
            ;
            if ((("index" === this.mode) ? i != this.index : ("visible" === this.mode) && layer[0] == 0)) {
                continue;
            }
            let size = map.tileSize;
            ;
            let offset = 1;
            ;
            while (offset < layer.length) {
                let x = layer[offset++];
                ;
                let y = layer[offset++];
                ;
                let flags = layer[offset++];
                ;
                let count = layer[offset++];
                ;
                let sample = offset + Math.floorMod(this.tick, count) * 2 | 0;
                ;
                let u = layer[sample];
                ;
                let v = layer[sample + 1];
                ;
                offset = offset + (count * 2) | 0;
                for (let dy = 0; dy < size; dy++) {
                    if ((y + dy | 0) < 0 || (y + dy | 0) >= this.height) {
                        continue;
                    }
                    let iy = ((flags & 2) == 0 ? dy : (size - 1 - dy | 0));
                    ;
                    for (let dx = 0; dx < size; dx++) {
                        if ((x + dx | 0) < 0 || (x + dx | 0) >= this.width) {
                            continue;
                        }
                        let ix = ((flags & 4) == 0 ? dx : (size - 1 - dx | 0));
                        ;
                        let pixel = ((flags & 1) == 0 ? this.atlas[jr$imul((v + iy), this.stride) + u + ix] : this.atlas[jr$imul((v + ix), this.stride) + u + iy]);
                        ;
                        if (pixel >>> 24 != 0) {
                            this.frame[jr$imul((y + dy), this.width) + x + dx] = pixel;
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
//inner= member=true isStatic=static
GDTiledScene.MapData = class MapData extends Object {
    constructor(tileSize, animated, layers) {
        super();
        this.tileSize = tileSize;
        this.animated = animated;
        this.layers = new Array(layers.length).fill(null);
        for (let i = 0; i < layers.length; i++) {
            let tokens = jr$split(layers[i], ",");
            ;
            this.layers[i] = new Array(tokens.length).fill(0);
            for (let k = 0; k < tokens.length; k++) {
                this.layers[i][k] = Integer.parseInt(tokens[k]);
            }
        }
    }
};
GDTiledScene.EMPTY = new GDTiledScene();
