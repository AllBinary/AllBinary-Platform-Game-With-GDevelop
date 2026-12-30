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
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.graphics.color.BasicColorFactory

@global export class PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer {

    jclassName(): string {
        return "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer";
    }
    colorArray: StaticArray<i32> | null = null;

    jfields_PlacementAllBinaryJ2METiledLayer(): void {
    this.colorArray = StaticArray.fromArray<i32>([jnp(BasicColorFactory.getInstance()).RED!.intValue(), jnp(BasicColorFactory.getInstance()).GREEN!.intValue(), jnp(BasicColorFactory.getInstance()).YELLOW!.intValue(), jnp(BasicColorFactory.getInstance()).BLUE!.intValue()]);
    }
    

    jinit_PlacementAllBinaryJ2METiledLayer_4(dataId: JInteger | null, tiledLayer: TiledLayer | null, i_Map2DArray: StaticArray<StaticArray<i32> | null> | null, debugColor: i32): PlacementAllBinaryJ2METiledLayer {
        if (JThrowable.pending !== null) return this;
        super.jinit_AllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor);
        this.jfields_PlacementAllBinaryJ2METiledLayer();
        return this;
    }
    

    setPosition(x: i32, y: i32, z: i32): void {
        if (JThrowable.pending !== null) return;
        super.setPosition(x, y, z); if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        super.paint(graphics); if (JThrowable.pending !== null) return;
    }
    

    paintPlacementDebug(graphics: Graphics | null): void {
    }
}

