
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import org.allbinary.game.layer.AllBinaryGameLayerManager
import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorUtil
import org.allbinary.logic.math.BasicDecimal
import javax.microedition.lcdui.Canvas
import org.allbinary.game.collision.CollidableBaseBehavior
import org.allbinary.game.layer.CollidableCompositeLayer
import org.allbinary.game.layer.GDChatBubble
import org.allbinary.game.layout.GDConfig
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDMarchingField
import org.allbinary.game.layout.GDNode
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layout.GDPointer
import org.allbinary.game.layer.GDPrimitiveDrawing
import org.allbinary.game.layer.GDRectanglePath
import org.allbinary.game.layer.GDRenderView
import org.allbinary.game.layer.GDRichText
import org.allbinary.game.layout.GDScreenshot
import org.allbinary.game.layer.GDStrokeSurface
import org.allbinary.game.configuration.persistance.GDStructure
import org.allbinary.game.layer.GDWorldImage
import java.util.HashMap
import java.util.IdentityHashMap
import javax.microedition.lcdui.Image
import org.json.me.JSONArray
import org.json.me.JSONObject
import org.allbinary.layer.Layer
import java.lang.reflect.Modifier
import org.allbinary.media.audio.PlayerComposite
import org.allbinary.graphics.color.SmallBasicColorCacheFactory
import org.allbinary.game.layer.SoftJoystickInterface
import org.allbinary.input.motion.button.TouchScreenFactory
import org.allbinary.input.motion.button.TouchScreenType
import org.allbinary.input.motion.button.TouchScreenTypesFactory

open class GDInstruction : GDInstructionOperands {
    companion object {
        private val NO_PICK: Array<GDGameLayer?> = arrayOfNulls<GDGameLayer>(0)

        private val NO_ORBIT: GDInstructionState.Orbit = GDInstructionState.Orbit()

        private val NO_RECOLOR_IMAGES: Array<Array<GDWorldImage?>?> = Array<Array<GDWorldImage?>?>(0) { arrayOfNulls<GDWorldImage>(0) }

        private val NO_RECOLOR_NAMES: Array<Array<String?>?> = Array<Array<String?>?>(0) { arrayOfNulls<String>(0) }

        private val NO_SAVE_BINDINGS: GDSceneSave.Definition = GDSceneSave.Definition()

        private fun copyValue(source: Any?): Any? {
            if (source is MutableMap<*, *>) {
                val result: HashMap<String?, Any?> = HashMap<String?, Any?>()
                val values: MutableMap<*, *>? = source as MutableMap<*, *>?
                for (key in values!!.keys) {
                    result.put(key!!.toString(), GDInstruction.copyValue(values!!.get(key)))
                }
                return result
            }
            if (source is ArrayList<*>) {
                val copy: ArrayList<Any?> = ArrayList<Any?>()
                for (child in (source as ArrayList<*>?)!!) {
                    copy.add(GDInstruction.copyValue(child))
                }
                return copy
            }
            if ((source!! as java.lang.Object).getClass().isArray()) {
                val length: Int = java.lang.reflect.Array.getLength(source)
                val component: Class<*>? = (source!! as java.lang.Object).getClass().getComponentType()
                val copy_1: Any? = java.lang.reflect.Array.newInstance(component, length)
                if (component!!.isPrimitive()) {
                    System.arraycopy(source, 0, copy_1, 0, length)
                } else {
                    var i: Int = 0
                    while (i < length) {
                        val child_1: Any? = java.lang.reflect.Array.get(source, i)
                        if (child_1 != null) {
                            java.lang.reflect.Array.set(copy_1, i, GDInstruction.copyValue(child_1))
                        }
                        i++
                    }
                }
                return copy_1
            }
            return source
        }

        private val NO_TESTER_CONTROLS: Array<Array<String?>?> = Array<Array<String?>?>(0) { arrayOfNulls<String>(0) }

        private val NO_DEFAULTS: Array<String?> = arrayOfNulls<String>(0)

        private val NO_HEALTH_DEFAULTS: Array<Array<String?>?> = Array<Array<String?>?>(0) { arrayOfNulls<String>(0) }

        private fun tileOverlap(map: GDGameLayer?, left: Double, top: Double, right: Double, bottom: Double): Boolean {
            val surfaces: IntArray = map!!.tileSurfaces
            var i: Int = 0
            while (i < surfaces.size) {
                if (right > (map!!.getXP() + surfaces[i]).toDouble() && bottom > (map!!.getYP() + surfaces[i + 1]).toDouble() && left < (map!!.getXP() + surfaces[i + 2]).toDouble() && top < (map!!.getYP() + surfaces[i + 3]).toDouble()) {
                    return true
                }
                i += 4
            }
            return false
        }

        private fun intersectsTiles(map: GDGameLayer?, other: GDGameLayer?): Boolean {
            val surfaces: IntArray = other!!.tileSurfaces
            if (surfaces === GDGameLayer.NO_TILE_SURFACES) {
                return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other!!.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other!!.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other!!.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other!!.gdObject, "BoundingBoxBottom"))
            }
            var i: Int = 0
            while (i < surfaces.size) {
                if (GDInstruction.tileOverlap(map, (other!!.getXP() + surfaces[i]).toDouble(), (other!!.getYP() + surfaces[i + 1]).toDouble(), (other!!.getXP() + surfaces[i + 2]).toDouble(), (other!!.getYP() + surfaces[i + 3]).toDouble())) {
                    return true
                }
                i += 4
            }
            return false
        }

        private val NO_CONTACT: DoubleArray = DoubleArray(0)

        private fun orbitContact(surface: GDObject?, moving: GDObject?, contact: DoubleArray?): Boolean {
            val angle: Double = Math.toRadians(surface!!.Angle().toDouble())
            val cos: Double = Math.cos(angle)
            val sin: Double = Math.sin(angle)
            val dx: Double = (moving!!.CenterX() - surface!!.CenterX()).toDouble()
            val dy: Double = (moving!!.CenterY() - surface!!.CenterY()).toDouble()
            val c: Double = Math.abs(cos)
            val s: Double = Math.abs(sin)
            if (2.0 * Math.abs(dx) > moving!!.width.toDouble() + c * surface!!.width.toDouble() + s * surface!!.height.toDouble() || 2.0 * Math.abs(dy) > moving!!.height.toDouble() + s * surface!!.width.toDouble() + c * surface!!.height.toDouble()) {
                return false
            }
            val u: Double = dx * cos + dy * sin
            val v: Double = dy * cos - dx * sin
            val along: Double = (surface!!.width.toDouble() + c * moving!!.width.toDouble() + s * moving!!.height.toDouble()) * 0.5 - Math.abs(u)
            val across: Double = (surface!!.height.toDouble() + s * moving!!.width.toDouble() + c * moving!!.height.toDouble()) * 0.5 - Math.abs(v)
            if (along < 0.0 || across < 0.0) {
                return false
            }
            if (contact!!.size == 3) {
                val sign: Double = Math.copySign(1.0, (if (along < across) u else v))
                contact!![0] = sign * (if (along < across) cos else -sin)
                contact!![1] = sign * (if (along < across) sin else cos)
                contact!![2] = Math.min(along, across) + 1.0
            }
            return true
        }

        private fun fieldContact(field: GDMarchingField?, body: GDGameLayer?, displacement: DoubleArray?): Boolean {
            val left: Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
            val right: Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
            val top: Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
            val bottom: Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
            var west: Double = 0.0
            var east: Double = 0.0
            var north: Double = 0.0
            var south: Double = 0.0
            val bounds: IntArray? = field!!.hitboxes()
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i += 4
                }
                if (!(i < bounds!!.size)) {
                    break
                }
                val x: Int = bounds!![i]
                val y: Int = bounds!![i + 1]
                val endX: Int = x + bounds!![i + 2]
                val endY: Int = y + bounds!![i + 3]
                if (right <= x.toDouble() || left >= endX.toDouble() || top >= endY.toDouble() || bottom <= y.toDouble()) {
                    continue
                }
                if (displacement!!.size == 0) {
                    return true
                }
                west = Math.max(west, right - x.toDouble())
                east = Math.max(east, endX.toDouble() - left)
                north = Math.max(north, bottom - y.toDouble())
                south = Math.max(south, endY.toDouble() - top)
            }
            if (west == 0.0) {
                return false
            }
            val dx: Double = if (west < east) -Math.ceil(west) else Math.ceil(east)
            val dy: Double = if (north < south) -Math.ceil(north) else Math.ceil(south)
            displacement!![0] = if (Math.abs(dx) < Math.abs(dy)) dx else 0.0
            displacement!![1] = if (Math.abs(dx) < Math.abs(dy)) 0.0 else dy
            return true
        }

        fun intersects(first: GDGameLayer?, second: GDGameLayer?): Boolean {
            if (first === second || first!!.isDestroyed() || second!!.isDestroyed()) {
                return false
            }
            if (first!!.field !== GDMarchingField.EMPTY) {
                return GDInstruction.fieldContact(first!!.field, second, GDInstruction.NO_CONTACT)
            }
            if (second!!.field !== GDMarchingField.EMPTY) {
                return GDInstruction.fieldContact(second!!.field, first, GDInstruction.NO_CONTACT)
            }
            if (first!!.hasPathBox() && second!!.hasPathBox()) {
                return first!!.pathContact(second)
            }
            val a: GDObject = first!!.gdObject
            val b: GDObject = second!!.gdObject
            if (b.orbitSurface && a.Angle().toInt() == 0) {
                return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
            }
            if (a.orbitSurface && b.Angle().toInt() == 0) {
                return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
            }
            if (a.Angle().toInt() == 0 && b.Angle().toInt() == 0 && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0) {
                if (a.collisionParts().size > 0 && b.collisionParts().size == 0) {
                    return a.intersectsCenteredParts(b)
                }
                if (b.collisionParts().size > 0 && a.collisionParts().size == 0) {
                    return b.intersectsCenteredParts(a)
                }
            }
            if (a.width > 0 && b.width > 0 && a.height > 0 && b.height > 0 && (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") || GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") || GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") || GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))) {
                return false
            }
            if (first!!.tileSurfaces !== GDGameLayer.NO_TILE_SURFACES) {
                return GDInstruction.intersectsTiles(first, second)
            }
            if (second!!.tileSurfaces !== GDGameLayer.NO_TILE_SURFACES) {
                return GDInstruction.intersectsTiles(second, first)
            }
            if (b.width == 0 && b.height == 0 && a.width > 0 && a.height > 0) {
                return second!!.getCollidableInferface().isCollision(second!!, first!!)
            }
            return first!!.getCollidableInferface().isCollision(first!!, second!!)
        }

        private fun restrictLinkSource(layers: ArrayList<GDGameLayer?>?, source: GDGameLayer?) {
            if (layers!!.contains(source)) {
                layers!!.clear()
                layers!!.add(source)
            }
        }

        private fun unlinkAll(owner: GDGameLayer?) {
            val links: BasicArrayList = owner!!.linkedGDGameLayerList
            var n: Int = links.size() - 1
            while (n >= 0) {
                val partner: GDGameLayer = links.get(n) as GDGameLayer
                partner.linkedGDGameLayerList.remove(owner!!)
                n--
            }
            links.clear()
        }

        fun link(first: GDGameLayer?, second: GDGameLayer?) {
            if (first === second || first!!.isDestroyed() || second!!.isDestroyed()) {
                return
            }
            if (!first!!.linkedGDGameLayerList.contains(second!!)) {
                first!!.linkedGDGameLayerList.add(second!!)
            }
            if (!second!!.linkedGDGameLayerList.contains(first!!)) {
                second!!.linkedGDGameLayerList.add(first!!)
            }
        }

        private val BOMB_CELL: Int = 48

        private val BOMB_CLEARANCE: Int = 59

        private val BOMB_DEPTH: Int = 10

        private fun bombCoordinate(position: Int): Int {
            return Math.round(position.toDouble() / GDInstruction.BOMB_CELL.toDouble()).toInt() * GDInstruction.BOMB_CELL
        }

        fun around(angle: Double, target: Double, tolerance: Double): Boolean {
            return Math.abs(Math.IEEEremainder(angle - target, 360.0)) <= tolerance
        }

        fun moveStackRange(destination: ArrayList<GDGameLayer?>?, height: Int, source: ArrayList<GDGameLayer?>?, lower: Int, upper: Int) {
            val first: Int = Math.max(0, lower)
            val last: Int = Math.min(upper, source!!.size - 1)
            if (first > last) {
                return
            }
            val position: Int = if (height < 0) Math.max(0, destination!!.size + height) else Math.min(height, destination!!.size)
            val moved: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>(source!!.subList(first, last + 1))
            source!!.subList(first, last + 1)!!.clear()
            destination!!.addAll(Math.min(position, destination!!.size), moved)
        }

        fun tintColor(color: String?): Int {
            if (color!!.length == 7 && color!!.startsWith("#")) {
                return -16777216 or java.lang.Integer.parseInt(color!!.substring(1), 16)
            }
            val first: Int = (color!! as java.lang.String).indexOf(59)
            val last: Int = (color!! as java.lang.String).lastIndexOf(59)
            if (first < 1 || last <= first) {
                throw NumberFormatException(color)
            }
            return BasicColorUtil.getInstance().getARGB(255, java.lang.Integer.parseInt((color!!.substring(0, first) as java.lang.String).trim()), java.lang.Integer.parseInt((color!!.substring(first + 1, last) as java.lang.String).trim()), java.lang.Integer.parseInt((color!!.substring(last + 1) as java.lang.String).trim()))
        }

        fun clamp(offset: Int, min: Int, max: Int, size: Int): Int {
            if (max - min < size) {
                return min + (max - min - size) / 2
            }
            return Math.max(min, Math.min(offset, max - size))
        }

        fun hit(x: Double, y: Double, dx: Double, dy: Double, left: Double, top: Double, right: Double, bottom: Double, far: Boolean): Double {
            var enter: Double = 0.0
            var exit: Double = 1.0
            if (dx == 0.0) {
                if (x < left || x > right) {
                    return java.lang.Double.NaN
                }
            } else {
                enter = Math.max(enter, ((if (dx > 0.0) left else right) - x) / dx)
                exit = Math.min(exit, ((if (dx > 0.0) right else left) - x) / dx)
            }
            if (dy == 0.0) {
                if (y < top || y > bottom) {
                    return java.lang.Double.NaN
                }
            } else {
                enter = Math.max(enter, ((if (dy > 0.0) top else bottom) - y) / dy)
                exit = Math.min(exit, ((if (dy > 0.0) bottom else top) - y) / dy)
            }
            return if (enter > exit) java.lang.Double.NaN else if (far) exit else enter
        }

        fun boxHit(state: GDInstructionState?, distance: Double, left: Double, top: Double, right: Double, bottom: Double, z: Double, depth: Double): Double {
            val dx: Double = state!!.rayDX * distance
            val dy: Double = state!!.rayDY * distance
            var entry: Double = GDInstruction.hit(state!!.rayX, state!!.rayY, dx, dy, left, top, right, bottom, false)
            var exit: Double = GDInstruction.hit(state!!.rayX, state!!.rayY, dx, dy, left, top, right, bottom, true)
            val dz: Double = state!!.rayDZ * distance
            if (dz == 0.0) {
                if (state!!.rayZ < z || state!!.rayZ > z + depth) {
                    return java.lang.Double.NaN
                }
            } else {
                entry = Math.max(entry, ((if (dz > 0.0) z else z + depth) - state!!.rayZ) / dz)
                exit = Math.min(exit, ((if (dz > 0.0) z + depth else z) - state!!.rayZ) / dz)
            }
            return if (entry <= exit) entry * distance else java.lang.Double.NaN
        }

        private val NO_MASKS: Array<GDInstruction.RayMask?> = arrayOfNulls<GDInstruction.RayMask>(0)

        fun hitPolygon(points: DoubleArray?, x: Double, y: Double, dx: Double, dy: Double, far: Boolean): Double {
            var best: Double = java.lang.Double.NaN
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i += 2
                }
                if (!(i < points!!.size)) {
                    break
                }
                val next: Int = (i + 2) % points!!.size
                val edgeX: Double = points!![next] - points!![i]
                val edgeY: Double = points!![next + 1] - points!![i + 1]
                val cross: Double = dx * edgeY - dy * edgeX
                if (Math.abs(cross) < 1.0E-10) {
                    continue
                }
                val px: Double = points!![i] - x
                val py: Double = points!![i + 1] - y
                val t: Double = (px * edgeY - py * edgeX) / cross
                val u: Double = (px * dy - py * dx) / cross
                if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                    continue
                }
                if (java.lang.Double.isNaN(best) || (if (far) t > best else t < best)) {
                    best = t
                }
            }
            return best
        }

    }

    private var type: String? = null

    private var parameters: Array<String?>? = null

    private var inverted: Boolean = false

    private var channels: Array<BasicArrayList?>? = null

    constructor(scene: GDSceneGlobals?, game: GDGlobals?, channels: Array<BasicArrayList?>?, type: String?, inverted: Boolean, parameters: Array<String?>?) : super(scene, game) {
        this.type = type
        if ("DialogueTree::KeyPressed".equals(type) || "DialogueTree::KeyReleased".equals(type) || "KeyFromTextPressed".equals(type) || "KeyFromTextReleased".equals(type) || "AnyKeyPressed".equals(type) || "AnyKeyReleased".equals(type)) {
            GDGameInputProcessor.registerLetterInput(scene)
        }
        this.inverted = inverted
        this.channels = channels
        this.parameters = parameters
    }

    private var seenSubmissions: Int = 0

    private fun isSubmitted(layer: GDGameLayer?): Boolean {
        val submissions: Int = GDTextInputFocus.getInstance()!!.submissions(layer)
        val submitted: Boolean = submissions > this.seenSubmissions
        this.seenSubmissions = submissions
        return submitted
    }

    private val creationBindings: ArrayList<GDExtensionObjectList?> = ArrayList<GDExtensionObjectList?>()

    private var orbitDefaults: GDInstructionState.Orbit? = GDInstruction.NO_ORBIT

    private val namedObjects: HashMap<String?, GDExtensionObjectList?> = HashMap<String?, GDExtensionObjectList?>()

    private val dungeonImages: HashMap<String?, String?> = HashMap<String?, String?>()

    open fun withDungeonObject(name: String?, image: String?, binding: GDExtensionObjectList?): GDInstruction? {
        this.dungeonImages.put(name, image)
        return this.withNamedObject(name, binding)
    }

    private val sliceImages: HashMap<String?, String?> = HashMap<String?, String?>()

    private var recolorImages: Array<Array<GDWorldImage?>?>? = GDInstruction.NO_RECOLOR_IMAGES

    private var recolorNames: Array<Array<String?>?>? = GDInstruction.NO_RECOLOR_NAMES

    open fun withRecolorFrames(names: Array<Array<String?>?>?): GDInstruction? {
        this.recolorNames = names
        return this
    }

    private fun recolor(layer: GDGameLayer?) {
        if (this.recolorImages!!.size == 0) {
            if (this.recolorNames!!.size == 0) {
                throw IllegalStateException("Missing Recolorizer frames " + layer!!.gdObject.name)
            }
            val images: Array<Array<GDWorldImage?>?> = arrayOfNulls<Array<GDWorldImage?>>(this.recolorNames!!.size)
            var i: Int = 0
            while (i < this.recolorNames!!.size) {
                val names: Array<String?>? = this.recolorNames!![i]
                if (names!!.size == 0) {
                    throw IllegalStateException("Empty Recolorizer animation " + i)
                }
                images[i] = arrayOfNulls<GDWorldImage>(names!!.size)
                var j: Int = 0
                while (j < names!!.size) {
                    images[i]!![j] = this.state!!.worldImage(names!![j])!![0]
                    j++
                }
                i++
            }
            this.recolorImages = images
        }
        val from: Int = GDInstruction.tintColor(this.s(2))
        val to: Int = if (this.p(3)!!.contains("RandomColor::")) this.util!!.Random(16777215) else GDInstruction.tintColor(this.s(3))
        layer!!.recolorizer = GDRecolorizer(layer!!.recolorizer, this.recolorImages, GDRecolorizer.Rule(from, to, this.n(4), this.n(5), this.n(6)))
    }

    open fun withSliceSource(name: String?, resource: String?): GDInstruction? {
        this.sliceImages.put(name, resource)
        return this
    }

    private fun sliceObjects(picked: Array<GDGameLayer?>?): Boolean {
        val factory: GDExtensionObjectList? = this.namedObjects.get(this.p(2))
        if (factory == null) {
            return false
        }
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val source: GDGameLayer? = this.sourceLayer(this.selection)
        if (source == null || !source!!.isVisible()) {
            return false
        }
        val path: String? = this.sliceImages.get(source!!.gdObject.name)
        if (path == null || path!!.isEmpty()) {
            return false
        }
        val image: Image? = GDWorldImage.load(path)
        val width: Int = source!!.gdObject.width
        val height: Int = source!!.gdObject.height
        val columns: Int = Math.max(1, this.n(3).toInt())
        val rows: Int = Math.max(1, this.n(if (this.p(6)!!.isEmpty()) 4 else 6).toInt())
        val dx: Int = Math.max(1, Math.round(width.toFloat() / columns.toFloat()))
        val dy: Int = Math.max(1, Math.round(height.toFloat() / rows.toFloat()))
        val pixels: IntArray = IntArray(image!!.getWidth() * image!!.getHeight())
        image!!.getRGB(pixels, 0, image!!.getWidth(), 0, 0, image!!.getWidth(), image!!.getHeight())
        val surface: Array<GDWorldImage?> = arrayOf<GDWorldImage?>(GDWorldImage(Image.createRGBImage(intArrayOf(-1), 1, 1, true)))
        var created: Boolean = false
        var y: Int = 0
        while (y < height) {
            val h: Int = Math.min(height - y, dy)
            val scan: Int = (y + h / 2) * image!!.getHeight() / height * image!!.getWidth()
            var x: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    x += dx
                }
                if (!(x < width)) {
                    break
                }
                val w: Int = Math.min(width - x, dx)
                val pixel: Int = pixels[scan + (x + w / 2) * image!!.getWidth() / width]
                if (pixel ushr 24 == 0) {
                    continue
                }
                val part: GDGameLayer? = factory!!.create(this.state, source!!.gdObject.X() + x, source!!.gdObject.Y() + y, source!!.gdObject.gdLayerName)
                part!!.gdObject.updateSize(w, h)
                part!!.updateSize()
                part!!.worldImage = surface
                part!!.gdObject.basicColor = this.util!!.createTint(pixel)
                part!!.setBasicColor(part!!.gdObject.basicColor)
                part!!.linkedGDGameLayerList.add(source!!)
                source!!.linkedGDGameLayerList.add(part!!)
                this.pick(picked, part)
                created = true
            }
            y += dy
        }
        return created
    }

    open fun withNamedObject(name: String?, binding: GDExtensionObjectList?): GDInstruction? {
        this.namedObjects.put(name, binding)
        return this
    }

    private var targetCollision: Int = -1

    private var maskAnchorX: Double = 0.0

    private var maskAnchorY: Double = 0.0

    open fun withMaskAnchor(x: Double, y: Double): GDInstruction? {
        this.maskAnchorX = x
        this.maskAnchorY = y
        return this
    }

    private var collisionContext: Array<GDGameLayer?>? = GDInstruction.NO_PICK

    private var createSource: Array<GDGameLayer?>? = GDInstruction.NO_PICK

    private var collisionActionOffset: Int = -1

    open fun withCreateSource(context: Array<GDGameLayer?>?): GDInstruction? {
        this.createSource = context
        return this
    }

    open fun withCollisionActionContext(context: Array<GDGameLayer?>?, secondOffset: Int): GDInstruction? {
        this.collisionContext = context
        this.collisionActionOffset = secondOffset
        return this
    }

    open fun withCollisionTargets(node: Int, context: Array<GDGameLayer?>?): GDInstruction? {
        this.targetCollision = node
        this.collisionContext = context
        return this
    }

    private var choiceBounds: IntArray? = IntArray(0)

    private var choiceName: String? = ""

    open fun withChoices(name: String?, bounds: IntArray?): GDInstruction? {
        this.choiceName = name
        this.choiceBounds = bounds
        return this
    }

    private var selectionBoxes: Array<GDExtensionObjectList?>? = arrayOfNulls<GDExtensionObjectList>(0)

    private var boxColor: Int = 0

    private var drawingStyle: Boolean = false

    open fun withDrawingStyle(): GDInstruction? {
        this.drawingStyle = true
        return this
    }

    open fun withSelectionBox(binding: GDExtensionObjectList?, color: Int): GDInstruction? {
        this.selectionBoxes = arrayOf<GDExtensionObjectList?>(binding)
        this.boxColor = color
        return this
    }

    private fun gridCell(): Boolean {
        val snap: Boolean = this.type!!.equals("TileMapTools::SnapOnTile")
        val remove: Boolean = this.type!!.equals("TileMapTools::RemoveTileAtObject")
        val cursorIndex: Int = if (snap || remove) 1 else 3
        this.collect(this.p(cursorIndex), this.selection)
        val maps: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(cursorIndex + 1), maps)
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false
        }
        val map: GDGameLayer? = maps.get(0)
        val cursor: GDGameLayer? = this.sourceLayer(this.selection)
        val cell: Int = map!!.grid.at(map, cursor)
        if (snap) {
            map!!.grid.snap(map, cursor, cell)
        } else if (remove) {
            map!!.grid.set(map, cell, -1)
        } else if (this.type!!.equals("TileMapTools::TileIdAtObject")) {
            return this.inverted != (cell >= 0 && this.matches(map!!.grid.id(cell).toDouble(), 1))
        } else {
            map!!.grid.set(map, cell, this.adjusted(map!!.grid.id(cell).toDouble(), 1).toInt())
        }
        return true
    }

    private var roomView: Boolean = false

    private var initialMotionSetting: Double = 0.0

    open fun withMotionSetting(initial: Double): GDInstruction? {
        this.initialMotionSetting = initial
        return this
    }

    private var floodTiles: Array<GDExtensionObjectList?>? = arrayOfNulls<GDExtensionObjectList>(0)

    open fun withRoomView(): GDInstruction? {
        this.roomView = true
        return this
    }

    open fun withFloodTiles(tiles: GDExtensionObjectList?): GDInstruction? {
        this.floodTiles = arrayOf<GDExtensionObjectList?>(tiles)
        return this
    }

    private var bubble: GDChatBubble? = GDChatBubble.NONE

    private var bubbleText: Array<GDExtensionObjectList?>? = arrayOfNulls<GDExtensionObjectList>(0)

    private var bubbleInitial: Array<String?>? = arrayOfNulls<String>(0)

    open fun withBubbleText(binding: GDExtensionObjectList?, initial: String?): GDInstruction? {
        val count: Int = this.bubbleText!!.size
        val labels: Array<GDExtensionObjectList?> = arrayOfNulls<GDExtensionObjectList>(count + 1)
        val initialValues: Array<String?> = arrayOfNulls<String>(count + 1)
        System.arraycopy(this.bubbleText, 0, labels, 0, count)
        System.arraycopy(this.bubbleInitial, 0, initialValues, 0, count)
        labels[count] = binding
        initialValues[count] = initial
        this.bubbleText = labels
        this.bubbleInitial = initialValues
        return this
    }

    open fun withBubbleColor(background: String?, tag: String?): GDInstruction? {
        this.bubble = GDChatBubble(background, tag)
        return this
    }

    private fun bubbleString(index: Int): String? {
        if (index >= this.bubbleText!!.size) {
            return ""
        }
        val label: GDExtensionObjectList? = this.bubbleText!![index]
        if (label!!.instances!!.size() == 0) {
            val layer: GDGameLayer? = label!!.create(this.state, 0, 0, this.s(5))
            layer!!.setText(this.bubbleInitial!![index])
        }
        val layer_1: GDGameLayer = label!!.instances!!.get(0) as GDGameLayer
        if (index == 0) {
            layer_1.chatBubble = this.bubble!!
        } else {
            this.bubble!!.nameLayer(layer_1)
            layer_1.gdObject.setX(-layer_1.gdObject.width - 32)
            layer_1.updatePosition()
        }
        return layer_1.Text()
    }

    open fun withSatellite(binding: GDExtensionObjectList?): GDInstruction? {
        this.creationBindings.add(binding)
        return this
    }

    open fun withOrbit(quantity: Double, speed: Double, radiusX: Double, radiusY: Double, spin: Double, offset: Double, depth: Double, fillGap: Boolean): GDInstruction? {
        val defaults: GDInstructionState.Orbit = GDInstructionState.Orbit()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = depth.toInt()
        defaults.fillGap = fillGap
        this.orbitDefaults = defaults
        return this
    }

    private fun orbit(layer: GDGameLayer?) {
        if (!this.state!!.orbits.containsKey(layer)) {
            this.state!!.orbits.put(layer, HashMap<String?, GDInstructionState.Orbit?>())
        }
        val behaviors: HashMap<String?, GDInstructionState.Orbit?>? = this.state!!.orbits.get(layer)
        val name: String? = this.p(1)
        if (!behaviors!!.containsKey(name)) {
            val defaults: GDInstructionState.Orbit? = this.orbitDefaults
            val initial: GDInstructionState.Orbit = GDInstructionState.Orbit()
            initial.quantity = defaults!!.quantity
            initial.speed = defaults!!.speed
            initial.radiusX = defaults!!.radiusX
            initial.radiusY = defaults!!.radiusY
            initial.spin = defaults!!.spin
            initial.angle = defaults!!.angle
            initial.depth = defaults!!.depth
            initial.fillGap = defaults!!.fillGap
            behaviors!!.put(name, initial)
        }
        val orbit: GDInstructionState.Orbit? = behaviors!!.get(name)
        when (this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)) {
            "SetRadiusX" -> {
                orbit!!.radiusX = this.adjusted(orbit!!.radiusX, 2)
            }
            "SetRadiusY" -> {
                orbit!!.radiusY = this.adjusted(orbit!!.radiusY, 2)
            }
            "SetQuantity" -> {
                orbit!!.quantity = this.adjusted(orbit!!.quantity, 2)
            }
            "SetOrbitAngularSpeed" -> {
                orbit!!.speed = this.adjusted(orbit!!.speed, 2)
            }
            "SetSpiningSpeed" -> {
                orbit!!.spin = this.adjusted(orbit!!.spin, 2)
            }
            "AnimateOrbitingObjects" -> {
                if (!this.creationBindings.isEmpty()) {
                    orbit!!.animate(this.state, layer, this.creationBindings.get(0), this.util!!.TimeDelta())
                }
            }
            else -> {
                throw IllegalArgumentException(this.type)
            }
        }
    }

    open fun withJoystick(binding: GDExtensionObjectList?): GDInstruction? {
        this.creationBindings.add(binding)
        return this
    }

    open fun withPoint(x: Int, y: Int): GDInstruction? {
        this.pointOffsetX = x
        this.pointOffsetY = y
        return this
    }

    private var resultNode: Int = -1

    open fun withInstanceFilters(outputNode: Int, inputs: IntArray?): GDInstruction? {
        if (outputNode >= 0) {
            this.resultNode = outputNode
        }
        if (this.instanceFilters!!.size == 0) {
            this.instanceFilters = inputs
        } else if (inputs!!.size > 0) {
            val combined: IntArray = IntArray(this.instanceFilters!!.size + inputs!!.size)
            System.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters!!.size)
            System.arraycopy(inputs, 0, combined, this.instanceFilters!!.size, inputs!!.size)
            this.instanceFilters = combined
        }
        return this
    }

    open fun withPositionFilter(target: String?, horizontal: Boolean, op: String?, threshold: String?, inverted: Boolean): GDInstruction? {
        this.addPositionFilter(target, horizontal, op, threshold, inverted)
        return this
    }

    open fun parameterCount(): Int {
        return this.parameters!!.size
    }

    open fun p(index: Int): String? {
        val value: String? = if (index < this.parameters!!.size) this.parameters!![index] else ""
        if (value!!.isEmpty() && index < this.behaviorDefaults!!.size) {
            return this.behaviorDefaults!![index]
        }
        return value
    }

    open fun n(index: Int): Double {
        return this.number(this.p(index))
    }

    private fun s(index: Int): String? {
        val expression: String? = this.p(index)
        if ((expression!!.startsWith("ObjectVarToJSON(") || expression!!.startsWith("this.gdUtil.ObjectVarToJSON(")) && expression!!.endsWith(")")) {
            val comma: Int = (expression!! as java.lang.String).indexOf(44)
            if (comma > 0) {
                val source: String? = this.structurePath(expression!!.substring((expression!! as java.lang.String).indexOf(40) + 1, comma))
                val path: String? = this.structurePath(expression!!.substring(comma + 1, expression!!.length - 1))
                val layers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(source, layers)
                if (layers.isEmpty()) {
                    return ""
                }
                val anyType: GDObject = this.sourceLayer(layers)!!.gdObject
                if (!this.variables!!.has(anyType, path)) {
                    return ""
                }
                val wrapper: JSONArray = JSONArray()
                wrapper.put(this.storageJson(this.variables!!.get(anyType, path))!!)
                val encoded: String = wrapper.toString()
                return encoded.substring(1, encoded.length - 1)
            }
        }
        if ((expression!!.startsWith("GlobalVarToJSON(") || expression!!.startsWith("this.gdUtil.GlobalVarToJSON(")) && expression!!.endsWith(")")) {
            val path_1: String? = this.structurePath(expression!!.substring((expression!! as java.lang.String).indexOf(40) + 1, expression!!.length - 1))
            return if (this.variables!!.has(this.game, path_1)) GDInstructionOperands.stringValue(this.storageJson(this.variables!!.get(this.game, path_1))) else ""
        }
        return this.text(expression)
    }

    open fun executeAwaited(continuation: Array<GDNode?>?): Boolean {
        this.state!!.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation)
        return true
    }

    open fun execute(): Boolean {
        return this.execute(-1, GDInstruction.NO_PICK)
    }

    open fun executeIndex(index: Int): Boolean {
        return this.execute(index, GDInstruction.NO_PICK)
    }

    open fun executePicked(picked: Array<GDGameLayer?>?): Boolean {
        return this.execute(-1, picked)
    }

    open fun executeLinkSource(picked: Array<GDGameLayer?>?, slot: Int): Boolean {
        if (slot < 0 || slot >= picked!!.size || picked!![slot] == null || picked!![slot]!!.isDestroyed()) {
            return false
        }
        return this.execute(-1, arrayOf<GDGameLayer?>(picked!![slot]))
    }

    open fun linkCreated(created: GDGameLayer?, source: GDGameLayer?): Boolean {
        if (created == null || source == null || created!!.isDestroyed() || source!!.isDestroyed()) {
            return false
        }
        GDInstruction.link(created, source)
        return true
    }

    open fun scaleCreatedText(created: Array<GDGameLayer?>?): Boolean {
        this.context = GDInstruction.NO_PICK
        this.selection.clear()
        for (layer in created!!) {
            if (layer != null && !layer!!.isDestroyed()) {
                this.selection.add(layer)
            }
        }
        this.selected = 0
        while (this.selected < this.selection.size) {
            this.change(this.selection.get(this.selected))
            this.selected++
        }
        return !this.selection.isEmpty()
    }

    open fun executeExtension(names: Array<String?>?, objects: Array<Any?>?, ints: IntArray?, longs: LongArray?, floats: FloatArray?): Boolean {
        this.arguments.clear()
        val first: Int = if (names!!.size > 0 && names!![0]!!.isEmpty()) 1 else 0
        if (this.type!!.equals("BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects != null && objects!!.size > 0 && objects!![0] is Runnable) {
                (objects!![0] as Runnable?)!!.run()
            }
            return true
        }
        var i: Int = first
        while (i < names!!.size) {
            if (objects != null && i < objects!!.size && objects!![i] != null) {
                val argument: Any? = objects!![i]
                if (this.type!!.equals("CopyArgumentToVariable2") && (argument!! as java.lang.Object).getClass().isArray()) {
                    val length: Int = java.lang.reflect.Array.getLength(argument)
                    val copy: Any? = java.lang.reflect.Array.newInstance((argument!! as java.lang.Object).getClass().getComponentType(), length)
                    System.arraycopy(argument, 0, copy, 0, length)
                    this.arguments.put(names!![i], copy)
                } else {
                    this.arguments.put(names!![i], argument)
                }
            } else if (ints != null && i < ints!!.size) {
                this.arguments.put(names!![i], ints!![i])
            } else if (floats != null && i < floats!!.size) {
                this.arguments.put(names!![i], floats!![i])
            } else if (longs != null && i < longs!!.size) {
                this.arguments.put(names!![i], longs!![i])
            }
            i++
        }
        return this.execute()
    }

    open fun storagePicked(client: Any?, layers: Array<GDGameLayer?>?): Boolean {
        this.context = layers
        try {
            return this.storage(client as AbeClientInformationInterface?)
        } finally {
            this.context = GDInstruction.NO_PICK
        }
        throw IllegalStateException()
    }

    open fun storageExists(client: Any?): Boolean {
        return this.storagePicked(client, GDInstruction.NO_PICK)
    }

    private var saveBindings: GDSceneSave.Definition? = GDInstruction.NO_SAVE_BINDINGS

    open fun withSavedVariable(name: String?, global: Boolean): GDInstruction? {
        if (this.saveBindings === GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = GDSceneSave.Definition()
        }
        this.saveBindings!!.variable(name, global)
        return this
    }

    open fun withSavedSprite(name: String?, factory: GDExtensionObjectList?, standard: Boolean, profiles: String?): GDInstruction? {
        if (this.saveBindings === GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = GDSceneSave.Definition()
        }
        this.saveBindings!!.anyType(name, factory, standard, profiles)
        return this
    }

    open fun storage(client: AbeClientInformationInterface?): Boolean {
        if ("SaveState::CreateGameSaveStateInStorage".equals(this.type) || "SaveState::RestoreGameSaveStateFromStorage".equals(this.type)) {
            this.state!!.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), "SaveState::CreateGameSaveStateInStorage".equals(this.type), client)
            return true
        }
        if ("DeleteFichier".equals(this.type)) {
            this.state!!.deleteStorage(this.s(0), client)
            return true
        }
        val cache: Boolean = this.type!!.equals("LoadFile")
        val record: JSONObject? = this.state!!.load(this.s(0), client, cache)
        if ("GroupExists".equals(this.type)) {
            var current: JSONObject? = record
            var key: String? = this.s(1)
            while (!current!!.has(key!!)) {
                val split: Int = (key!! as java.lang.String).indexOf(47)
                if (split < 0) {
                    return false
                }
                val group: String = key!!.substring(0, split)
                if (!current!!.has(group) || !(current!!.get(group) is JSONObject)) {
                    return false
                }
                current = current!!.getJSONObject(group)
                key = key!!.substring(split + 1)
            }
            return true
        }
        if ("EcrireFichierExp".equals(this.type)) {
            this.state!!.storeValue(this.s(0), record, this.s(1), this.n(2), client)
            return true
        }
        if ("EcrireFichierTxt".equals(this.type)) {
            val text: String? = this.p(2)
            var serialized: String? = null
            if ((text!!.startsWith("ToJSON(") || text!!.startsWith("this.gdUtil.ToJSON(")) && text!!.endsWith(")")) {
                val path: String? = this.structurePath(text!!.substring((text!! as java.lang.String).indexOf(40) + 1, text!!.length - 1))
                serialized = this.storageJson(this.variables!!.get(this.owner(path), path))!!.toString()
            } else {
                serialized = this.s(2)
            }
            this.state!!.storeValue(this.s(0), record, this.s(1), serialized, client)
            return true
        }
        return cache || this.readNumber(record, this.s(1))
    }

    private fun storageJson(value: Any?): Any? {
        if (value == null) {
            return 0
        }
        if (value is MutableMap<*, *>) {
            val fields: JSONObject = JSONObject()
            for (item in (value as MutableMap<*, *>?)!!.entries) {
                var entry: MutableMap.MutableEntry<*, *>? = item
                fields.put(entry!!.key!!.toString(), this.storageJson(entry!!.value)!!)
            }
            return fields
        }
        if ((value!! as java.lang.Object).getClass().isArray()) {
            val items: JSONArray = JSONArray()
            var index: Int = 0
            while (index < java.lang.reflect.Array.getLength(value)) {
                items.put(this.storageJson(java.lang.reflect.Array.get(value, index))!!)
                index++
            }
            return items
        }
        if (value is GDStructure) {
            val fields_1: JSONObject = JSONObject()
            for (field in (value!! as java.lang.Object).getClass().getDeclaredFields()!!) {
                val key: String? = field!!.getName()
                if (!Modifier.isPublic(field!!.getModifiers()) || Modifier.isStatic(field!!.getModifiers()) || field!!.isSynthetic() || key!!.endsWith("Index") && this.variables!!.has(value, key!!.substring(0, key!!.length - 5))) {
                    continue
                }
                if (!key!!.endsWith("JSONObject") && !key!!.endsWith("JSONArray")) {
                    fields_1.put(key!!, this.storageJson(field!!.get(value))!!)
                }
            }
            for (member in this.variables!!.structureKeys(value, arrayOfNulls<String>(0))!!) {
                if (!fields_1.has(member!!)) {
                    fields_1.put(member!!, this.storageJson(this.variables!!.get(value, member))!!)
                }
            }
            return fields_1
        }
        return value
    }

    open fun readNumber(record: JSONObject?, path: String?): Boolean {
        var current: JSONObject? = record
        var key: String? = path
        while (!current!!.has(key!!)) {
            val slash: Int = (key!! as java.lang.String).indexOf(47)
            if (slash < 0) {
                return false
            }
            val segment: String = key!!.substring(0, slash)
            if (!current!!.has(segment) || !(current!!.get(segment) is JSONObject)) {
                return false
            }
            current = current!!.getJSONObject(segment)
            key = key!!.substring(slash + 1)
        }
        if (current!!.get(key!!) is JSONObject) {
            current = current!!.getJSONObject(key!!)
            key = "value"
            if (!current!!.has(key!!)) {
                return false
            }
        }
        val value: Any = current!!.get(key!!)
        if ("ReadStringFromStorage".equals(this.type) || "LireFichierTxt".equals(this.type)) {
            this.variables!!.set(this.owner(this.p(3)), this.p(3), value.toString())
            return true
        }
        if (!(value is Number) && !(value is String)) {
            return false
        }
        var number: Double = 0.0
        try {
            number = java.lang.Double.parseDouble(value.toString())
        } catch (invalid: NumberFormatException) {
            return false
        }
        if (java.lang.Double.isNaN(number) || java.lang.Double.isInfinite(number)) {
            return false
        }
        this.variables!!.set(this.scene, this.p(3), number)
        return true
    }

    private fun copyToArgument(argument: String?, source: String?): Boolean {
        val target: Any? = this.arguments.get(GDInstructionOperands.unquote(argument))
        if (target == null) {
            return false
        }
        val owner: Any? = if (this.type!!.equals("CopyVariableToArgument")) this.scene else this.owner(source)
        if (!this.variables!!.has(owner, source)) {
            return false
        }
        val copy: Any? = GDInstruction.copyValue(this.variables!!.get(owner, source))
        if (target is String) {
            val path: String? = target as String?
            this.variables!!.set(this.owner(path), path, copy)
            return true
        }
        if (target is MutableMap<*, *> && copy is MutableMap<*, *>) {
            val destination: MutableMap<Any?, Any?>? = target as MutableMap<Any?, Any?>?
            destination!!.clear()
            destination!!.putAll((copy as MutableMap<*, *>? as MutableMap<out Any?, out Any?>?)!!)
            return true
        }
        if (target is ArrayList<*> && copy is ArrayList<*>) {
            val destination_1: ArrayList<Any?>? = target as ArrayList<Any?>?
            destination_1!!.clear()
            destination_1!!.addAll((copy as ArrayList<*>? as MutableCollection<out Any?>?)!!)
            return true
        }
        if ((target!! as java.lang.Object).getClass() === (copy!! as java.lang.Object).getClass() && (target!! as java.lang.Object).getClass().isArray() && java.lang.reflect.Array.getLength(target) == java.lang.reflect.Array.getLength(copy)) {
            System.arraycopy(copy, 0, target, 0, java.lang.reflect.Array.getLength(copy))
            return true
        }
        return false
    }

    private fun adjusted(original: Double): Double {
        return this.adjusted(original, 2)
    }

    private fun adjusted(original: Double, operator: Int): Double {
        val delta: Double = this.n(operator + 1)
        when (this.p(operator)!!) {
            "+" -> {
                return original + delta
            }
            "-" -> {
                return original - delta
            }
            "*" -> {
                return original * delta
            }
            "/" -> {
                return if (delta == 0.0) original else original / delta
            }
            "=" -> {
                return delta
            }
            else -> {
                throw IllegalArgumentException("Audio operator " + this.p(operator))
            }
        }
        throw IllegalStateException()
    }

    private fun adjustAudioChannel(): Boolean {
        val index: Int = this.n(1).toInt()
        val channel: GDGlobals.Channel? = (if ("ModPlayingOffsetSoundChannel".equals(this.type) || "SetSoundChannelPitch".equals(this.type) || "SetSoundChannelVolume".equals(this.type)) this.game!!.soundChannels else this.game!!.musicChannels).get(index)
        if (channel == null) {
            return false
        }
        if ("ModPitchMusicChannel".equals(this.type) || "SetSoundChannelPitch".equals(this.type)) {
            GDGlobals.applyPitch(channel!!.player, this.adjusted(GDGlobals.pitch(channel)))
        } else if (this.type!!.startsWith("ModPlayingOffset")) {
            val position: Double = this.adjusted(channel!!.player.getMediaTime().toDouble() / 1000000.0)
            channel!!.player.setMediaTime((Math.max(0.0, position) * 1000000.0).toLong())
        } else {
            val music: GDGlobals.Channel? = channel
            val volume: Double = Math.max(0.0, Math.min(100.0, this.adjusted(music!!.volume.toDouble() + music!!.volumeFraction)))
            val rounded: Int = Math.round(volume).toInt()
            if (rounded != music!!.volume) {
                music!!.setVolume(rounded)
            }
            music!!.volume = rounded
            music!!.volumeFraction = volume - rounded.toDouble()
        }
        return true
    }

    private fun flag(current: Boolean): Boolean {
        return if ("Toggle".equals(this.p(1))) !current else java.lang.Boolean.parseBoolean(this.p(1))
    }

    private fun toggle(owner: Any?, path: String?) {
        this.variables!!.set(owner, path, !java.lang.Boolean.TRUE!!.equals(this.variables!!.get(owner, path)))
    }

    private fun matches(left: Double, op: Int): Boolean {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1))
    }

    private fun readStructure(destination: Any?, source: JSONObject?) {
        for (key in source!!.keysAsArray()) {
            val child: String = key!!.toString()
            val value: Any = source!!.get(child)
            if (value is JSONObject && this.variables!!.has(destination, child)) {
                val nested: Any? = this.variables!!.get(destination, child)
                if (!(nested is String) && !(nested is Number) && !(nested is Boolean)) {
                    this.readStructure(nested, value as JSONObject)
                    continue
                }
            }
            this.variables!!.set(destination, child, this.jsonValue(value))
        }
    }

    private fun jsonValue(item: Any?): Any? {
        if (item === JSONObject.NULL) {
            return ""
        }
        if (item is JSONObject) {
            val structure: HashMap<String?, Any?> = HashMap<String?, Any?>()
            this.readStructure(structure, item as JSONObject?)
            return structure
        }
        if (item is JSONArray) {
            val array: JSONArray? = item as JSONArray?
            val values: Array<Any?> = arrayOfNulls<Any>(array!!.length())
            var i: Int = 0
            while (i < array!!.length()) {
                values[i] = this.jsonValue(array!!.get(i))
                i++
            }
            return values
        }
        return item
    }

    private fun followGroup(): Boolean {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val layerName: String? = this.selection.get(0)!!.gdObject.gdLayerName
        var left: Double = java.lang.Double.POSITIVE_INFINITY
        var top: Double = java.lang.Double.POSITIVE_INFINITY
        var right: Double = java.lang.Double.NEGATIVE_INFINITY
        var bottom: Double = java.lang.Double.NEGATIVE_INFINITY
        for (layer in this.selection) {
            if (layer!!.isDestroyed()) {
                continue
            }
            val anyType: GDObject = layer!!.gdObject
            left = Math.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
            top = Math.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
            right = Math.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
            bottom = Math.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
        }
        if (!java.lang.Double.isFinite(left)) {
            return false
        }
        val width: Double = right - left + 2.0 * this.n(2)
        val height: Double = bottom - top + 2.0 * this.n(3)
        val wrapper: Boolean = this.type!!.equals("FollowObjectsWithCamera::FollowObjectsWithCamera")
        val maximum: Double = this.n(if (wrapper) 5 else 4)
        val speed: Double = this.n(if (wrapper) 8 else 5)
        val ratio: Double = if (speed > 0.0) speed else 0.05
        val screenWidth: Int = this.util!!.SceneWindowWidth()
        val screenHeight: Int = this.util!!.SceneWindowHeight()
        val targetZoom: Double = Math.min(if (maximum == 0.0) 1.0 else maximum, Math.min(screenWidth.toDouble() / Math.max(1.0, width), screenHeight.toDouble() / Math.max(1.0, height)))
        this.variables!!.set(this.scene, "__FollowObjects.CameraWidth", width)
        this.variables!!.set(this.scene, "__FollowObjects.CameraHeight", height)
        this.variables!!.set(this.scene, "__FollowObjects.CameraZoom", targetZoom)
        this.state!!.easeView(layerName, (left + right - screenWidth.toDouble()) / 2.0, (top + bottom - screenHeight.toDouble()) / 2.0, targetZoom, ratio)
        return true
    }

    private fun copyView(): Boolean {
        val source: String? = this.s(1)
        val destination: String? = this.s(3)
        val left: Int = if (this.copySetting(5)) this.state!!.cameraLeft(source) else this.state!!.cameraLeft(destination)
        val top: Int = if (this.copySetting(6)) this.state!!.cameraTop(source) else this.state!!.cameraTop(destination)
        this.state!!.centerWorldView(destination, left, top)
        if (this.copySetting(7)) {
            this.state!!.setCameraZoom(destination, this.state!!.cameraZoom(source))
        }
        if (this.copySetting(8)) {
            this.state!!.cameraAngles.put(destination, this.state!!.cameraAngles.getOrDefault(source, 0.0))
        }
        return true
    }

    private fun copySetting(index: Int): Boolean {
        val flag: String? = this.p(index)
        return flag!!.isEmpty() || "yes".equals(flag, ignoreCase = true) || "true".equals(flag, ignoreCase = true) || "oui".equals(flag, ignoreCase = true)
    }

    private fun travel(index: Int, picked: Array<GDGameLayer?>?): Boolean {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        this.selected = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                this.selected++
            }
            if (!(this.selected < this.selection.size)) {
                break
            }
            val actor: GDGameLayer? = this.selection.get(this.selected)
            if (index >= 0 && index != this.selected) {
                continue
            }
            if (picked!!.size > 0 && actor !== this.sourceLayerForTravel(picked)) {
                continue
            }
            if (this.state!!.paths.speed(actor) > 0.0 || this.state!!.paths.found(actor)) {
                continue
            }
            val minimum: Int = Math.abs(this.n(3)).toInt()
            val maximum: Int = Math.abs(this.n(4)).toInt()
            val distance: Int = this.util!!.RandomInRange(if (minimum == 0) 100 else minimum, if (maximum == 0) 200 else maximum)
            val spread: Int = (180.0 * (1.0 - this.n(6))).toInt()
            val direction: Double = Math.toRadians(this.n(5) + this.util!!.RandomInRange(-spread, spread).toDouble())
            this.state!!.paths.destination(actor, actor!!.getXP() + Math.round(distance.toDouble() * Math.cos(direction)).toInt(), actor!!.getYP() + Math.round(distance.toDouble() * Math.sin(direction)).toInt())
        }
        return true
    }

    private fun sourceLayerForTravel(picked: Array<GDGameLayer?>?): GDGameLayer? {
        for (layer in picked!!) {
            if (layer != null && this.selection.contains(layer)) {
                return layer
            }
        }
        return this.selection.get(this.selected)
    }

    private var sceneConditionArguments: Int = -1

    open fun withSceneCondition(node: GDNode?, count: Int): GDInstruction? {
        this.behaviorExpressions.put(this.type, node)
        this.sceneConditionArguments = count
        return this
    }

    private fun evaluateSceneCondition(index: Int, picked: Array<GDGameLayer?>?): Boolean {
        val node: GDNode? = this.behaviorExpressions.get(this.type)
        if (this.sceneConditionArguments == 0) {
            node!!.processExtensionParams(arrayOfNulls<Any>(1), IntArray(1), LongArray(1), FloatArray(1))
            return this.inverted != java.lang.Boolean.TRUE!!.equals(node!!.getReturnValue())
        }
        this.collect(this.p(1), this.selection)
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < this.selection.size)) {
                break
            }
            val layer: GDGameLayer? = this.selection.get(i)
            if (index >= 0 && index != i) {
                continue
            }
            if (picked!!.size > 0 && this.sourceLayer(this.selection) !== layer) {
                continue
            }
            node!!.processExtensionParams(arrayOf<Any?>("", layer), IntArray(2), LongArray(2), FloatArray(2))
            if (java.lang.Boolean.TRUE!!.equals(node!!.getReturnValue())) {
                return !this.inverted
            }
        }
        return this.inverted
    }

    open fun withSettingsClient(client: AbeClientInformationInterface?): GDInstruction? {
        this.state!!.dialogs.bind(client)
        return this
    }

    private var noticeDistance: Double = 0.0

    private var noticeSeconds: Double = 0.0

    open fun withFloatingLabel(distance: Double, seconds: Double): GDInstruction? {
        this.noticeDistance = distance
        this.noticeSeconds = seconds
        return this
    }

    private var directoryResult: String? = ""

    open fun afterDirectoryCreation(result: String?): GDInstruction? {
        this.directoryResult = result
        return this
    }

    private fun transition(start: Boolean): Boolean {
        this.collect(this.p(0), this.selection)
        var matched: Boolean = false
        for (layer in this.selection) {
            if (layer!!.isDestroyed()) {
                continue
            }
            if (!start) {
                matched = matched or (layer!!.transition.size != 0 && layer!!.transition[0]!!.ended())
            } else if (layer!!.transition.size == 0 || layer!!.transition[0]!!.ended()) {
                val color: String? = this.s(2)
                layer!!.transition = arrayOf<GDFlashTransition?>(GDFlashTransition(this.state, if (color!!.isEmpty()) 0 else GDRichText.rgb(color), this.n(3), this.s(4), this.s(5), if (this.p(6)!!.isEmpty()) 255 else this.n(6).toInt()))
                matched = true
            }
        }
        return this.inverted != matched
    }

    private fun dialogueBox(): Boolean {
        this.collect(this.p(0), this.selection)
        val operation: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
        val frame: Long = this.state!!.frameIndex()
        var matches: Boolean = false
        for (layer in this.selection) {
            val box: GDDialogueBox = layer!!.dialogueBox
            if (box === GDDialogueBox.EMPTY) {
                continue
            }
            box.input(this.state, layer)
            when (operation) {
                "IsOpen" -> {
                    matches = matches or box.isOpen()
                    continue
                }
                "IsTyping" -> {
                    matches = matches or box.typing()
                    continue
                }
                "IsWaitingForChoice" -> {
                    matches = matches or box.waiting()
                    continue
                }
                "WasFinished" -> {
                    matches = matches or box.finished(frame)
                    continue
                }
                "HasJustAdvanced" -> {
                    matches = matches or box.advanced(frame)
                    continue
                }
                "WasTypedCharacter" -> {
                    matches = matches or box.typed(frame)
                    continue
                }
                "WasChoicePicked" -> {
                    matches = matches or box.chose(frame)
                    continue
                }
                "IsChoicePicked" -> {
                    matches = matches or (box.chose(frame) && box.picked(frame)!!.equals(this.s(1)))
                    continue
                }
                "Open" -> {
                    box.open(this.state)
                }
                "Close" -> {
                    box.close(this.state)
                }
                "Clear" -> {
                    box.clear()
                }
                "SkipTyping" -> {
                    box.skip()
                }
                "Advance" -> {
                    box.advance(this.state)
                }
                "AddLine", "ShowLine" -> {
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), operation.equals("ShowLine"))
                }
                "AddChoice" -> {
                    box.addChoice(this.s(1), this.s(2))
                }
                "SetTypingSpeed" -> {
                    box.setSpeed(this.n(1))
                }
                "SetShouldPauseGame" -> {
                    box.setPause(this.state, "yes".equals(this.p(1), ignoreCase = true) || java.lang.Boolean.parseBoolean(this.p(1)))
                }
                "SetShouldShowPortrait" -> {
                    box.setPortrait("yes".equals(this.p(1), ignoreCase = true) || java.lang.Boolean.parseBoolean(this.p(1)))
                }
                else -> {
                    return false
                }
            }
            matches = true
        }
        return this.inverted != matches
    }

    private var testerControls: Array<Array<String?>?>? = GDInstruction.NO_TESTER_CONTROLS

    private var testerWidth: Int = 0

    private var testerHeight: Int = 0

    private var testerSceneWidth: Int = 0

    private var testerSceneHeight: Int = 0

    open fun withGamepadTester(controls: Array<Array<String?>?>?, width: Int, height: Int, sceneWidth: Int, sceneHeight: Int): GDInstruction? {
        this.testerControls = controls
        this.testerWidth = width
        this.testerHeight = height
        this.testerSceneWidth = sceneWidth
        this.testerSceneHeight = sceneHeight
        return this
    }

    private fun weaponHud(): Boolean {
        this.collect(this.p(0), this.selection)
        val operation: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
        var matched: Boolean = false
        for (layer in this.selection) {
            val hud: GDWeaponHud = layer!!.weaponHud
            if (hud === GDWeaponHud.EMPTY) {
                continue
            }
            when (operation) {
                "WasWeaponChanged" -> {
                    matched = matched or hud.changed(this.state, layer)
                    continue
                }
                "SetSlot" -> {
                    hud.setSlot(this.n(1).toInt(), this.s(3), this.n(5).toInt(), this.n(6).toInt(), this.n(7).toInt(), "yes".equals(this.p(8)) || java.lang.Boolean.parseBoolean(this.p(8)))
                }
                "SelectSlot" -> {
                    hud.select(this.n(1).toInt(), this.state!!.frameIndex())
                }
                "SetAmmo" -> {
                    hud.ammo(this.n(1).toInt(), this.n(2).toInt(), this.n(3).toInt())
                }
                "SetReloadTimeLeft" -> {
                    hud.reload(this.n(1), this.n(2))
                }
                "TriggerFireFlash", "TriggerEmptyFlash" -> {
                    hud.flash(System.currentTimeMillis(), operation.equals("TriggerEmptyFlash"))
                }
                else -> {
                    return false
                }
            }
            matched = true
        }
        return this.inverted != matched
    }

    private fun upgradePicker(): Boolean {
        this.collect(this.p(0), this.selection)
        val operation: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
        val frame: Long = this.state!!.frameIndex()
        var matches: Boolean = false
        for (layer in this.selection) {
            val picker: GDUpgradePicker = layer!!.upgradePicker
            if (picker === GDUpgradePicker.EMPTY) {
                continue
            }
            picker.input(this.state, layer)
            when (operation) {
                "IsOpen" -> {
                    matches = matches or picker.isOpen()
                    continue
                }
                "WasCardPicked" -> {
                    matches = matches or picker.wasPicked(frame)
                    continue
                }
                "IsCardPicked" -> {
                    matches = matches or picker.picked(frame, this.s(1))
                    continue
                }
                "WasRerolled" -> {
                    matches = matches or picker.rerolled(frame)
                    continue
                }
                "Clear" -> {
                    picker.clear()
                }
                "AddCard" -> {
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7))
                }
                "SetTitle" -> {
                    picker.title = this.s(1)
                }
                "SetSubtitle" -> {
                    picker.subtitle = this.s(1)
                }
                "SetRerollText" -> {
                    picker.rerollText = this.s(1)
                }
                "SetRerollCount" -> {
                    picker.rerolls = Math.max(0, this.n(1).toInt())
                }
                "Open" -> {
                    picker.open(this.state)
                }
                "Close" -> {
                    picker.close(this.state)
                }
                else -> {
                    return false
                }
            }
            matches = true
        }
        return this.inverted != matches
    }

    private fun inventory(): Boolean {
        this.collect(this.p(0), this.selection)
        val op: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
        var matched: Boolean = false
        for (layer in this.selection) {
            val shop: GDShopDialog = layer!!.shop
            if (shop === GDShopDialog.EMPTY) {
                continue
            }
            shop.input(this.state, layer)
            when (op) {
                "IsOpen" -> {
                    matched = matched or layer!!.isVisible()
                    continue
                }
                "IsItemBought" -> {
                    matched = matched or !shop.bought()!!.isEmpty()
                    continue
                }
                "WasItemBought" -> {
                    matched = matched or shop.bought()!!.equals(this.s(1))
                    continue
                }
                "IsPurchaseFailed" -> {
                    matched = matched or !shop.failure()!!.isEmpty()
                    continue
                }
                "WasClosed" -> {
                    matched = matched or shop.closed(this.state!!.frameIndex())
                    continue
                }
                "IsItemLocked" -> {
                    matched = matched or (shop.known(this.s(1)) && shop.item(this.s(1))!!.locked)
                    continue
                }
                "Open" -> {
                    shop.open(layer, this.state!!.frameIndex())
                }
                "Amount" -> {
                    matched = matched or this.matches(shop.amount().toDouble(), 1)
                    continue
                }
                "SetAmount" -> {
                    shop.amount(this.adjusted(shop.amount().toDouble(), 1).toInt())
                }
                "SetAmountInstantly" -> {
                    shop.amount(this.n(1).toInt())
                }
                "SetMoney" -> {
                    shop.money(this.s(1), this.n(2).toInt())
                }
                "AddItem" -> {
                    shop.add(this.s(1), this.s(2), this.s(3), this.n(4).toInt(), this.s(5), this.s(6))
                }
                "AddItemsFromVariable" -> {
                    val source: String? = this.p(1)
                    val values: Any? = this.variables!!.get(this.owner(source), source)
                    var i: Int = 0
                    while (this.variables!!.has(values, java.lang.Integer.toString(i))) {
                        val row: Any? = this.variables!!.get(values, java.lang.Integer.toString(i))
                        shop.add(this.variables!!.get(row, "Id")!!.toString(), this.variables!!.get(row, "Title")!!.toString(), this.variables!!.get(row, "Description")!!.toString(), this.numericVariable(row, "Price").toInt(), this.variables!!.get(row, "Icon")!!.toString(), this.variables!!.get(row, "Category")!!.toString())
                        i++
                    }
                }
                "SaveToVariable", "LoadFromVariable" -> {
                    val path: String = this.p(1) + ".ShopInventory"
                    if ("SaveToVariable".equals(op)) {
                        this.variables!!.set(this.owner(path), path, shop.save())
                    } else if (this.variables!!.has(this.owner(path), path)) {
                        shop.load(this.variables!!.get(this.owner(path), path)!!.toString())
                    }
                }
                else -> {
                    val id: String? = this.s(1)
                    if (!shop.known(id)) {
                        continue
                    }
                    val item: GDShopDialog.Item? = shop.item(id)
                    when (op) {
                        "SetItemMaxLevel" -> {
                            item!!.max = Math.max(0, this.n(2).toInt())
                        }
                        "SetItemLevel" -> {
                            item!!.level = Math.max(0, this.n(2).toInt())
                        }
                        "SetItemPriceMultiplier" -> {
                            item!!.multiplier = Math.max(0.0, this.n(2))
                        }
                        "SetItemCurrency" -> {
                            item!!.currency = this.s(2)
                        }
                        "SetItemCanBeEquipped" -> {
                            item!!.equip = "yes".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2))
                        }
                        "EquipItem" -> {
                            shop.equip(item)
                        }
                        "LockItem" -> {
                            item!!.locked = "yes".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2))
                            item!!.lockReason = this.s(3)
                        }
                        else -> {
                            return false
                        }
                    }
                }
            }
            matched = true
        }
        return this.inverted != matched
    }

    private fun dialog(): Boolean {
        if (this.type!!.equals("SettingsDialog::IsToggleOn")) {
            return this.inverted != this.state!!.dialogs.number(this.s(1)) >= 0.5
        }
        if (this.type!!.equals("SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare(this.state!!.dialogs.label(this.s(3))!!.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
        }
        this.collect(this.p(0), this.selection)
        val operation: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
        var matched: Boolean = false
        for (layer in this.selection) {
            val dialog: GDSettingsDialog = layer!!.dialog
            if (dialog === GDSettingsDialog.EMPTY) {
                continue
            }
            dialog.input(this.state, layer)
            when (operation) {
                "AddSlider" -> {
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8))
                }
                "AddChoice" -> {
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), this.n(4).toInt(), this.s(5))
                }
                "AddToggle" -> {
                    dialog.toggle(this.state, this.s(1), this.s(2), "yes".equals(this.p(3), ignoreCase = true) || java.lang.Boolean.parseBoolean(this.p(3)), this.s(4))
                }
                "SetDescription" -> {
                    dialog.describe(this.s(1), this.s(2))
                }
                "Open" -> {
                    dialog.open(this.state, layer)
                }
                "IsOpen" -> {
                    matched = matched or layer!!.isVisible()
                    continue
                }
                "WasClosed" -> {
                    matched = matched or dialog.wasClosed(this.state!!.frameIndex())
                    continue
                }
                "WasAnySettingChanged" -> {
                    matched = matched or dialog.changed(this.state!!.frameIndex())
                    continue
                }
                "IsSelectionMoved" -> {
                    matched = matched or dialog.moved(this.state!!.frameIndex())
                    continue
                }
                "IsButtonClicked" -> {
                    matched = matched or dialog.clicked(this.s(1))
                    continue
                }
                else -> {
                    return false
                }
            }
            matched = true
        }
        return this.inverted != matched
    }

    private var absorptionSource: Int = -1

    private var absorptionTarget: Int = -1

    open fun withAbsorptionSlots(source: Int, target: Int): GDInstruction? {
        this.absorptionSource = source
        this.absorptionTarget = target
        return this
    }

    private fun execute(index: Int, picked: Array<GDGameLayer?>?): Boolean {
        this.context = picked
        this.selection.clear()
        this.selected = 0
        if (!this.directoryResult!!.isEmpty() && !GDDirectories.OK.equals(this.variables!!.get(this.scene, this.directoryResult))) {
            return false
        }
        if (this.type!!.equals("Absorbus::PlaceImage") || this.type!!.equals("Absorbus::RemoveWithImage") || this.type!!.equals("Absorbus::Absorb") || this.type!!.equals("Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget)
        }
        if (this.type!!.startsWith("JointConnector::")) {
            return GDJointConnector.execute(this, this.type, picked, index)
        }
        if (this.type!!.equals("DungeonGenerator::GenerateDungeonRooms") || this.type!!.equals("DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, this.type!!.endsWith("Cave"), this.namedObjects, this.dungeonImages)
        }
        if (this.type!!.equals("DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection)
            return this.inverted != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection)!!.gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0)
        }
        if (this.type!!.startsWith("DialogueTree::")) {
            return this.inverted != this.state!!.dialogue.execute(this, this.type!!.substring("DialogueTree::".length), this.state!!.frameIndex())
        }
        if (this.type!!.startsWith("BoidsMovement::BoidsMovement::")) {
            val operation: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
            if ("MoveToObject".equals(operation)) {
                this.collect(this.p(2), this.selection)
                if (this.selection.isEmpty()) {
                    return false
                }
                val target: GDGameLayer? = this.selection.get(0)
                this.collect(this.p(0), this.selection)
                val weight: Double = this.n(3)
                for (bird in this.selection) {
                    this.state!!.flock.seek(bird, target, weight)
                }
            } else if ("MoveToPosition".equals(operation)) {
                val x: Double = this.n(2)
                val y: Double = this.n(3)
                val weight_1: Double = this.n(4)
                this.collect(this.p(0), this.selection)
                for (bird_1 in this.selection) {
                    this.state!!.flock.seek(bird_1, x, y, weight_1)
                }
            } else if ("AvoidObject".equals(operation)) {
                val radius: Double = this.n(3)
                val weight_2: Double = this.n(4)
                val obstacles: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), obstacles)
                this.collect(this.p(0), this.selection)
                for (bird_2 in this.selection) {
                    for (obstacle in obstacles) {
                        if (bird_2 !== obstacle) {
                            this.state!!.flock.avoid(bird_2, obstacle!!.gdObject.CenterX().toDouble(), obstacle!!.gdObject.CenterY().toDouble(), radius, weight_2)
                        }
                    }
                }
            } else if (operation.startsWith("Set")) {
                this.collect(this.p(0), this.selection)
                val key: String = operation.substring(3)
                val value: Double = this.n(2)
                for (bird_3 in this.selection) {
                    this.state!!.flock.set(bird_3, key, value)
                }
            }
            return true
        }
        if (this.type!!.equals("GameOverDialog::GameOverDialog::SetScore") || this.type!!.equals("GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection)
            var accepted: Boolean = false
            for (dialogLayer in this.selection) {
                val gameOver: GDGameOverDialog = dialogLayer!!.gameOverDialog
                if (gameOver === GDGameOverDialog.EMPTY) {
                    continue
                }
                if (this.type!!.endsWith("::SetScore")) {
                    gameOver.setScore(this.n(1).toInt())
                    accepted = true
                } else {
                    accepted = accepted or gameOver.retryClicked(this.state, dialogLayer)
                }
            }
            return this.inverted != accepted
        }
        if (this.state!!.quests.enabled && (this.type!!.startsWith("InventoryUI::") || this.type!!.startsWith("Objectives::") || this.type!!.startsWith("ObjectiveMarker::") || this.type!!.startsWith("PauseMenu::PauseDialog::") || this.type!!.equals("Inventories::SetItemCount") || this.type!!.equals("Inventories::SetIsItemEquipped") || this.type!!.equals("Inventories::RemoveItem"))) {
            return this.inverted != this.state!!.quests.process(this, this.type)
        }
        if (this.type!!.startsWith("CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection)
            val operation_1: String = this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2)
            var matched: Boolean = false
            for (layer in this.selection) {
                if (layer!!.characterSelector !== GDCharacterSelector.EMPTY) {
                    matched = matched or layer!!.characterSelector.process(this, layer, operation_1)
                }
            }
            return this.inverted != matched
        }
        if (this.type!!.startsWith("WeaponHUD::WeaponHUD::")) {
            return this.weaponHud()
        }
        if (this.type!!.startsWith("UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker()
        }
        if (this.type!!.startsWith("DialogueBox::DialogueBox::")) {
            return this.dialogueBox()
        }
        if (this.type!!.equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true)
        }
        if (this.type!!.equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false)
        }
        if (this.type!!.startsWith("Shop::ShopDialog::") || this.type!!.startsWith("Shop::CurrencyCounter::")) {
            return this.inventory()
        }
        if (this.type!!.equals("FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection)
            if (this.selection.isEmpty()) {
                return false
            }
            val label: GDGameLayer? = this.selection.get(this.selection.size - 1)
            label!!.floatingLabel = this.s(2)
            this.state!!.tweens.start(label, "Notice", false, label!!.getYP().toDouble() - this.noticeDistance, "easeOutQuad", this.state!!.sceneTime(), (1000.0 * this.noticeSeconds).toLong(), true)
            return true
        }
        if (this.type!!.startsWith("SettingsDialog::") || this.type!!.startsWith("PauseMenu::PauseDialog::")) {
            return this.dialog()
        }
        if (this.type!!.startsWith("TitleMenu::TitleMenu::")) {
            val name: String? = this.p(0)
            this.collect(name, this.selection)
            val check: Boolean = this.type!!.endsWith("::WasAnyButtonClicked")
            var clicked: Boolean = false
            for (layer_1 in this.selection) {
                val menu: GDTitleMenu = layer_1!!.titleMenu
                if (menu === GDTitleMenu.EMPTY) {
                    continue
                }
                if (check && menu.input(this.state, layer_1)) {
                    this.state!!.titleClicks.put(name, menu.clicked())
                    clicked = true
                } else if (this.type!!.endsWith("::SetButtonEnabled")) {
                    menu.enable(this.s(1), "yes".equals(this.p(2), ignoreCase = true) || "true".equals(this.p(2), ignoreCase = true))
                } else if (this.type!!.endsWith("::ShowMenu") || this.type!!.endsWith("::HideMenu")) {
                    menu.show(layer_1, this.type!!.endsWith("::ShowMenu"))
                }
            }
            if (check && !clicked) {
                this.state!!.titleClicks.remove(name)
            }
            return !check || this.inverted != clicked
        }
        if (this.choiceBounds!!.size > 0) {
            this.collect(this.choiceName, this.selection)
            for (choice in this.selection) {
                if (this.state!!.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted
                }
            }
            return this.inverted
        }
        if ("RTSUnitSelection::IsSelected".equals(this.type) || "RTSUnitSelection::IsPreSelected".equals(this.type)) {
            this.collect(this.p(1), this.selection)
            val pending: Boolean = this.type!!.endsWith("::IsPreSelected")
            for (unit in picked!!) {
                if (unit != null && this.selection.contains(unit)) {
                    return this.inverted != this.state!!.unitSelection.contains(unit, pending)
                }
            }
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < this.selection.size)) {
                    break
                }
                val candidate: GDGameLayer? = this.selection.get(i)
                if (index >= 0 && i != index) {
                    continue
                }
                if (this.inverted != this.state!!.unitSelection.contains(candidate, pending)) {
                    return true
                }
            }
            return false
        }
        if (this.type!!.equals("TileMapTools::TileIdAtObject")) {
            return this.gridCell()
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked)
        }
        val name_1: String? = this.p(0)
        val entry: Int = when (this.type!!) { "ObjectSlicer::SliceObjectIntoPieces" -> 0; "CreateByName" -> 1; "TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject" -> 2; "RTSUnitSelection::RTSUnitSelection" -> 3; "RoomBasedCameraMovement::ActiveRoomChanged" -> 4; "RoomBasedCameraMovement::IsCameraMoving" -> 5; "RoomBasedCameraMovement::IsCameraZooming" -> 6; "RoomBasedCameraMovement::MoveCameraToActiveRoom" -> 7; "Noise::Create" -> 8; "Noise::SetSeed" -> 9; "Noise::SetFrequency" -> 10; "Noise::SetOctaves" -> 11; "Noise::SetPersistence" -> 12; "Noise::SetLacunarity" -> 13; "Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint" -> 14; "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" -> 15; "RectangularFloodFill::RectangularFloodFill" -> 16; "ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" -> 17; "SpriteMasking::Mask" -> 18; "SpriteMasking::MaskWithShapePainter" -> 19; "CurvedMovement::CreatePathFromSvg" -> 20; "CurvedMovement::ScalePath" -> 21; "SetSceneVariableAsBoolean" -> 22; "SceneVariableAsBoolean" -> 23; "ToggleSceneVariableAsBoolean" -> 24; "ToggleGlobalVariableAsBoolean" -> 25; "PushNumber", "SceneVariablePushNumber" -> 26; "GlobalVariablePushString", "PushString" -> 27; "ArrayTools::AppendAll" -> 28; "ArrayTools::ObjectShuffle" -> 29; "ArrayTools::Shuffle", "ArrayTools::Sort" -> 30; "VariableClearChildren", "ClearVariableChildren" -> 31; "SceneVariableRemoveAt", "GlobalVariableRemoveAt" -> 32; "SceneVariableChildCount" -> 33; "RemoveVariableAt" -> 34; "VariableRemoveChild" -> 35; "VariableChildExists2" -> 36; "VariableChildCount" -> 37; "CompareArgumentAsNumber" -> 38; "CopyVariableToArgument", "CopyVariableToArgument2" -> 39; "CopyArgumentToVariable2" -> 40; "SendAsyncRequest" -> 41; "UnloadFile" -> 42; "SpatialSound::SetSoundPosition" -> 43; "SpatialSound::SetListenerPosition" -> 44; "GlobalVariableAsBoolean" -> 45; "SetGlobalVariableAsBoolean" -> 46; "GlobalVolume" -> 47; "Toolbar::SelectedTool" -> 48; "Toolbar::SetTool" -> 49; "Toolbar::UpdateToolSelection" -> 50; "SetGlobalVolume", "ModGlobalVolume" -> 51; "SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel" -> 52; "SoundChannelPlayingOffset", "MusicChannelPlayingOffset" -> 53; "SoundChannelPitch" -> 54; "StopSoundChannel" -> 55; "StopMusicChannel" -> 56; "UnloadAllAudio" -> 57; "MusicPlaying" -> 58; "MusicPaused" -> 59; "SoundChannelVolume" -> 60; "MusicChannelVolume", "MusicCanalVolume" -> 61; "FileSystem::MakeDirectory", "FileSystem.MakeDirectory" -> 62; "Screenshot::TakeScreenshot" -> 63; "ShowLayer", "HideLayer" -> 64; "LayerVisible" -> 65; "SetWindowTitle" -> 66; "SetAdaptGameResolutionAtRuntime" -> 67; "SetGameResolutionResizeMode" -> 68; "HideCursor", "CacheSouris" -> 69; "ShowCursor", "MontreSouris" -> 70; "IsMouseInsideCanvas" -> 71; "CameraBorderLeft" -> 72; "CameraBorderTop" -> 73; "CameraBorderRight" -> 74; "CameraBorderBottom" -> 75; "CameraAngle" -> 76; "SetCameraAngle", "RotateCamera" -> 77; "SetGameResolutionSize" -> 78; "FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" -> 79; "CopyCameraSettings::CopyCameraSettings" -> 80; "TravelToRandomPositions::TravelToRandomPositions" -> 81; "Tween::TweenSceneVariableNumber3" -> 82; "Tween::TweenCameraPosition" -> 83; "ZoomCamera" -> 84; "SetCameraCenterX" -> 85; "SetCameraCenterY" -> 86; "ClampCamera" -> 87; "DragCameraWithPointer::DragCameraWithPointer" -> 88; "PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume" -> 89; "MouseX", "CursorX" -> 90; "MouseY", "SourisY" -> 91; "SoundPaused" -> 92; "SoundStopped" -> 93; "SoundPlaying" -> 94; "VarScene" -> 95; "NumberVariable" -> 96; "StringVariable" -> 97; "SetStringVariable" -> 98; "JSONToVariableStructure2", "JSONToGlobalVariableStructure" -> 99; "ModVarGlobalTxt" -> 100; "ModVarGlobal" -> 101; "ModVarSceneTxt" -> 102; "ModVarScene" -> 103; "SetNumberVariable" -> 104; "PinchGesture::IsPinching" -> 105; "TouchX", "TouchY" -> 106; "HasTouchEnded" -> 107; "SystemInfo::HasTouchScreen" -> 108; "SystemInfo::IsPreview" -> 109; "AnyKeyReleased" -> 110; "VoiceRecognition::StartListening" -> 111; "VoiceRecognition::OnSuccess" -> 112; "VoiceRecognition::OnError" -> 113; "Gamepads::C_Any_Button_pressed" -> 114; "Gamepads::C_Button_released" -> 115; "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle" -> 116; "Gamepads::StickForce" -> 117; "Gamepads::IsButtonJustPressed" -> 118; "Gamepads::C_any_button_released" -> 119; "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" -> 120; "Player::IsSteppingOnFloor" -> 121; "MousePointerLock::RequestPointerLock" -> 122; "MousePointerLock::ExitPointerLock" -> 123; "MousePointerLock::isPointerActuallyLocked" -> 124; "MousePointerLock::isPointerLockUnavailable" -> 125; "MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock" -> 126; "MousePointerLock::IsMoving" -> 127; "MousePointerLock::MovementX", "MousePointerLock::MovementY" -> 128; "MousePointerLock::TouchSpeedFactor" -> 129; "MousePointerLock::SetMovementX" -> 130; "MousePointerLock::SetMovementY" -> 131; "MousePointerLock::SetTouchSpeedFactor" -> 132; "CursorMovement::CursorIsMoving" -> 133; "CursorMovement::CursorStayStill" -> 134; "Gamepads::C_Controller_X_is_connected" -> 135; "Gamepads::C_Controller_type" -> 136; "Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way" -> 137; "Gamepads::C_Button_pressed" -> 138; "SpriteMultitouchJoystick::IsButtonPressed" -> 139; "BackButton::onBackButtonPressed" -> 140; "KeyFromTextPressed", "KeyPressed" -> 141; "DeviceVibration::StartVibration" -> 142; "DeviceVibration::StartVibrationPattern" -> 143; "SaveState::SetVariableSaveConfiguration" -> 144; "SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed" -> 145; "SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad" -> 146; "DeviceSensors::ActivateOrientationListener" -> 147; "DeviceSensors::DeactivateOrientationListener" -> 148; "DeviceSensors::OrientationSensorActive" -> 149; "DeviceVibration::StopVibration" -> 150; "ResetTimer" -> 151; "NoCollisionPoint", "AnyCollisionPoint" -> 152; "NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny" -> 153; "NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" -> 154; "MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed" -> 155; "SwipeGesture::EnableSwipeDetection" -> 156; "SwipeGesture::SetLayer" -> 157; "SwipeGesture::DrawSwipe" -> 158; "SwipeGesture::IsSwipeInProgress" -> 159; "SwipeGesture::HasSwipeJustEnded" -> 160; "SwipeGesture::SwipeDirection_4way" -> 161; "SwipeGesture::Distance", "SwipeGesture::Duration" -> 162; "AnyKeyPressed" -> 163; "NbObjet" -> 164; "KeyReleased" -> 165; "MouseButtonReleased" -> 166; "Physics2::GravityY" -> 167; "Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled" -> 168; "Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed" -> 169; "Physics2::Gravity" -> 170; "Physics2::TimeScale" -> 171; "Physics2::JointReactionForce" -> 172; "Physics2::MouseJointTarget" -> 173; "Physics2::Remove joint" -> 174; "HasAnyTouchOrMouseStarted", "HasAnyTouchStarted" -> 175; "KeyFromTextJustPressed" -> 176; "SetBooleanVariable" -> 177; "BooleanVariable" -> 178; "VarGlobalTxt" -> 179; "BuiltinCommonInstructions::CompareStrings" -> 180; "TimerPaused" -> 181; "PauseTimer" -> 182; "UnPauseTimer" -> 183; "RepeatEveryXSeconds::Repeat" -> 184; "Timer" -> 185; "KeyFromTextReleased" -> 186; "CompareTimer" -> 187; "Inventories::HasItem" -> 188; "Inventories::AddItem", "Inventories::RemoveItem" -> 189; "Sticker::IsStuck", "Sticker::Sticker::IsStuck" -> 190; "Distance" -> 191; "LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving" -> 192; "LinkTools::CanReach" -> 193; "LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength" -> 194; "Isometry::SnapObjectToIsometricVirtualGrid" -> 195; "LinkTools::LinkIsometricRectangularNeighbors" -> 196; "MinesweeperFunctions::CalculateGridNeighbors" -> 197; "LinkTools::LinkHexagonalNeighbors" -> 198; "LinkedObjects::PickObjectsLinkedTo" -> 199; "LinkedObjects::RemoveLinkBetween" -> 200; "LinkedObjects::RemoveAllLinksOf" -> 201; "RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject" -> 202; "LinkedObjects::LinkObjects" -> 203; "CharacterMovement::ChooseAnimationDirection" -> 204; "PickRandomInstance", "AjoutHasard" -> 205; "ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween" -> 206; "SnapToGrid::SnapObjectToVirtualGrid" -> 207; "AjoutObjConcern", "PickAllInstances" -> 208; "Raycaster3D::RaycastFromCameraCenter" -> 209; "SceneInstancesCount" -> 210; "BuiltinCommonInstructions::CompareNumbers", "Egal" -> 211; "RenderToSprite::RenderObject" -> 212; "AllBinaryProject::Show" -> 213; "RenderToSprite::RenderScene" -> 214; "FixCamera" -> 215; "CentreCamera", "CenterCameraOnObject" -> 216; "SceneJustResumed" -> 217; "WithThreeJS::Rotate3DCameraLikeHead" -> 218; "ChangeTimeScale" -> 219; "ChangeLayerTimeScale" -> 220; "TimeScale" -> 221; "CameraCenterX" -> 222; "CameraCenterY" -> 223; "LayerTimeScale" -> 224; else -> 225 }
        do {
            if (entry <= 0) {
                return this.sliceObjects(picked)
            }
            if (entry <= 1) {
                val requested: String? = this.s(2)
                if (!this.namedObjects.containsKey(requested)) {
                    return false
                }
                val created: GDGameLayer? = this.namedObjects.get(requested)!!.create(this.state, this.n(3).toInt(), this.n(4).toInt(), this.s(5))
                this.pick(picked, created)
                return true
            }
            if (entry <= 2) {
                return this.gridCell()
            }
            if (entry <= 3) {
                if (this.selectionBoxes!!.size == 0) {
                    return false
                }
                val boxes: GDExtensionObjectList? = this.selectionBoxes!![0]
                if (boxes!!.instances!!.size() == 0) {
                    boxes!!.create(this.state, 0, 0, this.s(3))
                }
                val painter: GDGameLayer = boxes!!.instances!!.get(0) as GDGameLayer
                painter.gdObject.zOrder = this.n(4).toInt()
                painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                this.state!!.updateDepth(painter)
                this.collect(this.p(1), this.selection)
                this.state!!.unitSelection.update(this.state, this.selection, painter, this.util!!.MouseX(), this.util!!.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor)
                return true
            }
            if (entry <= 4) {
                return this.inverted != this.state!!.roomCamera.changed
            }
            if (entry <= 5) {
                return this.inverted != this.state!!.roomCamera.moving
            }
            if (entry <= 6) {
                return this.inverted != this.state!!.roomCamera.zooming
            }
            if (entry <= 7) {
                this.collect(this.p(1), this.selection)
                val triggers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), triggers)
                if (triggers.isEmpty()) {
                    return false
                }
                this.state!!.roomCamera.follow(this.state, this.selection, triggers.get(0)!!.gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util!!.SceneWindowWidth(), this.util!!.SceneWindowHeight())
                return true
            }
            if (entry <= 8) {
                this.state!!.noiseFrequencies.putIfAbsent(this.s(1), 1.0)
                return true
            }
            if (entry <= 9) {
                this.state!!.noise.setSeed(this.n(1).toInt())
                return true
            }
            if (entry <= 10) {
                this.state!!.noiseFrequencies.put(this.s(2), this.n(1))
                return true
            }
            if (entry <= 11) {
                this.state!!.noiseOctaves.put(this.s(2), Math.max(1, this.n(1).toInt()))
                return true
            }
            if (entry <= 12) {
                this.state!!.noisePersistence.put(this.s(2), this.n(1))
                return true
            }
            if (entry <= 13) {
                this.state!!.noiseLacunarity.put(this.s(2), this.n(1))
                return true
            }
            if (entry <= 14) {
                this.collect(this.p(1), this.selection)
                val save: Boolean = this.type!!.endsWith("::SaveCheckpoint")
                val exists: Boolean = this.type!!.endsWith("::CheckpointExist")
                if (this.selection.isEmpty()) {
                    return exists && this.inverted
                }
                val key_1: String? = this.s(if (save) 4 else if (exists) 2 else 3)
                val horizontal: String = "__Checkpoints.Position.X" + key_1
                val vertical: String = "__Checkpoints.Position.Y" + key_1
                if (save) {
                    val x_1: Double = this.n(2)
                    val y_1: Double = this.n(3)
                    var selectedOwner: Boolean = false
                    for (candidate_1 in this.context!!) {
                        if (this.selection.contains(candidate_1)) {
                            selectedOwner = true
                            break
                        }
                    }
                    for (owner in this.selection) {
                        if (selectedOwner && owner !== this.sourceLayer(this.selection)) {
                            continue
                        }
                        this.variables!!.set(owner!!.gdObject, horizontal, x_1)
                        this.variables!!.set(owner!!.gdObject, vertical, y_1)
                    }
                    return true
                }
                val owner_1: GDObject = this.sourceLayer(this.selection)!!.gdObject
                val present: Boolean = this.variables!!.has(owner_1, horizontal) && this.variables!!.has(owner_1, vertical)
                if (exists) {
                    return this.inverted != present
                }
                if (!present && ("yes".equals(this.p(4), ignoreCase = true) || "true".equals(this.p(4), ignoreCase = true))) {
                    return true
                }
                val x_2: Int = if (present) this.numericVariable(owner_1, horizontal).toInt() else 0
                val y_2: Int = if (present) this.numericVariable(owner_1, vertical).toInt() else 0
                val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), targets)
                for (target_1 in targets) {
                    target_1!!.setPosition(x_2, y_2, target_1!!.getZP())
                    target_1!!.updateGDObject(0L)
                }
                return true
            }
            if (entry <= 15) {
                val copies: GDExtensionObjectList? = this.namedObjects.get(this.p(1))
                if (copies == null) {
                    return false
                }
                copies!!.createGrid(this.state, this.n(2).toInt(), this.n(3).toInt(), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), this.n(10).toInt())
                return true
            }
            if (entry <= 16) {
                if (this.floodTiles!!.size == 0) {
                    return false
                }
                this.collect(this.p(1), this.selection)
                for (rectangle in this.selection) {
                    this.floodTiles!![0]!!.fill(this.state, rectangle!!.gdObject, this.n(3), this.n(4), this.s(5), this.n(6).toInt())
                }
                return true
            }
            if (entry <= 17) {
                this.collect(name_1, this.selection)
                if (this.selection.isEmpty() || this.bubble === GDChatBubble.NONE) {
                    return false
                }
                this.bubble!!.update(this.n(2).toInt(), this.n(3).toInt(), this.bubbleString(0), this.bubbleString(1))
                return true
            }
            if (entry <= 18) {
                val masks: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), masks)
                if (masks.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)
                for (masked in this.selection) {
                    masked!!.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY)
                }
                return !this.selection.isEmpty()
            }
            if (entry <= 19) {
                val painters: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), painters)
                if (painters.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)
                for (masked_1 in this.selection) {
                    masked_1!!.fieldMask = painters.get(0)!!.field
                }
                return !this.selection.isEmpty()
            }
            if (entry <= 20) {
                this.state!!.curves.create(this.s(1), this.s(2))
                return true
            }
            if (entry <= 21) {
                this.state!!.curves.scale(this.s(1), this.n(2), this.n(3))
                return true
            }
            if (entry <= 22) {
                val beforeFlag: Any? = if (this.variables!!.has(this.scene, name_1)) this.variables!!.get(this.scene, name_1) else null
                val sceneFlag: Boolean = this.flag(if (beforeFlag is Number) (beforeFlag as Number?)!!.toDouble() != 0.0 else java.lang.Boolean.TRUE!!.equals(beforeFlag))
                if (beforeFlag is Number) {
                    this.variables!!.set(this.scene, name_1, if (sceneFlag) 1 else 0)
                } else {
                    this.variables!!.set(this.scene, name_1, sceneFlag)
                }
                return true
            }
            if (entry <= 23) {
                val flagValue: Any? = this.variables!!.get(this.scene, name_1)
                val actualFlag: Boolean = if (flagValue is Number) (flagValue as Number?)!!.toDouble() != 0.0 else java.lang.Boolean.TRUE!!.equals(flagValue)
                return this.inverted != (actualFlag == java.lang.Boolean.parseBoolean(this.p(1)))
            }
            if (entry <= 24) {
                this.toggle(this.scene, name_1)
                return true
            }
            if (entry <= 25) {
                this.toggle(this.game, name_1)
                return true
            }
            if (entry <= 26) {
                this.variables!!.resize(if (this.type!!.equals("PushNumber")) this.owner(name_1) else this.scene, name_1, 0, this.n(1), true)
                return true
            }
            if (entry <= 27) {
                this.variables!!.pushString(if (this.type!!.equals("GlobalVariablePushString")) this.game else this.owner(name_1), name_1, this.s(1))
                return true
            }
            if (entry <= 28) {
                this.variables!!.appendAll(this.scene, this.p(1), this.p(2))
                return true
            }
            if (entry <= 29) {
                this.collect(this.p(1), this.selection)
                for (targetLayer in this.selection) {
                    this.variables!!.reorder(targetLayer!!.gdObject, this.p(2), true)
                }
                return true
            }
            if (entry <= 30) {
                this.variables!!.reorder(this.scene, this.p(1), this.type!!.equals("ArrayTools::Shuffle"))
                return true
            }
            if (entry <= 31) {
                val owner_2: Any? = this.owner(name_1)
                val children: Any? = this.variables!!.get(owner_2, name_1)
                if (children is Array<*>) {
                    this.variables!!.set(owner_2, name_1, Array<Array<String?>?>(0) { arrayOfNulls<String>(0) })
                } else if (children != null && (children!! as java.lang.Object).getClass().isArray()) {
                    this.variables!!.set(owner_2, name_1, java.lang.reflect.Array.newInstance((children!! as java.lang.Object).getClass().getComponentType(), 0))
                } else if (children is HashMap<*, *>) {
                    (children as HashMap<*, *>?)!!.clear()
                }
                return true
            }
            if (entry <= 32) {
                this.variables!!.removeAt(if (this.type!!.equals("GlobalVariableRemoveAt")) this.game else this.scene, name_1, this.n(1).toInt())
                return true
            }
            if (entry <= 33) {
                return this.inverted != this.matches(this.variables!!.count(this.scene, name_1).toDouble(), 1)
            }
            if (entry <= 34) {
                this.variables!!.resize(this.owner(name_1), name_1, this.n(1).toInt(), 0.0, false)
                return true
            }
            if (entry <= 35) {
                this.variables!!.removeChild(this.owner(name_1), name_1, this.s(1))
                return true
            }
            if (entry <= 36) {
                return this.inverted != this.variables!!.has(this.owner(name_1), name_1 + "." + this.s(1))
            }
            if (entry <= 37) {
                return this.inverted != this.matches(this.variables!!.count(this.owner(name_1), name_1).toDouble(), 1)
            }
            if (entry <= 38) {
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name_1)), 1)
            }
            if (entry <= 39) {
                return this.copyToArgument(name_1, this.structurePath(this.p(1)))
            }
            if (entry <= 40) {
                val key_2: String? = GDInstructionOperands.unquote(name_1)
                if (!this.arguments.containsKey(key_2)) {
                    return false
                }
                val destination: String? = this.structurePath(this.p(1))
                this.variables!!.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key_2)))
                return true
            }
            if (entry <= 41) {
                this.state!!.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), arrayOfNulls<GDNode>(0))
                return true
            }
            if (entry <= 42) {
                this.state!!.unloadStorage(this.s(0))
                return true
            }
            if (entry <= 43) {
                this.game!!.positionSound(this.n(1).toInt(), this.n(2), this.n(3), this.n(4))
                return true
            }
            if (entry <= 44) {
                this.game!!.moveListener(this.n(0), this.n(1), this.n(2))
                return true
            }
            if (entry <= 45) {
                val globalFlag: Any? = this.variables!!.get(this.game, name_1)
                val activeFlag: Boolean = if (globalFlag is Number) (globalFlag as Number?)!!.toDouble() != 0.0 else java.lang.Boolean.TRUE!!.equals(globalFlag)
                return this.inverted != (activeFlag == java.lang.Boolean.parseBoolean(this.p(1)))
            }
            if (entry <= 46) {
                this.variables!!.set(this.game, name_1, java.lang.Boolean.parseBoolean(this.p(1)))
                return true
            }
            if (entry <= 47) {
                return this.inverted != this.matches(this.game!!.masterVolume(), 1)
            }
            if (entry <= 48) {
                return this.inverted != GDInstructionOperands.compare(this.state!!.selectedTool!!.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
            }
            if (entry <= 49) {
                this.state!!.selectedTool = this.s(2)
                this.collect(this.p(1), this.selection)
                for (button in this.selection) {
                    this.state!!.setSwitch(button, this.state!!.selectedTool!!.equals(this.variables!!.get(button!!.gdObject, "BuildingName")))
                }
                return true
            }
            if (entry <= 50) {
                this.collect(this.p(1), this.selection)
                for (button_1 in this.selection) {
                    if (this.state!!.justSwitched(button_1, true)) {
                        for (otherButton in this.selection) {
                            if (otherButton !== button_1) {
                                this.state!!.setSwitch(otherButton, false)
                            }
                        }
                        break
                    }
                }
                this.state!!.selectedTool = "None"
                for (button_2 in this.selection) {
                    if (this.state!!.checked(button_2)) {
                        this.state!!.selectedTool = java.lang.String.valueOf(this.variables!!.get(button_2!!.gdObject, "BuildingName"))
                        break
                    }
                }
                return true
            }
            if (entry <= 51) {
                this.game!!.setMasterVolume(this.adjusted(this.game!!.masterVolume(), 1))
                return true
            }
            if (entry <= 52) {
                return this.adjustAudioChannel()
            }
            if (entry <= 53) {
                val playback: GDGlobals.Channel? = (if ("SoundChannelPlayingOffset".equals(this.type)) this.game!!.soundChannels else this.game!!.musicChannels).get(this.n(1).toInt())
                return this.inverted != this.matches(if (playback == null) 0.0 else playback!!.player.getMediaTime().toDouble() / 1000000.0, 2)
            }
            if (entry <= 54) {
                return this.inverted != this.matches(GDGlobals.pitch(this.game!!.soundChannels.get(this.n(1).toInt())), 2)
            }
            if (entry <= 55) {
                this.game!!.stopSoundChannel(this.n(1).toInt())
                return true
            }
            if (entry <= 56) {
                this.game!!.stopMusicChannel(this.n(1).toInt())
                return true
            }
            if (entry <= 57) {
                this.game!!.unloadAllAudio(this.channels!!)
                return true
            }
            if (entry <= 58) {
                return this.inverted != this.game!!.musicPlaying(this.n(1).toInt())
            }
            if (entry <= 59) {
                return this.inverted != this.game!!.musicPaused(this.n(1).toInt())
            }
            if (entry <= 60) {
                val channel: GDGlobals.Channel? = this.game!!.soundChannels.get(this.n(1).toInt())
                return this.inverted != this.matches(if (channel == null) 0.0 else channel!!.volume.toDouble() + channel!!.volumeFraction, 2)
            }
            if (entry <= 61) {
                val music: GDGlobals.Channel? = this.game!!.musicChannels.get(this.n(1).toInt())
                return this.inverted != this.matches(if (music == null) 0.0 else music!!.volume.toDouble() + music!!.volumeFraction, 2)
            }
            if (entry <= 62) {
                val created_1: Boolean = GDDirectories.getInstance()!!.makeDirectory(this.s(0))
                if (!this.p(1)!!.isEmpty()) {
                    this.variables!!.set(this.scene, this.p(1), if (created_1) GDDirectories.OK else GDDirectories.ERROR)
                }
                return created_1
            }
            if (entry <= 63) {
                GDScreenshot.getInstance()!!.save(this.s(1))
                return true
            }
            if (entry <= 64) {
                this.state!!.setLayerVisible(this.s(1), this.type!!.equals("ShowLayer"))
                return true
            }
            if (entry <= 65) {
                return this.inverted != this.state!!.layerVisible(this.s(1))
            }
            if (entry <= 66) {
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1)!!)
                return true
            }
            if (entry <= 67) {
                this.util!!.setAdaptResolution("yes".equals(this.p(1)) || "oui".equals(this.p(1)) || java.lang.Boolean.parseBoolean(this.p(1)), if (this.parameters!!.size >= 4) this.n(2).toInt() else 0, if (this.parameters!!.size >= 4) this.n(3).toInt() else 0)
                return true
            }
            if (entry <= 68) {
                this.util!!.setResizeMode(this.s(1))
                return true
            }
            if (entry <= 69) {
                GDPointer.getInstance()!!.setVisible(false)
                return true
            }
            if (entry <= 70) {
                GDPointer.getInstance()!!.setVisible(true)
                return true
            }
            if (entry <= 71) {
                return this.inverted != this.util!!.mouseInsideCanvas()
            }
            if (entry <= 72) {
                return this.inverted != this.matches(this.state!!.cameraLeft(this.s(1)).toDouble(), 3)
            }
            if (entry <= 73) {
                return this.inverted != this.matches(this.state!!.cameraTop(this.s(1)).toDouble(), 3)
            }
            if (entry <= 74) {
                return this.inverted != this.matches((this.state!!.cameraLeft(this.s(1)) + this.util!!.SceneWindowWidth()).toDouble(), 3)
            }
            if (entry <= 75) {
                return this.inverted != this.matches((this.state!!.cameraTop(this.s(1)) + this.util!!.SceneWindowHeight()).toDouble(), 3)
            }
            if (entry <= 76) {
                return this.inverted != this.matches(this.state!!.cameraAngles.getOrDefault(this.s(3), 0.0)!!, 1)
            }
            if (entry <= 77) {
                val angleLayer: String? = this.s(3)
                val previousAngle: Double = this.state!!.cameraAngles.getOrDefault(angleLayer, 0.0)!!
                var angleValue: Double = this.n(2)
                when (this.p(1)!!) {
                    "+" -> {
                        angleValue = previousAngle + angleValue
                    }
                    "-" -> {
                        angleValue = previousAngle - angleValue
                    }
                    "*" -> {
                        angleValue = previousAngle * angleValue
                    }
                    "/" -> {
                        if (angleValue == 0.0) {
                            return false
                        }
                        angleValue = previousAngle / angleValue
                    }
                    "=", "" -> {
                    }
                    else -> {
                        throw IllegalArgumentException("Camera rotation operator " + this.p(1))
                    }
                }
                this.state!!.cameraAngles.put(angleLayer, angleValue)
                return true
            }
            if (entry <= 78) {
                this.util!!.setResolution(this.n(1).toInt(), this.n(2).toInt())
                return true
            }
            if (entry <= 79) {
                return this.followGroup()
            }
            if (entry <= 80) {
                return this.copyView()
            }
            if (entry <= 81) {
                return this.travel(index, picked)
            }
            if (entry <= 82) {
                this.state!!.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state!!.sceneTime(), Math.round(1000.0 * this.n(5)))
                return true
            }
            if (entry <= 83) {
                this.state!!.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - this.util!!.SceneWindowWidth().toDouble() / 2.0, this.n(3) - this.util!!.SceneWindowHeight().toDouble() / 2.0, this.s(6), Math.round(this.n(5)))
                return true
            }
            if (entry <= 84) {
                this.state!!.setCameraZoom(this.s(2), this.n(1))
                return true
            }
            if (entry <= 85) {
                return this.moveCamera(true)
            }
            if (entry <= 86) {
                return this.moveCamera(false)
            }
            if (entry <= 87) {
                this.clampCamera()
                return true
            }
            if (entry <= 88) {
                this.dragCamera()
                return true
            }
            if (entry <= 89) {
                val channel_1: Int = this.n(1).toInt()
                if (channel_1 >= 0) {
                    this.state!!.channel(this.game, channel_1, this.type, this.n(2).toInt(), this.n(3))
                }
                return true
            }
            if (entry <= 90) {
                return this.inverted != this.matches((this.util!!.MouseX() + this.state!!.cameraX.getOrDefault(this.s(3), 0)!!).toDouble(), 1)
            }
            if (entry <= 91) {
                return this.inverted != this.matches((this.util!!.MouseY() + this.state!!.cameraY.getOrDefault(this.s(3), 0)!!).toDouble(), 1)
            }
            if (entry <= 92) {
                return this.inverted != this.game!!.soundPaused(this.n(1).toInt())
            }
            if (entry <= 93) {
                return this.inverted != this.game!!.soundStopped(this.n(1).toInt())
            }
            if (entry <= 94) {
                val soundIndex: Int = this.n(1).toInt()
                return this.inverted != (!this.game!!.soundPaused(soundIndex) && !this.game!!.soundStopped(soundIndex))
            }
            if (entry <= 95) {
                if (name_1!!.contains("[")) {
                    val reference: String? = this.structurePath(name_1)
                    val left: Double = if (this.variables!!.has(this.scene, reference)) (this.variables!!.get(this.scene, reference) as Number?)!!.toDouble() else 0.0
                    return this.inverted != this.matches(left, 1)
                }
            }
            if (entry <= 96) {
                return this.inverted != this.matches(this.number(name_1), 1)
            }
            if (entry <= 97) {
                val stringField: String? = if (name_1!!.contains("].")) this.structurePath(name_1) else name_1
                val stringOwner: Any? = this.owner(stringField)
                val currentText: String = if (this.variables!!.has(stringOwner, stringField)) this.variables!!.get(stringOwner, stringField)!!.toString() else ""
                return this.inverted != GDInstructionOperands.compare(currentText.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
            }
            if (entry <= 98) {
                this.variables!!.set(this.owner(name_1), if (name_1!!.contains("].")) this.structurePath(name_1) else name_1, this.s(2))
                return true
            }
            if (entry <= 99) {
                val serialized: String? = this.s(0)
                if (serialized!!.isEmpty()) {
                    return false
                }
                val parsed: JSONObject = JSONObject(serialized!!)
                val destinationPath: String? = this.p(1)
                val destinationOwner: Any? = if (this.type!!.equals("JSONToVariableStructure2")) this.scene else this.game
                if (this.variables!!.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables!!.get(destinationOwner, destinationPath), parsed)
                } else {
                    this.variables!!.set(destinationOwner, destinationPath, this.jsonValue(parsed))
                }
                return true
            }
            if (entry <= 100) {
                val globalTextPath: String? = this.structurePath(name_1)
                val fieldDot: Int = (globalTextPath!! as java.lang.String).indexOf(46)
                val rootField: String? = if (fieldDot > 0) globalTextPath!!.substring(0, fieldDot) else globalTextPath
                if (this.game!!.implicitStructureStrings.containsKey(globalTextPath) || !this.variables!!.has(this.game, rootField)) {
                    this.game!!.implicitStructureStrings.put(globalTextPath, this.s(2))
                    return true
                }
                this.variables!!.set(this.game, globalTextPath, this.s(2))
                return true
            }
            if (entry <= 101) {
                this.variables!!.set(this.game, name_1, this.adjusted(this.numericVariable(this.game, name_1), 1))
                return true
            }
            if (entry <= 102) {
                val textPath: String? = this.structurePath(name_1)
                val textPrefix: String? = if ("+".equals(this.p(1)) && this.variables!!.has(this.scene, textPath)) java.lang.String.valueOf(this.variables!!.get(this.scene, textPath)) else ""
                this.variables!!.set(this.scene, textPath, textPrefix + this.s(2))
                return true
            }
            if (entry <= 103) {
                val numericPath: String? = this.structurePath(name_1)
                val next: Double = this.n(2)
                val accumulate: Boolean = this.p(2)!!.contains("TimeDelta(") && ("+".equals(this.p(1)) || "-".equals(this.p(1)))
                val stored: Double = if ("=".equals(this.p(1)) || !this.variables!!.has(this.scene, numericPath)) 0.0 else (this.variables!!.get(this.scene, numericPath) as Number?)!!.toDouble()
                val prior: Double = if (accumulate) stored + this.state!!.sceneFractions.getOrDefault(numericPath, 0.0)!! else stored
                var result: Double = 0.0
                when (this.p(1)!!) {
                    "+" -> {
                        result = prior + next
                    }
                    "-" -> {
                        result = prior - next
                    }
                    "*" -> {
                        result = prior * next
                    }
                    "/" -> {
                        result = prior / next
                    }
                    else -> {
                        result = next
                    }
                }
                this.variables!!.set(this.scene, numericPath, result)
                if (this.p(2)!!.contains(".DraggableSliderControl::") || "=".equals(this.p(1)) && (this.p(2)!!.contains("/") || this.p(2)!!.contains("ExtendedMath::")) && result != Math.rint(result)) {
                    this.state!!.sliderNumbers.put(numericPath, result)
                } else {
                    this.state!!.sliderNumbers.remove(numericPath)
                }
                if (accumulate) {
                    val written: Double = (this.variables!!.get(this.scene, numericPath) as Number?)!!.toDouble()
                    this.state!!.sceneFractions.put(numericPath, result - written)
                } else {
                    this.state!!.sceneFractions.remove(numericPath)
                }
                return true
            }
            if (entry <= 104) {
                if (name_1!!.contains("].") && (name_1!! as java.lang.String).indexOf(91) > 0) {
                    val field: String? = this.structurePath(name_1)
                    val root: Any? = this.owner(field)
                    val priorChildValue: Double = if ("=".equals(this.p(1))) 0.0 else this.numericVariable(root, field)
                    this.variables!!.set(root, field, this.adjusted(priorChildValue, 1))
                    return true
                }
                if (name_1!!.contains(".") && !name_1!!.startsWith("this.") && this.variables!!.has(this.owner(name_1), name_1!!.substring(0, (name_1!! as java.lang.String).indexOf(46))) || (name_1!! as java.lang.String).indexOf(91) > 0 && name_1!!.endsWith("]") && this.variables!!.has(this.owner(name_1), name_1!!.substring(0, (name_1!! as java.lang.String).indexOf(91)))) {
                    val path: String? = this.structurePath(name_1)
                    val variableOwner: Any? = this.owner(path)
                    val oldValue: Double = if ("=".equals(this.p(1))) 0.0 else this.numericVariable(variableOwner, path)
                    this.variables!!.set(variableOwner, path, this.adjusted(oldValue, 1))
                    return true
                }
                if ("=".equals(this.p(1)) && this.variables!!.has(this.owner(name_1), name_1)) {
                    this.variables!!.set(this.owner(name_1), name_1, this.n(2))
                    return true
                }
                val previous: Double = this.state!!.eventNumbers.getOrDefault(name_1, 0.0)!!
                val operand: Double = this.n(2)
                when (this.p(1)!!) {
                    "+" -> {
                        this.state!!.eventNumbers.put(name_1, previous + operand)
                    }
                    "-" -> {
                        this.state!!.eventNumbers.put(name_1, previous - operand)
                    }
                    "*" -> {
                        this.state!!.eventNumbers.put(name_1, previous * operand)
                    }
                    "/" -> {
                        this.state!!.eventNumbers.put(name_1, previous / operand)
                    }
                    else -> {
                        this.state!!.eventNumbers.put(name_1, operand)
                    }
                }
                return true
            }
            if (entry <= 105) {
                return this.inverted != this.state!!.pinching()
            }
            if (entry <= 106) {
                val horizontal_1: Boolean = this.type!!.equals("TouchX")
                return this.inverted != this.matches((this.state!!.touchCoordinate(this.n(1).toInt(), horizontal_1) + (if (horizontal_1) this.state!!.cameraLeft(this.s(4)) else this.state!!.cameraTop(this.s(4)))).toDouble(), 2)
            }
            if (entry <= 107) {
                return this.inverted != this.state!!.ended(this.n(1).toInt())
            }
            if (entry <= 108) {
                val touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() !== TouchScreenTypesFactory.getInstance().NOTOUCH))
            }
            if (entry <= 109) {
                return this.inverted
            }
            if (entry <= 110) {
                return this.inverted != this.state!!.anyKeyReleased()
            }
            if (entry <= 111) {
                this.state!!.voiceRecognition!!.listen(this.s(1))
                return true
            }
            if (entry <= 112) {
                return this.inverted != this.state!!.voiceRecognition!!.success()
            }
            if (entry <= 113) {
                return this.inverted != this.state!!.voiceRecognition!!.failed()
            }
            if (entry <= 114) {
                return this.inverted != this.state!!.buttonHeld(this.n(1).toInt(), "")
            }
            if (entry <= 115) {
                return this.inverted != this.state!!.buttonReleased(this.n(1).toInt(), this.s(2))
            }
            if (entry <= 116) {
                return this.inverted != GDInstructionOperands.compare(this.state!!.touchStick(this.n(3).toInt(), this.s(4), this.type!!.endsWith("StickAngle")), this.p(1), this.n(2))
            }
            if (entry <= 117) {
                return this.inverted != GDInstructionOperands.compare(this.state!!.stick(this.n(3).toInt(), this.s(4), false), this.p(1), this.n(2))
            }
            if (entry <= 118) {
                return this.inverted != this.state!!.gamepadJustPressed(this.n(1).toInt(), this.s(2))
            }
            if (entry <= 119) {
                return this.inverted != this.state!!.anyGamepadButtonReleased(this.n(1).toInt())
            }
            if (entry <= 120) {
                return this.inverted != this.state!!.touchBeganOnSide("Left".equals(this.s(2), ignoreCase = true), this.util!!.SceneWindowWidth())
            }
            if (entry <= 121) {
                val end: Int = this.parameters!!.size - 1
                val animationIndex: Int = java.lang.Integer.parseInt(this.p(end))
                this.collect(this.p(1), this.selection)
                for (player in this.selection) {
                    if (!this.state!!.platforms.grounded(player) || !this.p(animationIndex)!!.equals(player!!.gdObject.getAnimationFromIndex(player!!.gdObject.animation))) {
                        continue
                    }
                    val frame: Int = player!!.getIndexedAnimationInterface().getFrame()
                    var i_1: Int = animationIndex + 1
                    while (i_1 < end) {
                        if (frame == java.lang.Integer.parseInt(this.p(i_1))) {
                            return !this.inverted
                        }
                        i_1++
                    }
                }
                return this.inverted
            }
            if (entry <= 122) {
                this.state!!.relativePointer.request(this.util!!.MouseX(), this.util!!.MouseY())
                return true
            }
            if (entry <= 123) {
                this.state!!.relativePointer.exit()
                return true
            }
            if (entry <= 124) {
                return this.inverted
            }
            if (entry <= 125) {
                return !this.inverted
            }
            if (entry <= 126) {
                return this.inverted != this.state!!.relativePointer.active()
            }
            if (entry <= 127) {
                this.state!!.relativePointer.hover(this.util!!.MouseX(), this.util!!.MouseY())
                return this.inverted != (this.state!!.relativePointer.dx != 0.0 || this.state!!.relativePointer.dy != 0.0)
            }
            if (entry <= 128) {
                this.state!!.relativePointer.hover(this.util!!.MouseX(), this.util!!.MouseY())
                return this.inverted != this.matches(if (this.type!!.endsWith("MovementX")) this.state!!.relativePointer.dx else this.state!!.relativePointer.dy, 1)
            }
            if (entry <= 129) {
                return this.inverted != this.matches(this.state!!.relativePointer.touchSpeed, 1)
            }
            if (entry <= 130) {
                this.state!!.relativePointer.dx = this.adjusted(this.state!!.relativePointer.dx, 1)
                return true
            }
            if (entry <= 131) {
                this.state!!.relativePointer.dy = this.adjusted(this.state!!.relativePointer.dy, 1)
                return true
            }
            if (entry <= 132) {
                this.state!!.relativePointer.touchSpeed = this.adjusted(this.state!!.relativePointer.touchSpeed, 1)
                return true
            }
            if (entry <= 133) {
                return this.inverted != this.state!!.cursorMoving(this.util!!.MouseX(), this.util!!.MouseY())
            }
            if (entry <= 134) {
                return this.inverted != this.state!!.cursorStill(this.util!!.MouseX(), this.util!!.MouseY(), this.n(1))
            }
            if (entry <= 135) {
                return this.inverted != !this.state!!.gamepadType(this.n(1).toInt())!!.isEmpty()
            }
            if (entry <= 136) {
                val controllerPlayer: Double = this.n(1)
                val controllerType: String? = this.s(2)
                if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != controllerPlayer.toInt().toDouble() || controllerType!!.isEmpty()) {
                    return this.inverted
                }
                val controllerName: String? = this.state!!.gamepadType(controllerPlayer.toInt())
                val length: Int = controllerType!!.length
                var offset: Int = 0
                while (offset <= controllerName!!.length - length) {
                    if ((controllerName!! as java.lang.String).regionMatches(true, offset, controllerType, 0, length)) {
                        return !this.inverted
                    }
                    offset++
                }
                return this.inverted
            }
            if (entry <= 137) {
                return this.inverted != this.state!!.held(this.s(3))
            }
            if (entry <= 138) {
                if (this.state!!.gamepadCount() > 0) {
                    return this.inverted != this.state!!.buttonHeld(this.n(1).toInt(), this.s(2))
                }
                return this.inverted != this.state!!.held(this.s(2))
            }
            if (entry <= 139) {
                return this.inverted != this.state!!.held(this.s(2))
            }
            if (entry <= 140) {
                return this.inverted != this.state!!.justPressed("Escape")
            }
            if (entry <= 141) {
                return this.inverted != this.state!!.held(this.s(1))
            }
            if (entry <= 142) {
                this.state!!.vibration.start(this.n(0).toInt())
                return true
            }
            if (entry <= 143) {
                this.state!!.vibration.startPattern(this.s(0))
                return true
            }
            if (entry <= 144) {
                this.state!!.saves.configure(this.p(1), "yes".equals(this.p(2), ignoreCase = true) || java.lang.Boolean.parseBoolean(this.p(2)), this.s(3))
                return true
            }
            if (entry <= 145) {
                return this.inverted != this.state!!.saves.completed(this.type!!.startsWith("SaveState::Save"), this.type!!.endsWith("Succeeded"), this.state!!.frameIndex())
            }
            if (entry <= 146) {
                return this.inverted != this.matches(this.state!!.saves.elapsed(this.type!!.endsWith("Save"), this.state!!.sceneTime()), 1)
            }
            if (entry <= 147) {
                this.state!!.listenForOrientation(true)
                return true
            }
            if (entry <= 148) {
                this.state!!.listenForOrientation(false)
                return true
            }
            if (entry <= 149) {
                return this.inverted != this.state!!.orientationActive()
            }
            if (entry <= 150) {
                this.state!!.vibration.stop()
                return true
            }
            if (entry <= 151) {
                this.state!!.resetTimer(this.s(1))
                return true
            }
            if (entry <= 152) {
                val requireHit: Boolean = this.type!!.equals("AnyCollisionPoint")
                val pointX: Double = this.n(1)
                val pointY: Double = this.n(2)
                this.collect(name_1, this.selection)
                for (candidate_2 in this.selection) {
                    if (!candidate_2!!.isDestroyed() && this.state!!.platforms.contains(candidate_2, Math.round(pointX + this.originX * Math.abs(candidate_2!!.gdObject.scaleX).toDouble()).toInt(), Math.round(pointY + this.originY * Math.abs(candidate_2!!.gdObject.scaleY).toDouble()).toInt())) {
                        return this.inverted != requireHit
                    }
                }
                return this.inverted == requireHit
            }
            if (entry <= 153) {
                val matchRequired: Boolean = this.type!!.equals("CursorOnAny")
                val visibleOnly: Boolean = this.type!!.equals("NoCursorOnVisibleObject")
                this.collect(name_1, this.selection)
                for (candidate_3 in this.selection) {
                    if (visibleOnly && !candidate_3!!.isVisible()) {
                        continue
                    }
                    if (!candidate_3!!.isDestroyed() && this.state!!.overPointer(candidate_3, this.util!!.MouseX(), this.util!!.MouseY())) {
                        return this.inverted != matchRequired
                    }
                }
                return this.inverted == matchRequired
            }
            if (entry <= 154) {
                this.collect(name_1, this.selection)
                var joystickPressed: Boolean = false
                for (joystick in this.selection) {
                    if (this.state!!.pressing(joystick)) {
                        joystickPressed = true
                        break
                    }
                }
                return this.inverted != (if ("NoJoystickPressed".equals(this.type)) !joystickPressed else joystickPressed)
            }
            if (entry <= 155) {
                return this.inverted != this.state!!.pointerDown(this.s(1))
            }
            if (entry <= 156) {
                this.state!!.swipe.enabled = java.lang.Boolean.parseBoolean(this.p(1))
                if (!this.state!!.swipe.enabled) {
                    this.state!!.swipe.active = false
                }
                return true
            }
            if (entry <= 157) {
                this.state!!.swipe.layer = this.s(2)
                return true
            }
            if (entry <= 158) {
                this.collect(this.p(1), this.selection)
                if (this.state!!.swipe.active) {
                    for (painter_1 in this.selection) {
                        if (painter_1!!.primitiveDrawing is GDPrimitiveDrawing) {
                            val swipe: GDInstructionState.Swipe = this.state!!.swipe
                            (painter_1!!.primitiveDrawing as GDPrimitiveDrawing).draw(false, swipe.x - painter_1!!.getXP(), swipe.y - painter_1!!.getYP(), swipe.lastX - painter_1!!.getXP(), swipe.lastY - painter_1!!.getYP(), this.n(2).toInt())
                        }
                    }
                }
                return true
            }
            if (entry <= 159) {
                return this.inverted != this.state!!.swipe.active
            }
            if (entry <= 160) {
                return this.inverted != (this.state!!.frameIndex() == this.state!!.swipe.endFrame)
            }
            if (entry <= 161) {
                return this.inverted != this.state!!.swipe.direction(this.s(1))
            }
            if (entry <= 162) {
                return this.inverted != this.matches(this.state!!.swipe.value(this.type, this.state!!.sceneTime()), 1)
            }
            if (entry <= 163) {
                return this.inverted != this.state!!.anyKeyPressed()
            }
            if (entry <= 164) {
                return this.inverted != this.matches(this.countInstances(name_1, (this.instanceFilters!!.size > 0)).toDouble(), 1)
            }
            if (entry <= 165) {
                return this.inverted != this.state!!.justReleased(this.s(1))
            }
            if (entry <= 166) {
                return this.inverted != this.state!!.pointerReleased(this.s(1))
            }
            if (entry <= 167) {
                this.state!!.physics()!!.changeGravityY(this)
                return true
            }
            if (entry <= 168) {
                return this.inverted != (this.state!!.physics()!!.jointValue(this.type!!.substring("Physics2::".length), this.n(2).toInt()) != 0.0)
            }
            if (entry <= 169) {
                this.state!!.physics()!!.adjustJoint(this.type, this)
                return true
            }
            if (entry <= 170) {
                this.state!!.physics()!!.gravity(this.n(2), this.n(3))
                return true
            }
            if (entry <= 171) {
                this.state!!.physics()!!.timeScale(this.n(2))
                return true
            }
            if (entry <= 172) {
                return this.inverted != this.matches(this.state!!.physics()!!.reactionForce(this.n(2).toInt()), 3)
            }
            if (entry <= 173) {
                this.state!!.physics()!!.target(this.n(2).toInt(), this.n(3), this.n(4))
                return true
            }
            if (entry <= 174) {
                this.state!!.physics()!!.remove(this.n(2).toInt())
                return true
            }
            if (entry <= 175) {
                return this.inverted != this.state!!.touchStarted
            }
            if (entry <= 176) {
                return this.inverted != this.state!!.justPressed(this.s(1))
            }
            if (entry <= 177) {
                if (name_1!!.contains(".")) {
                    val booleanOwner: Any? = this.owner(name_1)
                    val current: Boolean = this.variables!!.has(booleanOwner, name_1) && java.lang.Boolean.TRUE!!.equals(this.variables!!.get(booleanOwner, name_1))
                    this.variables!!.set(booleanOwner, name_1, this.flag(current))
                    return true
                }
                this.state!!.eventNumbers.put(name_1, if (this.flag(this.state!!.eventNumbers.getOrDefault(name_1, 0.0)!! != 0.0)) 1.0 else 0.0)
                return true
            }
            if (entry <= 178) {
                if (name_1!!.contains(".")) {
                    val booleanOwner_1: Any? = this.owner(name_1)
                    val current_1: Boolean = this.variables!!.has(booleanOwner_1, name_1) && java.lang.Boolean.TRUE!!.equals(this.variables!!.get(booleanOwner_1, name_1))
                    return this.inverted != (current_1 == java.lang.Boolean.parseBoolean(this.p(1)))
                }
                return this.inverted != ((this.state!!.eventNumbers.getOrDefault(name_1, 0.0)!! != 0.0) == java.lang.Boolean.parseBoolean(this.p(1)))
            }
            if (entry <= 179) {
                val variable: String? = this.structurePath(name_1)
                val value_1: String? = if (this.variables!!.has(this.game, variable)) java.lang.String.valueOf(this.variables!!.get(this.game, variable)) else this.game!!.implicitStructureStrings.getOrDefault(variable, "")
                return this.inverted != GDInstructionOperands.compare(value_1!!.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
            }
            if (entry <= 180) {
                if (name_1!!.endsWith(".ObjectName()") && this.state!!.hasPointerInput()) {
                    this.collect(name_1!!.substring(0, name_1!!.length - ".ObjectName()".length), this.selection)
                    for (candidate_4 in this.selection) {
                        if ((this.state!!.pressing(candidate_4) || this.state!!.clicked(candidate_4)) && GDInstructionOperands.compare(candidate_4!!.gdObject.name.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)) {
                            return !this.inverted
                        }
                    }
                    return this.inverted
                }
                return this.inverted != GDInstructionOperands.compare(this.s(0)!!.compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
            }
            if (entry <= 181) {
                return this.inverted != this.state!!.timerPaused(this.s(1))
            }
            if (entry <= 182) {
                this.state!!.pauseTimer(this.s(1), true)
                return true
            }
            if (entry <= 183) {
                this.state!!.pauseTimer(this.s(1), false)
                return true
            }
            if (entry <= 184) {
                return this.inverted != this.state!!.repeatEvery(this.s(1), this.n(2))
            }
            if (entry <= 185) {
                return this.inverted != this.state!!.timerSeconds(this.s(2)) >= this.n(1)
            }
            if (entry <= 186) {
                return this.inverted != this.state!!.justReleased(this.s(1))
            }
            if (entry <= 187) {
                return this.inverted != this.matches(this.state!!.timerSeconds(this.s(1)), 2)
            }
            if (entry <= 188) {
                val item: String? = this.s(2)
                val itemCount: String = "Inventories." + this.s(1) + "." + item + ".Count"
                return this.inverted != (!item!!.isEmpty() && this.variables!!.has(this.scene, itemCount) && (this.variables!!.get(this.scene, itemCount) as Number?)!!.toDouble() > 0.0)
            }
            if (entry <= 189) {
                return this.behaviorExpressions.get(this.type)!!.processExtensionParams(arrayOf<Any?>("", this.s(1), this.s(2)), IntArray(3), LongArray(3), FloatArray(3))
            }
            if (entry <= 190) {
                val first_1: Int = if (this.type!!.equals("Sticker::IsStuck")) 1 else 0
                this.collect(this.p(first_1), this.selection)
                val parents: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(first_1 + 2), parents)
                if (this.resultNode >= 0) {
                    val matches: GDInstanceSelection? = this.state!!.picks(this.resultNode)
                    matches!!.reset()
                    var found: Boolean = false
                    for (child in this.selection) {
                        matches!!.consider(child)
                        var attached: Boolean = false
                        for (parent in parents) {
                            if (this.state!!.attached(child, parent)) {
                                attached = true
                                break
                            }
                        }
                        if (attached != this.inverted) {
                            matches!!.include(child)
                            found = true
                        }
                    }
                    return found
                }
                for (child_1 in this.selection) {
                    for (parent_1 in parents) {
                        if (this.state!!.attached(child_1, parent_1)) {
                            return !this.inverted
                        }
                    }
                }
                return this.inverted
            }
            if (entry <= 191) {
                if (this.distanceTargets) {
                    return this.selectDistanceTargets()
                }
                if (this.resultNode >= 0) {
                    return this.objects(name_1, index, picked)
                }
                this.collect(name_1, this.selection)
                val destinationsForDistance: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(1), destinationsForDistance)
                val distanceLimit: Double = this.n(2)
                for (from in this.selection) {
                    if (from!!.isDestroyed()) {
                        continue
                    }
                    for (to in destinationsForDistance) {
                        if (from === to || to!!.isDestroyed()) {
                            continue
                        }
                        val dx: Double = (to!!.gdObject.CenterX() - from!!.gdObject.CenterX()).toDouble()
                        val dy: Double = (to!!.gdObject.CenterY() - from!!.gdObject.CenterY()).toDouble()
                        if (this.inverted != Math.sqrt(dx * dx + dy * dy) < distanceLimit) {
                            this.pick(picked, from)
                            return true
                        }
                    }
                }
                return false
            }
            if (entry <= 192) {
                return this.inverted != GDLinkedGrid.pathAction(this, this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2))
            }
            if (entry <= 193) {
                return this.canReach(picked)
            }
            if (entry <= 194) {
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, this.type!!.equals("LinkTools::CanReachWithMaxWeight"))
            }
            if (entry <= 195) {
                return GDLinkedGrid.snap(this)
            }
            if (entry <= 196) {
                return GDLinkedGrid.linkIsometric(this)
            }
            if (entry <= 197) {
                return this.calculateGridNeighbors()
            }
            if (entry <= 198) {
                return this.linkHexagonalNeighbors(picked)
            }
            if (entry <= 199) {
                this.collect(this.p(1), this.selection)
                val sources: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), sources)
                if (!sources.isEmpty() && picked!!.size > 0) {
                    val source: GDGameLayer? = this.sourceLayer(sources)
                    sources.clear()
                    sources.add(source)
                }
                val linked: GDInstanceSelection? = this.state!!.picks(this.resultNode)
                linked!!.reset()
                var foundLink: Boolean = false
                for (candidate_5 in this.selection) {
                    linked!!.consider(candidate_5)
                    for (source_1 in sources) {
                        if (candidate_5!!.linkedGDGameLayerList.contains(source_1!!) || source_1!!.linkedGDGameLayerList.contains(candidate_5!!)) {
                            linked!!.include(candidate_5)
                            if (!foundLink) {
                                this.pick(picked, candidate_5)
                            }
                            foundLink = true
                            break
                        }
                    }
                }
                return this.inverted != foundLink
            }
            if (entry <= 200) {
                this.collect(this.p(1), this.selection)
                val linkedPartners: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), linkedPartners)
                for (source_2 in this.selection) {
                    for (partner in linkedPartners) {
                        source_2!!.linkedGDGameLayerList.remove(partner!!)
                        partner!!.linkedGDGameLayerList.remove(source_2!!)
                    }
                }
                return true
            }
            if (entry <= 201) {
                this.collect(this.p(1), this.selection)
                for (selectedOwner_1 in picked!!) {
                    if (selectedOwner_1 != null && this.selection.contains(selectedOwner_1)) {
                        this.selection.clear()
                        this.selection.add(selectedOwner_1)
                        break
                    }
                }
                for (linkedOwner in this.selection) {
                    GDInstruction.unlinkAll(linkedOwner)
                }
                return true
            }
            if (entry <= 202) {
                return this.followRectangleBorder(picked)
            }
            if (entry <= 203) {
                this.collect(this.p(1), this.selection)
                if (this.createdOrbitTarget && this.selection.size > 1) {
                    this.selection.subList(0, this.selection.size - 1)!!.clear()
                }
                val partners: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), partners)
                if (this.instanceFilters!!.size > 0 && picked!!.size == 1) {
                    GDInstruction.restrictLinkSource(this.selection, picked!![0])
                    GDInstruction.restrictLinkSource(partners, picked!![0])
                }
                if (this.nearestNode >= 0 && this.state!!.nearestByNode.containsKey(this.nearestNode)) {
                    val nearest: GDGameLayer? = this.state!!.nearestByNode.get(this.nearestNode)
                    if (this.selection.contains(nearest)) {
                        this.selection.clear()
                        this.selection.add(nearest)
                    }
                    if (partners.contains(nearest)) {
                        partners.clear()
                        partners.add(nearest)
                    }
                }
                for (first_2 in this.selection) {
                    for (second in partners) {
                        GDInstruction.link(first_2, second)
                    }
                }
                return true
            }
            if (entry <= 204) {
                return this.objects(this.p(1), index, picked)
            }
            if (entry <= 205) {
                return this.objects(if (this.p(1)!!.isEmpty()) name_1 else this.p(1), index, picked)
            }
            if (entry <= 206) {
                return this.objects(this.p(3), index, picked)
            }
            if (entry <= 207) {
                return this.objects(this.p(1), index, picked)
            }
            if (entry <= 208) {
                this.collect(if (this.p(1)!!.isEmpty()) name_1 else this.p(1), this.selection)
                return !this.inverted
            }
            if (entry <= 209) {
                return this.inverted != this.castViewRay(picked)
            }
            if (entry <= 210) {
                return this.inverted != this.matches(this.countInstances(this.p(1), false).toDouble(), 2)
            }
            if (entry <= 211) {
                return this.inverted != this.matches(this.n(0), 1)
            }
            if (entry <= 212) {
                this.collect(this.p(1), this.selection)
                if (this.selection.isEmpty()) {
                    return false
                }
                val sprites: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), sprites)
                if (sprites.isEmpty()) {
                    return false
                }
                val target_2: GDGameLayer? = if (this.createdOrbitTarget) sprites.get(sprites.size - 1) else this.sourceLayer(sprites)
                return this.state!!.renderStroke(this.sourceLayer(this.selection), target_2)
            }
            if (entry <= 213) {
                this.collect(this.p(1), this.selection)
                if (this.selection.isEmpty()) {
                    return true
                }
                val canvas: GDGameLayer? = this.pickedViewLayer()
                if (canvas!!.renderView === GDRenderView.EMPTY) {
                    canvas!!.renderView = GDRenderView()
                }
                canvas!!.renderView.showProject(this.s(2), this.n(3).toInt(), this.n(4).toInt())
                return true
            }
            if (entry <= 214) {
                this.collect(this.p(1), this.selection)
                if (this.selection.isEmpty()) {
                    return true
                }
                val target_3: GDGameLayer? = this.pickedViewLayer()
                if (target_3!!.renderView === GDRenderView.EMPTY) {
                    target_3!!.renderView = GDRenderView()
                }
                target_3!!.renderView.capture(this.state!!.layerManager, this.state!!.cameraLeft(""), this.state!!.cameraTop(""), this.util!!.SceneWindowWidth(), this.util!!.SceneWindowHeight(), this.p(2))
                return true
            }
            if (entry <= 215) {
                this.collect(this.p(1), this.selection)
                if (this.selection.isEmpty()) {
                    return true
                }
                val focus: GDObject = this.pickedViewLayer()!!.gdObject
                val camera: String? = this.s(6)
                val width: Int = this.util!!.SceneWindowWidth()
                val height: Int = this.util!!.SceneWindowHeight()
                val left_1: Int = Math.max(this.n(2).toInt(), Math.min(this.n(4).toInt() - width, focus.X() + (focus.width - width) / 2))
                val top: Int = Math.max(this.n(3).toInt(), Math.min(this.n(5).toInt() - height, focus.Y() + (focus.height - height) / 2))
                this.state!!.centerWorldView(camera, left_1, top)
                return true
            }
            if (entry <= 216) {
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus_1: GDObject = this.selection.get(0)!!.gdObject
                    val camera_1: String? = this.s(3)
                    val left_2: Int = focus_1.X() + focus_1.width / 2 - this.util!!.SceneWindowWidth() / 2
                    val top_1: Int = focus_1.Y() + focus_1.height / 2 - this.util!!.SceneWindowHeight() / 2
                    if (this.roomView) {
                        this.state!!.centerWorldView(camera_1, left_2, top_1)
                        return true
                    }
                    val physicsTarget: Boolean = this.state!!.hasPhysics() && this.state!!.physics()!!.hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equals(this.p(2), ignoreCase = true) || "true".equals(this.p(2), ignoreCase = true))) {
                        this.state!!.physics()!!.followCamera(camera_1, this.selection.get(0))
                    }
                    if (this.state!!.usesGroupCamera(camera_1) || this.state!!.platforms.hasBodies() || this.state!!.topDown.usesGrid(this.selection.get(0)) || this.state!!.hasPhysics()) {
                        this.state!!.centerWorldView(camera_1, left_2, top_1)
                    } else {
                        this.setCameraOrigin(camera_1, this.state!!.cameraLeft(camera_1) + left_2, this.state!!.cameraTop(camera_1) + top_1)
                    }
                }
                return true
            }
            if (entry <= 217) {
                return this.inverted != this.state!!.resumed
            }
            if (entry <= 218) {
                val sign: Int = if ("-".equals(this.p(1))) -1 else 1
                if ("=".equals(this.p(1))) {
                    this.state!!.cameraPitch = 0.0
                    this.state!!.cameraYaw = 0.0
                }
                if (!this.p(2)!!.isEmpty()) {
                    this.state!!.cameraPitch += sign.toDouble() * this.n(2)
                }
                if (!this.p(3)!!.isEmpty()) {
                    this.state!!.cameraYaw += sign.toDouble() * this.n(3)
                }
                return true
            }
            if (entry <= 219) {
                val scale: Double = this.n(1)
                if (scale >= 0.0 && java.lang.Double.isFinite(scale)) {
                    this.state!!.timeScale = scale
                }
                return true
            }
            if (entry <= 220) {
                val layerScale: Double = this.n(2)
                if (layerScale >= 0.0 && java.lang.Double.isFinite(layerScale)) {
                    this.state!!.layerTimeScale.put(this.s(1), layerScale)
                }
                return true
            }
            if (entry <= 221) {
                return this.inverted != this.matches(this.state!!.timeScale, 1)
            }
            if (entry <= 222) {
                return this.inverted != this.matches(this.state!!.cameraLeft(this.s(3)).toDouble() + this.util!!.SceneWindowWidth().toDouble() / 2.0, 1)
            }
            if (entry <= 223) {
                return this.inverted != this.matches(this.state!!.cameraTop(this.s(3)).toDouble() + this.util!!.SceneWindowHeight().toDouble() / 2.0, 1)
            }
            if (entry <= 224) {
                return this.inverted != this.matches(this.state!!.layerTimeScale.getOrDefault(this.s(1), 1.0)!!, 2)
            }
            if (entry <= 225) {
                return this.objects(name_1, index, picked)
            }
        } while (false)
        throw IllegalStateException()
    }

    private val numberFilters: ArrayList<Array<String?>?> = ArrayList<Array<String?>?>()

    open fun withNumberFilter(name: String?, operator: String?, value: String?, inverted: Boolean): GDInstruction? {
        this.numberFilters.add(arrayOf<String?>(name, operator, value, java.lang.Boolean.toString(inverted)))
        return this
    }

    private fun matchesNumbers(anyType: GDObject?): Boolean {
        for (filter in this.numberFilters) {
            val value: Double = this.numericVariable(anyType, filter!![0])
            if (java.lang.Boolean.parseBoolean(filter!![3]) == GDInstructionOperands.compare(value, filter!![1], this.number(filter!![2]))) {
                return false
            }
        }
        return true
    }

    private val stringFilters: ArrayList<Array<String?>?> = ArrayList<Array<String?>?>()

    open fun withStringFilter(name: String?, operator: String?, text: String?, inverted: Boolean): GDInstruction? {
        this.stringFilters.add(arrayOf<String?>(name, operator, text, java.lang.Boolean.toString(inverted)))
        return this
    }

    private val captionFilters: ArrayList<Array<String?>?> = ArrayList<Array<String?>?>()

    open fun withCaptionFilter(operator: String?, text: String?, inverted: Boolean): GDInstruction? {
        this.captionFilters.add(arrayOf<String?>(operator, text, java.lang.Boolean.toString(inverted)))
        return this
    }

    private fun matchesCaptions(layer: GDGameLayer?): Boolean {
        for (filter in this.captionFilters) {
            val comparison: Int = layer!!.Text().compareTo(this.text(filter!![1])!!)
            if (java.lang.Boolean.parseBoolean(filter!![2]) == GDInstructionOperands.compare(comparison.toDouble(), filter!![0], 0.0)) {
                return false
            }
        }
        return true
    }

    private fun matchesStrings(anyType: GDObject?): Boolean {
        for (filter in this.stringFilters) {
            val stored: String = if (this.variables!!.has(anyType, filter!![0])) this.variables!!.get(anyType, filter!![0])!!.toString() else ""
            if (java.lang.Boolean.parseBoolean(filter!![3]) == GDInstructionOperands.compare(stored.compareTo(this.text(filter!![2])!!).toDouble(), filter!![1], 0.0)) {
                return false
            }
        }
        return true
    }

    private val behaviorExpressions: HashMap<String?, GDNode?> = HashMap<String?, GDNode?>()

    private var behaviorAction: Boolean = false

    private var behaviorDefaults: Array<String?>? = GDInstruction.NO_DEFAULTS

    private var accumulatedForce: Boolean = false

    open fun withAccumulatedForce(): GDInstruction? {
        this.accumulatedForce = true
        return this
    }

    open fun withBehaviorAction(node: GDNode?, vararg defaults: String?): GDInstruction? {
        val defaults: Array<String?> = defaults as Array<String?>
        this.behaviorAction = true
        this.behaviorExpressions.put(this.type, node)
        this.behaviorDefaults = defaults
        return this
    }

    private var healthDefaults: Array<Array<String?>?>? = GDInstruction.NO_HEALTH_DEFAULTS

    open fun withHealthDefaults(initial: String?, maximum: String?): GDInstruction? {
        this.healthDefaults = arrayOf<Array<String?>?>(arrayOf<String?>("Health", "Number", initial), arrayOf<String?>("CurrentHealth", "Number", initial), arrayOf<String?>("MaxHealth", "Number", maximum))
        return this
    }

    private var swipeSeconds: Double = 0.0

    private var swipeDistance: Double = 0.0

    open fun withSwipe(seconds: Double, distance: Double): GDInstruction? {
        this.swipeSeconds = seconds
        this.swipeDistance = distance
        return this
    }

    open fun withBehaviorExpression(function: String?, node: GDNode?): GDInstruction? {
        this.behaviorExpressions.put(function, node)
        return this
    }

    public override fun behaviorValue(layer: GDGameLayer?, function: String?, argument: String?): Double {
        val name: String = (function!! as java.lang.String).replace("::this.gdUtil.", "::")
        if (name.endsWith("::JoystickAngle")) {
            return this.state!!.joystick(layer, true)
        }
        if (name.endsWith("::JoystickForce")) {
            return this.state!!.joystick(layer, false)
        }
        if (name.endsWith(".ObjectStack::Height")) {
            return this.state!!.stack(layer)!!.size.toDouble()
        }
        if (name.endsWith(".ObjectStack::HeightOf")) {
            val elements: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            this.collect((argument!! as java.lang.String).trim(), elements)
            if (elements.isEmpty()) {
                return -1.0
            }
            val stack: ArrayList<GDGameLayer?>? = this.state!!.stack(layer)
            if (this.selected < this.selection.size && elements.contains(this.selection.get(this.selected))) {
                return stack!!.indexOf(this.selection.get(this.selected)).toDouble()
            }
            return stack!!.indexOf(this.sourceLayer(elements)).toDouble()
        }
        if (name.endsWith(".ObjectSpawner::SpawnerCapacity")) {
            return this.state!!.spawner(layer)!!.capacity.toDouble()
        }
        if (name.endsWith(".ObjectSpawner::SpawnPeriod")) {
            return this.state!!.spawner(layer)!!.period
        }
        if (name.endsWith("::AimingAngle") || name.contains(".PlayingCard::")) {
            return super.behaviorValue(layer, function, argument)
        }
        val expression: GDNode? = this.behaviorExpressions.get(name)
        if (expression == null) {
            return super.behaviorValue(layer, function, argument)
        }
        val behavior: String = name.substring((name as java.lang.String).indexOf(46) + 1, name.indexOf("::"))
        val arguments: Array<Any?> = if (argument!!.isEmpty()) arrayOf<Any?>("", layer, behavior) else arrayOf<Any?>("", layer, behavior, this.number(argument))
        expression!!.processExtensionParams(arguments, IntArray(arguments.size), LongArray(arguments.size), FloatArray(arguments.size))
        return (expression!!.getReturnValue() as Number?)!!.toDouble()
    }

    private var pointerFilter: Boolean = false

    private var buttonFilter: String? = ""

    private var buttonInverted: Boolean = false

    open fun withButtonFilter(type: String?, inverted: Boolean): GDInstruction? {
        this.buttonFilter = type
        this.buttonInverted = inverted
        return this
    }

    private fun buttonMatches(layer: GDGameLayer?, type: String?): Boolean {
        if (!this.state!!.layerVisible(layer!!.gdObject.gdLayerName)) {
            return false
        }
        if (type!!.endsWith("::IsClicked")) {
            return this.state!!.clicked(layer)
        }
        if (type!!.endsWith("::IsPressed")) {
            return this.state!!.pressing(layer)
        }
        if (type!!.endsWith("::IsPressedOutside")) {
            return this.state!!.pressedOutside(layer)
        }
        val over: Boolean = this.state!!.hovered(layer, this.util!!.MouseX(), this.util!!.MouseY())
        if (type!!.endsWith("::IsHovered")) {
            return over && !this.state!!.pressing(layer)
        }
        return !over && !this.state!!.pressing(layer) && !this.state!!.pressedOutside(layer)
    }

    open fun withPointerSelection(name: String?): GDInstruction? {
        this.pointerSelection = name
        return this
    }

    private var originX: Double = 0.0

    private var originY: Double = 0.0

    open fun withCollisionOrigin(x: Double, y: Double): GDInstruction? {
        this.originX = x
        this.originY = y
        return this
    }

    open fun withPointerSource(): GDInstruction? {
        this.pointerSource = true
        return this
    }

    open fun withPointerFilter(): GDInstruction? {
        this.pointerFilter = true
        return this
    }

    private var objectSlot: Int = -1

    private var createdOrbitTarget: Boolean = false

    private var fieldCellWidth: Int = 0

    private var fieldCellHeight: Int = 0

    open fun withCreatedMarchingField(width: Int, height: Int): GDInstruction? {
        this.fieldCellWidth = width
        this.fieldCellHeight = height
        return this.withNewestInstance()
    }

    private var newestStackMember: Boolean = false

    open fun withNewestStackMember(): GDInstruction? {
        this.newestStackMember = true
        return this
    }

    open fun withCreatedOrbitTarget(): GDInstruction? {
        return this.withNewestInstance()
    }

    open fun withNewestInstance(): GDInstruction? {
        this.createdOrbitTarget = true
        return this
    }

    private var platformCollisionSelection: Boolean = false

    open fun withPlatformCollisionSelection(): GDInstruction? {
        this.platformCollisionSelection = true
        return this
    }

    private var collisionSlot: Int = -1

    private var iteratedCollisionTarget: Boolean = false

    open fun withIteratedCollisionTarget(): GDInstruction? {
        this.iteratedCollisionTarget = true
        return this
    }

    open fun withCollisionSlot(slot: Int): GDInstruction? {
        this.collisionSlot = slot
        return this
    }

    private var pairSelection: Boolean = false

    private var movingPair: Boolean = false

    private var pairFrame: Long = -1L

    private var previousPairX: Int = 0

    private var previousPairY: Int = 0

    private fun followRectangleBorder(picked: Array<GDGameLayer?>?): Boolean {
        this.collect(this.p(1), this.selection)
        if (picked!!.size == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked!![0])
        }
        val centers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(3), centers)
        val chooseCorner: Boolean = this.type!!.equals("RectangleMovement::MoveToNearestCorner")
        for (moving in this.selection) {
            if (moving!!.isDestroyed() || moving!!.rectanglePath === GDRectanglePath.EMPTY) {
                continue
            }
            var selectedCenter: Int = -1
            var distance: Double = java.lang.Double.POSITIVE_INFINITY
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < centers.size)) {
                    break
                }
                val center: GDGameLayer? = centers.get(i)
                if (moving === center || center!!.isDestroyed()) {
                    continue
                }
                if (moving!!.linkedGDGameLayerList.contains(center!!)) {
                    selectedCenter = i
                    break
                }
                val nextDistance: Double = GDInstructionOperands.distanceToClosestEdge(center, moving)
                if (nextDistance < distance) {
                    distance = nextDistance
                    selectedCenter = i
                }
            }
            if (selectedCenter < 0) {
                continue
            }
            val center_1: GDGameLayer? = centers.get(selectedCenter)
            if (!moving!!.linkedGDGameLayerList.contains(center_1!!)) {
                GDInstruction.link(moving, center_1)
                this.variables!!.set(moving!!.gdObject, "__RectangleMovement.Linked", true)
                this.variables!!.set(moving!!.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            }
            val path: GDRectanglePath = moving!!.rectanglePath
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center_1, "BoundingBoxLeft"))
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center_1, "BoundingBoxRight"))
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center_1, "BoundingBoxTop"))
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center_1, "BoundingBoxBottom"))
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
            }
        }
        return true
    }

    private var unlinkOnDelete: Boolean = false

    open fun withUnlinkOnDelete(): GDInstruction? {
        this.unlinkOnDelete = true
        return this
    }

    private fun canPutBomb(player: GDGameLayer?): Boolean {
        val settings: String = "__behavior." + this.p(1) + "."
        val capacity: Int = this.numericVariable(player!!.gdObject, settings + "BombCapacity").toInt()
        val id: Int = this.numericVariable(player!!.gdObject, settings + "Id").toInt()
        val x: Int = GDInstruction.bombCoordinate(player!!.gdObject.X())
        val y: Int = GDInstruction.bombCoordinate(player!!.gdObject.Y())
        this.collectScene(this.p(2), this.state!!.bombCandidates)
        var owned: Int = 0
        for (bomb in this.state!!.bombCandidates) {
            if (bomb!!.isDestroyed()) {
                continue
            }
            if (bomb!!.gdObject.X() == x && bomb!!.gdObject.Y() == y) {
                return false
            }
            if (this.numericVariable(bomb!!.gdObject, "__behavior." + this.p(3) + ".PlayerId") == id.toDouble()) {
                owned++
            }
        }
        return owned < capacity
    }

    private fun putBomb(player: GDGameLayer?) {
        val factory: GDExtensionObjectList? = this.namedObjects.get(this.p(2))
        if (factory == null || !this.canPutBomb(player)) {
            return
        }
        val settings: String = "__behavior." + this.p(1) + "."
        val id: Int = this.numericVariable(player!!.gdObject, settings + "Id").toInt()
        val range: Int = this.numericVariable(player!!.gdObject, settings + "BombRange").toInt()
        val x: Int = GDInstruction.bombCoordinate(player!!.gdObject.X())
        val y: Int = GDInstruction.bombCoordinate(player!!.gdObject.Y())
        val bomb: GDGameLayer? = factory!!.create(this.state, x, y, "")
        val behavior: String = "__behavior." + this.p(3) + "."
        this.variables!!.set(bomb!!.gdObject, behavior + "PlayerId", id)
        this.variables!!.set(bomb!!.gdObject, this.p(3) + "::PlayerId", id)
        this.variables!!.set(bomb!!.gdObject, behavior + "ExplosionRange", range)
        this.variables!!.set(bomb!!.gdObject, "IsOverlaping." + id, true)
        this.state!!.resetObjectTimer(bomb, "Detonator")
        bomb!!.gdObject.zOrder = bomb!!.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH
        bomb!!.moveDXYZ(0, 0, bomb!!.gdObject.zOrder - bomb!!.getZP())
        this.state!!.updateDepth(bomb)
    }

    private fun bombContact(player: GDGameLayer?, allow: Boolean) {
        val key: String = "IsOverlaping." + this.numericVariable(player!!.gdObject, "__behavior." + this.p(1) + ".Id").toInt()
        this.collectScene(this.p(2), this.state!!.bombCandidates)
        for (bomb in this.state!!.bombCandidates) {
            if (bomb!!.isDestroyed()) {
                continue
            }
            val touching: Boolean = GDInstruction.intersects(player, bomb)
            if (allow) {
                if (touching) {
                    this.variables!!.set(bomb!!.gdObject, key, true)
                }
                continue
            }
            if (java.lang.Boolean.TRUE!!.equals(this.variables!!.get(bomb!!.gdObject, key))) {
                val distance: Double = Math.hypot((player!!.gdObject.CenterX() - bomb!!.gdObject.CenterX()).toDouble(), (player!!.gdObject.CenterY() - bomb!!.gdObject.CenterY()).toDouble())
                if (distance <= GDInstruction.BOMB_CLEARANCE.toDouble()) {
                    continue
                }
                this.variables!!.set(bomb!!.gdObject, key, false)
            }
            if (touching) {
                this.state!!.topDown.separate(player, bomb)
            }
        }
    }

    private fun calculateGridNeighbors(): Boolean {
        this.collect(this.p(1), this.selection)
        val neighbors: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(2), neighbors)
        for (cell in this.selection) {
            if (cell!!.isDestroyed()) {
                continue
            }
            val tile: GDObject = cell!!.gdObject
            val centerX: Int = tile.CenterX()
            val centerY: Int = tile.CenterY()
            var count: Int = 0
            var row: Int = -1
            while (row <= 1) {
                var column: Int = -1
                while (column <= 1) {
                    val x: Int = centerX + column * tile.width
                    val y: Int = centerY + row * tile.width
                    for (neighbor in neighbors) {
                        if (neighbor === cell || neighbor!!.isDestroyed()) {
                            continue
                        }
                        if (this.linkPoint(neighbor, x.toDouble() + this.originX * Math.abs(neighbor!!.gdObject.scaleX).toDouble(), y.toDouble() + this.originY * Math.abs(neighbor!!.gdObject.scaleY).toDouble())) {
                            count++
                            break
                        }
                    }
                    column++
                }
                row++
            }
            this.variables!!.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count)
        }
        return true
    }

    private fun linkHexagonalNeighbors(picked: Array<GDGameLayer?>?): Boolean {
        this.collect(this.p(1), this.selection)
        if (picked!!.size == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked!![0])
        }
        val neighbors: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(2), neighbors)
        val width: Double = this.n(3)
        val row: Double = this.n(4) * 0.75
        for (source in this.selection) {
            if (source!!.isDestroyed()) {
                continue
            }
            for (neighbor in neighbors) {
                if (neighbor === source || neighbor!!.isDestroyed()) {
                    continue
                }
                val x: Double = source!!.gdObject.X().toDouble() + this.originX * Math.abs(neighbor!!.gdObject.scaleX).toDouble()
                val y: Double = source!!.gdObject.Y().toDouble() + this.originY * Math.abs(neighbor!!.gdObject.scaleY).toDouble()
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction.link(source, neighbor)
                }
            }
        }
        return true
    }

    private fun linkPoint(neighbor: GDGameLayer?, x: Double, y: Double): Boolean {
        return this.state!!.platforms.contains(neighbor, Math.round(x).toInt(), Math.round(y).toInt())
    }

    private fun canReach(picked: Array<GDGameLayer?>?): Boolean {
        val result: GDInstanceSelection? = this.state!!.picks(this.resultNode)
        result!!.reset()
        this.collectScene(this.p(1), this.selection)
        for (candidate in this.selection) {
            result!!.consider(candidate)
        }
        this.collect(this.p(1), this.selection)
        val remaining: IdentityHashMap<GDGameLayer?, Boolean?> = IdentityHashMap<GDGameLayer?, Boolean?>()
        for (candidate_1 in this.selection) {
            if (!candidate_1!!.isDestroyed()) {
                remaining.put(candidate_1, java.lang.Boolean.TRUE)
            }
        }
        val queue: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(2), queue)
        var head: Int = 0
        var distance: Int = 0
        var found: Boolean = false
        while (head < queue.size) {
            val end: Int = queue.size
            while (head < end) {
                val source: GDGameLayer? = queue.get(head++)
                if (source!!.isDestroyed()) {
                    continue
                }
                if (distance == 0) {
                    this.variables!!.set(source!!.gdObject, "__linkTools.weightSum", 0)
                }
                val links: BasicArrayList = source!!.linkedGDGameLayerList
                var i: Int = 0
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        i++
                    }
                    if (!(i < links.size())) {
                        break
                    }
                    val adjacent: GDGameLayer = links.get(i) as GDGameLayer
                    if (remaining.remove(adjacent) == null) {
                        continue
                    }
                    result!!.include(adjacent)
                    this.variables!!.set(adjacent.gdObject, "__linkTools.weightSum", distance + 1)
                    queue.add(adjacent)
                    if (!found) {
                        this.pick(picked, adjacent)
                    }
                    found = true
                }
            }
            distance++
        }
        return this.inverted != found
    }

    open fun withCollisionPair(output: Int, moving: Boolean): GDInstruction? {
        this.resultNode = output
        this.pairSelection = true
        this.movingPair = moving
        return this
    }

    private fun selectPhysicsPairs(): Boolean {
        val matches: GDInstanceSelection? = this.state!!.picks(this.resultNode)
        matches!!.reset()
        val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(2), targets)
        val started: Boolean = this.type!!.equals("Physics2::CollisionStarted")
        for (layer in this.selection) {
            matches!!.consider(layer)
        }
        if (!this.inverted) {
            for (target in targets) {
                matches!!.consider(target)
            }
        }
        var found: Boolean = false
        for (layer_1 in this.selection) {
            if (layer_1!!.isDestroyed()) {
                continue
            }
            var hit: Boolean = false
            for (target_1 in targets) {
                if (layer_1 !== target_1 && !target_1!!.isDestroyed() && this.state!!.physics()!!.touching(layer_1, target_1, started)) {
                    hit = true
                    if (!this.inverted) {
                        matches!!.include(target_1)
                    }
                }
            }
            if (hit != this.inverted) {
                matches!!.include(layer_1)
                found = true
            }
        }
        return found
    }

    private fun selectPair(): Boolean {
        val matches: GDInstanceSelection? = this.state!!.picks(this.resultNode)
        matches!!.reset()
        val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(1), targets)
        for (layer in this.selection) {
            matches!!.consider(layer)
        }
        for (layer_1 in targets) {
            matches!!.consider(layer_1)
        }
        var found: Boolean = false
        for (source in this.selection) {
            if (source!!.isDestroyed()) {
                continue
            }
            var blocked: Boolean = false
            for (target in targets) {
                if (source === target || target!!.isDestroyed()) {
                    continue
                }
                val a: GDObject = source!!.gdObject
                val b: GDObject = target!!.gdObject
                val x: Double = a.X().toDouble() - a.boxOriginX * Math.abs(a.scaleX).toDouble()
                val y: Double = a.Y().toDouble() - a.boxOriginY * Math.abs(a.scaleY).toDouble()
                val u: Double = b.X().toDouble() - b.boxOriginX * Math.abs(b.scaleX).toDouble()
                val v: Double = b.Y().toDouble() - b.boxOriginY * Math.abs(b.scaleY).toDouble()
                if (x + a.width.toDouble() <= u || x >= u + b.width.toDouble() || y + a.height.toDouble() <= v || y >= v + b.height.toDouble()) {
                    continue
                }
                if (this.inverted) {
                    blocked = true
                    break
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.state!!.frameIndex() && this.previousPairX == a.X() && this.previousPairY == a.Y()) {
                        throw IllegalStateException("Collision loop did not move " + a.name)
                    }
                    this.pairFrame = this.state!!.frameIndex()
                    this.previousPairX = a.X()
                    this.previousPairY = a.Y()
                }
                matches!!.include(source)
                matches!!.include(target)
                return true
            }
            if (this.inverted && !blocked) {
                matches!!.include(source)
                found = true
            }
        }
        return found
    }

    private fun saveActionPair(source: GDGameLayer?, target: GDGameLayer?) {
        this.collisionContext!![0] = source
        this.collisionContext!![1] = target
        this.pick(this.collisionContext, source)
        val targetIndex: Int = this.collisionActionOffset + this.collisionSlot
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext!!.size) {
            this.collisionContext!![targetIndex] = target
        }
    }

    private fun filteredContact(source: GDGameLayer?, target: GDGameLayer?): Boolean {
        val a: GDObject = source!!.gdObject
        val b: GDObject = target!!.gdObject
        if (this.parameters!!.size > 4 && a.Angle().toInt() == 0 && b.Angle().toInt() == 0) {
            val tolerance: Int = if ("yes".equals(this.p(4))) 1 else 0
            return a.X() + a.width >= b.X() + tolerance && b.X() + b.width >= a.X() + tolerance && a.Y() + a.height >= b.Y() + tolerance && b.Y() + b.height >= a.Y() + tolerance
        }
        return GDInstruction.intersects(source, target)
    }

    private fun collisionSelection(picked: Array<GDGameLayer?>?): Boolean {
        val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(1), targets)
        val filter: Boolean = this.type!!.equals("CollisionNP")
        val selection: GDInstanceSelection? = this.state!!.picks(this.resultNode)
        if (filter) {
            selection!!.reset()
        }
        var matched: Boolean = false
        for (source in this.selection) {
            if (source!!.isDestroyed()) {
                continue
            }
            var overlap: Boolean = false
            for (target in targets) {
                if (source === target || target!!.isDestroyed()) {
                    continue
                }
                overlap = if (filter) this.filteredContact(source, target) else GDInstruction.intersects(source, target)
                if (overlap) {
                    if (filter && !matched && !this.inverted && this.collisionActionOffset >= 0) {
                        this.saveActionPair(source, target)
                    }
                    break
                }
            }
            if (filter) {
                selection!!.consider(source)
                if (this.inverted != overlap) {
                    if (!matched) {
                        this.pick(picked, source)
                        this.pick(this.createSource, source)
                    }
                    selection!!.include(source)
                    matched = true
                }
            } else if (overlap != this.type!!.equals("AllCollide")) {
                return this.inverted
            }
        }
        return if (filter) matched else !this.inverted
    }

    private fun colliding(picked: Array<GDGameLayer?>?): Boolean {
        val candidates: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(1), candidates)
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked!!.size) {
            val iteration: GDGameLayer? = picked!![this.collisionSlot]
            if (!candidates.contains(iteration)) {
                return this.inverted
            }
            candidates.clear()
            candidates.add(iteration)
        }
        if (this.targetCollision >= 0) {
            val hits: GDInstanceSelection? = this.state!!.picks(this.targetCollision)
            hits!!.reset()
            var found: Boolean = false
            for (second in candidates) {
                hits!!.consider(second)
                if (second!!.isDestroyed()) {
                    continue
                }
                var contact: Boolean = false
                for (first in this.selection) {
                    if (first !== second && !first!!.isDestroyed() && this.filteredContact(first, second)) {
                        contact = true
                        if (this.collisionActionOffset >= 0) {
                            this.saveActionPair(first, second)
                        } else {
                            this.pick(this.collisionContext, first)
                        }
                        if (this.collisionSlot >= 0 && this.collisionSlot < this.collisionContext!!.size) {
                            this.collisionContext!![this.collisionSlot] = second
                        }
                        break
                    }
                }
                if (contact != this.inverted) {
                    hits!!.include(second)
                    found = true
                }
            }
            return found
        }
        for (first_1 in this.selection) {
            if (first_1!!.isDestroyed()) {
                continue
            }
            for (second_1 in candidates) {
                if (first_1 === second_1 || second_1!!.isDestroyed()) {
                    continue
                }
                if (GDInstruction.intersects(first_1, second_1)) {
                    if (this.inverted) {
                        return false
                    }
                    if (this.collisionActionOffset >= 0) {
                        this.saveActionPair(first_1, second_1)
                    }
                    this.pick(picked, first_1)
                    if (this.collisionSlot >= 0 && this.collisionSlot < picked!!.size) {
                        picked!![this.collisionSlot] = second_1
                    }
                    return true
                }
            }
        }
        return this.inverted
    }

    private var cameraPointer: Int = -1

    private var previousPointerX: Int = 0

    private var previousPointerY: Int = 0

    private fun dragCamera() {
        if (this.state!!.startedTouches() > 0 && !this.state!!.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state!!.startedId(0)
            this.previousPointerX = this.state!!.touchCoordinate(this.cameraPointer, true)
            this.previousPointerY = this.state!!.touchCoordinate(this.cameraPointer, false)
        }
        if (!this.state!!.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1
            return
        }
        val name: String? = this.s(2)
        val direction: String? = this.s(3)
        val x: Int = this.state!!.touchCoordinate(this.cameraPointer, true)
        val y: Int = this.state!!.touchCoordinate(this.cameraPointer, false)
        val dx: Int = if (direction!!.equals("vertical")) 0 else this.previousPointerX - x
        val dy: Int = if (direction!!.equals("horizontal")) 0 else this.previousPointerY - y
        this.previousPointerX = x
        this.previousPointerY = y
        if (this.roomView) {
            val zoom: Double = this.state!!.cameraZoom(name)
            this.state!!.centerWorldView(name, this.state!!.cameraLeft(name) + Math.round(dx.toDouble() / zoom).toInt(), this.state!!.cameraTop(name) + Math.round(dy.toDouble() / zoom).toInt())
            return
        }
        this.setCameraOrigin(name, this.state!!.cameraLeft(name) + dx, this.state!!.cameraTop(name) + dy)
    }

    private var distanceTargets: Boolean = false

    open fun withDistanceTargets(output: Int): GDInstruction? {
        this.distanceTargets = true
        this.resultNode = output
        return this
    }

    private fun selectDistanceTargets(): Boolean {
        val result: GDInstanceSelection? = this.state!!.picks(this.resultNode)
        result!!.reset()
        this.collect(this.p(1), this.selection)
        val nearest: GDGameLayer? = this.state!!.nearestByNode.get(this.nearestNode)
        var matched: Boolean = false
        this.selected = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                this.selected++
            }
            if (!(this.selected < this.selection.size)) {
                break
            }
            val target: GDGameLayer? = this.selection.get(this.selected)
            result!!.consider(target)
            if (nearest == null || nearest === target || nearest!!.isDestroyed() || target!!.isDestroyed()) {
                continue
            }
            val dx: Double = (target!!.gdObject.CenterX() - nearest!!.gdObject.CenterX()).toDouble()
            val dy: Double = (target!!.gdObject.CenterY() - nearest!!.gdObject.CenterY()).toDouble()
            if (this.inverted != Math.hypot(dx, dy) < this.n(2)) {
                result!!.include(target)
                matched = true
            }
        }
        return matched
    }

    open fun withNearestNode(node: Int): GDInstruction? {
        this.nearestNode = node
        return this
    }

    open fun withObjectSlot(slot: Int): GDInstruction? {
        this.objectSlot = slot
        return this
    }

    private fun pick(picked: Array<GDGameLayer?>?, layer: GDGameLayer?) {
        if (this.objectSlot >= 0 && this.objectSlot < picked!!.size) {
            picked!![this.objectSlot] = layer
        }
    }

    private fun objects(name: String?, index: Int, picked: Array<GDGameLayer?>?): Boolean {
        val sceneIndex: Boolean = index >= 0 && name!!.equals(this.pointerSelection) && !name!!.isEmpty()
        if (this.arguments.get(name) is GDGameLayer) {
            this.selection.add(this.arguments.get(name) as GDGameLayer?)
        } else if (sceneIndex) {
            this.collectScene(name, this.selection)
        } else {
            this.collect(name, this.selection)
        }
        if (this.type!!.equals("VarObjet") && this.p(3)!!.contains(".Variable(") && !this.p(3)!!.startsWith(name + ".") || this.platformCollisionSelection || this.type!!.equals("Raycast") || this.type!!.equals("RaycastToPosition") || this.type!!.equals("CollisionPoint") || this.type!!.equals("PickRandomInstance") || this.type!!.equals("AjoutHasard") || this.type!!.startsWith("ObjectStack::Contains") || this.type!!.equals("ObjectStack::HasOnTop")) {
        } else if (this.objectSlot >= 0 && this.objectSlot < picked!!.size) {
            val layer: GDGameLayer? = picked!![this.objectSlot]
            if (layer != null && this.instanceFilters!!.size > 0 && name!!.equals(layer!!.gdObject.name) && !this.selection.contains(layer)) {
                return false
            }
            if (layer != null && (name!!.equals(layer!!.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear()
                this.selection.add(layer)
            }
        } else {
            for (layer_1 in picked!!) {
                if (layer_1 != null && this.instanceFilters!!.size > 0 && name!!.equals(layer_1!!.gdObject.name) && !this.selection.contains(layer_1)) {
                    return false
                }
                if (layer_1 != null && (name!!.equals(layer_1!!.gdObject.name) || this.selection.contains(layer_1))) {
                    this.selection.clear()
                    this.selection.add(layer_1)
                    break
                }
            }
        }
        if (this.createdOrbitTarget && index < 0 && this.selection.size > 1) {
            this.selection.subList(0, this.selection.size - 1)!!.clear()
        }
        if (index >= 0) {
            if (index >= this.selection.size) {
                this.selection.clear()
            } else {
                val layer_2: GDGameLayer? = this.selection.get(index)
                this.selection.clear()
                if (!sceneIndex || this.state!!.overPointer(layer_2, this.util!!.MouseX(), this.util!!.MouseY())) {
                    this.selection.add(layer_2)
                    if (sceneIndex) {
                        for (node in this.instanceFilters!!) {
                            this.state!!.picks(node)!!.restrict(this.selection)
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            val action: GDExtensionExpression? = this.behaviorExpressions.get(this.type) as GDExtensionExpression?
            var i: Int = 0
            while (i < this.selection.size) {
                this.selected = i
                action!!.applyTo(this, this.selection.get(i), this.healthDefaults)
                i++
            }
            return true
        }
        if (this.pairSelection) {
            return this.selectPair()
        }
        if (this.resultNode >= 0 && (this.type!!.equals("Physics2::Collision") || this.type!!.equals("Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs()
        }
        if (this.type!!.equals("NoneCollide") || this.type!!.equals("AllCollide") || this.type!!.equals("CollisionNP") && this.resultNode >= 0) {
            return this.collisionSelection(picked)
        }
        if (this.type!!.equals("CollisionNP")) {
            return this.colliding(picked)
        }
        if (this.type!!.equals("RaycastToPosition") || this.type!!.equals("Raycast")) {
            if (this.resultNode >= 0) {
                this.state!!.picks(this.resultNode)!!.reset()
            }
            return this.raycast(picked)
        }
        if (this.resultNode >= 0 || this.type!!.equals("PickRandomInstance") || this.type!!.equals("AjoutHasard") || this.type!!.equals("EstTourne")) {
            val matches: GDInstanceSelection? = this.state!!.picks(this.resultNode)
            matches!!.reset()
            if (this.type!!.equals("PickRandomInstance") || this.type!!.equals("AjoutHasard")) {
                val chosen: Boolean = matches!!.choose(this.selection, this.state!!.instanceRandom)
                if (chosen && !this.inverted) {
                    matches!!.restrict(this.selection)
                    this.pick(picked, this.selection.get(0))
                }
                return this.inverted != chosen
            }
            if (this.type!!.equals("EstTourne")) {
                val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(1), targets)
                return matches!!.facing(this.selection, targets, this.n(2), this.inverted)
            }
            var found: Boolean = false
            this.selected = 0
            while (this.selected < this.selection.size) {
                val layer_3: GDGameLayer? = this.selection.get(this.selected)
                matches!!.consider(layer_3)
                if (!layer_3!!.isDestroyed() && this.inverted != this.test(layer_3)) {
                    matches!!.include(layer_3)
                    if (!found) {
                        if ("CollisionPoint".equals(this.type)) {
                            this.pick(picked, layer_3)
                        }
                        this.pick(this.createSource, layer_3)
                    }
                    found = true
                }
                this.selected++
            }
            return found
        }
        if (this.type!!.equals("PickNearest")) {
            this.state!!.nearestByNode.remove(this.nearestNode)
            if (this.selection.isEmpty()) {
                return false
            }
            val x: Double = this.n(1)
            val y: Double = this.n(2)
            var nearest: GDGameLayer? = this.selection.get(0)
            var best: Double = Math.hypot(nearest!!.gdObject.CenterX().toDouble() - x, nearest!!.gdObject.CenterY().toDouble() - y)
            for (candidate in this.selection) {
                val distance: Double = Math.hypot(candidate!!.gdObject.CenterX().toDouble() - x, candidate!!.gdObject.CenterY().toDouble() - y)
                if (if (this.inverted) distance > best else distance < best) {
                    nearest = candidate
                    best = distance
                }
            }
            this.pick(picked, nearest)
            if (this.nearestNode >= 0) {
                this.state!!.nearestByNode.put(this.nearestNode, nearest)
            }
            return true
        }
        if (this.nearestNode >= 0 && this.selection.contains(this.state!!.nearestByNode.get(this.nearestNode))) {
            this.selection.clear()
            this.selection.add(this.state!!.nearestByNode.get(this.nearestNode))
        }
        if (this.type!!.equals("PickedInstancesCount")) {
            return this.inverted != this.matches(this.pickedCount(name, this.selection).toDouble(), 1)
        }
        val action_1: Boolean = this.type!!.startsWith("LevelSelector::LevelSelector::") && !this.type!!.endsWith("::IsAnyLevelChosen") || this.orbitDefaults !== GDInstruction.NO_ORBIT || this.type!!.equals("ObjectStack::ObjectStack::AddOnTop") || this.type!!.equals("ObjectStack::ObjectStack::Remove") || this.type!!.equals("ObjectStack::ObjectStack::Clear") || this.type!!.startsWith("Recolorizer::") || this.type!!.equals("PlayingCard::PlayingCard::SetCardId") || this.type!!.equals("GamepadTester::GamepadTester::SetPlayerId") || this.type!!.equals("CancellableDraggable::CancellableDraggable::CancelLastDragging") || this.type!!.equals("CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || this.type!!.equals("Sticker::Sticker::Unstick") || this.type!!.equals("ObjectStack::ObjectStack::MoveInto") || this.type!!.equals("ObjectStack::ObjectStack::Shuffle") || this.type!!.equals("ThreeDFlip::ThreeDFlip::Flip") || this.type!!.equals("Territory::Territory::Initialize") || this.type!!.equals("PathPainter::PathPainter::Abort") || this.type!!.equals("PathPainter::PathPainter::Reset") || this.type!!.equals("PathPainter::PathPainter::DrawPathOnField") || this.type!!.equals("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || this.type!!.startsWith("Turret::Turret::") && !this.type!!.equals("Turret::Turret::IsMoving") || this.type!!.equals("ThreeDFlip::ThreeDFlip::FlipToSecond") || this.type!!.startsWith("Flash::Flash") && !this.type!!.endsWith("::IsFlashing") || this.type!!.equals("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || this.type!!.startsWith("VideoAction::") || this.type!!.equals("ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || this.type!!.equals("ObjectSpawner::ObjectSpawner::SpawnObject") || this.type!!.startsWith("MarchingSquares::MarchingSquaresBehavior::") && !this.type!!.endsWith("::ContainsPoint") && !this.type!!.endsWith("::CheckFieldValue") && !this.type!!.endsWith("::CheckFillOutside") || this.type!!.startsWith("PrimitiveDrawing::") || this.type!!.startsWith("Physics2::Add") && this.type!!.contains("Joint") || this.type!!.equals("Physics2::SetFixedRotation") || this.type!!.equals("Physics2::SetDynamic") || this.type!!.equals("Physics2::ApplyImpulse") || this.type!!.equals("Physics2::ApplyForceTowardPosition") || this.type!!.equals("Physics2::SetStatic") || this.type!!.equals("Physics2::LinearVelocityX") || this.type!!.equals("Physics2::LinearVelocityY") || this.type!!.equals("Physics2::LinearVelocityAngle") || this.type!!.equals("Physics2::LinearDamping") || this.type!!.equals("Physics2::ApplyForce") || this.type!!.equals("Physics2::ApplyImpulseTowardPosition") || this.type!!.equals("Physics2::ApplyPolarImpulse") || this.type!!.equals("Physics2::ApplyPolarForce") || this.type!!.equals("Physics2::ApplyTorque") || this.type!!.equals("ModVarObjet") || this.type!!.equals("OpacityCapability::OpacityBehavior::SetValue") || this.type!!.equals("Player::PlayerBehavior::PutBomb") || this.type!!.equals("Player::PlayerBehavior::AllowToWalkOnBomb") || this.type!!.equals("Player::PlayerBehavior::SeparateFromBomb") || this.type!!.equals("PauseObjectTimer") || this.type!!.equals("UnPauseObjectTimer") || this.type!!.equals("RemoveObjectTimer") || this.type!!.equals("Delete") || this.type!!.equals("ResetObjectTimer") || this.type!!.equals("SetNumberObjectVariable") || this.type!!.equals("Tween::TweenBehavior::AddObjectPositionTween2") || this.type!!.equals("Tween::TweenBehavior::AddObjectOpacityTween2") || this.type!!.equals("Tween::AddObjectOpacityTween") || this.type!!.equals("Tween::AddObjectScaleTween") || this.type!!.equals("Tween::AddObjectAngleTween") || this.type!!.equals("Tween::AddObjectPositionTween") || this.type!!.equals("Tween::AddObjectPositionXTween") || this.type!!.equals("Tween::AddObjectPositionYTween") || this.type!!.equals("Tween::TweenBehavior::AddObjectPositionXTween2") || this.type!!.equals("Tween::TweenBehavior::AddObjectPositionYTween2") || this.type!!.equals("Tween::TweenBehavior::AddObjectScaleTween2") || this.type!!.equals("SetCenter") || this.type!!.equals("SetCenterX") || this.type!!.equals("SetCenterY") || this.type!!.equals("FlippableCapability::FlippableBehavior::FlipY") || this.type!!.equals("FlippableCapability::FlippableBehavior::FlipX") || this.type!!.equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || this.type!!.equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || this.type!!.equals("ActivateBehavior") || this.type!!.startsWith("TopDownMovementBehavior::Simulate") || this.type!!.equals("AdvancedJump::HorizontalDash::SimulateDashKey") || this.type!!.equals("AdvancedJump::DiveDash::SimulateDiveKey") || this.type!!.startsWith("HedgehogPlatformer::HedgehogCharacter::Simulate") || this.type!!.equals("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || this.type!!.equals("PlatformBehavior::SimulateLeftKey") || this.type!!.equals("PlatformBehavior::SimulateRightKey") || this.type!!.equals("PlatformBehavior::SimulateJumpKey") || this.type!!.equals("PlatformBehavior::SimulateUpKey") || this.type!!.equals("PlatformBehavior::SimulateDownKey") || this.type!!.equals("PlatformBehavior::SimulateLadderKey") || this.type!!.equals("TextContainerCapability::TextContainerBehavior::SetValue") || this.type!!.equals("TextInput::TextInputObject::SetText") || this.type!!.equals("TextInput::TextInputObject::Focus") || this.type!!.equals("TextObject::String") || this.type!!.equals("EnableEffect") || this.type!!.equals("SetEffectStringParameter") || this.type!!.equals("SetEffectDoubleParameter") || this.type!!.equals("SnapToGrid::SnapObjectToVirtualGrid") || this.type!!.equals("SetStringObjectVariable") || this.type!!.equals("SetBooleanObjectVariable") || this.type!!.equals("SetObjectVariableAsBoolean") || this.type!!.equals("Sticker::Sticker::Stick") || this.type!!.equals("ToggleObjectVariableAsBoolean") || this.type!!.equals("PushStringToObjectVariable") || this.type!!.equals("PushNumberToObjectVariable") || this.type!!.equals("ObjectVariableRemoveAt") || this.type!!.equals("PlatformBehavior::SetCanJump") || this.type!!.equals("PlatformBehavior::JumpSpeed") || this.type!!.equals("PlatformBehavior::SimulateControl") || this.type!!.equals("PlatformBehavior::JumpSustainTime") || this.type!!.equals("PlatformBehavior::Gravity") || this.type!!.equals("PlatformBehavior::MaxFallingSpeed") || this.type!!.equals("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || this.type!!.equals("PlatformerTrajectory::PlatformerEvaluator::DrawJump") || this.type!!.equals("SetX") || this.type!!.equals("SetY") || this.type!!.equals("Show") || this.type!!.equals("Hide") || this.type!!.equals("BehaviorRemapper::RemapForPlatformer::SetCustom") || this.type!!.equals("PauseAnimation") || this.type!!.equals("PlayAnimation") || this.type!!.equals("AnimatableCapability::AnimatableBehavior::PauseAnimation") || this.type!!.equals("AnimatableCapability::AnimatableBehavior::PlayAnimation") || this.type!!.equals("BBText::SetWrappingWidth") || this.type!!.equals("BBText::SetColor") || this.type!!.equals("TextObject::Text::SetFontSize") || this.type!!.equals("TextObject::Scale") || this.type!!.equals("TextObject::WrappingWidth") || this.type!!.equals("ResourceBar::ResourceBar::SetValue") || this.type!!.equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || this.type!!.equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || this.type!!.equals("Tween::StopTween") || this.type!!.equals("Tween::TweenBehavior::AddObjectVariableTween3") || this.type!!.equals("Tween::TweenBehavior::AddObjectOpacityTween3") || this.type!!.startsWith("AbilityBar::AbilityBar::") && !this.type!!.endsWith("::WasTriggered") || this.type!!.equals("ScoreCounter::ScoreCounter::SetScore") || this.type!!.equals("PanelSpriteButton::PanelSpriteButton::SetLabelText") || this.type!!.equals("PanelSpriteButton::PanelSpriteButton::SetOpacity") || this.type!!.equals("PanelSpriteButton::PanelSpriteButton::Activate") || this.type!!.equals("TopDownMovementBehavior::MaxSpeed") || this.type!!.equals("TopDownMovementBehavior::Deceleration") || this.type!!.startsWith("TileMap::Set") || this.type!!.equals("TopDownMovementBehavior::IgnoreDefaultControls") || this.type!!.equals("ChangeLayer") || this.type!!.equals("ChangeScaleWidth") || this.type!!.equals("ChangeScaleHeight") || this.type!!.equals("SetXY") || this.type!!.equals("MettreXY") || this.type!!.equals("MettreX") || this.type!!.equals("MettreY") || this.type!!.equals("Health::Health::Hit") || this.type!!.equals("Health::Health::SetHealth") || this.type!!.equals("MagneticEffect::MagneticEffect::Attraction") || this.type!!.equals("MagneticEffect::MagneticEffect::StopAttraction") || this.type!!.startsWith("RectangleMovement::RectangleMovement::") && !this.type!!.contains("::Is") || this.type!!.equals("CurvedMovement::SpeedPathMovement::SetPath") || this.type!!.equals("CurvedMovement::SpeedPathMovement::SetPositionOnPath") || this.type!!.equals("CurvedMovement::SpeedPathMovement::AccelarateAt") || this.type!!.equals("AddForceVers") || this.type!!.equals("AddForceTowardObject") || this.type!!.equals("PutAroundPosition") || this.type!!.equals("PutAroundObject") || this.type!!.equals("AddForceAL") || this.type!!.equals("AddForceXY") || this.type!!.equals("ChangeScale") || this.type!!.equals("ChangePlan") || this.type!!.equals("SetZOrder") || this.type!!.equals("AnimatableCapability::AnimatableBehavior::SetSpeedScale") || this.type!!.equals("SpineObject::SpineObject::SetAnimation") || this.type!!.equals("ChangeAnimationSpeedScale") || this.type!!.equals("PlatformBehavior::MaxSpeed") || this.type!!.equals("FlipX") || this.type!!.equals("AnimatableCapability::AnimatableBehavior::SetName") || this.type!!.startsWith("Bounce::Bounce::BounceOff") || this.type!!.equals("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || this.type!!.equals("DraggablePhysics::DraggablePhysics::SetMaxForce") || this.type!!.equals("DraggablePhysics::DraggablePhysics::SetMouseButton") || this.type!!.equals("DraggablePhysics::DraggablePhysics::SetFrequency") || this.type!!.equals("DraggablePhysics::DraggablePhysics::SetDamping") || this.type!!.equals("DraggablePhysics::DraggablePhysics::ReleaseDrag") || this.type!!.equals("PanelSpriteSlider::PanelSpriteSlider::SetValue") || this.type!!.equals("PanelSpriteSlider::PanelSpriteSlider::Activate") || this.type!!.equals("ScalableCapability::ScalableBehavior::SetX") || this.type!!.equals("ScalableCapability::ScalableBehavior::SetY") || this.type!!.equals("ResizableCapability::ResizableBehavior::SetWidth") || this.type!!.equals("ResizableCapability::ResizableBehavior::SetHeight") || this.type!!.equals("FaceForward::FaceForward::SetRotationSpeed") || this.type!!.equals("Checkbox::Checkbox::SetChecked") || this.type!!.equals("DraggableSliderControl::DraggableSliderControl::SetValue") || this.type!!.equals("DraggableSliderControl::DraggableSliderControl::SetValueMax") || this.type!!.equals("BitmapText::SetTint") || this.type!!.equals("BitmapText::BitmapTextObject::SetText") || this.type!!.equals("BitmapText::BitmapTextObject::SetOpacity") || this.type!!.equals("ScalableCapability::ScalableBehavior::SetValue") || this.type!!.equals("ChangeColor") || this.type!!.equals("Opacity") || this.type!!.equals("Rotate") || this.type!!.equals("RotateTowardPosition") || this.type!!.equals("TourneVersPos") || this.type!!.equals("TourneVers") || this.type!!.equals("MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || this.type!!.equals("RotateTowardAngle") || this.type!!.equals("TiledUnitsBar::TiledUnitsBar::SetValue") || this.type!!.equals("TiledSpriteObject::Width") || this.type!!.equals("TiledSpriteObject::SetOpacity") || this.type!!.equals("TiledSpriteObject::XOffset") || this.type!!.equals("TiledSpriteObject::YOffset") || this.type!!.equals("SeparateFromObjects") || this.type!!.equals("AddForceTowardPosition") || this.type!!.equals("PathfindingBehavior::MaxSpeed") || this.type!!.equals("PathfindingBehavior::SetDestination") || this.type!!.equals("NavMeshPathfinding::MoveTo") || this.type!!.equals("CharacterMovement::ChooseAnimationDirection") || this.type!!.equals("DrawPathfinding::DrawPathfinding::DrawPathfinding") || this.type!!.equals("SetAngle") || this.type!!.equals("ChangeDirection") || this.type!!.equals("Arreter") || this.type!!.equals("ClearForces") || this.type!!.equals("ChangeSprite") || this.type!!.equals("ChangeAnimation") || this.type!!.equals("SetAnimationName") || this.type!!.equals("AnimatableCapability::AnimatableBehavior::SetIndex")
        val end: Int = this.selection.size
        this.selected = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                this.selected++
            }
            if (!(this.selected < end)) {
                break
            }
            val layer_4: GDGameLayer? = this.selection.get(this.selected)
            if (action_1) {
                if (!this.buttonFilter!!.isEmpty() && this.buttonInverted == this.buttonMatches(layer_4, this.buttonFilter)) {
                    continue
                }
                if (this.matchesNumbers(layer_4!!.gdObject) && this.matchesStrings(layer_4!!.gdObject) && this.matchesCaptions(layer_4)) {
                    this.change(layer_4)
                }
            } else if (this.pointerFilter && !this.state!!.overPointer(layer_4, this.util!!.MouseX(), this.util!!.MouseY())) {
                continue
            } else if (this.inverted != this.test(layer_4)) {
                this.pick(picked, layer_4)
                return true
            }
        }
        return action_1
    }

    private fun test(layer: GDGameLayer?): Boolean {
        if ("GamepadTester::GamepadTester::PlayerId".equals(this.type)) {
            return layer!!.gamepadTester.size > 0 && this.matches(layer!!.gamepadTester[0]!!.player.toDouble(), 1)
        }
        if ("ResizableCapability::ResizableBehavior::Width".equals(this.type)) {
            return this.matches((if (layer!!.strokeSurface === GDStrokeSurface.EMPTY) layer!!.gdObject.width else layer!!.strokeSurface.width()).toDouble(), 2)
        }
        if ("ResizableCapability::ResizableBehavior::Height".equals(this.type)) {
            return this.matches((if (layer!!.strokeSurface === GDStrokeSurface.EMPTY) layer!!.gdObject.height else layer!!.strokeSurface.height()).toDouble(), 2)
        }
        if (this.type!!.startsWith("PathPainter::PathPainter::")) {
            if (!this.state!!.fieldPaths.containsKey(layer)) {
                return false
            }
            val path: GDFieldPath? = this.state!!.fieldPaths.get(layer)
            val x: Double = this.number("CursorX()")
            val y: Double = this.number("CursorY()")
            if (path!!.step(this.state!!.frameIndex(), this.state!!.pointerDown("Left"), x, y)) {
                path!!.display(layer, x, y)
            }
            if (this.type!!.endsWith("::HasIntersectionWithBall")) {
                val fields: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), fields)
                for (field in fields) {
                    if (!field!!.isDestroyed() && path!!.intersects(field!!.field, x, y)) {
                        return true
                    }
                }
                return false
            }
            return path!!.condition(this.type)
        }
        val anyType: GDObject = layer!!.gdObject
        if (this.type!!.startsWith("PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2))
        }
        if ("ObjectStack::ObjectStack::CheckHeight".equals(this.type)) {
            return this.state!!.stack(layer)!!.size.toDouble() == this.n(2)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint".equals(this.type)) {
            return layer!!.field.contains(this.n(2), this.n(3))
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue".equals(this.type)) {
            return layer!!.field.valueAt(this.n(2), this.n(3)) > this.n(4)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside".equals(this.type)) {
            return layer!!.field.fillOutside() == this.copySetting(2)
        }
        if ("ToggleSwitch::ToggleSwitch::IsChecked".equals(this.type)) {
            return layer!!.control().checked()
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled".equals(this.type)) {
            return this.state!!.justSwitched(layer, this.state!!.checked(layer))
        }
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated".equals(this.type)) {
            return this.state!!.enabled(layer, "ButtonFSM")
        }
        if ((this.type!!.startsWith("ButtonStates::ButtonFSM::") || this.type!!.startsWith("PanelSpriteButton::PanelSpriteButton::")) && (this.type!!.endsWith("::IsIdle") || this.type!!.endsWith("::IsClicked") || this.type!!.endsWith("::IsPressed") || this.type!!.endsWith("::IsPressedOutside") || this.type!!.endsWith("::IsHovered"))) {
            val buttonBehavior: String? = if (this.type!!.startsWith("PanelSpriteButton::")) "ButtonFSM" else this.p(1)
            return this.state!!.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type)
        }
        if (this.type!!.equals("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state!!.spawner(layer)!!.spawned
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked".equals(this.type)) {
            return this.state!!.checked(layer)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".equals(this.type)) {
            return this.state!!.justSwitched(layer, true)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".equals(this.type)) {
            return this.state!!.justSwitched(layer, false)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".equals(this.type)) {
            return layer!!.isVisible() && this.state!!.hovered(layer, this.util!!.MouseX(), this.util!!.MouseY())
        }
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged".equals(this.type)) {
            return this.state!!.physics()!!.dragging(layer)
        }
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed".equals(this.type) || "MultitouchJoystick::MultitouchButton::IsPressed".equals(this.type)) {
            return this.state!!.pressing(layer)
        }
        if ("MultitouchJoystick::MultitouchButton::IsReleased".equals(this.type)) {
            return this.state!!.clicked(layer)
        }
        if ("ObjectStack::ObjectStack::Height".equals(this.type)) {
            return this.matches(this.state!!.stack(layer)!!.size.toDouble(), 2)
        }
        if ("ObjectStack::ObjectStack::IsEmpty".equals(this.type)) {
            return this.state!!.stack(layer)!!.isEmpty()
        }
        if ("ObjectStack::Contains".equals(this.type) || "ObjectStack::ContainsAt".equals(this.type) || "ObjectStack::HasOnTop".equals(this.type) || "ObjectStack::ContainsBetween".equals(this.type)) {
            val owners: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            this.collect(this.p(1), owners)
            for (candidate in this.context!!) {
                if (candidate != null && owners.contains(candidate)) {
                    owners.clear()
                    owners.add(candidate)
                    break
                }
            }
            val interval: Boolean = this.type!!.equals("ObjectStack::ContainsBetween")
            val at: Boolean = this.type!!.equals("ObjectStack::ContainsAt")
            val low: Int = if (interval || at) this.n(4).toInt() else 0
            val high: Int = if (interval) this.n(5).toInt() else if (at) low else java.lang.Integer.MAX_VALUE
            for (owner in owners) {
                val stack: ArrayList<GDGameLayer?>? = this.state!!.stack(owner)
                val position: Int = stack!!.indexOf(layer)
                if (position < 0) {
                    continue
                }
                if (this.type!!.equals("ObjectStack::HasOnTop")) {
                    if (position == stack!!.size - 1) {
                        return true
                    }
                } else if (position >= low && position <= high) {
                    return true
                }
            }
            return false
        }
        if ("ThreeDFlip::ThreeDFlip::IsFlipped".equals(this.type)) {
            return this.state!!.flipped(layer)
        }
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump".equals(this.type)) {
            return this.state!!.platforms.canCoyoteJump(layer)
        }
        if ("AbilityBar::AbilityBar::WasTriggered".equals(this.type)) {
            return layer!!.abilities.triggered(this.s(1))
        }
        if ("ScoreCounter::ScoreCounter::Score".equals(this.type)) {
            return this.matches(layer!!.score(), 1)
        }
        if (this.type!!.equals("Swipe::Swipe::IsDone")) {
            val gesture: GDInstructionState.Swipe = this.state!!.objectSwipe
            gesture.enabled = true
            return gesture.endFrame == this.state!!.frameIndex() && (gesture.end - gesture.start).toDouble() <= this.swipeSeconds * 1000.0 && gesture.measure("Length") >= this.swipeDistance
        }
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged".equals(this.type) && this.state!!.hasViewControl(layer)) {
            return this.state!!.draggingControl(layer)
        }
        if (this.type!!.startsWith("RectangleMovement::RectangleMovement::Is")) {
            return layer!!.rectanglePath.matches(this.type!!.substring((this.type!! as java.lang.String).lastIndexOf(58) + 1))
        }
        if (this.type!!.startsWith("Flash::Flash") && this.type!!.endsWith("::IsFlashing")) {
            val kind: String = this.type!!.substring(7, (this.type!! as java.lang.String).lastIndexOf("::"))
            return this.state!!.flash(layer, this.p(1), kind, 0.1)!!.running()
        }
        if (this.type!!.equals("CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state!!.curves.speed(layer), 2)
        }
        if (this.type!!.equals("Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer)
        }
        if (this.behaviorExpressions.containsKey(this.type)) {
            val node: GDNode? = this.behaviorExpressions.get(this.type)
            val args: Array<Any?> = arrayOfNulls<Any>(this.parameters!!.size + 1)
            args[1] = layer
            args[2] = this.p(1)
            val others: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            var p: Int = 2
            while (p < this.parameters!!.size) {
                this.collect(this.p(p), others)
                args[p + 1] = if (others.isEmpty()) this.s(p) else others.get(0)
                p++
            }
            node!!.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
            val result: Any? = node!!.getReturnValue()
            if (result is String && this.parameters!!.size >= 4) {
                return GDInstructionOperands.compare((result as String?)!!.compareTo(this.s(3)!!).toDouble(), this.p(2), 0.0)
            }
            if (result is Number && this.parameters!!.size >= 4 && ("=".equals(this.p(2)) || "!=".equals(this.p(2)) || this.p(2)!!.startsWith("<") || this.p(2)!!.startsWith(">"))) {
                return this.matches((result as Number?)!!.toDouble(), 2)
            }
            return java.lang.Boolean.TRUE!!.equals(result)
        }
        val entry: Int = when (this.type!!) { "Tween::Exists", "Tween::HasFinished" -> 0; "Tween::IsPlaying" -> 1; "CompareObjectTimer" -> 2; "AnimatableCapability::AnimatableBehavior::Index" -> 3; "OpacityCapability::OpacityBehavior::Value" -> 4; "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" -> 5; "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" -> 6; "TopDownMovementBehavior::IsMoving" -> 7; "Distance" -> 8; "ZOrder", "Plan" -> 9; "TileMap::TilemapJsonFile" -> 10; "TileMap::DisplayMode" -> 11; "TileMap::LayerIndex" -> 12; "Sprite" -> 13; "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" -> 14; "PathfindingBehavior::Speed" -> 15; "BehaviorActivated" -> 16; "CharacterMovement::IsMoving" -> 17; "NavMeshPathfinding::DestinationReached" -> 18; "NavMeshPathfinding::PathFound" -> 19; "Physics2::IsSleeping" -> 20; "Physics2::JointFirstObject" -> 21; "PathfindingBehavior::PathFound" -> 22; "ScalableCapability::ScalableBehavior::X" -> 23; "ScalableCapability::ScalableBehavior::Y" -> 24; "ResizableCapability::ResizableBehavior::Width" -> 25; "ResizableCapability::ResizableBehavior::Height" -> 26; "ScaleWidth" -> 27; "BBText::IsWrappingWidth" -> 28; "Video::ToggleRequested" -> 29; "Video::WasPlaying" -> 30; "Video::WasPaused" -> 31; "Video::Play" -> 32; "Video::Pause" -> 33; "Video::Mute" -> 34; "Video::Loop" -> 35; "Video::Volume" -> 36; "Video::CurrentTime" -> 37; "Opacity", "CompareOpacity", "TextObject::Opacity" -> 38; "PosX" -> 39; "PosY" -> 40; "ObjectVariableChildCount" -> 41; "BooleanObjectVariable" -> 42; "ObjectVariableAsBoolean" -> 43; "TextInput::TextInputObject::IsInputSubmitted" -> 44; "TextInput::TextInputObject::Focused" -> 45; "CompareObjectText", "TextInput::TextInputObject::Text" -> 46; "TextContainerCapability::TextContainerBehavior::Value" -> 47; "VarObjet" -> 48; "NumberObjectVariable" -> 49; "StringObjectVariable" -> 50; "IsEffectEnabled" -> 51; "Checkbox::Checkbox::IsChecked" -> 52; "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" -> 53; "LevelSelector::LevelSelector::IsAnyLevelChosen" -> 54; "TopDownMovementBehavior::XVelocity" -> 55; "TopDownMovementBehavior::YVelocity" -> 56; "Visible" -> 57; "Invisible" -> 58; "Arret" -> 59; "Animation" -> 60; "PlatformBehavior::CanJump" -> 61; "PlatformBehavior::IsJumping" -> 62; "Turret::Turret::IsMoving" -> 63; "PlatformBehavior::IsMoving" -> 64; "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> 65; "PlatformBehavior::IsFalling" -> 66; "PlatformBehavior::IsOnLadder" -> 67; "PlatformBehavior::IsOnFloor" -> 68; "PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked" -> 69; "ObjectTimerPaused" -> 70; "ObjectTimer" -> 71; "ButtonStates::ButtonFSM::IsHovered" -> 72; "PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed" -> 73; "FlippableCapability::FlippableBehavior::FlippedX" -> 74; "FlippableCapability::FlippableBehavior::FlippedY" -> 75; "HasNoForces" -> 76; "DraggableBehavior::Dragged" -> 77; "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" -> 78; "DraggableBehavior::Dropped" -> 79; "Physics2::IsStatic" -> 80; "Physics2::LinearVelocityLength" -> 81; "Physics2::CollisionStarted", "Physics2::Collision" -> 82; "CollisionPoint" -> 83; "SpineObject::SpineObject::Animation" -> 84; "AnimatableCapability::AnimatableBehavior::Name" -> 85; "AnimationName" -> 86; "SourisSurObjet", "IsCursorOnObject" -> 87; "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" -> 88; "AnimationEnded", "AnimationEnded2" -> 89; "AngleOfDisplacement", "IsTotalForceAngleAround" -> 90; else -> 91 }
        do {
            if (entry <= 0) {
                return this.state!!.tweens.finished(layer, this.s(2))
            }
            if (entry <= 1) {
                return this.state!!.tweens.playing(layer, this.s(2))
            }
            if (entry <= 2) {
                return this.matches(this.state!!.objectSeconds(layer, this.s(1)), 2)
            }
            if (entry <= 3) {
                return this.matches(anyType.animation.toDouble(), 2)
            }
            if (entry <= 4) {
                return this.matches(anyType.opacity.toDouble(), 2)
            }
            if (entry <= 5) {
                if (!(anyType is SoftJoystickInterface) || !this.state!!.pointerDown()) {
                    return false
                }
                val stick: SoftJoystickInterface = anyType as SoftJoystickInterface
                if (!this.state!!.hasPointer(stick.getId())) {
                    return false
                }
                val stickX: Double = stick.StickForceX().toDouble()
                val stickY: Double = stick.StickForceY().toDouble()
                if (Math.max(Math.abs(stickX), Math.abs(stickY)) < 0.1) {
                    return false
                }
                if (this.type!!.endsWith("8Way")) {
                    val vertical: String = if (Math.abs(stickY) > 0.4142 * Math.abs(stickX)) if (stickY < 0.0) "Down" else "Up" else ""
                    val horizontal: String = if (Math.abs(stickX) > 0.4142 * Math.abs(stickY)) if (stickX < 0.0) "Left" else "Right" else ""
                    return (vertical + horizontal).equals(this.s(1), ignoreCase = true)
                }
                val pushed: String = if (Math.abs(stickX) > Math.abs(stickY)) if (stickX < 0.0) "Left" else "Right" else if (stickY < 0.0) "Down" else "Up"
                return pushed.equals(this.s(1), ignoreCase = true)
            }
            if (entry <= 6) {
                return this.state!!.topDown.movingAround(layer, this.n(2), this.n(3))
            }
            if (entry <= 7) {
                return this.state!!.topDown.moving(layer) || layer!!.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0L || layer!!.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0L
            }
            if (entry <= 8) {
                val distanceTargets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(1), distanceTargets)
                val limit: Double = this.n(2)
                for (otherLayer in distanceTargets) {
                    if (layer !== otherLayer && !otherLayer!!.isDestroyed() && Math.hypot((otherLayer!!.gdObject.CenterX() - anyType.CenterX()).toDouble(), (otherLayer!!.gdObject.CenterY() - anyType.CenterY()).toDouble()) < limit) {
                        return true
                    }
                }
                return false
            }
            if (entry <= 9) {
                return this.matches((anyType.zOrder - anyType.placementDepthBase).toDouble(), 1)
            }
            if (entry <= 10) {
                return layer!!.tiledScene.file!!.equals(this.p(1))
            }
            if (entry <= 11) {
                return layer!!.tiledScene.mode!!.equals(this.s(1))
            }
            if (entry <= 12) {
                return this.matches(layer!!.tiledScene.index.toDouble(), 1)
            }
            if (entry <= 13) {
                return this.matches(layer!!.getIndexedAnimationInterface().getFrame().toDouble(), 1)
            }
            if (entry <= 14) {
                return this.state!!.paths.movingAround(layer, this.n(2), this.n(3))
            }
            if (entry <= 15) {
                return this.matches(this.state!!.paths.speed(layer), 2)
            }
            if (entry <= 16) {
                return this.state!!.enabled(layer, this.p(1))
            }
            if (entry <= 17) {
                return this.state!!.topDown.moving(layer) || this.state!!.enabled(layer, this.p(2)) && this.state!!.navigation.distanceSquared(layer) > 9
            }
            if (entry <= 18) {
                return this.state!!.navigation.reached(layer)
            }
            if (entry <= 19) {
                return this.state!!.navigation.found(layer)
            }
            if (entry <= 20) {
                return this.state!!.physics()!!.sleeping(layer)
            }
            if (entry <= 21) {
                return this.state!!.physics()!!.firstJointBody(layer, this.n(2).toInt())
            }
            if (entry <= 22) {
                return this.state!!.paths.found(layer)
            }
            if (entry <= 23) {
                return this.matches(anyType.scaleX.toDouble(), 2)
            }
            if (entry <= 24) {
                return this.matches(anyType.scaleY.toDouble(), 2)
            }
            if (entry <= 25) {
                return this.matches(anyType.width.toDouble(), 2)
            }
            if (entry <= 26) {
                return this.matches(anyType.height.toDouble(), 2)
            }
            if (entry <= 27) {
                return this.matches(anyType.scaleX.toDouble(), 1)
            }
            if (entry <= 28) {
                return this.matches(layer!!.textStyle().wrap.toDouble(), 1)
            }
            if (entry <= 29) {
                if (!this.state!!.overPointer(layer, this.util!!.MouseX(), this.util!!.MouseY())) {
                    return anyType.video.toggleRequested(false)
                }
                if (this.state!!.held("Space")) {
                    return anyType.video.toggleRequested(true)
                }
                if (!this.state!!.pointerReleased("Left")) {
                    return anyType.video.toggleRequested(false)
                }
                val videoControls: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(1), videoControls)
                for (button in videoControls) {
                    if (this.state!!.clicked(button)) {
                        return anyType.video.toggleRequested(true)
                    }
                }
                this.collect(this.p(2), videoControls)
                for (control in videoControls) {
                    if (this.state!!.clicked(control)) {
                        return anyType.video.toggleRequested(false)
                    }
                }
                return anyType.video.toggleRequested(this.state!!.clicked(layer))
            }
            if (entry <= 30) {
                return anyType.video.wasPlaying()
            }
            if (entry <= 31) {
                return !anyType.video.wasPlaying()
            }
            if (entry <= 32) {
                return anyType.video.playing()
            }
            if (entry <= 33) {
                return !anyType.video.playing()
            }
            if (entry <= 34) {
                return anyType.video.muted()
            }
            if (entry <= 35) {
                return anyType.video.looping()
            }
            if (entry <= 36) {
                return this.matches(anyType.video.volume(), 1)
            }
            if (entry <= 37) {
                return this.matches(anyType.video.time(), 1)
            }
            if (entry <= 38) {
                return this.matches(anyType.opacity.toDouble(), 1)
            }
            if (entry <= 39) {
                return this.matches(anyType.X().toDouble(), 1)
            }
            if (entry <= 40) {
                return this.matches(anyType.Y().toDouble(), 1)
            }
            if (entry <= 41) {
                return this.matches(this.variables!!.count(anyType, this.structurePath(this.p(1))).toDouble(), 2)
            }
            if (entry <= 42) {
                val booleanPath: String? = if (this.p(1)!!.contains("[")) this.structurePath(this.p(1)) else this.p(1)
                return (this.variables!!.has(anyType, booleanPath) && java.lang.Boolean.TRUE!!.equals(this.variables!!.get(anyType, booleanPath))) == java.lang.Boolean.parseBoolean(this.p(2))
            }
            if (entry <= 43) {
                return java.lang.Boolean.TRUE!!.equals(this.variables!!.get(anyType, this.p(1))) == java.lang.Boolean.parseBoolean(this.p(2))
            }
            if (entry <= 44) {
                return this.isSubmitted(layer)
            }
            if (entry <= 45) {
                return layer!!.getDimensionalBehavior().getAnimationBehavior().hasFocus()
            }
            if (entry <= 46) {
                return GDInstructionOperands.compare(layer!!.Text().compareTo(this.s(2)!!).toDouble(), this.p(1), 0.0)
            }
            if (entry <= 47) {
                return GDInstructionOperands.compare(layer!!.Text().compareTo(this.s(3)!!).toDouble(), this.p(2), 0.0)
            }
            if (entry <= 48) {
                if (this.p(3)!!.contains(".Variable(") || this.variables!!.get(anyType, this.p(1)) is String) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2)
                }
            }
            if (entry <= 49) {
                val objectNumber: Any? = this.variables!!.get(anyType, this.p(1))
                return this.matches(if (objectNumber is Number) (objectNumber as Number?)!!.toDouble() else 0.0, 2)
            }
            if (entry <= 50) {
                val value: String = if (this.variables!!.has(anyType, this.p(1))) this.variables!!.get(anyType, this.p(1))!!.toString() else ""
                return GDInstructionOperands.compare(value.compareTo(this.s(3)!!).toDouble(), this.p(2), 0.0)
            }
            if (entry <= 51) {
                val effect: String? = this.s(1)
                return anyType.hasEffect(effect) && !"false".equals(this.state!!.effects(layer)!!.get(effect))
            }
            if (entry <= 52) {
                return layer!!.control().checked()
            }
            if (entry <= 53) {
                return this.state!!.enabled(layer, "PanelSpriteSlider") && this.state!!.pressing(layer)
            }
            if (entry <= 54) {
                return layer!!.selector.chosen > 0
            }
            if (entry <= 55) {
                return this.matches(this.state!!.topDown.velocity(layer, true), 2)
            }
            if (entry <= 56) {
                return this.matches(this.state!!.topDown.velocity(layer, false), 2)
            }
            if (entry <= 57) {
                return layer!!.isVisible()
            }
            if (entry <= 58) {
                return !layer!!.isVisible()
            }
            if (entry <= 59) {
                return layer!!.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0L && layer!!.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0L && layer!!.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0L
            }
            if (entry <= 60) {
                return this.matches(anyType.animation.toDouble(), 1)
            }
            if (entry <= 61) {
                return this.state!!.platforms.canJump(layer)
            }
            if (entry <= 62) {
                return this.state!!.platforms.jumping(layer)
            }
            if (entry <= 63) {
                return layer!!.gdObject.turret(this.p(1)!!).moving()
            }
            if (entry <= 64) {
                return this.state!!.platforms.moving(layer)
            }
            if (entry <= 65) {
                return this.state!!.platforms.movingEvenALittle(layer)
            }
            if (entry <= 66) {
                return this.state!!.platforms.falling(layer)
            }
            if (entry <= 67) {
                return this.state!!.platforms.onLadder(layer)
            }
            if (entry <= 68) {
                return this.state!!.platforms.grounded(layer)
            }
            if (entry <= 69) {
                return this.state!!.clicked(layer)
            }
            if (entry <= 70) {
                return this.state!!.objectTimerPaused(layer, this.s(1))
            }
            if (entry <= 71) {
                return this.state!!.objectTimerReached(layer, this.s(1), this.n(2))
            }
            if (entry <= 72) {
                return this.state!!.hovered(layer, this.util!!.MouseX(), this.util!!.MouseY())
            }
            if (entry <= 73) {
                return this.state!!.pressing(layer)
            }
            if (entry <= 74) {
                return anyType.scaleX < 0.0f
            }
            if (entry <= 75) {
                return anyType.scaleY < 0.0f
            }
            if (entry <= 76) {
                return this.state!!.eventForces.speed(layer) == 0.0 && layer!!.isMovingX() == 0 && layer!!.isMovingY() == 0
            }
            if (entry <= 77) {
                return this.state!!.dragging(layer, this.p(1))
            }
            if (entry <= 78) {
                return this.state!!.dragCancelled(layer)
            }
            if (entry <= 79) {
                return this.state!!.dropped(layer)
            }
            if (entry <= 80) {
                return this.state!!.physics()!!.stationary(layer)
            }
            if (entry <= 81) {
                return this.matches(Math.hypot(this.state!!.physics()!!.velocity(layer, true), this.state!!.physics()!!.velocity(layer, false)), 2)
            }
            if (entry <= 82) {
                val colliders: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                this.collect(this.p(2), colliders)
                return this.state!!.physics()!!.touching(layer, colliders, "Physics2::CollisionStarted".equals(this.type))
            }
            if (entry <= 83) {
                return this.state!!.platforms.contains(layer, Math.round(this.n(1) + this.originX * Math.abs(anyType.scaleX).toDouble()).toInt(), Math.round(this.n(2) + this.originY * Math.abs(anyType.scaleY).toDouble()).toInt())
            }
            if (entry <= 84) {
                return GDInstructionOperands.compare(anyType.animationMixingDuration.toDouble(), this.p(1), this.n(2).toFloat().toDouble())
            }
            if (entry <= 85) {
                return GDInstructionOperands.compare(anyType.getAnimationFromIndex(anyType.animation).compareTo(this.s(3)!!).toDouble(), this.p(2), 0.0)
            }
            if (entry <= 86) {
                return this.s(1)!!.equals(anyType.getAnimationFromIndex(anyType.animation))
            }
            if (entry <= 87) {
                return this.state!!.hovered(layer, this.util!!.MouseX(), this.util!!.MouseY())
            }
            if (entry <= 88) {
                return layer!!.singleFrameEnded() || layer!!.hasAnimationEnded()
            }
            if (entry <= 89) {
                return layer!!.hasAnimationEnded()
            }
            if (entry <= 90) {
                val vx: Double = layer!!.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled().toDouble()
                val vy: Double = layer!!.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled().toDouble()
                val angle: Double = if (this.state!!.eventForces.speed(layer) > 0.0) this.state!!.eventForces.angle(layer) else Math.toDegrees(Math.atan2(vy, vx))
                if ("AngleOfDisplacement".equals(this.type)) {
                    return Math.abs(this.n(1) - (if (angle < 0.0) angle + 360.0 else angle)) < this.n(2) / 2.0
                }
                return GDInstruction.around(angle, this.n(1), this.n(2))
            }
            if (entry <= 91) {
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1)
            }
        } while (false)
        throw IllegalStateException()
    }

    private fun centerPosition(position: Int, size: Int, op: Int): Int {
        val center: Double = position.toDouble() + size.toDouble() * 0.5
        val value: Double = this.n(op + 1)
        when (this.p(op)!!) {
            "+" -> {
                return position + value.toInt()
            }
            "-" -> {
                return position - value.toInt()
            }
            "*" -> {
                return (center * value - size.toDouble() * 0.5).toInt()
            }
            "/" -> {
                return if (value == 0.0) position else (center / value - size.toDouble() * 0.5).toInt()
            }
            else -> {
                return (value - size.toDouble() * 0.5).toInt()
            }
        }
        throw IllegalStateException()
    }

    open fun reflect(factory: GDExtensionObjectList?): Boolean {
        this.collect(this.p(5), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val surface: Int = this.selection.get(0)!!.getYP()
        this.collect(this.p(2), this.selection)
        this.selected = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                this.selected++
            }
            if (!(this.selected < this.selection.size)) {
                break
            }
            val source: GDGameLayer? = this.selection.get(this.selected)
            if (source!!.isDestroyed()) {
                continue
            }
            if (!this.state!!.reflections.containsKey(source)) {
                this.state!!.reflections.put(source, HashMap<String?, GDGameLayer?>())
            }
            val copies: HashMap<String?, GDGameLayer?>? = this.state!!.reflections.get(source)
            val target: String? = this.p(1)
            val x: Int = source!!.getXP()
            val y: Int = 2 * surface - source!!.getYP() - source!!.gdObject.height + this.n(3).toInt()
            if (!copies!!.containsKey(target) || copies!!.get(target)!!.isDestroyed()) {
                copies!!.put(target, factory!!.create(this.state, x, y, this.s(7)))
            }
            val mirror: GDGameLayer? = copies!!.get(target)
            if ("yes".equals(this.p(8)) || "true".equals(this.p(8))) {
                mirror!!.setDestroyed(true)
                copies!!.remove(target)
                continue
            }
            mirror!!.setVisible(source!!.isVisible() && y.toDouble() >= source!!.getYP().toDouble() + this.n(9))
            mirror!!.reflect(source, x, y, this.n(4).toInt())
        }
        return true
    }

    private fun bounce(layer: GDGameLayer?) {
        val obstacles: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect(this.p(2), obstacles)
        for (obstacle in obstacles) {
            if (obstacle === layer || obstacle!!.isDestroyed()) {
                continue
            }
            if (obstacle!!.field !== GDMarchingField.EMPTY) {
                val shift: DoubleArray = DoubleArray(2)
                if (!GDInstruction.fieldContact(obstacle!!.field, layer, shift)) {
                    continue
                }
                val horizontal: Boolean = shift[0] != 0.0
                val sign: Int = if ((if (horizontal) shift[0] else shift[1]) < 0.0) -1 else 1
                if (horizontal) {
                    val value: Long = layer!!.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                    layer!!.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * Math.abs(value).toInt())
                } else {
                    val value_1: Long = layer!!.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                    layer!!.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * Math.abs(value_1).toInt())
                }
                this.state!!.eventForces.reflect(layer, horizontal, sign)
                layer!!.setPosition(layer!!.getXP() + shift[0].toInt(), layer!!.getYP() + shift[1].toInt(), layer!!.getZP())
                layer!!.gdObject.forceAngle = layer!!.linearVelocityAngle()
                layer!!.updateGDObject(0L)
                break
            }
            if (obstacle!!.gdObject.orbitSurface && layer!!.gdObject.Angle().toInt() == 0 && this.state!!.eventForces.speed(layer) > 0.0 && this.type!!.equals("Bounce::Bounce::BounceOff")) {
                val contact: DoubleArray = DoubleArray(3)
                if (!GDInstruction.orbitContact(obstacle!!.gdObject, layer!!.gdObject, contact)) {
                    continue
                }
                this.state!!.eventForces.reflectNormal(layer, contact[0], contact[1])
                layer!!.setPosition(layer!!.getXP() + Math.round(contact[0] * contact[2]).toInt(), layer!!.getYP() + Math.round(contact[1] * contact[2]).toInt(), layer!!.getZP())
                layer!!.updateGDObject(0L)
                break
            }
            val dx: Int = Math.min(layer!!.getX2(), obstacle!!.getX2()) - Math.max(layer!!.getXP(), obstacle!!.getXP())
            val dy: Int = Math.min(layer!!.getY2(), obstacle!!.getY2()) - Math.max(layer!!.getYP(), obstacle!!.getYP())
            if (dx < 0 || dy < 0) {
                continue
            }
            val horizontal_1: Boolean = this.type!!.endsWith("Horizontally") || !this.type!!.endsWith("Vertically") && dx < dy
            val x: Int = layer!!.getXP()
            val y: Int = layer!!.getYP()
            if (horizontal_1) {
                val sign_1: Int = if (x + layer!!.getX2() < obstacle!!.getXP() + obstacle!!.getX2()) -1 else 1
                val value_2: Long = layer!!.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                layer!!.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign_1 * Math.abs(value_2).toInt())
                this.state!!.eventForces.reflect(layer, true, sign_1)
                layer!!.setPosition(x + sign_1 * (dx + 1), y, layer!!.getZP())
            } else {
                val sign_2: Int = if (y + layer!!.getY2() < obstacle!!.getYP() + obstacle!!.getY2()) -1 else 1
                val value_3: Long = layer!!.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                layer!!.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign_2 * Math.abs(value_3).toInt())
                this.state!!.eventForces.reflect(layer, false, sign_2)
                layer!!.setPosition(x, y + sign_2 * (dy + 1), layer!!.getZP())
            }
            layer!!.gdObject.forceAngle = layer!!.linearVelocityAngle()
            layer!!.updateGDObject(0L)
            break
        }
    }

    open fun speedValue(current: Double, operator: Int): Double {
        val operand: Double = this.n(operator + 1)
        when (this.p(operator)!!) {
            "+" -> {
                return current + operand
            }
            "-" -> {
                return current - operand
            }
            "*" -> {
                return current * operand
            }
            "/" -> {
                return if (operand == 0.0) current else current / operand
            }
            else -> {
                return operand
            }
        }
        throw IllegalStateException()
    }

    private val spawnTarget: Array<GDExtensionObjectList?> = arrayOfNulls<GDExtensionObjectList>(1)

    open fun spawn(index: Int, picked: Array<GDGameLayer?>?, target: GDExtensionObjectList?): Boolean {
        this.spawnTarget[0] = target
        return this.execute(index, picked)
    }

    private fun change(layer: GDGameLayer?) {
        if (layer!!.strokeSurface !== GDStrokeSurface.EMPTY && this.type!!.startsWith("PrimitiveDrawing::")) {
            val surface: GDStrokeSurface = layer!!.strokeSurface
            when (this.type!!) {
                "PrimitiveDrawing::Drawer::ClearShapes" -> {
                    surface.clear()
                    return
                }
                "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor" -> {
                    surface.setColor(GDRichText.rgb(this.s(1)))
                    return
                }
                "PrimitiveDrawing::LineV2" -> {
                    val x: Double = this.n(3)
                    val y: Double = this.n(4)
                    val start: Boolean = surface.width() == 0 && this.state!!.pressNumber() > 0L
                    val priorX: Double = if (start) x else this.n(1)
                    val priorY: Double = if (start) y else this.n(2)
                    surface.stroke(priorX - layer!!.getXP().toDouble(), priorY - layer!!.getYP().toDouble(), x - layer!!.getXP().toDouble(), y - layer!!.getYP().toDouble(), this.n(5))
                    return
                }
                "PrimitiveDrawing::Circle" -> {
                    val centerX: Double = this.n(1) - layer!!.getXP().toDouble()
                    val centerY: Double = this.n(2) - layer!!.getYP().toDouble()
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3))
                    return
                }
                else -> {
                }
            }
        }
        if (this.fieldCellWidth > 0 && layer!!.field === GDMarchingField.EMPTY) {
            layer!!.initField(this.util!!.SceneWindowWidth(), this.util!!.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight)
            layer!!.field.setInterpolated(true)
            layer!!.field.setFill(255, 255, 255, 255)
        }
        if (this.type!!.startsWith("Flash::Flash")) {
            val kind: String = this.type!!.substring(7, (this.type!! as java.lang.String).lastIndexOf("::"))
            val flash: GDFlash? = this.state!!.flash(layer, this.p(1), kind, 0.1)
            if (this.type!!.endsWith("::Stop")) {
                flash!!.stop(layer, this.state)
            } else if (this.type!!.endsWith("::SetHalfPeriodTime")) {
                flash!!.period(this.adjusted(flash!!.period(), 2))
            } else if (this.type!!.endsWith("::Flash")) {
                val opacity: Boolean = kind.equals("FlashOpacity")
                flash!!.start(layer, this.state, this.n(if (opacity) 3 else 2), if (kind.equals("FlashColor")) this.util!!.createTint(GDInstruction.tintColor(this.s(3))) else layer!!.gdObject.basicColor, if (opacity) this.n(4) else 0.0, if (kind.equals("FlashEffect")) this.s(3) else "")
            }
            return
        }
        do {
            when (this.type!!) {
                "PlayingCard::PlayingCard::SetCardId" -> {
                    this.setCardId(layer, this.p(1), this.n(2))
                }
                "GamepadTester::GamepadTester::SetPlayerId" -> {
                    val priorId: Int = if (layer!!.gamepadTester.size == 0) 1 else layer!!.gamepadTester[0]!!.player
                    val playerId: Int = this.adjusted(priorId.toDouble(), 1).toInt()
                    layer!!.gamepadTester = arrayOf<GDGamepadTester?>(GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight))
                    layer!!.setTextGeometry(this.testerWidth, this.testerHeight)
                }
                "Player::PlayerBehavior::PutBomb" -> {
                    this.putBomb(layer)
                }
                "Player::PlayerBehavior::AllowToWalkOnBomb" -> {
                    this.bombContact(layer, true)
                }
                "Player::PlayerBehavior::SeparateFromBomb" -> {
                    this.bombContact(layer, false)
                }
                "ObjectStack::ObjectStack::MoveInto" -> {
                    val sources: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(3), sources)
                    val height: Int = this.n(2).toInt()
                    val lower: Int = this.n(5).toInt()
                    val upper: Int = this.n(6).toInt()
                    for (source in sources) {
                        GDInstruction.moveStackRange(this.state!!.stack(layer), height, this.state!!.stack(source), lower, upper)
                    }
                }
                "ObjectStack::ObjectStack::AddOnTop" -> {
                    val additions: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), additions)
                    if (this.newestStackMember && additions.size > 1) {
                        additions.subList(0, additions.size - 1)!!.clear()
                    }
                    val stack: ArrayList<GDGameLayer?>? = this.state!!.stack(layer)
                    for (addition in additions) {
                        if (!stack!!.contains(addition)) {
                            stack!!.add(addition)
                        }
                    }
                }
                "ObjectStack::ObjectStack::Remove" -> {
                    val removals: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), removals)
                    this.state!!.stack(layer)!!.removeAll(removals)
                }
                "ObjectStack::ObjectStack::Clear" -> {
                    this.state!!.stack(layer)!!.clear()
                }
                "ObjectStack::ObjectStack::Shuffle" -> {
                    val cards: ArrayList<GDGameLayer?>? = this.state!!.stack(layer)
                    var i: Int = cards!!.size - 1
                    while (i > 0) {
                        val otherIndex: Int = (Math.random() * (i + 1).toDouble()).toInt()
                        val card: GDGameLayer? = cards!!.get(i)
                        cards!!.set(i, cards!!.get(otherIndex))
                        cards!!.set(otherIndex, card)
                        i--
                    }
                }
                "ThreeDFlip::ThreeDFlip::Flip" -> {
                    layer!!.gdObject.scaleX = -layer!!.gdObject.scaleX
                }
                "ThreeDFlip::ThreeDFlip::FlipToSecond" -> {
                    this.state!!.flip(layer, "yes".equals(this.p(2)) || "true".equals(this.p(2)))
                }
                "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" -> {
                    val owner: GDObjectSpawner? = this.state!!.spawner(layer)
                    owner!!.capacity = this.adjusted(owner!!.capacity.toDouble(), 2).toInt()
                }
                "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" -> {
                    this.state!!.spawner(layer)!!.period = Math.max(0.0, this.n(2))
                }
                "ObjectSpawner::ObjectSpawner::SpawnObject" -> {
                    this.state!!.spawner(layer)!!.spawn(this.state, layer, this.spawnTarget[0])
                }
                "FlipX" -> {
                    val legacyFlip: Boolean = "yes".equals(this.p(1)) || "oui".equals(this.p(1)) || java.lang.Boolean.parseBoolean(this.p(1))
                    layer!!.gdObject.scaleX = Math.abs(layer!!.gdObject.scaleX) * (if (legacyFlip) -1 else 1).toFloat()
                }
                "FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY" -> {
                    val flip: Boolean = "yes".equals(this.p(2)) || "oui".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2))
                    if (this.type!!.endsWith("FlipY")) {
                        layer!!.gdObject.scaleY = Math.abs(layer!!.gdObject.scaleY) * (if (flip) -1 else 1).toFloat()
                    } else {
                        layer!!.gdObject.scaleX = Math.abs(layer!!.gdObject.scaleX) * (if (flip) -1 else 1).toFloat()
                    }
                }
                "MarchingSquares::MarchingSquaresBehavior::ClearField" -> {
                    layer!!.field.clear()
                }
                "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" -> {
                    layer!!.field.setCellSize(this.n(2), layer!!.field.cellHeight())
                }
                "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" -> {
                    layer!!.field.setCellSize(layer!!.field.cellWidth(), this.n(2))
                }
                "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" -> {
                    layer!!.field.setFillOutside(this.copySetting(2))
                }
                "MarchingSquares::MarchingSquaresBehavior::SetThreshold" -> {
                    layer!!.field.setThreshold(this.n(2))
                }
                "MarchingSquares::MarchingSquaresBehavior::MergeField" -> {
                    val fields: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), fields)
                    val operation: String? = this.s(4)
                    for (field in fields) {
                        if (!field!!.isDestroyed()) {
                            layer!!.field.merge(field!!.field, operation)
                        }
                    }
                }
                "MarchingSquares::MarchingSquaresBehavior::TransformField" -> {
                    layer!!.field.transform(this.n(2), this.n(3))
                }
                "MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" -> {
                    layer!!.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), if (this.p(6)!!.isEmpty()) 0.0 else this.n(6), this.type!!.endsWith("::UpsidedownFloodFrom"))
                }
                "Territory::Territory::Initialize" -> {
                    layer!!.field.initializeTerritory(19.0)
                }
                "PathPainter::PathPainter::DrawPathOnField" -> {
                    if (!this.state!!.fieldPaths.containsKey(layer)) {
                        break
                    }
                    val fields_1: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), fields_1)
                    for (field_1 in fields_1) {
                        if (!field_1!!.isDestroyed()) {
                            this.state!!.fieldPaths.get(layer)!!.deposit(field_1!!.field)
                        }
                    }
                }
                "PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset" -> {
                    if (!this.state!!.fieldPaths.containsKey(layer)) {
                        break
                    }
                    val path: GDFieldPath? = this.state!!.fieldPaths.get(layer)
                    val cursorX: Double = this.number("CursorX()")
                    val cursorY: Double = this.number("CursorY()")
                    path!!.reset(this.type!!.endsWith("::Reset") && this.state!!.pointerDown("Left"), cursorX, cursorY)
                    path!!.display(layer, cursorX, cursorY)
                }
                "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" -> {
                    this.state!!.setSwitch(layer, !this.state!!.checked(layer))
                }
                "MarchingSquares::MarchingSquaresBehavior::ClampField" -> {
                    layer!!.field.clamp(this.n(2), this.n(3))
                }
                "MarchingSquares::MarchingSquaresBehavior::SetGridValue" -> {
                    layer!!.field.setGridValue(this.n(2).toInt(), this.n(3).toInt(), this.n(4))
                }
                "MarchingSquares::MarchingSquaresBehavior::AddHill" -> {
                    layer!!.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8))
                }
                "MarchingSquares::MarchingSquaresBehavior::AddLine" -> {
                    layer!!.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false)
                }
                "MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk" -> {
                    val diskX: Double = this.n(2)
                    val diskY: Double = this.n(3)
                    layer!!.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), this.type!!.endsWith("MaskDisk"), this.type!!.endsWith("AddDisk") && "Addition".equals(this.s(6)))
                }
                "MarchingSquares::MarchingSquaresBehavior::DrawField" -> {
                    layer!!.field.draw()
                }
                "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" -> {
                    layer!!.field.updateHitboxes()
                }
                "SnapToGrid::SnapObjectToVirtualGrid" -> {
                    val cellWidth: Double = this.n(2)
                    val cellHeight: Double = this.n(3)
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break
                    }
                    val offsetX: Double = this.n(4)
                    val offsetY: Double = this.n(5)
                    val x_1: Int = Math.round(cellWidth * Math.floor((layer!!.gdObject.X().toDouble() - offsetX) / cellWidth + 0.5) + offsetX).toInt()
                    val y_1: Int = Math.round(cellHeight * Math.floor((layer!!.gdObject.Y().toDouble() - offsetY) / cellHeight + 0.5) + offsetY).toInt()
                    layer!!.setPosition(x_1, y_1, layer!!.getZP())
                    layer!!.updateGDObject(0L)
                }
                "PrimitiveDrawing::OutlineOpacity" -> {
                    if (layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        val outline: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
                        outline.outlineOpacity = Math.max(0, Math.min(255, this.adjusted(outline.outlineOpacity.toDouble(), 1).toInt()))
                    }
                }
                "PrimitiveDrawing::OutlineSize" -> {
                    if (this.drawingStyle && layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        val outlines: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
                        outlines.outlineSize = Math.max(0, this.adjusted(outlines.outlineSize.toDouble(), 1).toInt())
                        break
                    }
                    layer!!.control().thickness = Math.max(0, Math.round(this.adjusted(layer!!.control().thickness.toDouble(), 1)).toInt())
                }
                "PrimitiveDrawing::Rectangle" -> {
                    if (this.drawingStyle && layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        val rectangles: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
                        val ox: Int = if (rectangles.absolute) layer!!.getXP() else 0
                        val oy: Int = if (rectangles.absolute) layer!!.getYP() else 0
                        rectangles.rectangle(this.n(1).toInt() - ox, this.n(2).toInt() - oy, this.n(3).toInt() - ox, this.n(4).toInt() - oy)
                        break
                    }
                    this.state!!.addViewControl(layer)
                    val absolute: Boolean = layer!!.primitiveDrawing is GDPrimitiveDrawing && (layer!!.primitiveDrawing as GDPrimitiveDrawing).absolute
                    val shiftX: Int = if (absolute) layer!!.getXP() else 0
                    val shiftY: Int = if (absolute) layer!!.getYP() else 0
                    layer!!.control().rectangle(this.n(1).toInt() - shiftX, this.n(2).toInt() - shiftY, this.n(3).toInt() - shiftX, this.n(4).toInt() - shiftY, layer!!.control().outline)
                }
                "PrimitiveDrawing::FillOpacity" -> {
                    if (layer!!.field !== GDMarchingField.EMPTY) {
                        layer!!.field.setFillOpacity(this.adjusted(layer!!.field.fillOpacity().toDouble(), 1).toInt())
                    }
                    if (layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        val painter: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
                        painter.fillOpacity = Math.max(0, Math.min(255, this.adjusted(painter.fillOpacity.toDouble(), 1).toInt()))
                    }
                }
                "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle" -> {
                    if (layer!!.field !== GDMarchingField.EMPTY && this.type!!.equals("PrimitiveDrawing::FillColor")) {
                        layer!!.field.setFillColor(GDRichText.rgb(this.s(1)))
                        break
                    }
                    if (layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        val drawing: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
                        if (this.type!!.endsWith("Color")) {
                            val rgb: String? = this.s(1)
                            drawing.color(this.type!!.endsWith("FillColor"), if (";;".equals(rgb)) 0 else GDRichText.rgb(rgb))
                        } else {
                            val originX: Int = if (drawing.absolute) layer!!.getXP() else 0
                            val originY: Int = if (drawing.absolute) layer!!.getYP() else 0
                            val circle: Boolean = this.type!!.endsWith("Circle")
                            drawing.draw(circle, Math.round(this.n(1)).toInt() - originX, Math.round(this.n(2)).toInt() - originY, if (circle) 0 else Math.round(this.n(3)).toInt() - originX, if (circle) 0 else Math.round(this.n(4)).toInt() - originY, Math.round(this.n(if (circle) 3 else 5)).toInt())
                        }
                    }
                }
                "Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint" -> {
                    var jointId: Int = 0
                    if ("Physics2::AddGearJoint".equals(this.type)) {
                        jointId = this.state!!.physics()!!.gear(this)
                    } else {
                        val partners: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                        this.collect(this.p(if ("Physics2::AddMotorJoint".equals(this.type)) 2 else 4), partners)
                        if (partners.isEmpty()) {
                            break
                        }
                        jointId = this.state!!.physics()!!.connect(this.type, layer, this.sourceLayer(partners), this)
                    }
                    val output: String? = this.p(this.parameters!!.size - 1)
                    if (jointId > 0 && !output!!.isEmpty()) {
                        this.variables!!.set(this.scene, output, jointId)
                    }
                }
                "Physics2::AddMouseJoint" -> {
                    val handle: Int = this.state!!.physics()!!.mouse(layer, this.n(2), this.n(3), if (this.p(4)!!.isEmpty()) 500.0 else this.n(4), if (this.p(5)!!.isEmpty()) 10.0 else this.n(5), if (this.p(6)!!.isEmpty()) 1.0 else this.n(6))
                    if (!this.p(7)!!.isEmpty()) {
                        this.variables!!.set(this.scene, this.p(7), handle)
                    }
                }
                "Physics2::AddRevoluteJoint" -> {
                    if (!this.state!!.physics()!!.ready()) {
                        this.state!!.afterSeconds(0.0, object : Runnable {
                            public override fun run() {
                                try {
                                    this@GDInstruction.execute()
                                } catch (error: Exception) {
                                    throw IllegalStateException(error)
                                }
                            }

                        })
                        break
                    }
                    val joint: Int = this.state!!.physics()!!.pivot(layer, this.n(2), this.n(3), "yes".equals(this.p(4)), this.n(5), this.n(6), this.n(7), "yes".equals(this.p(8)), this.n(9), this.n(10))
                    if (!this.p(11)!!.isEmpty()) {
                        this.variables!!.set(this.scene, this.p(11), joint)
                    }
                }
                "Physics2::SetFixedRotation" -> {
                    this.state!!.physics()!!.fixedRotation(layer, "yes".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2)))
                }
                "Physics2::SetDynamic" -> {
                    this.state!!.physics()!!.dynamic(layer)
                }
                "Physics2::SetStatic" -> {
                    this.state!!.physics()!!.stationaryMode(layer)
                }
                "Physics2::LinearVelocityX", "Physics2::LinearVelocityY" -> {
                    val physics: GDPhysicsWorld? = this.state!!.physics()
                    val velocityX: Boolean = this.type!!.endsWith("X")
                    val v: Double = this.speedValue(physics!!.velocity(layer, velocityX), 2)
                    physics!!.velocity(layer, if (velocityX) v else physics!!.velocity(layer, true), if (velocityX) physics!!.velocity(layer, false) else v)
                }
                "Physics2::LinearVelocityAngle" -> {
                    val radians: Double = Math.toRadians(this.n(2))
                    val velocity: Double = this.n(3)
                    this.state!!.physics()!!.velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians))
                }
                "Physics2::LinearDamping" -> {
                    this.state!!.physics()!!.damping(layer, this.speedValue(this.state!!.physics()!!.damping(layer), 2))
                }
                "Physics2::ApplyForce" -> {
                    this.state!!.physics()!!.forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                }
                "Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce" -> {
                    val forceAngleRadians: Double = Math.toRadians(this.n(2))
                    val magnitude: Double = this.n(3)
                    if (this.type!!.equals("Physics2::ApplyPolarImpulse")) {
                        this.state!!.physics()!!.impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5))
                    } else {
                        this.state!!.physics()!!.forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5))
                    }
                }
                "Physics2::ApplyTorque" -> {
                    this.state!!.physics()!!.torque(layer, this.n(2))
                }
                "Physics2::ApplyImpulse" -> {
                    this.state!!.physics()!!.impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                }
                "Physics2::ApplyImpulseTowardPosition" -> {
                    this.state!!.physics()!!.impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                }
                "Physics2::ApplyForceTowardPosition" -> {
                    this.state!!.physics()!!.force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                }
                "ActivateBehavior" -> {
                    val enabled: Boolean = "yes".equals(this.p(2)) || "oui".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2))
                    if ("PlatformerObject".equals(this.p(1))) {
                        this.state!!.platforms.active(layer, enabled)
                    } else {
                        this.state!!.enableBehavior(layer, this.p(1), enabled)
                    }
                }
                "PanelSpriteButton::PanelSpriteButton::Activate" -> {
                    this.state!!.enableBehavior(layer, "ButtonFSM", "yes".equals(this.p(1)) || "oui".equals(this.p(1)) || java.lang.Boolean.parseBoolean(this.p(1)))
                }
                "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" -> {
                    this.state!!.enableBehavior(layer, "Joystick", "yes".equals(this.p(1)) || java.lang.Boolean.parseBoolean(this.p(1)))
                }
                "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" -> {
                    if (layer!!.gdObject is SoftJoystickInterface && this.state!!.startedTouches() > 0) {
                        val id: Int = this.state!!.startedId(0)
                        (layer!!.gdObject as SoftJoystickInterface).setId(id)
                        layer!!.setPosition(this.state!!.touchCoordinate(id, true) - layer!!.gdObject.width / 2, this.state!!.touchCoordinate(id, false) - layer!!.gdObject.height / 2, layer!!.getZP())
                        layer!!.updateGDObject(0L)
                        this.state!!.enableBehavior(layer, "Joystick", true)
                    }
                }
                "TileMap::SetAnimationSpeedScale" -> {
                    layer!!.tiledScene.speed = this.adjusted(layer!!.tiledScene.speed, 1)
                }
                "TileMap::SetDisplayMode" -> {
                    layer!!.tiledScene.mode = this.s(1)
                }
                "TileMap::SetLayerIndex" -> {
                    layer!!.tiledScene.index = this.adjusted(layer!!.tiledScene.index.toDouble(), 1).toInt()
                }
                "TileMap::SetTilemapJsonFile" -> {
                    layer!!.tiledScene.file = this.p(1)
                }
                "TopDownMovementBehavior::IgnoreDefaultControls" -> {
                    this.state!!.topDown.ignoreDefaultControls(layer, "yes".equals(this.p(2)) || "true".equals(this.p(2), ignoreCase = true))
                }
                "TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration" -> {
                    val speedSetting: Boolean = this.type!!.endsWith("::MaxSpeed")
                    val motionSetting: Double = this.state!!.topDown.setting(layer, speedSetting, this.initialMotionSetting)
                    this.state!!.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2))
                }
                "TopDownMovementBehavior::SimulateLeftKey" -> {
                    this.state!!.topDown.control(layer, "Left")
                }
                "TopDownMovementBehavior::SimulateRightKey" -> {
                    this.state!!.topDown.control(layer, "Right")
                }
                "TopDownMovementBehavior::SimulateUpKey" -> {
                    this.state!!.topDown.control(layer, "Up")
                }
                "TopDownMovementBehavior::SimulateDownKey" -> {
                    this.state!!.topDown.control(layer, "Down")
                }
                "TopDownMovementBehavior::SimulateControl" -> {
                    this.state!!.topDown.control(layer, this.s(2))
                }
                "AdvancedJump::HorizontalDash::SimulateDashKey" -> {
                    if (this.state!!.enabled(layer, this.p(1))) {
                        this.state!!.platforms.dash(layer)
                    }
                }
                "AdvancedJump::DiveDash::SimulateDiveKey" -> {
                    if (this.state!!.enabled(layer, this.p(1))) {
                        this.state!!.platforms.dive(layer)
                    }
                }
                "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" -> {
                    this.state!!.hedgehog.control(layer, "Left")
                }
                "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" -> {
                    this.state!!.hedgehog.control(layer, "Right")
                }
                "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" -> {
                    this.state!!.hedgehog.control(layer, "Jump")
                }
                "PlatformBehavior::SimulateLeftKey" -> {
                    this.state!!.platforms.control(layer, "Left")
                }
                "PlatformBehavior::SimulateRightKey" -> {
                    this.state!!.platforms.control(layer, "Right")
                }
                "PlatformBehavior::SimulateUpKey" -> {
                    this.state!!.platforms.control(layer, "Up")
                }
                "PlatformBehavior::SimulateDownKey" -> {
                    this.state!!.platforms.control(layer, "Down")
                }
                "PlatformBehavior::SimulateLadderKey" -> {
                    this.state!!.platforms.control(layer, "Ladder")
                }
                "PlatformBehavior::SimulateJumpKey" -> {
                    this.state!!.platforms.control(layer, "Jump")
                }
                "Tween::StopTween" -> {
                    this.state!!.tweens.stop(layer, this.s(2), "yes".equals(this.p(3)) || java.lang.Boolean.parseBoolean(this.p(3)))
                }
                "Tween::TweenBehavior::AddObjectVariableTween3" -> {
                    this.state!!.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state!!.sceneTime(), (1000.0 * this.n(6)).toLong(), "yes".equals(this.p(7)) || java.lang.Boolean.parseBoolean(this.p(7)))
                }
                "Tween::TweenBehavior::AddObjectOpacityTween3" -> {
                    this.state!!.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state!!.sceneTime(), (1000.0 * this.n(6)).toLong(), "yes".equals(this.p(7)) || java.lang.Boolean.parseBoolean(this.p(7)))
                }
                "Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween" -> {
                    this.state!!.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state!!.sceneTime(), (this.n(5) * (if (this.type!!.endsWith("Tween2")) 1000 else 1).toDouble()).toLong(), "yes".equals(this.p(6)) || "oui".equals(this.p(6)) || java.lang.Boolean.parseBoolean(this.p(6)))
                }
                "Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween" -> {
                    this.state!!.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state!!.sceneTime(), Math.round(this.n(6) * (if (this.type!!.endsWith("Tween2")) 1000 else 1).toDouble()), "yes".equals(this.p(7)) || "oui".equals(this.p(7)) || java.lang.Boolean.parseBoolean(this.p(7)))
                }
                "Tween::AddObjectAngleTween" -> {
                    this.state!!.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state!!.sceneTime(), this.n(5).toLong(), "yes".equals(this.p(6)) || "oui".equals(this.p(6)))
                }
                "Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween" -> {
                    this.state!!.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state!!.sceneTime(), (this.n(6) * (if (this.type!!.endsWith("Tween2")) 1000 else 1).toDouble()).toLong(), "yes".equals(this.p(7)) || "oui".equals(this.p(7)))
                }
                "Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2" -> {
                    this.state!!.tweens.start(layer, this.s(2), this.type!!.endsWith("XTween2"), this.n(3), this.s(4), this.state!!.sceneTime(), (this.n(5) * 1000.0).toLong(), "yes".equals(this.p(6)) || "oui".equals(this.p(6)) || java.lang.Boolean.parseBoolean(this.p(6)))
                }
                "Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween" -> {
                    this.state!!.tweens.start(layer, this.s(2), this.type!!.endsWith("XTween"), this.n(3), this.s(4), this.state!!.sceneTime(), this.n(5).toLong(), "yes".equals(this.p(6)) || "oui".equals(this.p(6)))
                }
                "SetCenter", "SetCenterX", "SetCenterY" -> {
                    val x_2: Int = if (this.type!!.equals("SetCenterY")) layer!!.getXP() else this.centerPosition(layer!!.getXP(), layer!!.gdObject.width, 1)
                    val y_2: Int = if (this.type!!.equals("SetCenterX")) layer!!.getYP() else this.centerPosition(layer!!.getYP(), layer!!.gdObject.height, if (this.type!!.equals("SetCenter")) 3 else 1)
                    layer!!.setPosition(x_2, y_2, layer!!.getZP())
                    layer!!.updateGDObject(0L)
                }
                "PlatformBehavior::MaxSpeed" -> {
                    this.state!!.platforms.setMaximumSpeed(layer, this.speedValue(this.state!!.platforms.maximumSpeed(layer), 2))
                }
                "SpineObject::SpineObject::SetAnimation" -> {
                    val duration: Float = this.adjusted(layer!!.gdObject.animationMixingDuration.toDouble(), 1).toFloat()
                    if (java.lang.Float.isFinite(duration)) {
                        layer!!.gdObject.animationMixingDuration = Math.max(0.0f, duration)
                    }
                }
                "ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale" -> {
                    layer!!.gdObject.timeScale = this.speedValue(layer!!.gdObject.timeScale.toDouble(), if ("ChangeAnimationSpeedScale".equals(this.type)) 1 else 2).toFloat()
                }
                "Show", "Hide" -> {
                    layer!!.setVisible(this.type!!.equals("Show"))
                }
                "PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation" -> {
                    layer!!.pauseAnimation()
                }
                "PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation" -> {
                    layer!!.animationPaused = false
                }
                "ChangeSprite" -> {
                    layer!!.changeFrame(this.n(2).toInt())
                }
                "ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex" -> {
                    val animationOperand: Int = if ("ChangeAnimation".equals(this.type)) 2 else 3
                    if ("=".equals(this.p(animationOperand - 1)) && this.p(animationOperand)!!.startsWith("\"")) {
                        if (layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation(this.s(animationOperand)!!))) {
                            layer!!.resetAnimation()
                        }
                        break
                    }
                    val oldAnimation: Int = layer!!.gdObject.animation
                    val change: Int = this.n(animationOperand).toInt()
                    var nextAnimation: Int = 0
                    when (this.p(animationOperand - 1)!!) {
                        "+" -> {
                            nextAnimation = oldAnimation + change
                        }
                        "-" -> {
                            nextAnimation = oldAnimation - change
                        }
                        "*" -> {
                            nextAnimation = oldAnimation * change
                        }
                        "/" -> {
                            if (change == 0) {
                                return
                            }
                            nextAnimation = oldAnimation / change
                        }
                        else -> {
                            nextAnimation = change
                        }
                    }
                    if (layer!!.gdObject.setAnimationByIndex(nextAnimation)) {
                        layer!!.resetAnimation()
                    }
                }
                "AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName" -> {
                    val nameIndex: Int = if (this.type!!.equals("SetAnimationName")) 1 else 3
                    if (layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation(this.s(nameIndex)!!))) {
                        layer!!.resetAnimation()
                    }
                }
                "TextContainerCapability::TextContainerBehavior::SetValue" -> {
                    layer!!.setText(this.s(3))
                }
                "TextInput::TextInputObject::Focus" -> {
                    GDTextInputFocus.getInstance()!!.focus(layer)
                }
                "TextInput::TextInputObject::SetText", "TextObject::String" -> {
                    layer!!.setText((if ("+".equals(this.p(1))) layer!!.Text() + this.s(2) else this.s(2)))
                }
                "PlatformBehavior::JumpSpeed" -> {
                    this.state!!.platforms.jumpSpeed(layer, this.adjusted(this.state!!.platforms.jumpSpeed(layer), 2))
                }
                "PlatformBehavior::Gravity" -> {
                    this.state!!.platforms.gravity(layer, this.adjusted(this.state!!.platforms.gravity(layer), 2))
                }
                "PlatformBehavior::MaxFallingSpeed" -> {
                    this.state!!.platforms.maxFall(layer, this.adjusted(this.state!!.platforms.maxFall(layer), 2))
                }
                "PlatformBehavior::JumpSustainTime" -> {
                    this.state!!.platforms.sustain(layer, this.adjusted(this.state!!.platforms.sustain(layer), 2))
                }
                "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" -> {
                    this.state!!.platforms.jumpHeight(layer, this.n(2))
                }
                "PlatformerTrajectory::PlatformerEvaluator::DrawJump" -> {
                    val jumpPainters: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), jumpPainters)
                    for (jumpPainter in jumpPainters) {
                        if (jumpPainter!!.primitiveDrawing is GDPrimitiveDrawing) {
                            this.state!!.platforms.drawJump(layer, jumpPainter!!.primitiveDrawing as GDPrimitiveDrawing)
                        }
                    }
                }
                "PrimitiveDrawing::Drawer::ClearShapes" -> {
                    if (layer!!.primitiveDrawing is GDPrimitiveDrawing) {
                        (layer!!.primitiveDrawing as GDPrimitiveDrawing).clearShapes()
                    }
                }
                "PlatformBehavior::SetCanJump" -> {
                    this.state!!.platforms.allowJump(layer)
                }
                "PlatformBehavior::SimulateControl" -> {
                    this.state!!.platforms.control(layer, this.s(2))
                }
                "ChangeLayer" -> {
                    val destination: String? = this.s(1)
                    val anyType: GDObject = layer!!.gdObject
                    if (destination!!.equals(anyType.gdLayerName)) {
                        break
                    }
                    val offset: Int = this.state!!.layerDepthOffset(destination)
                    anyType.gdLayerName = destination
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        val logical: Int = anyType.zOrder - anyType.placementDepthBase
                        anyType.placementDepthBase = offset
                        anyType.zOrder = logical + offset
                        if (layer!!.getZP() != anyType.zOrder) {
                            layer!!.setPosition(layer!!.getXP(), layer!!.getYP(), anyType.zOrder)
                            this.state!!.updateDepth(layer)
                        }
                    }
                }
                "SetXY", "MettreXY" -> {
                    if ("+".equals(this.p(1)) && "+".equals(this.p(3))) {
                        this.state!!.eventForces.moveBy(layer, this.n(2), this.n(4), this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                        break
                    }
                    val nextX: Int = (this.n(2) * (if ("*".equals(this.p(1))) layer!!.gdObject.X() else 1).toDouble()).toInt()
                    val nextY: Int = (this.n(4) * (if ("*".equals(this.p(3))) layer!!.gdObject.Y() else 1).toDouble()).toInt()
                    layer!!.gdObject.setX(nextX)
                    layer!!.gdObject.setY(nextY)
                    layer!!.updatePosition()
                }
                "SetX", "SetY", "MettreX", "MettreY" -> {
                    val horizontal: Boolean = this.type!!.equals("MettreX") || this.type!!.equals("SetX")
                    val current: Int = if (horizontal) layer!!.gdObject.X() else layer!!.gdObject.Y()
                    val operand: Double = this.n(2)
                    var result: Int = 0
                    when (this.p(1)!!) {
                        "=", "" -> {
                            result = operand.toInt()
                        }
                        "+" -> {
                            result = (current.toDouble() + operand).toInt()
                        }
                        "-" -> {
                            result = (current.toDouble() - operand).toInt()
                        }
                        "*" -> {
                            result = (current.toDouble() * operand).toInt()
                        }
                        "/" -> {
                            if (operand == 0.0) {
                                return
                            }
                            result = (current.toDouble() / operand).toInt()
                        }
                        else -> {
                            throw IllegalArgumentException(this.p(1))
                        }
                    }
                    if (horizontal) {
                        layer!!.gdObject.setX(result)
                    } else {
                        layer!!.gdObject.setY(result)
                    }
                    layer!!.updatePosition()
                }
                "VideoAction::Play" -> {
                    layer!!.gdObject.video.play()
                }
                "VideoAction::Pause" -> {
                    layer!!.gdObject.video.pause()
                }
                "VideoAction::Mute" -> {
                    layer!!.gdObject.video.mute("yes".equals(this.p(1), ignoreCase = true) || "true".equals(this.p(1), ignoreCase = true))
                }
                "VideoAction::Loop" -> {
                    layer!!.gdObject.video.loop("yes".equals(this.p(1), ignoreCase = true) || "true".equals(this.p(1), ignoreCase = true))
                }
                "VideoAction::SetVolume" -> {
                    layer!!.gdObject.video.volume(this.adjusted(layer!!.gdObject.video.volume(), 1))
                }
                "VideoAction::SetTime" -> {
                    layer!!.gdObject.video.seek(this.adjusted(layer!!.gdObject.video.time(), 1))
                }
                "ModVarObjet", "SetNumberObjectVariable" -> {
                    val field_2: String? = if (this.p(1)!!.contains("[")) this.structurePath(this.p(1)) else this.p(1)
                    val number: Double = this.n(3)
                    val priorNumber: Double = if ("=".equals(this.p(2)) || !this.variables!!.has(layer!!.gdObject, field_2)) 0.0 else (this.variables!!.get(layer!!.gdObject, field_2) as Number?)!!.toDouble()
                    var updated: Double = 0.0
                    when (this.p(2)!!) {
                        "+" -> {
                            updated = priorNumber + number
                        }
                        "-" -> {
                            updated = priorNumber - number
                        }
                        "*" -> {
                            updated = priorNumber * number
                        }
                        "/" -> {
                            if (number == 0.0) {
                                return
                            }
                            updated = priorNumber / number
                        }
                        else -> {
                            updated = number
                        }
                    }
                    this.variables!!.set(layer!!.gdObject, field_2, updated)
                }
                "Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically" -> {
                    this.bounce(layer)
                }
                "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" -> {
                    layer!!.control().setMaximum(this.adjusted(layer!!.control().maximum(), 1))
                }
                "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" -> {
                    if (layer!!.viewControl.isMeter()) {
                        layer!!.control().setValue(this.adjusted(layer!!.control().value(), 1))
                        break
                    }
                    layer!!.setBarValue(this.adjusted(layer!!.barValue(), 1))
                }
                "ResourceBar::ResourceBar::SetValue" -> {
                    layer!!.setBarValue(this.adjusted(layer!!.barValue(), 1))
                }
                "AbilityBar::AbilityBar::AddAbility" -> {
                    layer!!.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), this.n(6).toInt())
                }
                "AbilityBar::AbilityBar::SetLocked" -> {
                    layer!!.abilities.lock(this.s(1), "yes".equals(this.p(2)) || "oui".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2)))
                }
                "AbilityBar::AbilityBar::SetHighlighted" -> {
                    layer!!.abilities.highlight(this.s(1), "yes".equals(this.p(2)) || "oui".equals(this.p(2)) || java.lang.Boolean.parseBoolean(this.p(2)))
                }
                "AbilityBar::AbilityBar::ResetAllCooldowns" -> {
                    layer!!.abilities.reset()
                }
                "ScoreCounter::ScoreCounter::SetScore" -> {
                    layer!!.setScore(this.adjusted(layer!!.score(), 1))
                }
                "PanelSpriteButton::PanelSpriteButton::SetLabelText" -> {
                    if (layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation(this.s(1)!!))) {
                        layer!!.resetAnimation()
                    }
                }
                "TextObject::Text::SetFontSize" -> {
                    layer!!.textStyle().fontPixels = this.adjusted(layer!!.textStyle().fontPixels, 1)
                    layer!!.textStyle().refreshDimensions()
                }
                "TextObject::Scale" -> {
                    layer!!.textStyle().fontScale = Math.abs(this.adjusted(layer!!.textStyle().fontScale, 1))
                    layer!!.textStyle().refreshDimensions()
                }
                "TextObject::WrappingWidth" -> {
                    layer!!.textStyle().naturalWrap = this.adjusted(layer!!.textStyle().naturalWrap, 1)
                    layer!!.textStyle().refreshDimensions()
                }
                "BBText::SetWrappingWidth" -> {
                    layer!!.textStyle().wrap = Math.max(0, this.adjusted(layer!!.textStyle().wrap.toDouble(), 1).toInt())
                }
                "BBText::SetColor" -> {
                    layer!!.textStyle().color = GDRichText.rgb(this.s(1))
                }
                "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" -> {
                    this.orbit(layer)
                }
                "ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight" -> {
                    layer!!.gdObject.scaleY = Math.max(0.0, this.adjusted(layer!!.gdObject.scaleY.toDouble(), if (this.type!!.equals("ChangeScaleHeight")) 1 else 2)).toFloat()
                    layer!!.setScalable()
                    layer!!.updateGDObject(0L)
                    layer!!.updateSize()
                }
                "ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth" -> {
                    layer!!.setScaleWidth(Math.max(0.0, this.adjusted(layer!!.gdObject.scaleX.toDouble(), if (this.type!!.equals("ChangeScaleWidth")) 1 else 2)).toFloat())
                }
                "ChangeScale" -> {
                    val scaleValue: Float = this.n(2).toFloat()
                    layer!!.gdObject.scaleX = scaleValue
                    layer!!.gdObject.scaleY = scaleValue
                    layer!!.updateSize()
                }
                "LevelSelector::LevelSelector::SetUnlockedLevelCount" -> {
                    layer!!.selector.unlocked = this.adjusted(layer!!.selector.unlocked.toDouble(), 1).toInt()
                }
                "LevelSelector::LevelSelector::SetStarsFromArray" -> {
                    val starPath: String? = this.structurePath(this.p(1))
                    val stars: Any? = this.variables!!.get(this.owner(starPath), starPath)
                    if (stars is Array<*>) {
                        layer!!.selector.setStars(stars as Array<Any?>?)
                    }
                }
                "LevelSelector::LevelSelector::GoToPageOfLevel" -> {
                    layer!!.selector.goToLevel(this.n(1).toInt())
                }
                "SetZOrder", "ChangePlan" -> {
                    val operandZ: Double = this.n(2)
                    layer!!.gdObject.zOrder = (if ("+".equals(this.p(1))) layer!!.gdObject.zOrder.toDouble() + operandZ else if ("-".equals(this.p(1))) layer!!.gdObject.zOrder.toDouble() - operandZ else operandZ).toInt()
                    if ("=".equals(this.p(1))) {
                        layer!!.gdObject.zOrder += layer!!.gdObject.placementDepthBase
                    }
                    if (layer!!.getZP() != layer!!.gdObject.zOrder) {
                        layer!!.moveDXYZ(0, 0, layer!!.gdObject.zOrder - layer!!.getZP())
                        this.state!!.updateDepth(layer)
                    }
                }
                "Health::Health::Hit" -> {
                    val hitArgs: Array<Any?> = arrayOf<Any?>(this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4))
                    this.behaviorExpressions.get(this.type)!!.processExtensionParams(hitArgs, IntArray(6), LongArray(6), FloatArray(6))
                }
                "Health::Health::SetHealth" -> {
                    val healthArgs: Array<Any?> = arrayOf<Any?>("", layer, this.p(1), this.n(2))
                    this.behaviorExpressions.get(this.type)!!.processExtensionParams(healthArgs, IntArray(4), LongArray(4), FloatArray(4))
                }
                "Turret::Turret::MoveClockwise" -> {
                    layer!!.gdObject.turret(this.p(1)!!).moveClockwise()
                }
                "Turret::Turret::MoveCounterClockwise" -> {
                    layer!!.gdObject.turret(this.p(1)!!).moveCounterClockwise()
                }
                "Turret::Turret::MoveToward" -> {
                    layer!!.gdObject.turret(this.p(1)!!).moveToward(layer!!.gdObject, this.n(2), this.n(3), this.n(4))
                }
                "Turret::Turret::SetAimingAngleToward" -> {
                    layer!!.gdObject.turret(this.p(1)!!).aimToward(layer, this.n(2), this.n(3))
                }
                "Turret::Turret::SetAimingAngle" -> {
                    layer!!.gdObject.turret(this.p(1)!!).aim(layer, this.n(2))
                }
                "PutAroundObject" -> {
                    val centers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(1), centers)
                    if (centers.isEmpty()) {
                        break
                    }
                    val pivot: GDObject = this.sourceLayer(centers)!!.gdObject
                    val radius: Double = this.n(2)
                    val bearing: Double = Math.toRadians(this.n(3))
                    layer!!.setPosition(Math.round(pivot.CenterX().toDouble() + radius * Math.cos(bearing)).toInt() - layer!!.gdObject.width / 2, Math.round(pivot.CenterY().toDouble() + radius * Math.sin(bearing)).toInt() - layer!!.gdObject.height / 2, layer!!.getZP())
                    layer!!.updateGDObject(0L)
                }
                "PutAroundPosition" -> {
                    val radius_1: Double = this.n(3)
                    val bearing_1: Double = Math.toRadians(this.n(4))
                    layer!!.setPosition(Math.round(this.n(1) + radius_1 * Math.cos(bearing_1)).toInt() - layer!!.gdObject.width / 2, Math.round(this.n(2) + radius_1 * Math.sin(bearing_1)).toInt() - layer!!.gdObject.height / 2, layer!!.getZP())
                    layer!!.updateGDObject(0L)
                }
                "MagneticEffect::MagneticEffect::StopAttraction" -> {
                    this.state!!.attracted.remove(layer)
                }
                "MagneticEffect::MagneticEffect::Attraction" -> {
                    val magnets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), magnets)
                    if (magnets.isEmpty()) {
                        break
                    }
                    val magnet: GDGameLayer? = this.sourceLayer(magnets)
                    val magneticX: Double = (magnet!!.gdObject.CenterX() - layer!!.gdObject.CenterX()).toDouble()
                    val magneticY: Double = (magnet!!.gdObject.CenterY() - layer!!.gdObject.CenterY()).toDouble()
                    val separation: Double = Math.hypot(magneticX, magneticY)
                    if (separation < this.n(3)) {
                        this.state!!.attracted.put(layer, java.lang.Boolean.TRUE)
                    }
                    if (this.state!!.attracted.containsKey(layer)) {
                        if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) {
                            this.state!!.eventForces.stop(layer)
                        } else {
                            val speed: Double = this.n(4)
                            if (java.lang.Double.isFinite(speed)) {
                                this.state!!.eventForces.impulse(layer, Math.toDegrees(Math.atan2(magneticY, magneticX)), speed, this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                            }
                        }
                        if (!"yes".equals(this.p(5)) && !java.lang.Boolean.parseBoolean(this.p(5)) && separation >= this.n(3)) {
                            this.state!!.attracted.remove(layer)
                        }
                    }
                }
                "RectangleMovement::RectangleMovement::ToogleClockwise" -> {
                    layer!!.rectanglePath.toggle()
                }
                "RectangleMovement::RectangleMovement::TeleportToCorner" -> {
                    layer!!.rectanglePath.corner(this.s(2))
                }
                "RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" -> {
                    layer!!.rectanglePath.set(this.type!!.substring((this.type!! as java.lang.String).lastIndexOf(58) + 1), this.n(2))
                }
                "CurvedMovement::SpeedPathMovement::SetPath" -> {
                    this.state!!.curves.assign(layer, this.s(2), "yes".equals(this.p(4)) || "true".equals(this.p(4)))
                }
                "CurvedMovement::SpeedPathMovement::SetPositionOnPath" -> {
                    this.state!!.curves.position(layer, this.n(3))
                }
                "CurvedMovement::SpeedPathMovement::AccelarateAt" -> {
                    this.state!!.curves.accelerate(layer, this.n(2), this.n(3))
                }
                "TourneVers", "AddForceTowardObject", "AddForceVers" -> {
                    val destinations: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(1), destinations)
                    if (destinations.isEmpty()) {
                        break
                    }
                    val target: GDObject = destinations.get(0)!!.gdObject
                    val heading: Double = Math.toDegrees(Math.atan2((target.CenterY() - layer!!.gdObject.CenterY()).toDouble(), (target.CenterX() - layer!!.gdObject.CenterX()).toDouble()))
                    if ("TourneVers".equals(this.type)) {
                        if (target.CenterX() != layer!!.gdObject.CenterX() || target.CenterY() != layer!!.gdObject.CenterY()) {
                            layer!!.gdObject.setAngle(Math.round(heading).toShort(), layer)
                        }
                        break
                    }
                    if (this.n(3) == 0.0) {
                        this.state!!.eventForces.impulse(layer, heading, this.n(2), this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                    } else if (this.type!!.equals("AddForceTowardObject") && "1".equals(this.p(3))) {
                        this.state!!.eventForces.add(layer, heading, this.n(2))
                    } else {
                        layer!!.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3))
                    }
                }
                "AddForceAL" -> {
                    if ((this.accumulatedForce || this.createdOrbitTarget || this.p(2)!!.contains(".Value(")) && this.n(3) != 0.0) {
                        this.state!!.eventForces.add(layer, this.n(1), this.n(2))
                    } else if (this.n(3) == 0.0 && !this.p(1)!!.contains("LinearVelocityAngle(")) {
                        this.state!!.eventForces.impulse(layer, this.n(1), this.n(2), this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                    } else {
                        layer!!.AddForceUsingPolarCoordinates(if (this.p(1)!!.contains("LinearVelocityAngle(")) layer!!.linearVelocityAngle().toDouble() else this.n(1), this.n(2), this.n(3))
                    }
                }
                "AddForceXY" -> {
                    val forceX: Double = this.n(1)
                    val forceY: Double = this.n(2)
                    if ("1".equals(this.p(3))) {
                        this.state!!.eventForces.setVelocity(layer, forceX, forceY)
                    } else {
                        this.state!!.eventForces.impulseXY(layer, forceX, forceY, this.util!!.globalsGameTickTimeDelayHelper.timeDelta, this.state!!.frameIndex())
                    }
                }
                "Delete" -> {
                    if (this.unlinkOnDelete) {
                        GDInstruction.unlinkAll(layer)
                    }
                    this.state!!.forgetStroke(layer)
                    this.state!!.flock.remove(layer)
                    layer!!.setDestroyed(true)
                }
                "PauseObjectTimer", "UnPauseObjectTimer" -> {
                    this.state!!.pauseObjectTimer(layer, this.s(1), "PauseObjectTimer".equals(this.type))
                }
                "RemoveObjectTimer" -> {
                    this.state!!.removeObjectTimer(layer, this.s(1))
                }
                "ResetObjectTimer" -> {
                    this.state!!.resetObjectTimer(layer, this.s(1))
                }
                "DrawPathfinding::DrawPathfinding::DrawPathfinding" -> {
                    layer!!.pathOverlay = this.state!!.paths
                }
                "PathfindingBehavior::MaxSpeed" -> {
                    this.state!!.paths.setSpeedLimit(layer, this.adjusted(this.state!!.paths.limit(layer), 2))
                }
                "CharacterMovement::ChooseAnimationDirection" -> {
                    val walking: Boolean = this.state!!.topDown.moving(layer)
                    val navigating: Boolean = this.state!!.enabled(layer, this.p(2)) && this.state!!.navigation.distanceSquared(layer) > 9
                    this.state!!.enableBehavior(layer, this.p(4), walking)
                    this.state!!.enableBehavior(layer, this.p(5), navigating)
                    if (!walking && !navigating && layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation("Idle"))) {
                        layer!!.resetAnimation()
                    }
                }
                "NavMeshPathfinding::MoveTo" -> {
                    if (this.state!!.enabled(layer, this.p(1))) {
                        this.state!!.navigation.destination(layer, Math.round(this.n(2)).toInt(), Math.round(this.n(3)).toInt())
                    }
                }
                "PathfindingBehavior::SetDestination" -> {
                    this.state!!.paths.destination(layer, this.n(3).toInt(), this.n(4).toInt())
                }
                "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" -> {
                    if (!this.creationBindings.isEmpty()) {
                        this.state!!.activateJoystick(layer, this.creationBindings.get(0))
                    }
                }
                "RotateTowardAngle" -> {
                    val fromAngle: Double = layer!!.gdObject.Angle().toDouble()
                    val angleDistance: Double = Math.IEEEremainder(this.n(1) - fromAngle, 360.0)
                    val turnLimit: Double = if (this.n(2) == 0.0) 180.0 else Math.abs(this.n(2)) * this.util!!.TimeDelta()
                    layer!!.gdObject.setAngle(Math.round(fromAngle + Math.max(-turnLimit, Math.min(turnLimit, angleDistance))).toShort(), layer)
                }
                "TiledUnitsBar::TiledUnitsBar::SetValue" -> {
                    layer!!.setUnits(this.n(2))
                }
                "TiledSpriteObject::XOffset" -> {
                    layer!!.textureOffsetX = this.adjusted(layer!!.textureOffsetX, 1)
                }
                "TiledSpriteObject::YOffset" -> {
                    layer!!.textureOffsetY = this.adjusted(layer!!.textureOffsetY, 1)
                }
                "SeparateFromObjects" -> {
                    val barriers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(1), barriers)
                    for (barrier in barriers) {
                        if (barrier !== layer && !barrier!!.isDestroyed()) {
                            if (this.state!!.navigation.containsObstacle(barrier)) {
                                this.state!!.topDown.useNavigationCollision(layer)
                            } else {
                                this.state!!.topDown.separate(layer, barrier)
                            }
                        }
                    }
                }
                "AddForceTowardPosition" -> {
                    val aimX: Double = this.n(1) - layer!!.gdObject.CenterX().toDouble()
                    val aimY: Double = this.n(2) - layer!!.gdObject.CenterY().toDouble()
                    if (aimX != 0.0 || aimY != 0.0) {
                        val targetHeading: Double = Math.toDegrees(Math.atan2(aimY, aimX))
                        if ("1".equals(this.p(4))) {
                            this.state!!.eventForces.add(layer, targetHeading, this.n(3))
                        } else {
                            this.state!!.eventForces.impulse(layer, targetHeading, this.n(3), this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                        }
                    }
                }
                "TourneVersPos", "RotateTowardPosition" -> {
                    val dx: Double = this.n(1) - layer!!.gdObject.X().toDouble() - layer!!.gdObject.width.toDouble() * 0.5
                    val dy: Double = this.n(2) - layer!!.gdObject.Y().toDouble() - layer!!.gdObject.height.toDouble() * 0.5
                    if (dx != 0.0 || dy != 0.0) {
                        val destination_1: Double = Math.toDegrees(Math.atan2(dy, dx))
                        val speed_1: Double = Math.abs(this.n(3))
                        val limit: Double = if (speed_1 == 0.0) 180.0 else speed_1 * this.util!!.TimeDelta()
                        val rotation: Double = Math.IEEEremainder(destination_1 - layer!!.gdObject.Angle().toDouble(), 360.0)
                        val angle: Double = layer!!.gdObject.Angle().toDouble() + Math.max(-limit, Math.min(limit, rotation))
                        layer!!.gdObject.setAngle(Math.round(angle).toShort(), layer)
                    }
                }
                "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" -> {
                    val setting: String? = if (this.parameters!!.size > 2 && !this.p(2)!!.isEmpty()) this.p(2) else this.p(1)
                    this.state!!.setSwitch(layer, "yes".equals(setting, ignoreCase = true) || java.lang.Boolean.parseBoolean(setting))
                }
                "DraggablePhysics::DraggablePhysics::SetMouseButton" -> {
                    this.state!!.physics()!!.dragButton(layer, this.s(3))
                }
                "DraggablePhysics::DraggablePhysics::ReleaseDrag" -> {
                    this.state!!.physics()!!.release(layer)
                }
                "DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping" -> {
                    this.state!!.physics()!!.dragSetting(layer, this.type!!.substring((this.type!! as java.lang.String).lastIndexOf("::") + 2), this.n(3))
                }
                "FaceForward::FaceForward::SetRotationSpeed" -> {
                    this.variables!!.set(layer!!.gdObject, "__behavior." + this.p(1) + ".RotationSpeed", this.n(2))
                }
                "PanelSpriteSlider::PanelSpriteSlider::SetValue" -> {
                    this.state!!.panelControls.set(layer, this.n(2))
                }
                "PanelSpriteSlider::PanelSpriteSlider::Activate" -> {
                    this.state!!.enableBehavior(layer, "PanelSpriteSlider", "yes".equals(this.p(1)) || "oui".equals(this.p(1)) || java.lang.Boolean.parseBoolean(this.p(1)))
                }
                "Checkbox::Checkbox::SetChecked" -> {
                    layer!!.control().setChecked(this.copySetting(2))
                }
                "DraggableSliderControl::DraggableSliderControl::SetValue" -> {
                    val inputValue: Double = Math.min(this.n(2), this.state!!.sliderMaximum.getOrDefault(layer, java.lang.Double.MAX_VALUE)!!)
                    this.state!!.sliderValues.put(layer, inputValue)
                    if (this.state!!.hasViewControl(layer)) {
                        layer!!.control().setValue(inputValue)
                    }
                }
                "DraggableSliderControl::DraggableSliderControl::SetValueMax" -> {
                    val maximum: Double = this.n(2)
                    this.state!!.sliderMaximum.put(layer, maximum)
                    this.state!!.sliderValues.put(layer, Math.min(maximum, this.state!!.sliderValues.getOrDefault(layer, 0.0)!!))
                    if (this.state!!.hasViewControl(layer)) {
                        layer!!.control().setMaximum(maximum)
                    }
                }
                "BitmapText::SetTint" -> {
                    layer!!.bitmapText.setTint(GDInstruction.tintColor(this.s(1)))
                }
                "BitmapText::BitmapTextObject::SetText" -> {
                    layer!!.bitmapText.setText((if ("+".equals(this.p(1))) layer!!.bitmapText.text() else "") + this.s(2))
                }
                "BehaviorRemapper::RemapForPlatformer::SetCustom" -> {
                    this.state!!.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6))
                }
                "Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize" -> {
                    this.recolor(layer)
                }
                "Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor" -> {
                    layer!!.recolorizer = GDRecolorizer.EMPTY
                }
                "ChangeColor" -> {
                    val tint: Int = if (this.p(1)!!.contains("RandomColor::")) -16777216 or this.util!!.Random(16777215) else GDInstruction.tintColor(this.s(1))
                    layer!!.gdObject.basicColor = this.util!!.createTint(tint)
                    layer!!.setBasicColor(layer!!.gdObject.basicColor)
                }
                "ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight" -> {
                    val changeWidth: Boolean = this.type!!.endsWith("::SetWidth")
                    val dimension: Int = Math.max(0, Math.round(this.adjusted((if (changeWidth) layer!!.gdObject.width else layer!!.gdObject.height).toDouble(), 2)).toInt())
                    layer!!.gdObject.updateSize(if (changeWidth) dimension else layer!!.gdObject.width, if (changeWidth) layer!!.gdObject.height else dimension)
                    layer!!.updateSize()
                }
                "TiledSpriteObject::Width" -> {
                    layer!!.gdObject.updateSize(Math.max(0, Math.round(this.adjusted(layer!!.gdObject.width.toDouble(), 1)).toInt()), layer!!.gdObject.height)
                    layer!!.updateSize()
                }
                "OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity" -> {
                    val operatorIndex: Int = if (this.type!!.equals("OpacityCapability::OpacityBehavior::SetValue")) 2 else 1
                    val value: Double = this.n(operatorIndex + 1)
                    var opacity_1: Double = 0.0
                    when (this.p(operatorIndex)!!) {
                        "+" -> {
                            opacity_1 = layer!!.gdObject.opacity.toDouble() + value
                        }
                        "-" -> {
                            opacity_1 = layer!!.gdObject.opacity.toDouble() - value
                        }
                        "*" -> {
                            opacity_1 = layer!!.gdObject.opacity.toDouble() * value
                        }
                        "/" -> {
                            opacity_1 = if (value == 0.0) layer!!.gdObject.opacity.toDouble() else layer!!.gdObject.opacity.toDouble() / value
                        }
                        else -> {
                            opacity_1 = value
                        }
                    }
                    layer!!.gdObject.opacity = Math.max(0.0, Math.min(255.0, opacity_1)).toFloat()
                    layer!!.updateGDObject(this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                }
                "ScalableCapability::ScalableBehavior::SetValue" -> {
                    val scale: Float = this.adjusted(layer!!.gdObject.scaleX.toDouble(), 2).toFloat()
                    layer!!.gdObject.scaleX = scale
                    layer!!.gdObject.scaleY = scale
                    layer!!.setScalable()
                    layer!!.updateGDObject(this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                }
                "Rotate" -> {
                    this.state!!.eventForces.rotate(layer, this.n(1) * this.util!!.TimeDelta())
                }
                "ChangeDirection", "SetAngle" -> {
                    val delta: Double = this.n(2)
                    val previous: Short = layer!!.gdObject.Angle()
                    layer!!.gdObject.setAngle((if ("+".equals(this.p(1))) previous.toDouble() + delta else if ("-".equals(this.p(1))) previous.toDouble() - delta else delta).toInt().toShort(), layer)
                }
                "Arreter", "ClearForces" -> {
                    this.state!!.eventForces.stop(layer)
                }
                "SetStringObjectVariable" -> {
                    val prefix: String = if ("+".equals(this.p(2)) && this.variables!!.has(layer!!.gdObject, this.p(1))) this.variables!!.get(layer!!.gdObject, this.p(1))!!.toString() else ""
                    this.variables!!.set(layer!!.gdObject, this.p(1), prefix + this.s(3))
                }
                "CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" -> {
                    if (this.selection.size == 1 || this.state!!.dropped(layer)) {
                        val milliseconds: Double = this.n(2) * (if (this.type!!.endsWith("DraggingS")) 1000 else 1).toDouble()
                        this.state!!.cancelDrag(layer, Math.round(milliseconds), this.s(3))
                    }
                }
                "Sticker::Sticker::Unstick" -> {
                    this.state!!.unstick(layer)
                }
                "Sticker::Sticker::Stick" -> {
                    val bases: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    this.collect(this.p(2), bases)
                    if (!bases.isEmpty()) {
                        var base: GDGameLayer? = this.sourceLayer(bases)
                        if (this.instanceFilters!!.size > 0 && bases.size > 1) {
                            for (candidate in bases) {
                                if (GDInstruction.intersects(layer, candidate)) {
                                    base = candidate
                                    break
                                }
                            }
                        }
                        this.state!!.stick(layer, base)
                    }
                }
                "SetObjectVariableAsBoolean", "SetBooleanObjectVariable" -> {
                    if ("Toggle".equals(this.p(2), ignoreCase = true)) {
                        this.toggle(layer!!.gdObject, this.p(1))
                    } else {
                        this.variables!!.set(layer!!.gdObject, this.p(1), java.lang.Boolean.parseBoolean(this.p(2)) || "yes".equals(this.p(2)))
                    }
                }
                "ToggleObjectVariableAsBoolean" -> {
                    this.toggle(layer!!.gdObject, this.p(1))
                }
                "PushStringToObjectVariable" -> {
                    this.variables!!.pushString(layer!!.gdObject, this.p(1), this.s(2))
                }
                "ObjectVariableRemoveAt" -> {
                    this.variables!!.resize(layer!!.gdObject, this.p(1), this.n(2).toInt(), 0.0, false)
                }
                "PushNumberToObjectVariable" -> {
                    this.variables!!.resize(layer!!.gdObject, this.p(1), 0, this.n(2), true)
                }
                else -> {
                    val effect: String? = this.s(1)
                    if (!layer!!.gdObject.hasEffect(effect)) {
                        return
                    }
                    val effects: HashMap<String?, String?>? = this.state!!.effects(layer)
                    if (this.type!!.equals("EnableEffect")) {
                        effects!!.put(effect, java.lang.Boolean.toString("yes".equals(this.p(2)) || "oui".equals(this.p(2))))
                    } else {
                        effects!!.put(effect + "/" + this.s(2), if (this.type!!.equals("SetEffectDoubleParameter")) java.lang.Double.toString(this.n(3)) else this.s(3))
                    }
                    this.applyEffectColor(layer, effect, effects)
                }
            }
        } while (false)
    }

    private fun applyEffectColor(layer: GDGameLayer?, effect: String?, effects: HashMap<String?, String?>?) {
        val color: String? = effects!!.getOrDefault(effect + "/color", "")
        if ("false".equals(effects!!.get(effect))) {
            if (effect!!.equals(effects!!.get("/activeColor")) && this.state!!.originalColors.containsKey(layer)) {
                layer!!.gdObject.basicColor = this.state!!.originalColors.remove(layer)
                layer!!.setBasicColor(layer!!.gdObject.basicColor)
                effects!!.remove("/activeColor")
            }
            return
        }
        if (color!!.isEmpty()) {
            return
        }
        var argb: Int = 0
        try {
            argb = GDInstruction.tintColor(color)
        } catch (invalidColor: NumberFormatException) {
            return
        }
        if (!this.state!!.originalColors.containsKey(layer)) {
            this.state!!.originalColors.put(layer, layer!!.gdObject.basicColor)
        }
        effects!!.put("/activeColor", effect)
        layer!!.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb)
        layer!!.setBasicColor(layer!!.gdObject.basicColor)
    }

    public override fun expressionProperty(anyType: GDObject?, name: String?): Double {
        if ("ClampCamera".equals(this.type) || "SetCameraCenterX".equals(this.type) || "SetCameraCenterY".equals(this.type)) {
            if ("X".equals(name)) {
                return (anyType!!.X() + this.state!!.cameraLeft(anyType!!.gdLayerName) - this.state!!.projectedOrigin(anyType!!.gdLayerName, true)).toDouble()
            }
            if ("Y".equals(name)) {
                return (anyType!!.Y() + this.state!!.cameraTop(anyType!!.gdLayerName) - this.state!!.projectedOrigin(anyType!!.gdLayerName, false)).toDouble()
            }
        }
        return super.expressionProperty(anyType, name)
    }

    private fun pickedViewLayer(): GDGameLayer? {
        for (layer in this.context!!) {
            if (layer != null && this.selection.contains(layer)) {
                return layer
            }
        }
        return this.selection.get(0)
    }

    private fun clampCamera() {
        val name: String? = this.s(5)
        val width: Int = this.util!!.SceneWindowWidth()
        val height: Int = this.util!!.SceneWindowHeight()
        val zoom: Double = this.state!!.cameraZoom(name)
        val visibleWidth: Int = Math.max(1, Math.round(width.toDouble() / zoom).toInt())
        val visibleHeight: Int = Math.max(1, Math.round(height.toDouble() / zoom).toInt())
        val dx: Int = (width - visibleWidth) / 2
        val dy: Int = (height - visibleHeight) / 2
        val left: Int = this.n(1).toInt() - dx
        val top: Int = this.n(2).toInt() - dy
        val right: Int = this.n(3).toInt() - dx
        val bottom: Int = this.n(4).toInt() - dy
        this.state!!.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        this.setCameraOrigin(name, GDInstruction.clamp(this.state!!.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state!!.cameraTop(name), top, bottom, visibleHeight))
    }

    open fun moveCamera(horizontal: Boolean): Boolean {
        val name: String? = this.s(3)
        val left: Int = this.state!!.cameraLeft(name)
        val top: Int = this.state!!.cameraTop(name)
        val halfSize: Int = (if (horizontal) this.util!!.SceneWindowWidth() else this.util!!.SceneWindowHeight()) / 2
        val center: Int = (if (horizontal) left else top) + halfSize
        val operand: Double = this.n(2)
        var next: Int = 0
        when (this.p(1)!!) {
            "+" -> {
                next = (center.toDouble() + operand).toInt()
            }
            "-" -> {
                next = (center.toDouble() - operand).toInt()
            }
            "*" -> {
                next = (center.toDouble() * operand).toInt()
            }
            "/" -> {
                if (operand == 0.0) {
                    return false
                }
                next = (center.toDouble() / operand).toInt()
            }
            "=", "" -> {
                next = operand.toInt()
            }
            else -> {
                throw IllegalArgumentException("Camera operator " + this.p(1))
            }
        }
        if (this.roomView) {
            this.state!!.centerWorldView(name, if (horizontal) next - halfSize else left, if (horizontal) top else next - halfSize)
        } else {
            this.setCameraOrigin(name, if (horizontal) next - halfSize else left, if (horizontal) top else next - halfSize)
        }
        return true
    }

    private fun setCameraOrigin(name: String?, nextX: Int, nextY: Int) {
        if (this.state!!.hasPhysics() || this.state!!.platforms.hasBodies()) {
            this.state!!.centerWorldView(name, nextX, nextY)
            return
        }
        val deltaX: Int = this.state!!.cameraLeft(name) - nextX
        val deltaY: Int = this.state!!.cameraTop(name) - nextY
        if (deltaX == 0 && deltaY == 0) {
            return
        }
        val manager: AllBinaryGameLayerManager? = this.state!!.layerManager
        if (manager != null) {
            var i: Int = 0
            while (i < manager!!.getSize()) {
                if (manager!!.getLayerAt(i) is GDGameLayer) {
                    val layer: GDGameLayer = manager!!.getLayerAt(i) as GDGameLayer
                    if (name!!.equals(layer.gdObject.gdLayerName)) {
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP())
                        layer.updateGDObject(this.util!!.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
                i++
            }
        }
        this.state!!.cameraX.put(name, nextX)
        this.state!!.cameraY.put(name, nextY)
    }

    private fun castViewRay(picked: Array<GDGameLayer?>?): Boolean {
        if (!this.state!!.hasViewRay) {
            throw IllegalStateException("Camera view ray unavailable")
        }
        val range: Double = this.n(2)
        if (!(range > 0.0)) {
            return false
        }
        this.collect(this.p(1), this.selection)
        var best: Int = -1
        var nearest: Double = java.lang.Double.POSITIVE_INFINITY
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < this.selection.size)) {
                break
            }
            val layer: GDGameLayer? = this.selection.get(index)
            if (layer!!.isDestroyed()) {
                continue
            }
            val anyType: GDObject = layer!!.gdObject
            if (!this.variables!!.has(anyType, "ProjectionDepth")) {
                continue
            }
            val z: Double = (this.variables!!.get(anyType, "ProjectionZ") as Number?)!!.toDouble()
            val depth: Double = (this.variables!!.get(anyType, "ProjectionDepth") as Number?)!!.toDouble()
            val hit: Double = GDInstruction.boxHit(this.state, range, anyType.X().toDouble(), anyType.Y().toDouble(), anyType.X2().toDouble(), anyType.Y2().toDouble(), z, depth)
            if (hit < nearest) {
                nearest = hit
                best = index
            }
        }
        if (best < 0) {
            return false
        }
        this.state!!.intersectionX = this.state!!.rayX + nearest * this.state!!.rayDX
        this.state!!.intersectionY = this.state!!.rayY + nearest * this.state!!.rayDY
        this.pick(picked, this.selection.get(best))
        return true
    }

    open class RayMask : java.lang.Object {
        @JvmField var name: String? = null

        @JvmField var animation: Int = 0

        @JvmField var polygons: Array<DoubleArray?>? = null

        constructor(name: String?, animation: Int, polygons: Array<DoubleArray?>?) : super() {
            this.name = name
            this.animation = animation
            this.polygons = polygons
        }

    }

    private var rayMasks: Array<GDInstruction.RayMask?>? = GDInstruction.NO_MASKS

    open fun withRayMask(name: String?, animation: Int, polygons: Array<DoubleArray?>?): GDInstruction? {
        val masks: Array<GDInstruction.RayMask?> = arrayOfNulls<GDInstruction.RayMask>(this.rayMasks!!.size + 1)
        System.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks!!.size)
        masks[this.rayMasks!!.size] = GDInstruction.RayMask(name, animation, polygons)
        this.rayMasks = masks
        return this
    }

    private fun spriteHit(anyType: GDObject?, x: Double, y: Double, dx: Double, dy: Double, far: Boolean): Double {
        for (mask in this.rayMasks!!) {
            if (!mask!!.name!!.equals(anyType!!.name) || mask!!.animation != anyType!!.animation) {
                continue
            }
            if (anyType!!.scaleX == 0.0f || anyType!!.scaleY == 0.0f) {
                return java.lang.Double.NaN
            }
            val originX: Double = (if (anyType!!.scaleX < 0.0f) anyType!!.X2() else anyType!!.X()).toDouble()
            val originY: Double = (if (anyType!!.scaleY < 0.0f) anyType!!.Y2() else anyType!!.Y()).toDouble()
            var best: Double = java.lang.Double.NaN
            for (polygon in mask!!.polygons!!) {
                val t: Double = GDInstruction.hitPolygon(polygon, (x - originX) / anyType!!.scaleX.toDouble(), (y - originY) / anyType!!.scaleY.toDouble(), dx / anyType!!.scaleX.toDouble(), dy / anyType!!.scaleY.toDouble(), far)
                if (java.lang.Double.isNaN(best) || (if (far) t > best else t < best)) {
                    best = t
                }
            }
            return best
        }
        return GDInstruction.hit(x, y, dx, dy, anyType!!.X().toDouble(), anyType!!.Y().toDouble(), anyType!!.X2().toDouble(), anyType!!.Y2().toDouble(), far)
    }

    private fun raycast(picked: Array<GDGameLayer?>?): Boolean {
        val x: Double = this.n(1)
        val y: Double = this.n(2)
        val polar: Boolean = this.type!!.equals("Raycast")
        val first: Double = this.n(3)
        val second: Double = this.n(4)
        val dx: Double = if (polar) Math.cos(Math.toRadians(first)) * second else first - x
        val dy: Double = if (polar) Math.sin(Math.toRadians(first)) * second else second - y
        val far: Boolean = this.inverted
        var best: Double = (if (far) -1 else 2).toDouble()
        var found: Int = -1
        var i: Int = 0
        while (i < this.selection.size) {
            val anyType: GDObject = this.selection.get(i)!!.gdObject
            val radians: Double = Math.toRadians((if (polar) anyType.Angle() else 0).toDouble())
            val cos: Double = Math.cos(radians)
            val sin: Double = Math.sin(radians)
            val ox: Double = x + this.originX * Math.abs(anyType.scaleX).toDouble() - anyType.CenterX().toDouble()
            val oy: Double = y + this.originY * Math.abs(anyType.scaleY).toDouble() - anyType.CenterY().toDouble()
            val fraction: Double = this.spriteHit(anyType, anyType.CenterX().toDouble() + ox * cos + oy * sin, anyType.CenterY().toDouble() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far)
            if (if (far) fraction >= best else fraction <= best) {
                best = fraction
                found = i
            }
            i++
        }
        if (found < 0) {
            return false
        }
        this.variables!!.set(this.scene, this.p(5), x + best * dx)
        this.variables!!.set(this.scene, this.p(6), y + best * dy)
        if (this.resultNode >= 0) {
            val hits: GDInstanceSelection? = this.state!!.picks(this.resultNode)
            for (target in this.selection) {
                hits!!.consider(target)
            }
            hits!!.include(this.selection.get(found))
        }
        this.pick(picked, this.selection.get(found))
        return true
    }

}


