/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


/** The host decides whether and how to provide speech recognition. */
class GDVoiceRecognition {

    private var status_GDVoiceRecognition : String = ""

    private var error_GDVoiceRecognition : String = ""

    private var result_GDVoiceRecognition : String = ""

    private var success_GDVoiceRecognition : Boolean = scala.compiletime.uninitialized

    private var failed_GDVoiceRecognition : Boolean = scala.compiletime.uninitialized

    def listen(language : String) : Unit = {
        this.reject("Speech recognition unavailable")
    }

    final def begin(message : String) : Unit = {
        this.success_GDVoiceRecognition = false
        this.failed_GDVoiceRecognition = false
        this.error_GDVoiceRecognition = ""
        this.result_GDVoiceRecognition = ""
        this.status_GDVoiceRecognition = message
    }

    final def reject(message : String) : Unit = {
        this.begin(message)
        this.error_GDVoiceRecognition = message
        this.failed_GDVoiceRecognition = true
    }

    final def recognized(text : String) : Unit = {
        this.begin("Recognized")
        this.result_GDVoiceRecognition = text
        this.success_GDVoiceRecognition = true
    }

    def success() : Boolean = {
        return this.success_GDVoiceRecognition
    }

    def failed() : Boolean = {
        return this.failed_GDVoiceRecognition
    }

    def status() : String = {
        return this.status_GDVoiceRecognition
    }

    def error() : String = {
        return this.error_GDVoiceRecognition
    }

    def result() : String = {
        return this.result_GDVoiceRecognition
    }

}

object GDVoiceRecognition {
}


