/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.gd.input;

import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.input.mapping.GameInputMapping;

@groovy.transform.CompileStatic
public class GDGameGameInputMappingFactory {
    private static final GDGameGameInputMappingFactory SINGLETON = new GDGameGameInputMappingFactory();

    public static GDGameGameInputMappingFactory getInstance() {
        return GDGameGameInputMappingFactory.SINGLETON;
    }

    private GameInputMapping[] gameInputMappingArray = new GameInputMapping[7];

    public GDGameGameInputMappingFactory() {
        final GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
        //Enter, 1, or Y",
        this.gameInputMappingArray[0] = new GameInputMapping('Fire', gameKeyFactory.@KEY_NUM1);
        //Forward= Up, 2, or U
        this.gameInputMappingArray[1] = new GameInputMapping('Up', gameKeyFactory.@UP);
        //Turn= Left, 4, or H
        this.gameInputMappingArray[2] = new GameInputMapping('Left', gameKeyFactory.@LEFT);
        //Turn= Right, 6, or K
        this.gameInputMappingArray[3] = new GameInputMapping('Right', gameKeyFactory.@RIGHT);
        //Reverse= Down, 8, or M
        this.gameInputMappingArray[4] = new GameInputMapping('Down', gameKeyFactory.@DOWN);
        //Test game
        this.gameInputMappingArray[5] = new GameInputMapping('Zoom Out', gameKeyFactory.@KEY_NUM3);
        this.gameInputMappingArray[6] = new GameInputMapping('Zoom In', gameKeyFactory.@KEY_NUM0);
    }

    public GameInputMapping[] get() {
        return this.gameInputMappingArray;
    }

}


