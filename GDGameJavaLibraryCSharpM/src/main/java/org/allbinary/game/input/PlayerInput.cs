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
using System.Runtime.CompilerServices;
using DownKeyEventListenerInterface = org.allbinary.game.input.@event.DownKeyEventListenerInterface;
using UpKeyEventListenerInterface = org.allbinary.game.input.@event.UpKeyEventListenerInterface;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.input;

public class PlayerInput : PlayerGameInput, DownKeyEventListenerInterface, UpKeyEventListenerInterface
{
    private readonly BasicArrayList keyEventList;
    private readonly BasicArrayList removalKeyEventList;
    public PlayerInput(BasicArrayList keyEventList, BasicArrayList removalKeyEventList, BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int playerInputId) : base(gameKeyEventList, removalGameKeyEventList, playerInputId)
    {
        // Constructor invocation emitted in the initializer.
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void onDownKey(int? keyInteger)
    {
        if (((int) keyInteger) > 0) {
            this.addKey(keyInteger);
        } else {
        }
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void onUpKeyEvent(int? keyInteger)
    {
        if (((int) keyInteger) > 0) {
            this.addKeyForRemoval(keyInteger);
        } else {
        }
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void addKey(int? keyInteger)
    {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger)) {
            return;
        }
        if (keyInteger != null) {
            this.keyEventList.add(keyInteger);
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void addKeyForRemoval(int? keyInteger)
    {
        this.removalKeyEventList.add(keyInteger);
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual bool isKeyForRemoval(int? keyInteger)
    {
        return this.removalKeyEventList.contains(keyInteger);
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void clear()
    {
        base.clear();
        this.keyEventList.clear();
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void removeNonAIInputGameKeyEvents()
    {
        base.removeNonAIInputGameKeyEvents();
        BasicArrayList list = this.keyEventList;
        for (int index = list.size(); --index >= 0; ) {
            list.removeAt(index);
        }
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void update()
    {
        base.update();
        BasicArrayList removeList = this.removalKeyEventList;
        BasicArrayList list = this.keyEventList;
        int size = removeList.size();
        for (int index = 0; index < size; index++) {
            object anyType = removeList.objectArray[index];
            for (int index2 = list.size(); --index2 >= 0; ) {
                if (list.objectArray[index2] == anyType) {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
    }

}

