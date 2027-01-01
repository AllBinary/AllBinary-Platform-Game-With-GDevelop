/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Image
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDGameLayer
//import { Light } from './Light.js';
//sameFolderImports - not GWT import - same folder const Light
//import { Obstacle } from './Obstacle.js';
//sameFolderImports - not GWT import - same folder const Obstacle
import { GDCameraProjection } from './GDCameraProjection.js';
//sameFolderImports - not GWT import - same folder const GDCameraProjection
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Additive colored lights with a polar depth buffer for polygon shadows. 
export class GDLightMap extends Object {
    constructor() {
        super(...arguments);
        this.lights = new ArrayList();
        this.obstacles = new ArrayList();
        this.pixels = [];
        this.colors = [];
        this.width = 0;
        this.height = 0;
        this.ambient = 0;
        this.ready = false;
    }
    //@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
    reset() {
        this.ready = false;
        this.lights.clear();
        this.obstacles.clear();
        this.width = 0;
    }
    initialized() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.width > 0;
    }
    begin(width, height, red, green, blue) {
        this.width = width;
        this.height = height;
        this.ambient = (red << 16) | (green << 8) | blue;
        this.pixels = new Array(jr$imul(width, height)).fill(0);
        this.colors = new Array(jr$imul(width, height)).fill(0);
    }
    //@Throws(Exception.constructor)
    addLight(layers, radius, red, green, blue, texture) {
        for (let i = 0; i < layers.size(); i++) {
            let layer = layers.get(i);
            ;
            if (this.lights.isEmpty()) {
                layer.lightMap = this;
            }
            this.lights.add(new GDLightMap.Light(layer, radius, red, green, blue, texture));
        }
    }
    addObstacle(layers, width, height, points) {
        for (let i = 0; i < layers.size(); i++) {
            this.obstacles.add(new GDLightMap.Obstacle(layers.get(i), width, height, points));
        }
    }
    finish() {
        this.ready = true;
    }
    //@Synchronized //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
    paint(graphics) {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        for (const obstacle of this.obstacles) {
            obstacle.update();
        }
        for (const light of this.lights) {
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            let radius = light.radius;
            ;
            Arrays.fill(light.reach, jr$imul(radius, radius));
            for (const obstacle of this.obstacles) {
                if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                    light.shadow(obstacle.world);
                }
            }
            let cx = light.layer.getXP();
            ;
            let cy = light.layer.getYP();
            ;
            let angle = (light.textured ? light.layer.gdObject.Angle$overload2() : 0);
            ;
            let cos = Math.cos(Math.toRadians(angle));
            ;
            let sin = Math.sin(Math.toRadians(angle));
            ;
            let right = Math.min((cx + radius | 0), this.width);
            ;
            let bottom = Math.min((cy + radius | 0), this.height);
            ;
            let left = Math.max(0, (cx - radius | 0));
            ;
            for (let y = Math.max(0, (cy - radius | 0)); y < bottom; y++) {
                let dy = y - cy | 0;
                ;
                let index = jr$imul(y, this.width) + left | 0;
                ;
                let sample = jr$imul((dy + radius), radius) * 2 + left - cx + radius | 0;
                ;
                for (let x = left; x < right; x++, index = index + 1 | 0, sample = sample + 1 | 0) {
                    let dx = x - cx | 0;
                    ;
                    let rgb = 0;
                    ;
                    if (angle == 0) {
                        rgb = light.tint[sample];
                    }
                    else {
                        let u = radius + jr$l2i(jr$d2l(Math.round(dx * cos + dy * sin))) | 0;
                        ;
                        let v = radius + jr$l2i(jr$d2l(Math.round(dy * cos - dx * sin))) | 0;
                        ;
                        if (u < 0 || v < 0 || u >= (radius * 2 | 0) || v >= (radius * 2 | 0)) {
                            continue;
                        }
                        rgb = light.tint[jr$imul(v, radius) * 2 + u];
                    }
                    if (rgb == 0 || (jr$imul(dx, dx) + jr$imul(dy, dy) | 0) > light.reach[light.ray[sample]]) {
                        continue;
                    }
                    let old = this.colors[index];
                    ;
                    this.colors[index] = (Math.min(255, (old >> 16) + (rgb >> 16)) << 16) | (Math.min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | Math.min(255, (old & 255) + (rgb & 255));
                }
            }
        }
        for (let index = 0; index < this.pixels.length; index++) {
            let pixel = this.pixels[index];
            ;
            let color = this.colors[index];
            ;
            this.pixels[index] = -16777216 | ((((pixel >> 16 & 255) * (color >> 16) / 255 | 0)) << 16) | ((((pixel >> 8 & 255) * (color >> 8 & 255) / 255 | 0)) << 8) | ((pixel & 255) * (color & 255) / 255 | 0);
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }
}
//inner= member=true isStatic=static
GDLightMap.Light = class Light extends Object {
    constructor(layer, radius, red, green, blue, texture) {
        super();
        this.reach = new Array(GDLightMap.RAYS).fill(0);
        this.dx = new Array(GDLightMap.RAYS).fill(0);
        this.dy = new Array(GDLightMap.RAYS).fill(0);
        this.layer = layer;
        this.textured = !(texture.length === 0);
        this.radius = radius;
        let side = radius * 2 | 0;
        ;
        this.tint = new Array(jr$imul(side, side)).fill(0);
        this.ray = new Array(jr$imul(side, side)).fill(0);
        let width = 1;
        ;
        let height = 1;
        ;
        let source = [-1];
        ;
        if (!(texture.length === 0)) {
            let image = GDWorldImage.load(texture);
            ;
            width = image.getWidth();
            height = image.getHeight();
            source = new Array(jr$imul(width, height)).fill(0);
            image.getRGB(source, 0, width, 0, 0, width, height);
        }
        for (let i = 0; i < GDLightMap.RAYS; i++) {
            this.dx[i] = Math.cos(i * GDLightMap.ANGLE);
            this.dy[i] = Math.sin(i * GDLightMap.ANGLE);
        }
        for (let y = 0; y < side; y++) {
            for (let x = 0; x < side; x++) {
                let index = jr$imul(y, side) + x | 0;
                ;
                let distance = Math.hypot((x - radius | 0), (y - radius | 0));
                ;
                if (distance >= radius) {
                    continue;
                }
                let angle = Math.atan2((y - radius | 0), (x - radius | 0));
                ;
                this.ray[index] = (jr$l2i(jr$d2l(Math.round(angle / GDLightMap.ANGLE))) & (GDLightMap.RAYS - 1));
                let pixel = source[jr$imul((jr$div(jr$imul(y, height), side)), width) + jr$div(jr$imul(x, width), side)];
                ;
                let strength = (1 - distance / radius) * (pixel >>> 24) * (pixel & 255) / 65025.0;
                ;
                this.tint[index] = (jr$d2i(red * strength) << 16) | (jr$d2i(green * strength) << 8) | jr$d2i(blue * strength);
            }
        }
    }
    shadow(points) {
        let x = this.layer.getXP();
        ;
        let y = this.layer.getYP();
        ;
        for (let i = 0; i < points.length; i = i + 2 | 0) {
            let j = jr$rem((i + 2) | 0, points.length);
            ;
            let ax = points[i] - x;
            ;
            let ay = points[i + 1] - y;
            ;
            let ex = points[j] - points[i];
            ;
            let ey = points[j + 1] - points[i + 1];
            ;
            let cross = ax * ey - ay * ex;
            ;
            for (let rayIndex = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                let determinant = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                ;
                if (Math.abs(determinant) < 0.000001) {
                    continue;
                }
                let distance = cross / determinant;
                ;
                if (distance < 0 || distance * distance >= this.reach[rayIndex]) {
                    continue;
                }
                let position = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant;
                ;
                if (position >= 0 && position <= 1) {
                    this.reach[rayIndex] = distance * distance;
                }
            }
        }
    }
};
//inner= member=true isStatic=static
GDLightMap.Obstacle = class Obstacle extends Object {
    constructor(layer, width, height, vertices) {
        super();
        this.layer = layer;
        this.width = width;
        this.height = height;
        this.vertices = vertices;
        this.world = new Array(vertices.length).fill(0);
    }
    update() {
        let angle = Math.toRadians(this.layer.gdObject.Angle$overload2());
        ;
        let cos = Math.cos(angle);
        ;
        let sin = Math.sin(angle);
        ;
        let w = this.layer.gdObject.width;
        ;
        let h = this.layer.gdObject.height;
        ;
        for (let i = 0; i < this.vertices.length; i = i + 2 | 0) {
            let x = (this.vertices[i] / this.width - 0.5) * w;
            ;
            let y = (this.vertices[i + 1] / this.height - 0.5) * h;
            ;
            this.world[i] = this.layer.getXP() + w * 0.5 + cos * x - sin * y;
            this.world[i + 1] = this.layer.getYP() + h * 0.5 + sin * x + cos * y;
        }
    }
};
GDLightMap.NONE = new GDLightMap();
GDLightMap.RAYS = 1024;
GDLightMap.ANGLE = 2 * Math.PI / GDLightMap.RAYS;
