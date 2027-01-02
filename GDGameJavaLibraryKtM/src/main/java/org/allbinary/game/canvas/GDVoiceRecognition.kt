
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


open class GDVoiceRecognition : java.lang.Object {
    constructor() : super()

    private var status: String? = ""

    private var error: String? = ""

    private var result: String? = ""

    private var success: Boolean = false

    private var failed: Boolean = false

    open fun listen(language: String?) {
        this.reject("Speech recognition unavailable")
    }

    open fun begin(message: String?) {
        this.success = false
        this.failed = false
        this.error = ""
        this.result = ""
        this.status = message
    }

    open fun reject(message: String?) {
        this.begin(message)
        this.error = message
        this.failed = true
    }

    open fun recognized(text: String?) {
        this.begin("Recognized")
        this.result = text
        this.success = true
    }

    open fun success(): Boolean {
        return this.success
    }

    open fun failed(): Boolean {
        return this.failed
    }

    open fun status(): String? {
        return this.status
    }

    open fun error(): String? {
        return this.error
    }

    open fun result(): String? {
        return this.result
    }

}


