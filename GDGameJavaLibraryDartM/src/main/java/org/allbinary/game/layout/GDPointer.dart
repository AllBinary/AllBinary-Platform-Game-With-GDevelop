// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';

class GDPointer {
    static GDPointer instance = GDPointer();
    bool visible = false;
    int latestButton_jfield = 0;
    int rightPresses_jfield = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDPointer() {
    this.visible = true;
    this.latestButton_jfield = 1;
    this.rightPresses_jfield = 0;
    }

    GDPointer() {
        this.initFieldsGDPointer();
    }
    

    void watchButtons() {
    }
    

    void recordButton(int button) {
        if (button == 3) {
            this.rightPresses_jfield = jint(this.rightPresses_jfield + 1);
        }
        this.latestButton_jfield = button;
    }
    

    int rightPresses() {
        return this.rightPresses_jfield;
    }
    

    int latestButton() {
        return this.latestButton_jfield;
    }
    

    static GDPointer getInstance() {
        return GDPointer.instance;
    }
    

    static void install(GDPointer pointer) {
        GDPointer.instance = pointer;
    }
    

    void setVisible(bool show) {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }
    

    void updateCursor(bool show) {
    }
}

