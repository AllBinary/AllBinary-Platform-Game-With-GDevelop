/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


/** Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. */
class GDPreview {
    import _root_.org.allbinary.game.canvas.GDPreview.{*}

    /** Makes the preview of the project with this JSON file, and again after each change of it. Returns at once. */
    def load(path : String) : Unit = {
    }

    /** Shows the preview of the last project. Returns at once. */
    def show() : Unit = {
    }

    /** Shows the preview of the project with this JSON file. The text is what is not saved yet, or null when the file has everything. Returns at once. */
    def show(path : String, text : String) : Unit = {
    }

}

object GDPreview {
    private var service : GDPreview = new GDPreview()

    def install(service : GDPreview) : Unit = {
        GDPreview.service = service
    }

    def getInstance() : GDPreview = {
        return GDPreview.service
    }

}


