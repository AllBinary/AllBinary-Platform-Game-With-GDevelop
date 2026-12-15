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

using System;
using System.Linq;
using GameKeyFactory = org.allbinary.game.input.GameKeyFactory;
using GameInputMapping = org.allbinary.game.input.mapping.GameInputMapping;

namespace org.allbinary.game.gd.input;

public class GDGameGameInputMappingFactory
{
    private static readonly GDGameGameInputMappingFactory SINGLETON = new GDGameGameInputMappingFactory();
    public static GDGameGameInputMappingFactory getInstance()
    {
        return GDGameGameInputMappingFactory.SINGLETON;
    }

    private GameInputMapping[] gameInputMappingArray = new GameInputMapping[7];
    public GDGameGameInputMappingFactory()
    {
        GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
        this.gameInputMappingArray[0] = new GameInputMapping("Fire", gameKeyFactory.KEY_NUM1);
        this.gameInputMappingArray[1] = new GameInputMapping("Up", gameKeyFactory.UP);
        this.gameInputMappingArray[2] = new GameInputMapping("Left", gameKeyFactory.LEFT);
        this.gameInputMappingArray[3] = new GameInputMapping("Right", gameKeyFactory.RIGHT);
        this.gameInputMappingArray[4] = new GameInputMapping("Down", gameKeyFactory.DOWN);
        this.gameInputMappingArray[5] = new GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3);
        this.gameInputMappingArray[6] = new GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0);
    }

    public virtual GameInputMapping[] get()
    {
        return this.gameInputMappingArray;
    }

}

