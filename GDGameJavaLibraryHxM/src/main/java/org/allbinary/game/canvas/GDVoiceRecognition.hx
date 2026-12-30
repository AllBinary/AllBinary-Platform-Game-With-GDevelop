// Generated Code Do Not Modify
package org.allbinary.game.canvas;


// The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition {
    private var statusField : String = "";
    private var errorField : String = "";
    private var resultField : String = "";
    private var successField : Bool = false;
    private var failedField : Bool = false;
    public function listen(language : String) : Void {
        this.reject("Speech recognition unavailable");
    }

    public function begin(message : String) : Void {
        this.successField = false;
        this.failedField = false;
        this.errorField = "";
        this.resultField = "";
        this.statusField = message;
    }

    public function reject(message : String) : Void {
        this.begin(message);
        this.errorField = message;
        this.failedField = true;
    }

    public function recognized(text : String) : Void {
        this.begin("Recognized");
        this.resultField = text;
        this.successField = true;
    }

    public function success() : Bool {
        return this.successField;
    }

    public function failed() : Bool {
        return this.failedField;
    }

    public function status() : String {
        return this.statusField;
    }

    public function error() : String {
        return this.errorField;
    }

    public function result() : String {
        return this.resultField;
    }

    public function new() {
    }
}

