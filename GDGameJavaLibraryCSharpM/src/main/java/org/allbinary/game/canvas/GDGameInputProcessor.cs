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

using System;
using System.Linq;
using Animation = org.allbinary.animation.Animation;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;
using GameInputStrings = org.allbinary.game.input.GameInputStrings;
using PlayerGameInput = org.allbinary.game.input.PlayerGameInput;
using PlayerInput = org.allbinary.game.input.PlayerInput;
using GameKeyEvent = org.allbinary.game.input.@event.GameKeyEvent;
using AllBinaryLayerManager = org.allbinary.layer.AllBinaryLayerManager;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.canvas;

public class GDGameInputProcessor
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly GameInputStrings gameInputStrings = GameInputStrings.getInstance();
    private readonly BasicArrayList gameKeyEventList = new BasicArrayListD();
    private readonly BasicArrayList removalGameKeyEventList = new BasicArrayListD();
    private readonly BasicArrayList keyEventList = new BasicArrayListD();
    private readonly BasicArrayList removalKeyEventList = new BasicArrayListD();
    private readonly PlayerGameInput playerGameInput;
    // throws Exception
    public virtual void process(AllBinaryLayerManager allbinaryLayerManager, Animation specialAnimation)
    {
        if (specialAnimation == SpecialAnimation.getInstance()) {
            return;
        }
        GDSceneGlobals globals = (((GDSpecialAnimation) specialAnimation)).getGlobals();
        GameKeyEvent gameKeyEvent = null;
        int size = this.gameKeyEventList.size();
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            gameKeyEvent = ((GameKeyEvent) this.gameKeyEventList.get(index_swtLocal0));
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int size2 = this.removalGameKeyEventList.size();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size2; index_swtLocal1++) {
            gameKeyEvent = ((GameKeyEvent) this.removalGameKeyEventList.get(index_swtLocal1));
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
        }
        int? keyAsInteger = null;
        int size3 = this.keyEventList.size();
        if (size3 > 0) {
            keyAsInteger = ((int?) this.keyEventList.get(0));
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger);
        }
        for (int index_swtLocal2 = 0; index_swtLocal2 < size3; index_swtLocal2++) {
            keyAsInteger = ((int?) this.keyEventList.get(index_swtLocal2));
            globals.unmappedInputProcessorArray[((int) keyAsInteger)].process(allbinaryLayerManager, keyAsInteger);
        }
        int size4 = this.removalKeyEventList.size();
        for (int index_swtLocal3 = 0; index_swtLocal3 < size4; index_swtLocal3++) {
            keyAsInteger = ((int?) this.removalKeyEventList.get(index_swtLocal3));
            globals.unmappedInputProcessorArray[((int) keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger);
        }
        this.processInput(allbinaryLayerManager);
    }

    // throws Exception
    public virtual void processInput(AllBinaryLayerManager allbinaryLayerManager)
    {
        try {
            this.playerGameInput.update();
        } catch (Exception e) when (e.isException()) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT);
        }
    }

    public virtual PlayerGameInput getPlayerGameInput()
    {
        return this.playerGameInput;
    }

    public virtual BasicArrayList getGameKeyEventList()
    {
        return this.gameKeyEventList;
    }

    public GDGameInputProcessor()
    {
        this.playerGameInput = new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0);
    }

}

