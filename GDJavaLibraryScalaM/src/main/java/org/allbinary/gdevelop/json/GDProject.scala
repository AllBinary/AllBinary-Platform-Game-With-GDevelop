/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.graphics.RectangleFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.json.JSONArray
import _root_.org.json.JSONException
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDProject {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val LOAD : String = "load"

    private val OBJECTS : String = "GDObjects: "

    private val VARIABLES : String = "GDVariables: "

    private val LAYOUTS : String = "GDLayouts: "

    private val EXTERNAL_LAYOUT : String = "GDExternalLayouts: "

    val gdIde : GDIde = new GDIde()

    var packageName : String = StringUtil.getInstance().EMPTY_STRING

    var name : String = StringUtil.getInstance().EMPTY_STRING

    var version : String = StringUtil.getInstance().EMPTY_STRING

    var gameResolutionSize : Rectangle = RectangleFactory.SINGLETON

    var maxFPS : Int = scala.compiletime.uninitialized

    var minFPS : Int = scala.compiletime.uninitialized

    var verticalSyncActivatedByDefault : Boolean = scala.compiletime.uninitialized

    var scaleMode : String = StringUtil.getInstance().EMPTY_STRING

    var adaptGameResolutionAtRuntime : Boolean = scala.compiletime.uninitialized

    var sizeOnStartupMode : String = StringUtil.getInstance().EMPTY_STRING

    var projectUuid : String = StringUtil.getInstance().EMPTY_STRING

    var resourcesManager : GDResourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER

    val objectList : BasicArrayList = new BasicArrayListD()

    val variableList : BasicArrayList = new BasicArrayListD()

    val layoutList : BasicArrayList = new BasicArrayListD()

    val externalLayoutList : BasicArrayList = new BasicArrayListD()

    def load(gameAsConfiguration : JSONObject) : Unit = {
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.gdIde.load(gameAsConfiguration)
        val properties : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        this.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME)
        this.name = properties.getString(gdProjectStrings.NAME)
        this.version = properties.getString(gdProjectStrings.VERSION)
        val width : Int = properties.getInt(gdProjectStrings.WINDOW_WIDTH)
        val height : Int = properties.getInt(gdProjectStrings.WINDOW_HEIGHT)
        this.gameResolutionSize = new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height)
        this.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS)
        this.minFPS = properties.getInt(gdProjectStrings.MIN_FPS)
        this.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC)
        this.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE)
        this.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        this.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        this.projectUuid = (if (properties.has(gdProjectStrings.PROJECT_UUID)) properties.getString(gdProjectStrings.PROJECT_UUID) else StringUtil.getInstance().EMPTY_STRING)
        val resourceJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES)
        this.resourcesManager = new GDResourcesManager(resourceJSONObject)
        val objectFactory : GDObjectFactory = GDObjectFactory.getInstance()
        val objectJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS)
        var size : Int = objectJSONArray.length()
        var objectJSONObject : JSONObject = null

        {
            var index : Int = 0
            while (index < size) {
                objectJSONObject = objectJSONArray.getJSONObject(index)
                this.objectList.add(objectFactory.create(objectJSONObject))
                index += 1
            }
        }
        this.logUtil.putF(this.OBJECTS + this.objectList.size(), this, this.LOAD)
        val variableJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)))
                index += 1
            }
        }
        this.logUtil.putF(this.VARIABLES + this.variableList.size(), this, this.LOAD)
        val layoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS)
        size = layoutsJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                objectJSONObject = layoutsJSONArray.getJSONObject(index)
                this.layoutList.add(new GDLayout(objectJSONObject))
                index += 1
            }
        }
        this.logUtil.putF(this.LAYOUTS + this.layoutList.size(), this, this.LOAD)
        val externalLayoutsJSONArray : JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size = externalLayoutsJSONArray.length()

        {
            var index : Int = 0
            while (index < size) {
                objectJSONObject = externalLayoutsJSONArray.getJSONObject(index)
                this.externalLayoutList.add(new GDExternalLayout(objectJSONObject))
                index += 1
            }
        }
        this.logUtil.putF(this.EXTERNAL_LAYOUT + this.externalLayoutList.size(), this, this.LOAD)
    }

}

object GDProject {
}


