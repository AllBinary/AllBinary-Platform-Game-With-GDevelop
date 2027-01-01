/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays
import { Random } from '../../../../java/util/Random.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { Particle } from './Particle.js';
//sameFolderImports - not GWT import - same folder const Particle
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Software particles in scene coordinates. Active particles occupy the start of the array. 
export class GDParticleEmitter extends Object {
    constructor(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource) {
        super();
        this.random = new Random();
        this.count = 0;
        this.remaining = 0;
        this.credit = 0.0;
        this.texture = [-1];
        this.textureWidth = 1;
        this.textureHeight = 1;
        this.pixels = [];
        this.disk = false;
        this.minSpin = 0.0;
        this.spinRange = 0.0;
        this.particles = new Array(Math.max(1, capacity)).fill(null);
        this.flow = flow;
        this.autoDestroy = autoDestroy;
        this.radius = radius;
        this.angle = fromAngle;
        this.arc = toAngle - fromAngle;
        this.force = minForce;
        this.forceRange = maxForce - minForce;
        this.lifetime = minLife;
        this.lifeRange = maxLife - minLife;
        this.gravityX = gravityX;
        this.gravityY = gravityY;
        this.start = start;
        this.end = end;
        this.additive = additive;
        this.line = line;
        this.width = width;
        this.height = height;
        this.initialSize = initialSize * 0.01;
        this.sizeChange = (finalSize - initialSize) * 0.01;
        if (!line && !(resource.length === 0)) {
            let image = GDWorldImage.load(resource);
            ;
            this.textureWidth = image.getWidth();
            this.textureHeight = image.getHeight();
            this.texture = new Array(jr$imul(this.textureWidth, this.textureHeight)).fill(0);
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight);
        }
        this.remaining = tank;
    }
    configureRendering(disk, minSpin, maxSpin) {
        this.disk = disk;
        this.minSpin = Math.toRadians(minSpin);
        this.spinRange = Math.toRadians(maxSpin - minSpin);
    }
    size() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.count;
    }
    emit() {
        if (this.particles[this.count] ==
            null) {
            this.particles[this.count] = new GDParticleEmitter.Particle();
        }
        let particle = this.particles[this.count++];
        ;
        let direction = Math.toRadians(this.angle + this.arc * this.random.nextDouble());
        ;
        let speed = this.force + this.forceRange * this.random.nextDouble();
        ;
        let distance = this.radius * Math.sqrt(this.random.nextDouble());
        ;
        let bearing = this.random.nextDouble() * 2 * Math.PI;
        ;
        particle.x = distance * Math.cos(bearing);
        particle.y = distance * Math.sin(bearing);
        particle.vx = speed * Math.cos(direction);
        particle.vy = speed * Math.sin(direction);
        particle.age = 0;
        particle.spin = this.minSpin + this.spinRange * this.random.nextDouble();
        particle.bearing = direction;
        particle.life = Math.max(0.001, this.lifetime + this.lifeRange * this.random.nextDouble());
        if (this.remaining > 0) {
            this.remaining = this.remaining - 1 | 0;
        }
    }
    step(elapsed) {
        let seconds = Number(elapsed) * 0.001;
        ;
        for (let i = this.count - 1 | 0; i >= 0; i--) {
            let particle = this.particles[i];
            ;
            particle.age += seconds;
            if (particle.age >= particle.life) {
                this.particles[i] = this.particles[--this.count];
                this.particles[this.count] = particle;
                continue;
            }
            particle.x += (particle.vx + this.gravityX * seconds * 0.5) * seconds;
            particle.y += (particle.vy + this.gravityY * seconds * 0.5) * seconds;
            particle.vx += this.gravityX * seconds;
            particle.vy += this.gravityY * seconds;
        }
        this.credit += (this.flow < 0 ? this.particles.length : this.flow * seconds);
        let requested = jr$d2i(this.credit);
        ;
        this.credit -= requested;
        for (let i = 0; i < requested && this.remaining != 0 && this.count < this.particles.length; i = i + 1 | 0) {
            this.emit();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }
    channel(index, t) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(0, Math.min(255, jr$d2i(this.start[index] + (this.end[index] - this.start[index] | 0) * t)));
        ;
    }
    blend(index, alpha, red, green, blue) {
        if (alpha == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let previous = this.pixels[index];
        ;
        let weight = (this.additive ? 255 : (255 - alpha | 0));
        ;
        let a = Math.min(255, (alpha + (((previous >>> 24) * weight | 0) / 255 | 0) | 0));
        ;
        let r = Math.min(255, ((jr$imul(red, alpha) + ((previous >>> 16) & 255) * weight | 0) / 255 | 0));
        ;
        let g = Math.min(255, ((jr$imul(green, alpha) + ((previous >>> 8) & 255) * weight | 0) / 255 | 0));
        ;
        let b = Math.min(255, ((jr$imul(blue, alpha) + (previous & 255) * weight | 0) / 255 | 0));
        ;
        this.pixels[index] = (a << 24) | (r << 16) | (g << 8) | b;
    }
    paint(graphics, x, y) {
        if (this.count == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let left = 2.147483647E9;
        ;
        let top = 2.147483647E9;
        ;
        let right = -2.147483648E9;
        ;
        let bottom = -2.147483648E9;
        ;
        let pad = 2 + jr$d2i(Math.ceil((this.width + this.height) * Math.max(this.initialSize, this.initialSize + this.sizeChange))) | 0;
        ;
        for (let i = 0; i < this.count; i++) {
            let p = this.particles[i];
            ;
            left = Math.min(left, (jr$d2i(p.x) - pad | 0));
            right = Math.max(right, (jr$d2i(p.x) + pad | 0));
            top = Math.min(top, (jr$d2i(p.y) - pad | 0));
            bottom = Math.max(bottom, (jr$d2i(p.y) + pad | 0));
        }
        left = Math.max(left, (graphics.getClipX() - x | 0));
        top = Math.max(top, (graphics.getClipY() - y | 0));
        right = Math.min(right, (graphics.getClipX() + graphics.getClipWidth() - x | 0));
        bottom = Math.min(bottom, (graphics.getClipY() + graphics.getClipHeight() - y | 0));
        let stride = right - left | 0;
        ;
        let rows = bottom - top | 0;
        ;
        if (stride <= 0 || rows <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let length = jr$imul(stride, rows);
        ;
        if (this.pixels.length < length) {
            this.pixels = new Array((length + (length / 4 | 0) | 0)).fill(0);
        }
        Arrays.fill(this.pixels, 0, length, 0);
        for (let i = 0; i < this.count; i++) {
            let p = this.particles[i];
            ;
            let t = p.age / p.life;
            ;
            let alpha = this.channel(3, t);
            ;
            let red = this.channel(0, t);
            ;
            let green = this.channel(1, t);
            ;
            let blue = this.channel(2, t);
            ;
            let scale = this.initialSize + t * this.sizeChange;
            ;
            let w = Math.max(1, jr$l2i(jr$d2l(Math.round(this.width * scale))));
            ;
            let h = Math.max(1, jr$l2i(jr$d2l(Math.round(this.height * scale))));
            ;
            let cx = jr$l2i(jr$d2l(Math.round(p.x))) - left | 0;
            ;
            let cy = jr$l2i(jr$d2l(Math.round(p.y))) - top | 0;
            ;
            if (this.disk) {
                for (let dy = Math.max((-w | 0), (-cy | 0)); dy <= Math.min(w, (rows - 1 - cy | 0)); dy = dy + 1 | 0) {
                    let extent = jr$d2i(Math.sqrt(w * w - dy * dy));
                    ;
                    for (let dx = Math.max((-extent | 0), (-cx | 0)); dx <= Math.min(extent, (stride - 1 - cx | 0)); dx = dx + 1 | 0) {
                        this.blend((jr$imul((cy + dy), stride) + cx + dx | 0), alpha, red, green, blue);
                    }
                }
            }
            else if (this.line) {
                let direction = (p.spin == 0 && (p.vx != 0 || p.vy != 0) ? Math.atan2(p.vy, p.vx) : p.bearing + p.age * p.spin);
                ;
                let cos = Math.cos(direction);
                ;
                let sin = Math.sin(direction);
                ;
                for (let j = ((-w | 0) / 2 | 0); j < (w - (w / 2 | 0) | 0); j++) {
                    for (let k = ((-h | 0) / 2 | 0); k < (h - (h / 2 | 0) | 0); k++) {
                        let px = cx + jr$l2i(jr$d2l(Math.round(cos * j - sin * k))) | 0;
                        ;
                        let py = cy + jr$l2i(jr$d2l(Math.round(sin * j + cos * k))) | 0;
                        ;
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend((jr$imul(py, stride) + px | 0), alpha, red, green, blue);
                        }
                    }
                }
            }
            else if (p.spin != 0) {
                let cos = Math.cos(p.age * p.spin);
                ;
                let sin = Math.sin(p.age * p.spin);
                ;
                let radius = jr$d2i(Math.ceil(Math.hypot(w, h) / 2));
                ;
                for (let py = Math.max(0, (cy - radius | 0)); py < Math.min(rows, (cy + radius | 0)); py++) {
                    for (let px = Math.max(0, (cx - radius | 0)); px < Math.min(stride, (cx + radius | 0)); px++) {
                        let dx = (px - cx | 0) + 0.5;
                        ;
                        let dy = (py - cy | 0) + 0.5;
                        ;
                        let sx = jr$d2i(Math.floor((0.5 + (dx * cos + dy * sin) / w) * this.textureWidth));
                        ;
                        let sy = jr$d2i(Math.floor((0.5 + (dy * cos - dx * sin) / h) * this.textureHeight));
                        ;
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue;
                        }
                        let sample = this.texture[jr$imul(sy, this.textureWidth) + sx];
                        ;
                        this.blend((jr$imul(py, stride) + px | 0), ((alpha * (sample >>> 24) | 0) / 255 | 0), ((red * ((sample >>> 16) & 255) | 0) / 255 | 0), ((green * ((sample >>> 8) & 255) | 0) / 255 | 0), ((blue * (sample & 255) | 0) / 255 | 0));
                    }
                }
            }
            else {
                let ox = cx - (w / 2 | 0) | 0;
                ;
                let oy = cy - (h / 2 | 0) | 0;
                ;
                for (let py = Math.max(0, oy); py < Math.min(rows, (oy + h | 0)); py++) {
                    let sy = jr$div(jr$imul((py - oy), this.textureHeight), h);
                    ;
                    for (let px = Math.max(0, ox); px < Math.min(stride, (ox + w | 0)); px++) {
                        let sample = this.texture[jr$imul(sy, this.textureWidth) + jr$div(jr$imul((px - ox), this.textureWidth), w)];
                        ;
                        this.blend((jr$imul(py, stride) + px | 0), ((alpha * (sample >>> 24) | 0) / 255 | 0), ((red * ((sample >>> 16) & 255) | 0) / 255 | 0), ((green * ((sample >>> 8) & 255) | 0) / 255 | 0), ((blue * (sample & 255) | 0) / 255 | 0));
                    }
                }
            }
        }
        for (let i = 0; i < length; i++) {
            let pixel = this.pixels[i];
            ;
            let alpha = pixel >>> 24;
            ;
            if (alpha > 0 && alpha < 255) {
                this.pixels[i] = (alpha << 24) | ((jr$div(((pixel >>> 16) & 255) * 255, alpha)) << 16) | ((jr$div(((pixel >>> 8) & 255) * 255, alpha)) << 8) | (jr$div((pixel & 255) * 255, alpha));
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, (x + left | 0), (y + top | 0), stride, rows, true);
    }
}
//inner= member=true isStatic=static
GDParticleEmitter.Particle = class Particle extends Object {
    constructor() {
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        super(...arguments);
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.age = 0.0;
        this.life = 0.0;
        this.spin = 0.0;
        this.bearing = 0.0;
    }
};
