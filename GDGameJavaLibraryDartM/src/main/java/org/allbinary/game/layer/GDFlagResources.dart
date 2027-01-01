/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/FlagGameResources.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';

class GDFlagResources extends FlagGameResources {
    static Object instance = NullUtil.getInstance().NULL_OBJECT;
    

    static FlagGameResources getInstance() {
        if (jsame(GDFlagResources.instance, NullUtil.getInstance().NULL_OBJECT)) {
            GDFlagResources.instance = GDFlagResources();
        }
        return (GDFlagResources.instance as GDFlagResources);
    }
    

    GDFlagResources() {
        final String ROOT = "/gd_flag";
        final String SMALL = "_64_by_64.png";
        final String MEDIUM = SMALL;
        final String SIZE_FOUR = SMALL;
        final String SIZE_FIVE = SMALL;
        final String SIZE_SIX = SMALL;
        final List<String?> SIZE = <String?>[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX];
        super.init(ROOT, SIZE);
        this.NAME = "Player Waypoint";
    }
}

