/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//not GWT import const IndexedAnimation
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDGameLayer
export class GDCameraProjection extends Object {
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDCameraProjection.instance;
    }
    static install(projection) {
        GDCameraProjection.instance = projection;
    }
    prepareSprite(animation) {
    }
    beginOpacity(graphics, fraction) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 1.0;
    }
    endOpacity(graphics, previous) {
    }
    //@Throws(Exception.constructor)
    textBackdrop(layer, resource) {
    }
    labelButtons(buttons) {
    }
    beginLighting(graphics) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return graphics;
    }
    finishLighting(screen, scene) {
    }
    publishFrame(scene) {
    }
    readFrame(graphics, pixels, width, height) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    clipViewport(graphics, x, y, width, height) {
        graphics.clipRect(x, y, width, height);
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    restoreViewport(graphics, saved, x, y, width, height) {
        graphics.setClip(x, y, width, height);
    }
    viewport(graphics, x, y, scaleX, scaleY) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    supportsSliderRotation() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    rotateSlider(graphics, zoom, angle, centerX, centerY) {
    }
    supportsWidthScale() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    scaleWidth(graphics, widthScale, originX) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return graphics;
    }
    reflect(graphics, zoom, y, height) {
        this.transform(graphics, zoom);
    }
    transform(graphics, zoom) {
    }
}
GDCameraProjection.instance = new GDCameraProjection();
