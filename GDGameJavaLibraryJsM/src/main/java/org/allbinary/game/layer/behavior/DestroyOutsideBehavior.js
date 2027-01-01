/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2011 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
//not GWT import const GDObject
import { GDUtil } from '../../../../../org/allbinary/game/layout/GDUtil.js';
//not GWT import const GDUtil
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDBehavior } from './GDBehavior.js';
//sameFolderImports - not GWT import - same folder const GDBehavior
export class DestroyOutsideBehavior extends GDBehavior {
    constructor() {
        super(...arguments);
        this.gdUtil = GDUtil.getInstance();
    }
    process(...args) {
        if (args.length === 6 && typeof args[1] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number')
            return this.process$overload3(args[0], args[1], args[2], args[3], args[4], args[5]);
        if (args.length === 4 && typeof args[1] === 'number' && typeof args[3] === 'number')
            return this.process$overload2(args[0], args[1], args[2], args[3]);
        if (args.length === 3 && typeof args[1] === 'number')
            return this.process$overload1(args[0], args[1], args[2]);
        throw new TypeError('No matching overload: process');
    }
    process$overload1(gameLayerList, index, graphics) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.process$overload2(gameLayerList, index, graphics, 0);
        ;
    }
    process$overload2(gameLayerList, index, graphics, border) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.process$overload3(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
        ;
    }
    process$overload3(gameLayerList, index, graphics, border, sceneWidth, sceneHeight) {
        let gameLayer = gameLayerList.get(index);
        ;
        let gdObject = gameLayer.gdObject;
        ;
        if (gdObject ==
            null) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
        if (gdObject.xP > (sceneWidth + gdObject.Width(graphics) | 0) + border) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        if (gdObject.yP > (sceneHeight + gdObject.Height(graphics) | 0) + border) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        if ((gdObject.yP + gdObject.Height(graphics) | 0) < -border) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        if ((gdObject.xP + gdObject.Width(graphics) | 0) < -border) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    SceneWindowWidth() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gdUtil.SceneWindowWidth();
        ;
    }
    SceneWindowHeight() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gdUtil.SceneWindowHeight();
        ;
    }
}
