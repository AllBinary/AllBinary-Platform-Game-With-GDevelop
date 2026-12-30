/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.WeakHashMap;
import jre.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.lcdui.Canvas;
import org.allbinary.animation.Animation;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.input.GameInputStrings;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.PlayerInput;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

// Deliver physical keys to the active scene, one edge per game tick.
@:allow(org.allbinary.game.canvas) class GDGameInputProcessor_PhysicalKey {
    private final code : Int;
    private final edges : ConcurrentLinkedQueue<Null<Bool>> = new ConcurrentLinkedQueue();
    private var bound : Bool = false;
    private var held : Bool = false;
    public function new(code : Int) {
        this.code = code;
    }

    private function enqueue(down : Bool) : Bool {
        if (!this.bound) {
            return false;
        }
        this.edges.offer(down);
        return true;
    }

    // throws Exception
    private function process(globals : GDSceneGlobals, manager : AllBinaryLayerManager, key : GameKeyEvent) : Void {
        final hasHandler : Bool = Std.isOfType(globals.inputProcessorArray[this.code], GDRGameInputProcessor);
        if (!hasHandler && !globals.instructions.pollsPhysicalKey(this.code)) {
            if (this.bound) {
                this.bound = false;
                this.edges.clear();
            }
            this.held = false;
            return;
        }
        this.bound = true;
        final edge : Null<Bool> = this.edges.poll();
        if (edge != null) {
            this.held = edge;
            globals.instructions.key(this.code, this.held);
            if (!this.held && hasHandler) {
                globals.inputProcessorArray[this.code].processReleasedEvent(manager, key);
            }
        }
        if (this.held && hasHandler) {
            globals.inputProcessorArray[this.code].processEvent(manager, key);
        }
    }

}

