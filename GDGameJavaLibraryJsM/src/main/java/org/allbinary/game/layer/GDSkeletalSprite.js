/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
import { Math } from '../../../../java/lang/Math.js';
import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap
import { Image } from '../../../../javax/microedition/lcdui/Image.js';
//not GWT import const Image
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWorldImage } from './GDWorldImage.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
// A single optional animation binding per live layer. 
export class GDSkeletalSprite extends Object {
    constructor() {
        super(...arguments);
        this.fractionalMillis = 0.0;
        this.horizontalAnchor = 0.0;
        this.verticalAnchor = 0.0;
    }
    static register(key, factory) {
        GDSkeletalSprite.FACTORIES.put(key, factory);
    }
    //@Throws(Exception.constructor)
    static update(layer, key, millis) {
        if (layer.skeleton == GDSkeletalSprite.EMPTY) {
            let factory = GDSkeletalSprite.FACTORIES.get(key);
            ;
            if (factory ==
                null) {
                throw new IllegalStateException("Missing skeletal sprite factory " + key);
            }
            let width = layer.gdObject.width;
            ;
            let height = layer.gdObject.height;
            ;
            if (width <= 0 || height <= 0) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            layer.skeleton = factory.create(width, height);
        }
        let clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        ;
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        let pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        ;
        if (pixels.length != 0) {
            if (layer.worldImage.length == 0) {
                let first = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true);
                ;
                layer.worldImage = [
                    new GDWorldImage(first)
                ];
            }
            layer.worldImage[0].setFrame(pixels);
        }
    }
    offsetX(width) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.round(jr$fround(jr$fround(width) * this.horizontalAnchor));
        ;
    }
    offsetY(height) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.round(jr$fround(jr$fround(height) * this.verticalAnchor));
        ;
    }
    scaledMillis(elapsed, speed) {
        if (elapsed <= 0 || speed == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let scaled = this.fractionalMillis + Number(elapsed) * Math.abs(speed);
        ;
        let whole = jr$d2l(scaled);
        ;
        this.fractionalMillis = scaled - Number(whole);
        //if statement needs to be on the same line and ternary does not work the same way.
        return whole;
    }
    setMixDuration(seconds) {
    }
    //@Throws(Exception.constructor)
    advance(clip, millis) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return [];
    }
}
//inner= member=true isStatic=static
GDSkeletalSprite.Factory = class Factory extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    //@Throws(Exception.constructor)
    create(width, height) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSkeletalSprite.EMPTY;
    }
};
//inner= member=true isStatic=static
GDSkeletalSprite.Texture = class Texture extends Object {
    constructor(asset) {
        super();
        let source = GDWorldImage.load(asset);
        ;
        this.width = source.getWidth();
        this.height = source.getHeight();
        this.pixels = new Array(jr$imul(this.width, this.height)).fill(0);
        source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
    }
};
GDSkeletalSprite.EMPTY = new GDSkeletalSprite();
GDSkeletalSprite.FACTORIES = new HashMap();
