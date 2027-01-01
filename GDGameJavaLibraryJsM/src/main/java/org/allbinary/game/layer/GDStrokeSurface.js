/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { System } from '../../../../java/lang/System.js';
import { Math } from '../../../../java/lang/Math.js';
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Graphics
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
export class GDStrokeSurface extends Object {
    constructor(width, height) {
        super();
        this.left_ = 0;
        this.top_ = 0;
        this.right = 0;
        this.bottom = 0;
        this.color = -16777216;
        this.stride = width;
        this.rows = height;
        this.pixels = new Array(jr$imul(width, height)).fill(0);
        this.left_ = width;
        this.top_ = height;
    }
    width() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(0, (this.right - this.left_ | 0));
        ;
    }
    height() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(0, (this.bottom - this.top_ | 0));
        ;
    }
    left() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.left_;
    }
    top() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.top_;
    }
    setColor(rgb) {
        if (this != GDStrokeSurface.EMPTY) {
            this.color = -16777216 | rgb;
        }
    }
    clear() {
        if (this.width() == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (let y = this.top_; y < this.bottom; y++) {
            Arrays.fill(this.pixels, (jr$imul(y, this.stride) + this.left_ | 0), (jr$imul(y, this.stride) + this.right | 0), 0);
        }
        this.left_ = this.stride;
        this.right = 0;
        this.top_ = this.rows;
        this.bottom = 0;
    }
    stroke(x1, y1, x2, y2, diameter) {
        if (diameter <= 0 || this == GDStrokeSurface.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let radius = Math.max(0.5, diameter / 2);
        ;
        let minX = Math.max(0, jr$d2i(Math.floor(Math.min(x1, x2) - radius)));
        ;
        let minY = Math.max(0, jr$d2i(Math.floor(Math.min(y1, y2) - radius)));
        ;
        let maxX = Math.min((this.stride - 1 | 0), jr$d2i(Math.ceil(Math.max(x1, x2) + radius)));
        ;
        let maxY = Math.min((this.rows - 1 | 0), jr$d2i(Math.ceil(Math.max(y1, y2) + radius)));
        ;
        let dx = x2 - x1;
        ;
        let dy = y2 - y1;
        ;
        let squared = dx * dx + dy * dy;
        ;
        for (let y = minY; y <= maxY; y = y + 1 | 0) {
            for (let x = minX; x <= maxX; x = x + 1 | 0) {
                let t = (squared == 0 ? 0 : Math.max(0, Math.min(1, ((x - x1) * dx + (y - y1) * dy) / squared)));
                ;
                let rx = x - x1 - t * dx;
                ;
                let ry = y - y1 - t * dy;
                ;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[jr$imul(y, this.stride) + x] = this.color;
                    this.left_ = Math.min(this.left_, x);
                    this.top_ = Math.min(this.top_, y);
                    this.right = Math.max(this.right, (x + 1 | 0));
                    this.bottom = Math.max(this.bottom, (y + 1 | 0));
                }
            }
        }
    }
    pixel(x, y) {
        if (x < this.left_ || x >= this.right || y < this.top_ || y >= this.bottom) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pixels[jr$imul(y, this.stride) + x];
    }
    snapshot() {
        if (this.width() == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return GDStrokeSurface.EMPTY;
        }
        let image = new GDStrokeSurface(this.width(), this.height());
        ;
        image.left_ = 0;
        image.top_ = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (let row = 0; row < image.rows; row++) {
            System.arraycopy(this.pixels, (jr$imul((row + this.top_), this.stride) + this.left_ | 0), image.pixels, jr$imul(row, image.stride), image.stride);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return image;
    }
    paint(graphics, x, y) {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, (jr$imul(this.top_, this.stride) + this.left_ | 0), this.stride, (x + this.left_ | 0), (y + this.top_ | 0), this.width(), this.height(), true);
        }
    }
}
GDStrokeSurface.EMPTY = new GDStrokeSurface(0, 0);
