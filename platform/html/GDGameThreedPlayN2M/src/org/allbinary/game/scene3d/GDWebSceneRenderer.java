package org.allbinary.game.scene3d;

import com.google.gwt.dom.client.ImageElement;
import java.util.HashMap;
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
    private final CoreGL20 gl;
    private final PlayNRenderer renderer;
    private final WebGLResources resources = WebGLResources.getInstance();
    private final HashMap<String,String> files = new HashMap<>();
    private final HashMap<String,Texture> textures = new HashMap<>();
    private final HashMap<String,Model> models = new HashMap<>();
    private final HashMap<String,PlayNMesh> quads = new HashMap<>();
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
        this.renderer = new PlayNRenderer(gl);
    }

    private static String leaf(final String path) {
        return path.substring(1+Math.max(path.lastIndexOf('/'), path.lastIndexOf('\\'))).toLowerCase();
    }

    private String file(final String leaf) {
        final String actual = this.files.get(leaf);
        return actual == null ? leaf : actual;
    }

    private Texture texture(final String asset, final boolean repeat) {
        final String name = this.file(GDWebSceneRenderer.leaf(asset));
        final String key = (repeat ? "repeat:" : "clamp:") + name;
        final Texture existing = this.textures.get(key);
        if (existing != null) { return existing; }
        try {
            final ImageElement element = this.resources.getImage(name).image.cast();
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
            final double verticalFovDegrees, final double near, final double far) {
        this.renderer.begin(width, height);
        final double half = near*Math.tan(verticalFovDegrees*Math.PI/360);
        this.renderer.frustum((float)(half*width/height), (float)half, 0, 0, (float)near, (float)far);
        final double x = Math.cos(yawRadians);
        final double y = -Math.sin(yawRadians);
        final double c = Math.cos(pitchRadians);
        final double s = Math.sin(pitchRadians);
        this.renderer.lookAt((float)cameraX, (float)-cameraY, (float)cameraZ,
                (float)(cameraX+100*x*c), (float)(-cameraY+100*y*c), (float)(cameraZ-100*s),
                (float)(x*s), (float)(y*s), (float)c);
    }

    public void end() {
        this.renderer.end();
    }

    public void close() {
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
        final double[] minimum = {Double.MAX_VALUE,Double.MAX_VALUE,Double.MAX_VALUE};
        final double[] maximum = {-Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE};
        final double[] size = new double[3];

        Model(final int parts) {
            this.meshes = new PlayNMesh[parts];
            this.images = new Texture[parts];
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

    public void fitModel(final GDSceneBody actor, final String asset) {
        final Model geometry = this.model(asset);
        final double[] size = geometry.size;
        actor.fitUpright(geometry.minimum[0], geometry.minimum[1], geometry.minimum[2], size[0], size[1], size[2]);
        if (size[0] <= 0 || size[1] <= 0 || size[2] <= 0) { return; }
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

    private void drawModel(final GDSceneBody actor, final Model model) {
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
        {.5f,.5f,1, 0,0,-1, 0,-1,0, 1,0,0}
    };
    private static final int[] TRIANGLES = {0,2,1, 1,2,3};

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
