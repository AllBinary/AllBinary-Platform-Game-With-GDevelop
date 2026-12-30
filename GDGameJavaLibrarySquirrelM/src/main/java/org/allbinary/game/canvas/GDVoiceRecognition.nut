// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition extends ::JObject {
    static jclassname = "GDVoiceRecognition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    status = null;
    error = null;
    result = null;
    success = false;
    failed = false;

    function initFields_GDVoiceRecognition() {
        this.status = "";
        this.error = "";
        this.result = "";
        ;
        ;
    }

    function jinit_GDVoiceRecognition_0() {
        base.jinit_JObject_0();
        this.initFields_GDVoiceRecognition();
        return this;
    }
    

    function listen_1(language) {
        this.reject_1("Speech recognition unavailable");
    }
    

    function begin_1(message) {
        this.success = false;
        this.failed = false;
        this.error = "";
        this.result = "";
        this.status = message;
    }
    

    function reject_1(message) {
        this.begin_1(message);
        this.error = message;
        this.failed = true;
    }
    

    function recognized_1(text) {
        this.begin_1("Recognized");
        this.result = text;
        this.success = true;
    }
    

    function success_0() {
        return this.success;
    }
    

    function failed_0() {
        return this.failed;
    }
    

    function status_0() {
        return this.status;
    }
    

    function error_0() {
        return this.error;
    }
    

    function result_0() {
        return this.result;
    }
}


