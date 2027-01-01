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
import { ThreadLocal } from '../../../../java/lang/ThreadLocal.js';
import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
//not GWT import const GameInputProcessor
import { InputFactory } from '../../../../org/allbinary/game/input/InputFactory.js';
//not GWT import const InputFactory
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
export class GDSceneGlobals extends Object {
    constructor() {
        super(...arguments);
        this.instructions = new GDInstructionState();
        this.anyKeyProcessorArray = new Array(1).fill(null);
        this.inputProcessorArray = new Array(InputFactory.getInstance().MAX).fill(null);
        this.unmappedInputProcessorArray = new Array(InputFactory.getInstance().MAX).fill(null);
    }
    static hasCurrent() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSceneGlobals.ACTIVE.get() !=
            null;
    }
    static current() {
        let globals = GDSceneGlobals.ACTIVE.get();
        ;
        if (globals ==
            null) {
            throw new IllegalStateException("No active GDevelop scene");
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return globals;
    }
    deactivate() {
        if (GDSceneGlobals.ACTIVE.get() == this) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }
    activate() {
        GDSceneGlobals.ACTIVE.set(this);
    }
}
// Public field names match the named children in a GDevelop coordinate array. 
//inner= member=true isStatic=static
GDSceneGlobals.VariablePoint = class VariablePoint extends Object {
    constructor(x, y) {
        super();
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        this.X = 0.0;
        this.Y = 0.0;
        this.X = x;
        this.Y = y;
    }
};
GDSceneGlobals.ACTIVE = new ThreadLocal();
