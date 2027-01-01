// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/io/File.dart';

// Capture the game's published frame through the current rendering backend. 
class GDScreenshot {
    static GDScreenshot backend = GDScreenshot();
    

    static void install(GDScreenshot service) {
        GDScreenshot.backend = service;
    }
    

    static GDScreenshot getInstance() {
        return GDScreenshot.backend;
    }
    

    String desktopPath() {
        return File(JSystem.getProperty("user.home"), "Desktop").getPath();
    }
    

    void save(dynamic filename) {
        throw JException('UnsupportedOperationException', "No screenshot backend installed");
    }
}

