/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.behavior
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.util.BasicArrayList

@global export class DestroyOutsideBehavior extends GDBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.behavior.DestroyOutsideBehavior";
    }
    gdUtil: GDUtil | null = null;

    jfields_DestroyOutsideBehavior(): void {
    this.gdUtil = GDUtil.getInstance();
    }

    jinit_DestroyOutsideBehavior_0(): DestroyOutsideBehavior {
        super.jinit_GDBehavior_0();
        this.jfields_DestroyOutsideBehavior();
        return this;
    }
    

    process(gameLayerList: BasicArrayList | null, index: i32, graphics: Graphics | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.process_4(gameLayerList, index, graphics, 0);
    }
    

    process_4(gameLayerList: BasicArrayList | null, index: i32, graphics: Graphics | null, border: f64): bool {
        if (JThrowable.pending !== null) return false;
        return this.process_6(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }
    

    process_6(gameLayerList: BasicArrayList | null, index: i32, graphics: Graphics | null, border: f64, sceneWidth: i32, sceneHeight: i32): bool {
        if (JThrowable.pending !== null) return false;
        let gameLayer: GDGameLayer | null = changetype<GDGameLayer | null>(gameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        if (gdObject == null) {
            return false;
        }
        if ((<f64>(gdObject!.xP)) > (<f64>(sceneWidth + gdObject!.Width(graphics))) + border) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if ((<f64>(gdObject!.yP)) > (<f64>(sceneHeight + gdObject!.Height(graphics))) + border) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if ((<f64>(gdObject!.yP + gdObject!.Height(graphics))) < -border) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if ((<f64>(gdObject!.xP + gdObject!.Width(graphics))) < -border) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    SceneWindowWidth(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.gdUtil!.SceneWindowWidth();
    }
    

    SceneWindowHeight(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.gdUtil!.SceneWindowHeight();
    }
}

