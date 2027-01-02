
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


open class GDPreview : java.lang.Object {
    companion object {
        private var service: GDPreview? = GDPreview()

        fun install(service: GDPreview?) {
            GDPreview.service = service
        }

        fun getInstance(): GDPreview? {
            return GDPreview.service
        }

    }

    constructor() : super()

    open fun load(path: String?) {
    }

    open fun show() {
    }

    open fun show(path: String?, text: String?) {
    }

}


