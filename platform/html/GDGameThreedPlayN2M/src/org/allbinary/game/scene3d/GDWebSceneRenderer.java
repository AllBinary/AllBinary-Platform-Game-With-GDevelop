package org.allbinary.game.scene3d;

import com.google.gwt.canvas.dom.client.CanvasPixelArray;
import com.google.gwt.canvas.dom.client.Context2d;
import com.google.gwt.canvas.dom.client.ImageData;
import com.google.gwt.dom.client.CanvasElement;
import com.google.gwt.dom.client.Document;
import com.google.gwt.dom.client.ImageElement;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import org.allbinary.graphics.webgl.PlayNMesh;
import org.allbinary.graphics.webgl.PlayNRenderer;
import org.allbinary.graphics.webgl.WebGLResources;
import playn.core.CoreGL20;
import playn.core.CoreImage;
import playn.core.PlayN;
import playn.core.Scale;
import playn.core.Texture;
import playn.html.HtmlImage;

/** Static GDevelop models and textured box faces drawn in PlayN's existing WebGL pass. */
public final class GDWebSceneRenderer {
    // Two vec4s per occluder, in addition to the four uniform arrays for eight lights.
    private static final int SHADOW_BOXES = 32;
    private final float[] shadowLow = new float[4 * GDWebSceneRenderer.SHADOW_BOXES];
    private final float[] shadowHigh = new float[4 * GDWebSceneRenderer.SHADOW_BOXES];
    private final CoreGL20 gl;
    private final PlayNRenderer renderer;
    private final WebGLResources resources = WebGLResources.getInstance();
    private final HashMap<String,String> files = new HashMap<>();
    private final HashMap<String,Texture> textures = new HashMap<>();
    private final HashMap<String,Model> models = new HashMap<>();
    private final HashMap<String,PlayNMesh> quads = new HashMap<>();
    private final HashMap<GDSceneTerrainData, TerrainSurface> surfaces = new HashMap<>();
    // FloatBuffer.hashCode walks the remaining floats. A scatter layer is immutable after populate().
    private final IdentityHashMap<FloatBuffer, TerrainSurface> grass = new IdentityHashMap<>();
    private final HashMap<GDSceneWaveSurface, WaterSurface> water = new HashMap<>();
    private final HashMap<Long, FieldSurface> fields = new HashMap<>();
    private final Pose pose = new Pose();

    public GDWebSceneRenderer(final CoreGL20 gl) {
        this.gl = gl;
        try {
            final String[] names = this.resources.getText("files.txt").split("\n");
            for (final String line : names) {
                final String file = line.trim();
                this.files.put(GDWebSceneRenderer.leaf(file), file);
            }
        } catch (final Exception failure) {
            throw new IllegalStateException("Missing WebGL resource manifest", failure);
        }
        this.renderer = new PlayNRenderer(gl, GDSceneLights.lighting(GDWebSceneRenderer.SHADOW_BOXES));
    }

    private static String leaf(final String path) {
        return path.substring(1+Math.max(path.lastIndexOf('/'), path.lastIndexOf('\\'))).toLowerCase();
    }

    private String file(final String leaf) {
        final String actual = this.files.get(leaf);
        return actual == null ? leaf : actual;
    }

    ImageElement image(final String asset) {
        try {
            return this.resources.getImage(this.file(GDWebSceneRenderer.leaf(asset))).image.cast();
        } catch (final Exception failure) {
            throw new IllegalStateException("Could not load scene image " + asset, failure);
        }
    }

    private Texture texture(final String asset, final boolean repeat) {
        final String name = this.file(GDWebSceneRenderer.leaf(asset));
        final String key = (repeat ? "repeat:" : "clamp:") + name;
        final Texture existing = this.textures.get(key);
        if (existing != null) { return existing; }
        try {
            final ImageElement element = this.image(name);
            final CoreImage image = new HtmlImage(PlayN.getInstance().graphics(), Scale.ONE, element, name);
            final Texture result = image.createTexture(Texture.Config.UNMANAGED.repeat(repeat, repeat));
            this.textures.put(key, result);
            return result;
        } catch (final Exception failure) {
            throw new IllegalStateException("Could not load texture " + name, failure);
        }
    }

    public void begin(final int width, final int height, final double cameraX, final double cameraY,
            final double cameraZ, final double yawRadians, final double pitchRadians,
            final double verticalFovDegrees, final double near, final double far, final GDWebScene scene) {
        this.renderer.begin(width, height);
        this.renderer.fog(false, 0, 0, 0, 0, 0);
        if (!scene.backdrop.isEmpty() && scene.backgroundZoom > 0) {
            final Texture image = this.texture(scene.backdrop, true);
            final float u = (float)(scene.width / (image.width() * scene.backgroundZoom));
            final float v = (float)(scene.height / (image.height() * scene.backgroundZoom));
            final float dx = (float)(scene.backgroundOffset / image.width() % 1);
            final float dy = (float)(scene.backgroundY / image.height() % 1);
            this.renderer.frustum(0.5f, 0.5f, 0, 0, 1, 4);
            this.renderer.lookAt(0, 0, 2, 0, 0, 0, 0, 1, 0);
            this.gl.glDepthMask(false);
            try {
                this.renderer.draw(this.face(0, u + 2, v + 2), image, -dx * 2 / u, dy * 2 / v, -1,
                        2 + 4 / u, 2 + 4 / v, 1, 0, 0, 0);
            } finally {
                this.gl.glDepthMask(true);
            }
        }
        if (scene.linearFog && scene.fogFar > scene.fogNear) {
            this.renderer.fog(true, scene.fogNear, scene.fogFar, scene.fogColor[0], scene.fogColor[1], scene.fogColor[2]);
        } else if (scene.exponentialFog && scene.fogDensity > 0) {
            this.renderer.fog(true, 0, (float)(2 / scene.fogDensity), scene.fogColor[0], scene.fogColor[1], scene.fogColor[2]);
        }
        final double half = near*Math.tan(verticalFovDegrees*Math.PI/360);
        this.renderer.frustum((float)(half*width/height), (float)half, 0, 0, (float)near, (float)far);
        final double x = Math.cos(yawRadians);
        final double y = -Math.sin(yawRadians);
        final double c = Math.cos(pitchRadians);
        final double s = Math.sin(pitchRadians);
        final double roll = Math.toRadians(scene.cameraRoll);
        final double up = Math.cos(roll);
        final double right = Math.sin(roll);
        this.renderer.lookAt((float)cameraX, (float)-cameraY, (float)cameraZ,
                (float)(cameraX+100*x*c), (float)(-cameraY+100*y*c), (float)(cameraZ-100*s),
                (float)(x*s*up+y*right), (float)(y*s*up-x*right), (float)(c*up));
    }

    static void connectLamp(final GDSceneLights lights, final GDWebScene.Actor lamp) {
        final int offset = 4 * (lights.count - 1);
        if (offset < 0) { throw new IllegalStateException("Missing light definition"); }
        lamp.lampOffset = offset + 3;
        lamp.brightness = lights.colors[lamp.lampOffset];
        lamp.x = lights.positions[offset];
        lamp.y = -lights.positions[offset + 1];
        lamp.z = lights.positions[offset + 2];
        lamp.angle = Math.toDegrees(Math.atan2(-lights.cones[offset + 1], lights.cones[offset]));
        lamp.rotationY = Math.toDegrees(Math.asin(-lights.cones[offset + 2]));
    }

    // Update after generated events so a moving flashlight uses the current camera pose.
    void lights(final GDWebScene scene) {
        final GDSceneLights lights = scene.lighting;
        if (!scene.litBoxes && lights.count == 0 && scene.direct <= 0
                && !scene.effects.containsValue("Scene3D::DirectionalLight")
                && !scene.effects.containsValue("Scene3D::HemisphereLight")) { return; }
        for (final GDWebScene.Actor lamp : scene.lamps) {
            final int index = lamp.lampOffset - 3;
            lights.colors[lamp.lampOffset] = lamp.visible && scene.visibleLayer(lamp.layer) ? (float)lamp.brightness : 0;
            lights.positions[index] = (float)lamp.x;
            lights.positions[index + 1] = (float)-lamp.y;
            lights.positions[index + 2] = (float)lamp.z;
            final double heading = Math.toRadians(lamp.angle);
            final double elevation = Math.toRadians(lamp.rotationY);
            lights.cones[index] = (float)(Math.cos(heading) * Math.cos(elevation));
            lights.cones[index + 1] = (float)(-Math.sin(heading) * Math.cos(elevation));
            lights.cones[index + 2] = (float)-Math.sin(elevation);
        }
        int count = lights.count;
        // Dynamic layer effects keep their directional intensity outside the object lights.
        if (scene.direct > 0 && count < lights.positions.length / 4) {
            final int index = count++ * 4;
            final double elevation = Math.toRadians(scene.sunElevation);
            final double rotation = Math.toRadians(scene.sunRotation);
            lights.positions[index] = (float)(Math.cos(rotation) * Math.cos(elevation));
            lights.positions[index + 1] = (float)(-Math.sin(rotation) * Math.cos(elevation));
            lights.positions[index + 2] = (float)Math.sin(elevation);
            lights.positions[index + 3] = -1;
            lights.colors[index] = 1;
            lights.colors[index + 1] = 1;
            lights.colors[index + 2] = 1;
            lights.colors[index + 3] = (float)scene.direct;
        }
        boolean shadows = false;
        for (int i = 0; i < count; i++) {
            if (lights.parameters[4 * i + 2] > 0.5f && lights.colors[4 * i + 3] > 0) { shadows = true; break; }
        }
        int boxes = 0;
        if (shadows) {
            for (final GDWebScene.Actor box : scene.pieces) {
                if (!box.visible || !box.casts || box.model || !scene.visibleLayer(box.layer)) { continue; }
                final int index = 4 * boxes++;
                this.shadowLow[index] = (float)(box.centerX() - box.width / 2);
                this.shadowLow[index + 1] = (float)(-box.centerY() - box.height / 2);
                this.shadowLow[index + 2] = (float)(box.centerZ() - box.depth / 2);
                this.shadowHigh[index] = (float)(box.centerX() + box.width / 2);
                this.shadowHigh[index + 1] = (float)(-box.centerY() + box.height / 2);
                this.shadowHigh[index + 2] = (float)(box.centerZ() + box.depth / 2);
                if (boxes == GDWebSceneRenderer.SHADOW_BOXES) { break; }
            }
        }
        this.renderer.lighting((float)scene.ambient, count, lights.positions, lights.colors, lights.cones,
                lights.parameters, boxes, this.shadowLow, this.shadowHigh);
    }

    void tint(final float[] color) {
        this.renderer.tint(color[0], color[1], color[2]);
    }

    public void end() {
        this.renderer.end();
        GDWebSceneRenderer.releaseUnused(this.surfaces.values().iterator());
        GDWebSceneRenderer.releaseUnused(this.grass.values().iterator());
        GDWebSceneRenderer.releaseUnused(this.water.values().iterator());
        GDWebSceneRenderer.releaseUnused(this.fields.values().iterator());
    }

    private static void releaseUnused(final Iterator<? extends CachedSurface> iterator) {
        while (iterator.hasNext()) {
            final CachedSurface surface = iterator.next();
            if (!surface.drawn) {
                surface.close();
                iterator.remove();
            }
            surface.drawn = false;
        }
    }

    public void close() {
        for (final TerrainSurface surface : this.surfaces.values()) { surface.close(); }
        this.surfaces.clear();
        for (final TerrainSurface layer : this.grass.values()) { layer.close(); }
        this.grass.clear();
        for (final WaterSurface surface : this.water.values()) { surface.close(); }
        this.water.clear();
        for (final FieldSurface surface : this.fields.values()) { surface.close(); }
        this.fields.clear();
        for (final PlayNMesh quad : this.quads.values()) { quad.close(); }
        for (final Model model : this.models.values()) {
            for (final PlayNMesh mesh : model.meshes) { mesh.close(); }
        }
        for (final Texture texture : this.textures.values()) { texture.close(); }
        this.quads.clear();
        this.models.clear();
        this.textures.clear();
        this.renderer.close();
    }

    private static class CachedSurface {
        boolean drawn;
        void close() { }
    }

    private static final class FieldSurface extends CachedSurface {
        final PlayNMesh mesh;
        final FloatBuffer vertices;

        FieldSurface(final CoreGL20 gl, final ShortBuffer indices, final int count) {
            int size = 0;
            final ShortBuffer faces = gl.bufs.createShortBuffer(count);
            for (int i = 0; i < count; i++) {
                final short index = indices.get(i);
                size = Math.max(size, (index & 65535) + 1);
                faces.put(index);
            }
            faces.flip();
            this.vertices = gl.bufs.createFloatBuffer(7 * size);
            this.mesh = new PlayNMesh(gl, size, faces);
        }

        @Override void close() { this.mesh.close(); }
    }

    void drawField(final FloatBuffer points, final FloatBuffer colors, final ShortBuffer indices, final int count) {
        // Every grid uses the same two triangles per cell. Its second index gives the row stride.
        final long key = ((long)count << 16) | (indices.get(1) & 65535);
        if (!this.fields.containsKey(key)) {
            this.fields.put(key, new FieldSurface(this.gl, indices, count));
        }
        final FieldSurface surface = this.fields.get(key);
        surface.drawn = true;
        final FloatBuffer data = surface.vertices;
        data.clear();
        int point = points.position();
        int color = colors.position();
        while (data.hasRemaining()) {
            data.put(points.get(point++)).put(points.get(point++)).put(points.get(point++));
            data.put(colors.get(color++)).put(colors.get(color++)).put(colors.get(color++)).put(colors.get(color++));
        }
        data.flip();
        this.renderer.drawColors(surface.mesh, data, true);
    }

    private static final class WaterSurface extends CachedSurface {
        final PlayNMesh mesh;

        WaterSurface(final CoreGL20 gl, final GDSceneWaveSurface surface) {
            this.mesh = new PlayNMesh(gl, surface.vertices.limit() / 7, surface.indices);
        }

        @Override void close() { this.mesh.close(); }
    }

    void drawWater(final GDSceneWaveSurface surface, final double elapsed) {
        surface.update(elapsed);
        if (!this.water.containsKey(surface)) {
            this.water.put(surface, new WaterSurface(this.gl, surface));
        }
        final WaterSurface batch = this.water.get(surface);
        batch.drawn = true;
        this.renderer.drawColors(batch.mesh, surface.vertices, surface.opaque);
    }

    private static final class TerrainSurface extends CachedSurface {
        final Texture texture;
        final ArrayList<PlayNMesh> bands = new ArrayList<>();

        TerrainSurface(final Texture texture) { this.texture = texture; }

        @Override void close() {
            for (final PlayNMesh band : this.bands) { band.close(); }
            this.texture.close();
        }
    }

    private static CanvasElement canvas(final int width, final int height) {
        final CanvasElement canvas = Document.get().createCanvasElement();
        canvas.setWidth(width);
        canvas.setHeight(height);
        return canvas;
    }

    // The shared heightfield already includes lighting, pigment and the cumulative
    // layer alpha. Composite the layers once for PlayN's single-texture geometry pass.
    private Texture terrainTexture(final GDSceneTerrainData terrain) {
        final int stride = terrain.stride;
        final double repeatX = terrain.coordinates.get(2 * (stride - 1));
        final double repeatY = terrain.coordinates.get(2 * stride * stride - 1);
        final int width = Math.min(2048, Math.max(stride, (int)Math.ceil(128 * repeatX)));
        final int height = Math.min(2048, Math.max(stride, (int)Math.ceil(128 * repeatY)));
        final CanvasElement result = GDWebSceneRenderer.canvas(width, height);
        final CanvasElement tile = GDWebSceneRenderer.canvas(width, height);
        final CanvasElement grid = GDWebSceneRenderer.canvas(stride, stride);
        final Context2d context = tile.getContext2d();
        final ImageData data = grid.getContext2d().createImageData(stride, stride);
        final CanvasPixelArray pixels = data.getData();
        for (int layer = 0; layer < terrain.active.length; layer++) {
            if (!terrain.active[layer]) { continue; }
            final FloatBuffer colors = terrain.colors[layer];
            for (int i = 0; i < stride * stride * 4; i += 4) {
                pixels.set(i, Math.round(255 * colors.get(i)));
                pixels.set(i + 1, Math.round(255 * colors.get(i + 1)));
                pixels.set(i + 2, Math.round(255 * colors.get(i + 2)));
                pixels.set(i + 3, 255);
            }
            grid.getContext2d().putImageData(data, 0, 0);
            context.save();
            // Sample texel centers at grid vertices, including both boundary rows.
            context.drawImage(grid, 0.5, 0.5, stride - 1, stride - 1, 0, 0, width, height);
            if (!terrain.textures[layer].isEmpty()) {
                final ImageElement image = this.image(terrain.textures[layer]);
                final double spanX = image.getWidth() * repeatX;
                final double spanY = image.getHeight() * repeatY;
                context.save();
                context.scale(width / spanX, height / spanY);
                context.setGlobalCompositeOperation("multiply");
                context.setFillStyle(context.createPattern(image, "repeat"));
                context.fillRect(0, 0, spanX, spanY);
                context.restore();
            }
            for (int i = 3; i < stride * stride * 4; i += 4) {
                pixels.set(i, Math.round(255 * colors.get(i)));
            }
            grid.getContext2d().putImageData(data, 0, 0);
            context.setGlobalCompositeOperation("destination-in");
            context.drawImage(grid, 0.5, 0.5, stride - 1, stride - 1, 0, 0, width, height);
            context.restore();
            result.getContext2d().drawImage(tile, 0, 0);
        }
        final CoreImage image = new HtmlImage(PlayN.getInstance().graphics(), Scale.ONE, result, "terrain");
        return image.createTexture(Texture.Config.UNMANAGED);
    }

    private TerrainSurface terrainSurface(final GDSceneTerrainData terrain) {
        final TerrainSurface surface = new TerrainSurface(this.terrainTexture(terrain));
        final int stride = terrain.stride;
        final int cells = stride - 1;
        // Keep index 0xffff free for WebGL 2 primitive restart. Adjacent bands
        // share a vertex row and use the same UVs and diagonal as ground().
        final int bandRows = 65535 / stride - 1;
        try {
            for (int row = 0; row < cells; row += bandRows) {
                final int rows = Math.min(bandRows, cells - row);
                final int count = (rows + 1) * stride;
                final float[] vertices = new float[count * 8];
                for (int i = 0; i < count; i++) {
                    final int source = (row * stride + i) * 3;
                    vertices[i * 8] = terrain.vertices.get(source);
                    vertices[i * 8 + 1] = terrain.vertices.get(source + 1);
                    vertices[i * 8 + 2] = terrain.vertices.get(source + 2);
                    vertices[i * 8 + 5] = 1;
                    vertices[i * 8 + 6] = (i % stride) / (float)cells;
                    vertices[i * 8 + 7] = 1 - (row + i / stride) / (float)cells;
                }
                final int[] indices = new int[rows * cells * 6];
                for (int i = 0; i < indices.length; i++) {
                    indices[i] = terrain.triangles.get(row * cells * 6 + i) - row * stride;
                }
                surface.bands.add(new PlayNMesh(this.gl, vertices, indices));
            }
            return surface;
        } catch (final RuntimeException failure) {
            surface.close();
            throw failure;
        }
    }

    void invalidateTerrain(final GDSceneTerrainData terrain) {
        final TerrainSurface previous = this.surfaces.remove(terrain);
        if (previous != null) { previous.close(); }
    }

    void drawTerrain(final GDSceneTerrainData terrain) {
        if (!this.surfaces.containsKey(terrain)) {
            this.surfaces.put(terrain, this.terrainSurface(terrain));
        }
        this.drawSurface(this.surfaces.get(terrain));
    }

    private void drawSurface(final TerrainSurface surface) {
        surface.drawn = true;
        for (final PlayNMesh band : surface.bands) {
            this.renderer.draw(band, surface.texture, 0, 0, 0, 1, 1, 1, 0, 0, 0);
        }
    }

    // GDSceneScatter writes two roots and one tip per blade, sharing a color pair
    // throughout the layer. Sampling both texel centers interpolates that gradient.
    private static Texture grassTexture(final FloatBuffer layer) {
        final CanvasElement canvas = GDWebSceneRenderer.canvas(2, 1);
        final Context2d context = canvas.getContext2d();
        final ImageData colors = context.createImageData(2, 1);
        final CanvasPixelArray pixels = colors.getData();
        for (int channel = 0; channel < 4; channel++) {
            pixels.set(channel, Math.round(255 * layer.get(3 + channel)));
            pixels.set(4 + channel, Math.round(255 * layer.get(17 + channel)));
        }
        context.putImageData(colors, 0, 0);
        final CoreImage image = new HtmlImage(PlayN.getInstance().graphics(), Scale.ONE, canvas, "grass");
        return image.createTexture(Texture.Config.UNMANAGED);
    }

    private TerrainSurface grassSurface(final FloatBuffer layer) {
        final TerrainSurface surface = new TerrainSurface(GDWebSceneRenderer.grassTexture(layer));
        final int total = layer.limit() / 7;
        // 65,535 vertices contain whole blades and leave 0xffff unused.
        try {
            for (int first = 0; first < total; first += 65535) {
                final int count = Math.min(65535, total - first);
                final float[] vertices = new float[count * 8];
                final int[] indices = new int[count];
                for (int i = 0; i < count; i++) {
                    final int source = (first + i) * 7;
                    vertices[i * 8] = layer.get(source);
                    vertices[i * 8 + 1] = layer.get(source + 1);
                    vertices[i * 8 + 2] = layer.get(source + 2);
                    vertices[i * 8 + 5] = 1;
                    vertices[i * 8 + 6] = i % 3 == 2 ? 0.75f : 0.25f;
                    vertices[i * 8 + 7] = 0.5f;
                    indices[i] = i;
                }
                surface.bands.add(new PlayNMesh(this.gl, vertices, indices));
            }
            return surface;
        } catch (final RuntimeException failure) {
            surface.close();
            throw failure;
        }
    }

    void drawGrass(final FloatBuffer layer) {
        if (layer.limit() == 0) { return; }
        if (layer.limit() % 21 != 0) { throw new IllegalArgumentException("Incomplete grass blade"); }
        if (!this.grass.containsKey(layer)) {
            this.grass.put(layer, this.grassSurface(layer));
        }
        this.drawSurface(this.grass.get(layer));
    }

    /** GDM1 from GDScene3DWebAssets. Keep byte access compatible with the preloaded Int8Array. */
    private static final class Data {
        private final byte[] bytes;
        private int cursor;

        Data(final byte[] bytes) {
            this.bytes = bytes;
        }

        int unsignedShort() {
            final int at = this.cursor;
            this.cursor += 2;
            return ((this.bytes[at]&255)<<8) | (this.bytes[at+1]&255);
        }

        int integer() {
            return (this.unsignedShort()<<16) | this.unsignedShort();
        }

        int remaining() {
            return this.bytes.length-this.cursor;
        }
    }

    private static final class Model {
        final PlayNMesh[] meshes;
        final Texture[] images;
        final float[][] vertices;
        final int[][] indices;
        final double[] minimum = {Double.MAX_VALUE,Double.MAX_VALUE,Double.MAX_VALUE};
        final double[] maximum = {-Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE};
        final double[] size = new double[3];

        Model(final int parts) {
            this.meshes = new PlayNMesh[parts];
            this.images = new Texture[parts];
            this.vertices = new float[parts][];
            this.indices = new int[parts][];
        }

        void include(final float[] vertices) {
            for (int i = 0; i < vertices.length; i += 8) {
                for (int axis = 0; axis < 3; axis++) {
                    this.minimum[axis] = Math.min(this.minimum[axis], vertices[i+axis]);
                    this.maximum[axis] = Math.max(this.maximum[axis], vertices[i+axis]);
                    this.size[axis] = this.maximum[axis]-this.minimum[axis];
                }
            }
        }
    }

    private Model model(final String asset) {
        final String name = GDWebSceneRenderer.leaf(asset);
        final String base = name.endsWith(".glb") ? name.substring(0, name.length()-4) : name;
        final Model cached = this.models.get(base);
        if (cached != null) { return cached; }
        final Data input = new Data(this.resources.getBytes(this.file(base+"_dat")));
        if (input.remaining() < 8 || input.integer() != 0x47444d31) {
            throw new IllegalArgumentException("Missing or invalid GDM1 geometry for " + name);
        }
        final int count = input.integer();
        if (count <= 0 || count > input.remaining()/8) {
            throw new IllegalArgumentException("Invalid part count in " + name);
        }
        final Model result = new Model(count);
        int uploaded = 0;
        try {
            for (int i = 0; i < count; i++) {
                if (input.remaining() < 8) { throw new IllegalArgumentException("Truncated " + name); }
                final int points = input.integer();
                final int indices = input.integer();
                if (points < 1 || points > 65536 || indices <= 0 || indices%3 != 0
                        || indices > (input.remaining()-32*points)/2) {
                    throw new IllegalArgumentException("Invalid geometry dimensions in " + name);
                }
                final float[] vertices = new float[points*8];
                for (int j = 0; j < vertices.length; j++) {
                    vertices[j] = Float.intBitsToFloat(input.integer());
                }
                final int[] faces = new int[indices];
                for (int j = 0; j < indices; j++) {
                    faces[j] = input.unsignedShort();
                    if (faces[j] >= points) { throw new IllegalArgumentException("Invalid triangle in " + name); }
                }
                result.include(vertices);
                result.vertices[i] = vertices;
                result.indices[i] = faces;
                result.images[i] = this.texture(base+"_texture_"+i+".png", true);
                result.meshes[i] = new PlayNMesh(this.gl, vertices, faces);
                uploaded++;
            }
            if (input.remaining() != 0) { throw new IllegalArgumentException("Trailing data in " + name); }
        } catch (final RuntimeException failure) {
            for (int i = 0; i < uploaded; i++) { result.meshes[i].close(); }
            throw failure;
        }
        this.models.put(base, result);
        return result;
    }

    private static boolean quarterTurn(final double degrees) {
        return Math.abs(degrees%180) == 90;
    }

    double modelSize(final String asset, final int axis) {
        return this.model(asset).size[axis];
    }

    public void fitModel(final GDSceneBody actor, final String asset) {
        this.fitModel(actor, asset, true);
    }

    void fitModel(final GDSceneBody actor, final String asset, final boolean resize) {
        final Model geometry = this.model(asset);
        final double[] size = geometry.size;
        // Custom dimensions still need the same local-axis correction as the desktop and Android renderers.
        actor.fitUpright(geometry.minimum[0], geometry.minimum[1], geometry.minimum[2], size[0], size[1], size[2]);
        if (actor.alignTop) { return; }
        if (!resize || size[0] <= 0 || size[1] <= 0 || size[2] <= 0) { return; }
        final boolean tilt = GDWebSceneRenderer.quarterTurn(actor.modelRotationX);
        final boolean turn = GDWebSceneRenderer.quarterTurn(actor.modelRotationZ);
        final double along = tilt ? size[2] : size[1];
        final double width = turn ? along : size[0];
        final double height = turn ? size[0] : along;
        final double depth = tilt ? size[1] : size[2];
        final double scale = Math.min(actor.depth/depth, Math.min(actor.width/width, actor.height/height));
        actor.width = width*scale;
        actor.height = height*scale;
        actor.depth = depth*scale;
    }

    /** Compose the scene rotations, then extract the X,Y,Z order used by the PlayN vertex shader. */
    private static final class Pose {
        private final double[] m = new double[9];
        float rx;
        float ry;
        float rz;
        float x;
        float y;
        float z;

        private void rotate(final int a, final int b, final double degrees) {
            if (degrees == 0) { return; }
            final double c = Math.cos(degrees*Math.PI/180);
            final double s = Math.sin(degrees*Math.PI/180);
            for (int i = 0; i < 9; i += 3) {
                final double old = this.m[i+a];
                this.m[i+a] = c*old+s*this.m[i+b];
                this.m[i+b] = c*this.m[i+b]-s*old;
            }
        }

        void orient(final GDSceneBody actor) {
            for (int i = 0; i < 9; i++) { this.m[i] = i%4 == 0 ? 1 : 0; }
            this.rotate(0, 1, -actor.angle);
            this.rotate(2, 0, actor.rotationY);
            this.rotate(1, 2, actor.rotationX);
            this.rotate(0, 1, actor.modelRotationZ);
            this.rotate(1, 2, actor.modelRotationX);
            this.angles();
        }

        private void angles() {
            this.ry = (float)Math.asin(Math.min(1, Math.max(-1, this.m[2])));
            if (Math.abs(this.m[2]) > 0.99999999) {
                this.rx = (float)Math.atan2(this.m[2]*this.m[3], this.m[4]);
                this.rz = 0;
            } else {
                this.rx = (float)Math.atan2(-this.m[5], this.m[8]);
                this.rz = (float)Math.atan2(-this.m[1], this.m[0]);
            }
        }

        void position(final GDSceneBody actor, final double dx, final double dy, final double dz) {
            this.x = (float)(actor.centerX()+this.m[0]*dx+this.m[1]*dy+this.m[2]*dz);
            this.y = (float)(-actor.centerY()+this.m[3]*dx+this.m[4]*dy+this.m[5]*dz);
            this.z = (float)(actor.z+this.m[6]*dx+this.m[7]*dy+this.m[8]*dz);
        }
    }

    ArrayList<double[]> collisionFaces(final GDSceneBody actor, final String asset) {
        return this.collisionGeometry(actor, asset, false);
    }

    ArrayList<double[]> collisionTriangles(final GDSceneBody actor, final String asset) {
        return this.collisionGeometry(actor, asset, true);
    }

    private ArrayList<double[]> collisionGeometry(final GDSceneBody actor, final String asset, final boolean triangles) {
        final Model model = this.model(asset);
        final boolean tilt = GDWebSceneRenderer.quarterTurn(actor.modelRotationX);
        final boolean turn = GDWebSceneRenderer.quarterTurn(actor.modelRotationZ);
        final double along = turn ? actor.width : actor.height;
        final double sx = (turn ? actor.height : actor.width) / Math.max(0.000001, model.size[0]);
        final double sy = (tilt ? actor.depth : along) / Math.max(0.000001, model.size[1]);
        final double sz = (tilt ? along : actor.depth) / Math.max(0.000001, model.size[2]);
        final double c = Math.cos(Math.toRadians(actor.modelRotationZ));
        final double s = Math.sin(Math.toRadians(actor.modelRotationZ));
        final double a = Math.cos(Math.toRadians(actor.modelRotationX));
        final double b = Math.sin(Math.toRadians(actor.modelRotationX));
        final ArrayList<double[]> bounds = new ArrayList<>();
        final double[] point = new double[3];
        for (int part = 0; part < model.indices.length; part++) {
            final int[] indices = model.indices[part];
            final float[] vertices = model.vertices[part];
            for (int i = 0; i < indices.length; i += 3) {
                final double[] box = triangles ? new double[9] : new double[]{Double.MAX_VALUE, Double.MAX_VALUE, Double.MAX_VALUE,
                        -Double.MAX_VALUE, -Double.MAX_VALUE, -Double.MAX_VALUE};
                for (int j = 0; j < 3; j++) {
                    final int k = indices[i+j] * 8;
                    final double u = sx * vertices[k];
                    final double v = sy * vertices[k+1];
                    final double w = sz * vertices[k+2];
                    point[0] = c*u - s*(a*v - b*w);
                    point[1] = -s*u - c*(a*v - b*w);
                    point[2] = b*v + a*w;
                    if (triangles) {
                        System.arraycopy(point,0,box,j*3,3);
                        continue;
                    }
                    for (int n = 0; n < 3; n++) {
                        box[n] = Math.min(box[n], point[n]);
                        box[n+3] = Math.max(box[n+3], point[n]);
                    }
                }
                bounds.add(box);
            }
        }
        return bounds;
    }

    private void drawTurretPart(final GDSceneBody actor, final GDSceneTurret joint, final Model model, final int index) {
        final double[] g = joint.geometry;
        final boolean mounted = index != 0;
        final double sx = mounted ? g[9] : 1;
        final double sy = mounted ? g[10] : 1;
        final double sz = mounted ? g[11] : 1;
        final double yaw = mounted ? Math.toRadians(joint.yaw) : 0;
        final double x = sx * g[index];
        final double y = sy * g[index + 1];
        final double dx = (mounted ? g[6] : 0) + x * Math.cos(yaw) - y * Math.sin(yaw);
        final double dy = (mounted ? g[7] : 0) + x * Math.sin(yaw) + y * Math.cos(yaw);
        final double dz = (mounted ? g[8] : 0) + sz * g[index + 2];
        this.pose.orient(actor);
        this.pose.position(actor, dx, -dy, dz);
        this.pose.x += actor.x - actor.centerX();
        this.pose.y -= actor.y - actor.centerY();
        if (mounted) {
            this.pose.rotate(0, 1, -joint.yaw);
            if (index == 18) { this.pose.rotate(2, 0, joint.elevation); }
            this.pose.angles();
        }
        final double scale = joint.scale(index, model.size[0], model.size[1], model.size[2]);
        this.drawMeshes(model, (float)(sx * scale), (float)(sy * scale), (float)(sz * scale));
    }

    private void drawModel(final GDSceneBody actor, final Model model) {
        if (!actor.turrets.isEmpty()) {
            final GDSceneTurret joint = actor.turrets.get(0);
            this.drawTurretPart(actor, joint, model, 0);
            this.drawTurretPart(actor, joint, this.model(joint.top), 12);
            this.drawTurretPart(actor, joint, this.model(joint.barrel), 18);
            return;
        }
        final boolean tilt = GDWebSceneRenderer.quarterTurn(actor.modelRotationX);
        final boolean turn = GDWebSceneRenderer.quarterTurn(actor.modelRotationZ);
        final double along = turn ? actor.width : actor.height;
        final float sx = (float)((turn ? actor.height : actor.width)/Math.max(0.000001, model.size[0]));
        final float sy = (float)((tilt ? actor.depth : along)/Math.max(0.000001, model.size[1]));
        final float sz = (float)((tilt ? along : actor.depth)/Math.max(0.000001, model.size[2]));
        final boolean center = actor.centerAtOrigin && (model.minimum[0] > 0 || model.maximum[0] < 0
                || model.minimum[1] > 0 || model.maximum[1] < 0);
        final double cx = center ? (model.minimum[0]+model.maximum[0])/2 : 0;
        final double cy = center ? (model.minimum[1]+model.maximum[1])/2 : 0;
        final double cz = center ? (model.minimum[2]+model.maximum[2])/2 : 0;
        this.pose.position(actor, -cx*sx, (actor.meshShiftY-cy)*sy, (actor.meshShiftZ-cz)*sz);
        this.drawMeshes(model, sx, sy, sz);
    }

    private void drawMeshes(final Model model, final float sx, final float sy, final float sz) {
        for (int i = 0; i < model.meshes.length; i++) {
            this.renderer.draw(model.meshes[i], model.images[i], this.pose.x, this.pose.y, this.pose.z,
                    sx, sy, sz, this.pose.rx, this.pose.ry, this.pose.rz);
        }
    }

    // Each face is defined by its top-left corner, horizontal edge, vertical edge and outward normal.
    private static final float[][] FACES = {
        {-.5f,.5f,1, 1,0,0, 0,-1,0, 0,0,1},
        {.5f,.5f,0, -1,0,0, 0,-1,0, 0,0,-1},
        {-.5f,.5f,0, 1,0,0, 0,0,1, 0,1,0},
        {-.5f,-.5f,1, 1,0,0, 0,0,-1, 0,-1,0},
        {-.5f,.5f,0, 0,0,1, 0,-1,0, -1,0,0},
        {.5f,.5f,1, 0,0,-1, 0,-1,0, 1,0,0},
        // Inward sky faces in project order. Keep illumination constant across the seams.
        {-1,1,1, 2,0,0, 0,0,-2, 0,0,1},
        {1,1,1, 0,-2,0, 0,0,-2, 0,0,1},
        {1,-1,1, -2,0,0, 0,0,-2, 0,0,1},
        {-1,-1,1, 0,2,0, 0,0,-2, 0,0,1},
        {-1,-1,1, 2,0,0, 0,2,0, 0,0,1},
        {-1,1,-1, 2,0,0, 0,-2,0, 0,0,1}
    };
    private static final int[] TRIANGLES = {0,2,1, 1,2,3};

    void skybox(final List<String> sky, final double x, final double y, final double z, final double far) {
        if (sky.size() != 6) { return; }
        final float radius = (float)(far * 0.4);
        this.gl.glDepthMask(false);
        try {
            for (int i = 0; i < sky.size(); i++) {
                this.renderer.draw(this.face(6 + i, 1, 1), this.texture(sky.get(i), false),
                        (float)x, (float)-y, (float)z, radius, radius, radius, 0, 0, 0);
            }
        } finally {
            this.gl.glDepthMask(true);
        }
    }

    private PlayNMesh face(final int side, final float u, final float v) {
        final String key = side + ":" + u + ":" + v;
        final PlayNMesh existing = this.quads.get(key);
        if (existing != null) { return existing; }
        final float[] data = new float[32];
        final float[] basis = GDWebSceneRenderer.FACES[side];
        for (int corner = 0; corner < 4; corner++) {
            final int x = corner%2;
            final int y = corner/2;
            for (int r = 0; r < 3; r++) {
                data[corner*8+r] = basis[r]+x*basis[3+r]+y*basis[6+r];
                data[corner*8+3+r] = basis[9+r];
            }
            data[corner*8+6] = x*u;
            data[corner*8+7] = 1-y*v;
        }
        final PlayNMesh quad = new PlayNMesh(this.gl, data, GDWebSceneRenderer.TRIANGLES);
        this.quads.put(key, quad);
        return quad;
    }

    public void draw(final GDSceneBody actor, final String asset, final String[] faces,
            final boolean model, final boolean repeat) {
        this.draw(actor, asset, faces, model, repeat, 1);
    }

    public void draw(final GDSceneBody actor, final String asset, final String[] faces,
            final boolean model, final boolean repeat, final double tileScale) {
        if (!actor.visible || actor.width <= 0 || actor.height <= 0) { return; }
        this.pose.orient(actor);
        if (model) {
            this.drawModel(actor, this.model(asset));
            return;
        }
        this.pose.position(actor, 0, 0, 0);
        final boolean frontOnly = faces == null || faces.length == 0;
        final int count = frontOnly ? 1 : Math.min(6, faces.length);
        for (int i = 0; i < count; i++) {
            final String image = frontOnly ? asset : faces[i];
            if (image == null || image.isEmpty() || (actor.depth == 0 && i != 0)) { continue; }
            final Texture surface = this.texture(image, repeat);
            final double unit = tileScale > 0 ? tileScale : 1;
            final float u = repeat ? (float)((i >= 4 ? actor.depth : actor.width)/(unit*surface.width())) : 1;
            final float v = repeat ? (float)((i == 2 || i == 3 ? actor.depth : actor.height)/(unit*surface.height())) : 1;
            final float depth = actor.depth == 0 ? 1 : (float)actor.depth;
            this.renderer.draw(this.face(i,u,v), surface, this.pose.x, this.pose.y,
                    actor.depth == 0 ? this.pose.z-1 : this.pose.z, (float)actor.width, (float)actor.height,
                    depth, this.pose.rx, this.pose.ry, this.pose.rz);
        }
    }
}
