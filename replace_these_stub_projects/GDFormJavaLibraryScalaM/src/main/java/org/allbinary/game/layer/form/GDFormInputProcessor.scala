/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.form


/**  *  * @author User  */
class GDFormInputProcessor {
    import _root_.org.allbinary.game.layer.form.GDFormInputProcessor.{gdForm as _, *}
    def gdForm : GDForm = _root_.org.allbinary.game.layer.form.GDFormInputProcessor.gdForm

    def append(gdFormInput : GDFormInput) : Unit = {
    }

    def open() : Unit = {
    }

    def close() : Unit = {
    }

    def reset() : Unit = {
    }

}

object GDFormInputProcessor {
    private val instance : GDFormInputProcessor = new GDFormInputProcessor()

    val gdForm : GDForm = new GDForm()

    /**      * @return the instance      */
    def getInstance() : GDFormInputProcessor = {
        return GDFormInputProcessor.instance
    }

}


