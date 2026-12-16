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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/event/DownKeyEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/game/input/event/UpKeyEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';

class PlayerInput extends PlayerGameInput implements DownKeyEventListenerInterface, UpKeyEventListenerInterface {
    late BasicArrayList keyEventList;
    late BasicArrayList removalKeyEventList;

    // Java field initializers run after the base constructor
    void initFieldsPlayerInput() {
    
    
    }
    

    PlayerInput(BasicArrayList keyEventList, BasicArrayList removalKeyEventList, BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int playerInputId) : super(gameKeyEventList, removalGameKeyEventList, playerInputId) {
        this.initFieldsPlayerInput();
        
        this.keyEventList = keyEventList;
        this.removalKeyEventList = removalKeyEventList;
    }
    

    @override
    void onDownKey(covariant int keyInteger) {
        if ((keyInteger).toInt() > 0) {
            this.addKey(keyInteger);
        } else {
        }
    }
    

    @override
    void onUpKeyEvent(covariant int keyInteger) {
        if ((keyInteger).toInt() > 0) {
            this.addKeyForRemoval(keyInteger);
        } else {
        }
    }
    

    void addKey(dynamic keyInteger) {
        if (this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger)) {
            return;
        }
        if (keyInteger != null) {
            this.keyEventList.add(keyInteger);
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    void addKeyForRemoval(int keyInteger) {
        this.removalKeyEventList.add(keyInteger);
    }
    

    bool isKeyForRemoval(int keyInteger) {
        return this.removalKeyEventList.contains(keyInteger);
    }
    

    @override
    void clear() {
        super.clear();
        this.keyEventList.clear();
    }
    

    @override
    void removeNonAIInputGameKeyEvents() {
        super.removeNonAIInputGameKeyEvents();
        final BasicArrayList list = this.keyEventList;
        for (int index = list.size(); --index >= 0; ) {
            list.removeAt(index);
        }
    }
    

    @override
    void update() {
        super.update();
        BasicArrayList removeList = this.removalKeyEventList;
        BasicArrayList list = this.keyEventList;
        int size = removeList.size();
        for (int index = 0; index < size; index++) {
            dynamic anyType = removeList.objectArray[index]!;
            for (int index2 = list.size(); --index2 >= 0; ) {
                if (list.objectArray[index2]! == anyType) {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
    }
}

