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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/gd/input/GDGameGameInputMappingFactory.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterface.dart';
import 'package:allbinary/org/allbinary/game/paint/help/HelpPaintable.dart';
import 'package:allbinary/org/allbinary/game/paint/help/InputMappingHelpPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';

class GDGameInputMappingHelpPaintable extends InputMappingHelpPaintable implements AnimationInterface {
    static HelpPaintable SINGLETON = GDGameInputMappingHelpPaintable();
    

    static HelpPaintable getInstance() {
        return GDGameInputMappingHelpPaintable.SINGLETON;
    }
    

    GDGameInputMappingHelpPaintable() : super(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW) {
        
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
    }
    

    @override
    void nextFrame() {
    }
}

