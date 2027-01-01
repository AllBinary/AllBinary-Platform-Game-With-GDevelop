/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.event.builtin

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.gdevelop.json.event.GDEvent
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDEventFactory {
    import _root_.org.allbinary.gdevelop.json.event.builtin.GDEventFactory.{*}

    def create(jsonObject : JSONObject) : GDEvent = {
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val eventTypeFactory : GDEventTypeFactory = GDEventTypeFactory.getInstance()
        var `type` : String = jsonObject.getString(gdProjectStrings.TYPE)
        // events separately and Scene3D reads its literal camera settings.
        if ("BuiltinCommonInstructions::JsCode".equals(`type`)) {
            return new GDEvent(`type`, jsonObject)
        }
        `type` = eventTypeFactory.get(`type`)
        if (`type` eq eventTypeFactory.COMMENT) {
            return new GDCommentEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.FOR_EACH) {
            return new GDForEachEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.FOR_EACH_CHILD) {
            return new GDForEachChildVariableEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.GROUP) {
            return new GDGroupEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.LINK) {
            return new GDLinkEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.REPEAT) {
            return new GDRepeatEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.STANDARD) {
            return new GDStandardEvent(`type`, jsonObject)
        } else if (`type` eq eventTypeFactory.WHILE) {
            return new GDWhileEvent(`type`, jsonObject)
        }
        return GDEvent.NULL_GDEVENT
    }

}

object GDEventFactory {
    private val instance : GDEventFactory = new GDEventFactory()

    /**      * @return the instance      */
    def getInstance() : GDEventFactory = {
        return GDEventFactory.instance
    }

}


