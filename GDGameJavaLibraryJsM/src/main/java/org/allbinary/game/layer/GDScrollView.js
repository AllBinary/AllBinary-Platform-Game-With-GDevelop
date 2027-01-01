/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
export class GDScrollView extends Object {
    constructor(...args) {
        super();
        this.width = 0;
        this.height = 0;
        this.track = 0;
        this.thumb = 0;
        this.stride = 0;
        this.limit = 0;
        this.pixels = [];
        this.view = [];
        this.pointer = -1;
        this.start = 0;
        this.initial = 0;
        this.thumbDrag = false;
        this.page = false;
        this.offset = 0;
        if (args.length === 0) {
            this.constructor$GDScrollView$0();
        }
        else if (args.length === 5) {
            this.constructor$GDScrollView$1(args[0], args[1], args[2], args[3], args[4]);
        }
    }
    constructor$GDScrollView$0() {
    }
    constructor$GDScrollView$1(asset, width, height, track, thumb) {
        let atlas = GDWorldImage.load(asset);
        ;
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth();
        this.limit = atlas.getHeight() - height | 0;
        if (this.limit < 0 || this.stride < (width + track | 0) || thumb > height) {
            throw new IllegalArgumentException(asset);
        }
        this.pixels = new Array(jr$imul(this.stride, atlas.getHeight())).fill(0);
        this.view = new Array(jr$imul(width, height)).fill(0);
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }
    position() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.offset;
    }
    range() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.limit;
    }
    thumbY(position) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.limit == 0 ? 0 : Math.round(jr$fround(jr$fround(jr$fround(position) * jr$fround((this.height - this.thumb) | 0)) / jr$fround(this.limit))));
    }
    drag(id, x, y, currentY, released) {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.pointer == -1) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = this.track > 0 && x >= (this.width - this.track | 0);
            let top = this.thumbY(this.offset);
            ;
            this.page = this.thumbDrag && (y < top || y >= (top + this.thumb | 0));
        }
        if (this.pointer != id) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.page) {
            if (released) {
                this.offset = (currentY < this.thumbY(this.initial) ? 0 : this.limit);
            }
        }
        else {
            let delta = currentY - this.start | 0;
            ;
            let change = (this.thumbDrag ? Math.round(jr$fround(jr$fround(jr$fround(delta) * jr$fround(this.limit)) / jr$fround(Math.max(1, (this.height - this.thumb | 0))))) : (-delta | 0));
            ;
            this.offset = Math.max(0, Math.min(this.limit, (this.initial + change | 0)));
        }
        if (released) {
            this.pointer = -1;
        }
    }
    end() {
        this.pointer = -1;
    }
    paint(graphics, x, y) {
        let position = this.offset;
        ;
        let top = this.thumbY(position);
        ;
        let textWidth = this.width - this.track | 0;
        ;
        for (let row = 0; row < this.height; row++) {
            let dest = jr$imul(row, this.width);
            ;
            System.arraycopy(this.pixels, jr$imul((position + row), this.stride), this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            System.arraycopy(this.pixels, (jr$imul(row, this.stride) + textWidth | 0), this.view, (dest + textWidth | 0), this.track);
            if (row >= top && row < (top + this.thumb | 0)) {
                let start = jr$imul((row - top), this.stride) + this.width | 0;
                ;
                for (let col = 0; col < this.track; col++) {
                    let color = this.pixels[start + col];
                    ;
                    if ((color >>> 24) > 127) {
                        this.view[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    }
}
GDScrollView.EMPTY = new GDScrollView();
