// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';

// The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition {
    late String status_jfield;
    late String error_jfield;
    dynamic result_jfield;
    bool success_jfield = false;
    bool failed_jfield = false;

    // Java field initializers run after the base constructor
    void initFieldsGDVoiceRecognition() {
    this.status_jfield = "";
    this.error_jfield = "";
    this.result_jfield = "";
    this.success_jfield = false;
    this.failed_jfield = false;
    }

    GDVoiceRecognition() {
        this.initFieldsGDVoiceRecognition();
    }
    

    void listen(dynamic language) {
        this.reject("Speech recognition unavailable");
    }
    

    void begin(String message) {
        this.success_jfield = false;
        this.failed_jfield = false;
        this.error_jfield = "";
        this.result_jfield = "";
        this.status_jfield = message;
    }
    

    void reject(String message) {
        this.begin(message);
        this.error_jfield = message;
        this.failed_jfield = true;
    }
    

    void recognized(String text) {
        this.begin("Recognized");
        this.result_jfield = text;
        this.success_jfield = true;
    }
    

    bool success() {
        return this.success_jfield;
    }
    

    bool failed() {
        return this.failed_jfield;
    }
    

    String status() {
        return this.status_jfield;
    }
    

    String error() {
        return this.error_jfield;
    }
    

    String result() {
        return this.result_jfield;
    }
}

