/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;


/** The host decides whether and how to provide speech recognition. */
@groovy.transform.CompileStatic
public class GDVoiceRecognition {
    private String status = '';

    private String error = '';

    private String result = '';

    private boolean success;

    private boolean failed;

    public void listen(final String language) {
        this.reject('Speech recognition unavailable');
    }

    protected final void begin(final String message) {
        this.@success = false;
        this.@failed = false;
        this.@error = '';
        this.@result = '';
        this.@status = message;
    }

    protected final void reject(final String message) {
        this.begin(message);
        this.@error = message;
        this.@failed = true;
    }

    protected final void recognized(final String text) {
        this.begin('Recognized');
        this.@result = text;
        this.@success = true;
    }

    @groovy.transform.PackageScope boolean success() {
        return this.success;
    }

    @groovy.transform.PackageScope boolean failed() {
        return this.failed;
    }

    @groovy.transform.PackageScope String status() {
        return this.status;
    }

    @groovy.transform.PackageScope String error() {
        return this.error;
    }

    @groovy.transform.PackageScope String result() {
        return this.result;
    }

}


