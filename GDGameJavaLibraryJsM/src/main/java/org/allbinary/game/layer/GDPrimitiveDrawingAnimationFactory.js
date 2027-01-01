/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2022 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//not GWT import const ScaleProperties
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDPrimitiveDrawing } from './GDPrimitiveDrawing.js';
//sameFolderImports - not GWT import - same folder const GDPrimitiveDrawing
export class GDPrimitiveDrawingAnimationFactory extends Object {
    constructor(...args) {
        super();
        if (args.length === 0) {
            this.constructor$GDPrimitiveDrawingAnimationFactory$0();
        }
        else if (args.length === 5) {
            this.constructor$GDPrimitiveDrawingAnimationFactory$1(args[0], args[1], args[2], args[3], args[4]);
        }
        else if (args.length === 6) {
            this.constructor$GDPrimitiveDrawingAnimationFactory$2(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
    }
    constructor$GDPrimitiveDrawingAnimationFactory$0() {
        this.constructor$GDPrimitiveDrawingAnimationFactory$1(false, true, 1, 0, 0xffffff);
        //For kotlin this is before the body of the constructor.
    }
    constructor$GDPrimitiveDrawingAnimationFactory$1(absolute, filled, outlineSize, outlineColor, fillColor) {
        this.constructor$GDPrimitiveDrawingAnimationFactory$2(absolute, filled, outlineSize, outlineColor, fillColor, true);
        //For kotlin this is before the body of the constructor.
    }
    constructor$GDPrimitiveDrawingAnimationFactory$2(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames) {
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = Math.max(0, outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
    }
    drawing() {
        let drawing = new GDPrimitiveDrawing();
        ;
        drawing.clearBetweenFrames = this.clearBetweenFrames;
        drawing.absolute = this.absolute;
        drawing.filled = this.filled;
        drawing.outlineSize = this.outlineSize;
        drawing.color(false, this.outlineColor);
        drawing.color(true, this.fillColor);
        //if statement needs to be on the same line and ternary does not work the same way.
        return drawing;
    }
    //@Throws(Exception.constructor)
    getInstance(instanceId) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.drawing();
        ;
    }
    //@Throws(Exception.constructor)
    getInstanceAnimation(animationInterface) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.drawing();
        ;
    }
    setInitialScale(scaleProperties) {
    }
}
