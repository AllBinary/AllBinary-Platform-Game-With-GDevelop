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
// package org.allbinary.game.canvas
// import org.allbinary.game.paint.GameScrollMenuPaintable
// import org.allbinary.game.paint.MainGameDemoStatePaintable
// import org.allbinary.game.paint.OwnershipPaintable
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.paint.Paintable

@global export class GDGameMenuPaintable extends GameScrollMenuPaintable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameMenuPaintable";
    }
    

    jinit_GDGameMenuPaintable_1(paintable: Paintable | null): GDGameMenuPaintable {
        if (JThrowable.pending !== null) return this;
        super.jinit_GameScrollMenuPaintable_4(new MainGameDemoStatePaintable().jinit_MainGameDemoStatePaintable_2(OwnershipPaintable.getInstance(), paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), jnp(BasicColorFactory.getInstance()).YELLOW); if (JThrowable.pending !== null) return this;
        return this;
    }
}

