/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics

/** Host capability to edit the JSON of GDevelop projects. A host without it does nothing. */
class GDProjectEditor {
    import _root_.org.allbinary.game.canvas.GDProjectEditor.{*}

    /** Does a command and gives what the editor shows then as JSON. */
    def run(command : String, argument : String) : String = {
        return ""
    }

    /** A text of what the editor shows after the last command. Empty when there is none. */
    def text(part : String, row : Int, key : String) : String = {
        return ""
    }

    /** A number of what the editor shows after the last command, 0 when there is none. */
    def number(part : String, row : Int, key : String) : Int = {
        return 0
    }

    /**      * Whether the window can close now. When there are changes that are not saved the editor asks the user, and closes the window itself. The      * thread of the window calls it, so it does not wait.      */
    def mayClose() : Boolean = {
        return true
    }

    /** Paints a part of the editor: the window or what is in front of it. */
    def paintPart(graphics : Graphics, part : String, x : Int, y : Int, width : Int, height : Int) : Unit = {
    }

}

object GDProjectEditor {
    private var service : GDProjectEditor = new GDProjectEditor()

    def install(service : GDProjectEditor) : Unit = {
        GDProjectEditor.service = service
    }

    def getInstance() : GDProjectEditor = {
        return GDProjectEditor.service
    }

}


