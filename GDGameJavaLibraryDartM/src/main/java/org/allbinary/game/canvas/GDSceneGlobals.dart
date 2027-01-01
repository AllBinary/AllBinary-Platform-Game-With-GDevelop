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
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/InputFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

class GDSceneGlobals {
    static final ThreadLocal ACTIVE = ThreadLocal();
    late GDInstructionState instructions;
    late List<GameInputProcessor?> anyKeyProcessorArray;
    late List<GameInputProcessor?> inputProcessorArray;
    late List<GameInputProcessor?> unmappedInputProcessorArray;

    // Java field initializers run after the base constructor
    void initFieldsGDSceneGlobals() {
    this.instructions = GDInstructionState();
    this.anyKeyProcessorArray = List<GameInputProcessor?>.filled(1, null);
    this.inputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    this.unmappedInputProcessorArray = List<GameInputProcessor?>.filled(InputFactory.getInstance().MAX, null);
    }

    GDSceneGlobals() {
        this.initFieldsGDSceneGlobals();
    }
    

    static bool hasCurrent() {
        return GDSceneGlobals.ACTIVE.get() != null;
    }
    

    void deactivate() {
        if (identical(GDSceneGlobals.ACTIVE.get(), this)) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }
    

    static dynamic current() {
        final dynamic globals = GDSceneGlobals.ACTIVE.get();
        if (globals == null) {
            throw JException('IllegalStateException', "No active GDevelop scene");
        }
        return globals;
    }
    

    void activate() {
        GDSceneGlobals.ACTIVE.set(this);
    }
}

// Public field names match the named children in a GDevelop coordinate array. 
class VariablePoint {
    double X = 0.0;
    double Y = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsVariablePoint() {
        
        
    }
        

        VariablePoint(double x, double y) {
            this.initFieldsVariablePoint();
            this.X = x;
            this.Y = y;
        }
}

