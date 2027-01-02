
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.HashMap
import org.json.me.JSONArray
import org.json.me.JSONObject

open class GDSceneSave : java.lang.Object {
    companion object {
        private val DEFAULT: String = "default"

        private fun capture(factory: GDExtensionObjectList?): JSONArray? {
            val records: JSONArray = JSONArray()
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < factory!!.instances!!.size())) {
                    break
                }
                val layer: GDGameLayer = factory!!.instances!!.get(i) as GDGameLayer
                if (layer.isDestroyed()) {
                    continue
                }
                val anyType: GDObject = layer.gdObject
                val row: JSONObject = JSONObject()
                row.put("x", anyType.X())
                row.put("y", anyType.Y())
                row.put("angle", anyType.Angle().toInt())
                row.put("animation", anyType.animation)
                row.put("z", anyType.zOrder)
                row.put("layer", anyType.gdLayerName!!)
                row.put("visible", layer.isVisible())
                records.put(row)
            }
            return records
        }

        private fun restore(state: GDInstructionState?, factory: GDExtensionObjectList?, records: JSONArray?) {
            var i: Int = factory!!.instances!!.size() - 1
            while (i >= records!!.length()) {
                (factory!!.instances!!.get(i) as GDGameLayer).setDestroyed(true)
                i--
            }
            var i_1: Int = 0
            while (i_1 < records!!.length()) {
                val row: JSONObject = records!!.getJSONObject(i_1)
                val x: Int = row.getInt("x")
                val y: Int = row.getInt("y")
                val layerName: String = row.getString("layer")
                val layer: GDGameLayer? = if (i_1 < factory!!.instances!!.size()) factory!!.instances!!.get(i_1) as GDGameLayer else factory!!.create(state, x, y, layerName)
                val anyType: GDObject = layer!!.gdObject
                anyType.gdLayerName = layerName
                anyType.zOrder = row.getInt("z")
                layer!!.setPosition(x, y, anyType.zOrder)
                layer!!.updateGDObject(0L)
                if (anyType.setAnimationByIndex(row.getInt("animation"))) {
                    layer!!.resetAnimation()
                }
                anyType.setAngle(row.getInt("angle").toShort(), layer)
                if (state!!.hasPhysics()) {
                    state!!.physics()!!.restorePlacement(layer)
                }
                layer!!.setVisible(row.getBoolean("visible"))
                i_1++
            }
        }

    }

    constructor() : super()

    open class Profiles : java.lang.Object {
        private var standard: Boolean = false

        private var names: Array<String?>? = null

        constructor(standard: Boolean, names: String?) : super() {
            this.standard = standard
            this.names = (names!! as java.lang.String).split(",")
        }

        open fun allows(profile: String?): Boolean {
            for (candidate in (profile!! as java.lang.String).split(",")) {
                val value: String = (candidate!! as java.lang.String).trim()
                if ((value.isEmpty() || GDSceneSave.DEFAULT.equals(value)) && this.standard) {
                    return true
                }
                if (value.isEmpty()) {
                    continue
                }
                for (name in this.names!!) {
                    if (value.equals((name!! as java.lang.String).trim())) {
                        return true
                    }
                }
            }
            return false
        }

    }

    open class Definition : java.lang.Object {
        constructor() : super()

        internal val profiles: HashMap<String?, GDSceneSave.Profiles?> = HashMap<String?, GDSceneSave.Profiles?>()

        internal val types: HashMap<String?, GDExtensionObjectList?> = HashMap<String?, GDExtensionObjectList?>()

        internal val globals: ArrayList<String?> = ArrayList<String?>()

        internal val locals: ArrayList<String?> = ArrayList<String?>()

        open fun variable(name: String?, global: Boolean) {
            if (global) {
                this.globals.add(name)
            } else {
                this.locals.add(name)
            }
        }

        open fun anyType(name: String?, factory: GDExtensionObjectList?, standard: Boolean, profiles: String?) {
            this.profiles.put(name, GDSceneSave.Profiles(standard, profiles))
            this.types.put(name, factory)
        }

    }

    private val settings: HashMap<String?, GDSceneSave.Profiles?> = HashMap<String?, GDSceneSave.Profiles?>()

    private var saveFrame: Long = -1L

    private var loadFrame: Long = -1L

    private var lastSave: Long = -1L

    private var lastLoad: Long = -1L

    private var saved: Boolean = false

    private var loaded: Boolean = false

    open fun clear() {
        this.saveFrame = -1L
        this.loadFrame = -1L
        this.lastSave = -1L
        this.lastLoad = -1L
        this.settings.clear()
    }

    open fun configure(name: String?, standard: Boolean, profiles: String?) {
        this.settings.put(name, GDSceneSave.Profiles(standard, profiles))
    }

    open fun completed(save: Boolean, success: Boolean, frame: Long): Boolean {
        return if (save) this.saveFrame == frame && this.saved == success else this.loadFrame == frame && this.loaded == success
    }

    open fun elapsed(save: Boolean, now: Long): Double {
        val then: Long = if (save) this.lastSave else this.lastLoad
        return if (then < 0L) -1.0 else (now - then).toDouble() * 0.001
    }

    private fun allowed(variable: String?, profile: String?): Boolean {
        if (this.settings.containsKey(variable)) {
            return this.settings.get(variable)!!.allows(profile)
        }
        return profile!!.isEmpty() || GDSceneSave.DEFAULT.equals(profile)
    }

    private fun variables(vars: GDInstructionVariables?, scope: Any?, names: ArrayList<String?>?, profile: String?, data: JSONObject?, save: Boolean) {
        for (name in names!!) {
            if (!this.allowed(name, profile)) {
                continue
            }
            if (save) {
                val value: Any? = vars!!.get(scope, name)
                if (value is Number || value is String || value is Boolean) {
                    data!!.put(name!!, value!!)
                }
            } else if (data!!.has(name!!)) {
                vars!!.set(scope, name, data!!.get(name!!))
            }
        }
    }

    open fun run(state: GDInstructionState?, scene: GDSceneGlobals?, globals: GDGlobals?, definition: GDSceneSave.Definition?, slot: String?, profile: String?, save: Boolean, client: AbeClientInformationInterface?): Boolean {
        val name: String = "GDState_" + ((slot!! as java.lang.String).replace('/', '_') as java.lang.String).replace('\\', '_')
        try {
            var data: JSONObject? = null
            if (save) {
                data = JSONObject()
                data!!.put("globals", JSONObject())
                data!!.put("scene", JSONObject())
                data!!.put("sprites", JSONObject())
            } else {
                data = state!!.load(name, client, false)!!.getJSONObject("snapshot").getJSONObject("value")
            }
            this.variables(state!!.variables, globals, definition!!.globals, profile, data!!.getJSONObject("globals"), save)
            this.variables(state!!.variables, scene, definition!!.locals, profile, data!!.getJSONObject("scene"), save)
            val sprites: JSONObject = data!!.getJSONObject("sprites")
            for (type in definition!!.types.keys) {
                if (!definition!!.profiles.get(type)!!.allows(profile)) {
                    continue
                }
                val factory: GDExtensionObjectList? = definition!!.types.get(type)
                if (save) {
                    sprites.put(type!!, GDSceneSave.capture(factory)!!)
                } else if (sprites.has(type!!)) {
                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type!!))
                }
            }
            if (save) {
                state!!.storeValue(name, JSONObject(), "snapshot", data, client)
                this.lastSave = state!!.sceneTime()
                this.saved = true
            } else {
                this.lastLoad = state!!.sceneTime()
                this.loaded = true
            }
        } catch (failure: Exception) {
            if (save) {
                this.saved = false
            } else {
                this.loaded = false
            }
        }
        if (save) {
            this.saveFrame = state!!.frameIndex()
        } else {
            this.loadFrame = state!!.frameIndex()
        }
        return if (save) this.saved else this.loaded
    }

}


