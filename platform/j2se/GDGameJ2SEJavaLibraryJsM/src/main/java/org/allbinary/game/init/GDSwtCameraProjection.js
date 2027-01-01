/* Generated Code Do Not Modify */
import { Math } from '../../../../java/lang/Math.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Image
import { GDCameraProjection } from '../../../../org/allbinary/game/layer/GDCameraProjection.js';
//not GWT import const GDCameraProjection
import { GDUtil } from '../../../../org/allbinary/game/layout/GDUtil.js';
//not GWT import const GDUtil
import { Transform } from '../../../../org/eclipse/swt/graphics/Transform.js';
//not GWT import const ImageData
import { SwtMutableImage } from '../../../../org/microemu/device/swt/SwtMutableImage.js';
//not GWT import const SwtMutableImage
import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display
import { SwtDisplayGraphics } from '../../../../org/microemu/device/swt/SwtDisplayGraphics.js';
//not GWT import const SwtDisplayGraphics
//Current folder imports from return types, extended types, and scope (deduplicated)
//import { WidthGraphics } from './WidthGraphics.js';
//sameFolderImports - not GWT import - same folder const WidthGraphics
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
export class GDSwtCameraProjection extends GDCameraProjection {
    readFrame(graphics, pixels, width, height) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let display = graphics;
        ;
        if (!(display.getImage() instanceof SwtMutableImage)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let image = display.getImage();
        ;
        if (image.getWidth() < width || image.getHeight() < height) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let data = image.getImage().getImageData();
        ;
        if (!data.palette.isDirect) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        for (let y = 0; y < height; y++) {
            data.getPixels(0, y, width, pixels, jr$imul(y, width));
        }
        let red = data.palette.redMask;
        ;
        let green = data.palette.greenMask;
        ;
        let blue = data.palette.blueMask;
        ;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            let r = Integer.numberOfTrailingZeros(red);
            ;
            let g = Integer.numberOfTrailingZeros(green);
            ;
            let b = Integer.numberOfTrailingZeros(blue);
            ;
            for (let i = 0; i < jr$imul(width, height); i++) {
                let pixel = pixels[i];
                ;
                pixels[i] = (((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8) | ((pixel & blue) >>> b);
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    viewport(graphics, x, y, scaleX, scaleY) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        let transform = new Transform(Display.getDefault());
        ;
        try {
            transform.setElements(scaleX, 0, 0, scaleY, jr$fround(x), jr$fround(y));
            graphics.g.setTransform(transform);
        }
        finally {
            transform.dispose();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    supportsSliderRotation() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    rotateSlider(graphics, zoom, angle, centerX, centerY) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let matrix = new Transform(Display.getDefault());
        ;
        try {
            let swt = graphics;
            ;
            let util = GDUtil.getInstance();
            ;
            let scale = jr$fround(zoom);
            ;
            matrix.setElements(scale, 0, 0, scale, jr$fround(jr$fround(util.SceneWindowWidth()) * (jr$fround(1 - scale))) / 2, jr$fround(jr$fround(util.SceneWindowHeight()) * (jr$fround(1 - scale))) / 2);
            matrix.translate(jr$fround(centerX), jr$fround(centerY));
            matrix.rotate(jr$fround(angle));
            matrix.translate(jr$fround((-centerX | 0)), jr$fround((-centerY | 0)));
            swt.g.setTransform(matrix);
        }
        finally {
            matrix.dispose();
        }
    }
    supportsWidthScale() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    scaleWidth(graphics, widthScale, originX) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return graphics;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return new GDSwtCameraProjection.WidthGraphics(graphics, widthScale, originX);
    }
    reflect(graphics, zoom, y, height) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let matrix = new Transform(Display.getDefault());
        ;
        try {
            let util = GDUtil.getInstance();
            ;
            let scale = jr$fround(zoom);
            ;
            matrix.setElements(scale, 0, 0, -scale, jr$fround(jr$fround(util.SceneWindowWidth()) * (jr$fround(1 - scale))) / 2, jr$fround(jr$fround(jr$fround(util.SceneWindowHeight()) * (jr$fround(1 - scale))) / 2 + jr$fround(jr$fround((2 * y + height) | 0) * scale)));
            graphics.g.setTransform(matrix);
        }
        finally {
            matrix.dispose();
        }
    }
    transform(graphics, zoom) {
        if (!(graphics instanceof SwtDisplayGraphics)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let matrix = new Transform(Display.getDefault());
        ;
        try {
            let util = GDUtil.getInstance();
            ;
            let scale = jr$fround(zoom);
            ;
            matrix.setElements(scale, 0, 0, scale, jr$fround(jr$fround(util.SceneWindowWidth()) * (jr$fround(1 - scale))) / 2, jr$fround(jr$fround(util.SceneWindowHeight()) * (jr$fround(1 - scale))) / 2);
            graphics.g.setTransform(matrix);
        }
        finally {
            matrix.dispose();
        }
    }
}
//inner= member=true isStatic=static
GDSwtCameraProjection.WidthGraphics = class WidthGraphics extends SwtDisplayGraphics {
    constructor(graphics, scale, origin) {
        super(graphics.g, graphics.getImage());
        //For kotlin this is before the body of the constructor.
        this.scale = scale;
        this.origin = origin;
    }
    drawImage(image, x, y, anchor) {
        let sourceWidth = image.getWidth();
        ;
        let height = image.getHeight();
        ;
        let width = Math.round(jr$fround(jr$fround(sourceWidth) * this.scale));
        ;
        if (width <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let left = this.origin + Math.round(jr$fround(jr$fround((x - this.origin) | 0) * this.scale)) | 0;
        ;
        let dx = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? (width / 2 | 0) : 0));
        ;
        let dy = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? (height / 2 | 0) : 0));
        ;
        this.g.drawImage$overload1(image.getImage(), 0, 0, sourceWidth, height, (left - dx | 0), (y - dy | 0), width, height);
    }
};
