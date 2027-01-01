/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//Current folder imports from return types, extended types, and scope (deduplicated)
// The host decides whether and how to provide speech recognition. 
export class GDVoiceRecognition extends Object {
    constructor() {
        super(...arguments);
        this.status_ = "";
        this.error_ = "";
        this.result_ = "";
        this.success_ = false;
        this.failed_ = false;
    }
    listen(language) {
        this.reject("Speech recognition unavailable");
    }
    begin(message) {
        this.success_ = false;
        this.failed_ = false;
        this.error_ = "";
        this.result_ = "";
        this.status_ = message;
    }
    reject(message) {
        this.begin(message);
        this.error_ = message;
        this.failed_ = true;
    }
    recognized(text) {
        this.begin("Recognized");
        this.result_ = text;
        this.success_ = true;
    }
    success() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.success_;
    }
    failed() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.failed_;
    }
    status() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.status_;
    }
    error() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.error_;
    }
    result() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.result_;
    }
}
