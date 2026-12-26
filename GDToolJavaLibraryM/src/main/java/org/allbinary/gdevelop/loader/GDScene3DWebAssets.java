package org.allbinary.gdevelop.loader;

import java.awt.image.BufferedImage;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Locale;
import javax.imageio.ImageIO;
import org.json.JSONArray;
import org.json.JSONObject;

/** Bake the default scene of a self-contained GLB into PlayN's static vertex layout. */
public final class GDScene3DWebAssets {
    private static final double[] IDENTITY = {1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1};
    private final JSONObject root;
    private final ByteBuffer binary;
    private final ArrayList<Part> parts = new ArrayList<>();

    public static void prepare(final Path sourceGlb, final Path destinationFolder) throws IOException {
        final String name = sourceGlb.getFileName().toString().toLowerCase(Locale.ROOT);
        if (!name.endsWith(".glb")) {
            throw new IOException("Expected a GLB file: " + sourceGlb);
        }
        try {
            final GDScene3DWebAssets scene = new GDScene3DWebAssets(Files.readAllBytes(sourceGlb));
            scene.write(destinationFolder, name.substring(0, name.length() - 4));
        } catch (final RuntimeException failure) {
            throw new IOException("Invalid static GLB " + sourceGlb, failure);
        }
    }

    private GDScene3DWebAssets(final byte[] data) throws IOException {
        final ByteBuffer input = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        if (input.getInt() != 0x46546c67 || input.getInt() != 2 || input.getInt() != data.length) {
            throw new IOException("Expected GLB version 2");
        }
        final int length = input.getInt();
        if (input.getInt() != 0x4e4f534a || length < 0 || length > input.remaining()) {
            throw new IOException("Missing GLB JSON chunk");
        }
        this.root = new JSONObject(new String(data, input.position(), length, StandardCharsets.UTF_8));
        input.position(input.position() + length);
        final int size = input.getInt();
        if (input.getInt() != 0x004e4942 || size < 0 || size > input.remaining()
                || this.root.getJSONArray("buffers").getJSONObject(0).has("uri")) {
            throw new IOException("A local embedded GLB buffer is required");
        }
        this.binary = input.slice().order(ByteOrder.LITTLE_ENDIAN);
        this.binary.limit(size);
        final JSONArray nodes = this.root.getJSONArray("scenes").getJSONObject(GDScene3DWebAssets.integer(this.root, "scene", 0))
                .getJSONArray("nodes");
        final boolean[] visited = new boolean[this.root.getJSONArray("nodes").length()];
        for (int i = 0; i < nodes.length(); i++) {
            this.node(nodes.getInt(i), GDScene3DWebAssets.IDENTITY, visited, 0);
        }
        if (this.parts.isEmpty()) {
            throw new IOException("No triangle geometry in the default scene");
        }
    }

    private void node(final int index, final double[] parent, final boolean[] visited, final int depth) throws IOException {
        if (depth > 256 || visited[index]) {
            throw new IOException("Invalid GLB node hierarchy");
        }
        visited[index] = true;
        final JSONObject node = this.root.getJSONArray("nodes").getJSONObject(index);
        final double[] local = GDScene3DWebAssets.transform(node);
        final double[] world = new double[16];
        for (int c = 0; c < 16; c += 4) {
            for (int r = 0; r < 4; r++) {
                for (int k = 0; k < 4; k++) {
                    world[c+r] += parent[4*k+r] * local[c+k];
                }
            }
        }
        if (node.has("mesh")) {
            final JSONArray primitives = this.root.getJSONArray("meshes").getJSONObject(node.getInt("mesh"))
                    .getJSONArray("primitives");
            for (int i = 0; i < primitives.length(); i++) {
                this.parts.add(new Part(primitives.getJSONObject(i), world));
            }
        }
        if (node.has("children")) {
            final JSONArray children = node.getJSONArray("children");
            for (int i = 0; i < children.length(); i++) {
                this.node(children.getInt(i), world, visited, depth + 1);
            }
        }
    }

    private static double[] transform(final JSONObject node) {
        final double[] out = GDScene3DWebAssets.IDENTITY.clone();
        if (node.has("matrix")) {
            final JSONArray matrix = node.getJSONArray("matrix");
            for (int i = 0; i < 16; i++) {
                out[i] = matrix.getDouble(i);
            }
            return out;
        }
        if (node.has("rotation")) {
            final JSONArray rotation = node.getJSONArray("rotation");
            final double x = rotation.getDouble(0);
            final double y = rotation.getDouble(1);
            final double z = rotation.getDouble(2);
            final double w = rotation.getDouble(3);
            out[0] = 1-2*(y*y+z*z);
            out[1] = 2*(x*y+z*w);
            out[2] = 2*(x*z-y*w);
            out[4] = 2*(x*y-z*w);
            out[5] = 1-2*(x*x+z*z);
            out[6] = 2*(y*z+x*w);
            out[8] = 2*(x*z+y*w);
            out[9] = 2*(y*z-x*w);
            out[10] = 1-2*(x*x+y*y);
        }
        for (int i = 0; i < 3; i++) {
            if (node.has("scale")) {
                final double scale = node.getJSONArray("scale").getDouble(i);
                for (int row = 0; row < 3; row++) {
                    out[4*i+row] *= scale;
                }
            }
            if (node.has("translation")) {
                out[12+i] = node.getJSONArray("translation").getDouble(i);
            }
        }
        return out;
    }

    // The platform JSON reader can store GLB numbers as strings. getInt handles both.
    private static int integer(final JSONObject json, final String key, final int fallback) {
        return json.has(key) ? json.getInt(key) : fallback;
    }

    private ByteBuffer view(final int index) throws IOException {
        final JSONObject view = this.root.getJSONArray("bufferViews").getJSONObject(index);
        final int offset = GDScene3DWebAssets.integer(view, "byteOffset", 0);
        final int size = view.getInt("byteLength");
        if (view.getInt("buffer") != 0 || offset < 0 || size < 0 || offset > this.binary.limit()-size) {
            throw new IOException("Invalid embedded buffer view");
        }
        final ByteBuffer range = this.binary.duplicate();
        range.position(offset);
        range.limit(offset+size);
        return range.slice().order(ByteOrder.LITTLE_ENDIAN);
    }

    private final class Accessor {
        final ByteBuffer buffer;
        final int offset;
        final int count;
        final int stride;
        final int type;
        final int bytes;

        Accessor(final int index, final int components) throws IOException {
            final JSONObject accessor = GDScene3DWebAssets.this.root.getJSONArray("accessors").getJSONObject(index);
            final int view = accessor.getInt("bufferView");
            this.buffer = GDScene3DWebAssets.this.view(view);
            this.offset = GDScene3DWebAssets.integer(accessor, "byteOffset", 0);
            this.count = accessor.getInt("count");
            this.type = accessor.getInt("componentType");
            this.bytes = this.type == 5121 ? 1 : this.type == 5123 ? 2 : 4;
            this.stride = GDScene3DWebAssets.integer(GDScene3DWebAssets.this.root.getJSONArray("bufferViews")
                    .getJSONObject(view), "byteStride", components*this.bytes);
            final String kind = components == 1 ? "SCALAR" : "VEC" + components;
            if (!kind.equals(accessor.getString("type")) || accessor.has("sparse")
                    || this.offset < 0 || this.count <= 0 || this.stride < components*this.bytes
                    || this.offset + (long)(this.count-1)*this.stride + components*this.bytes > this.buffer.limit()
                    || (this.type != 5126 && this.type != 5125 && this.bytes == 4)
                    || (components == 1 && this.type == 5126)
                    || (components > 1 && this.type != 5126 && (this.bytes == 4 || !accessor.optBoolean("normalized", false)))) {
                throw new IOException("Unsupported or invalid GLB accessor " + index);
            }
        }

        int index(final int i) {
            final int p = this.offset+i*this.stride;
            if (this.bytes == 1) { return this.buffer.get(p) & 255; }
            if (this.bytes == 2) { return this.buffer.getShort(p) & 65535; }
            return this.buffer.getInt(p);
        }

        float value(final int i, final int axis) {
            final int p = this.offset+i*this.stride+axis*this.bytes;
            if (this.bytes == 1) { return (this.buffer.get(p)&255)/255f; }
            if (this.bytes == 2) { return (this.buffer.getShort(p)&65535)/65535f; }
            return this.buffer.getFloat(p);
        }
    }

    private final class Part {
        final float[] vertices;
        final int[] indices;
        final JSONObject material;

        Part(final JSONObject primitive, final double[] m) throws IOException {
            if (GDScene3DWebAssets.integer(primitive, "mode", 4) != 4) {
                throw new IOException("Only triangle primitives can be rendered");
            }
            final JSONObject attributes = primitive.getJSONObject("attributes");
            final Accessor position = new Accessor(attributes.getInt("POSITION"), 3);
            if (position.count > 65536) {
                throw new IOException("PlayN requires 16-bit mesh indices");
            }
            this.vertices = new float[position.count*8];
            final JSONObject description = primitive.has("material") ? GDScene3DWebAssets.this.root.getJSONArray("materials")
                    .getJSONObject(primitive.getInt("material")) : new JSONObject();
            this.material = description.has("pbrMetallicRoughness")
                    ? description.getJSONObject("pbrMetallicRoughness") : new JSONObject();
            for (int i = 0; i < position.count; i++) {
                for (int r = 0; r < 3; r++) {
                    this.vertices[i*8+r] = (float)(m[12+r]+m[r]*position.value(i,0)
                            +m[4+r]*position.value(i,1)+m[8+r]*position.value(i,2));
                }
            }
            if (primitive.has("indices")) {
                final Accessor faces = new Accessor(primitive.getInt("indices"), 1);
                this.indices = new int[faces.count];
                for (int i = 0; i < faces.count; i++) {
                    final int index = faces.index(i);
                    if (index < 0 || index >= position.count) {
                        throw new IOException("GLB index " + index + " at " + i + " outside vertex count " + position.count
                                + ", stride " + faces.stride + ", order " + faces.buffer.order());
                    }
                    this.indices[i] = index;
                }
            } else {
                this.indices = new int[position.count];
                for (int i = 0; i < position.count; i++) { this.indices[i] = i; }
            }
            if (this.indices.length % 3 != 0) { throw new IOException("Incomplete triangle"); }
            if (attributes.has("NORMAL")) {
                final Accessor normals = new Accessor(attributes.getInt("NORMAL"), 3);
                if (normals.count != position.count) { throw new IOException("Mismatched normal count"); }
                // Columns of the inverse transpose up to a common scale.
                final double[] n = new double[9];
                for (int c = 0; c < 3; c++) {
                    final int a = 4*((c+1)%3);
                    final int b = 4*((c+2)%3);
                    n[c*3] = m[a+1]*m[b+2]-m[a+2]*m[b+1];
                    n[c*3+1] = m[a+2]*m[b]-m[a]*m[b+2];
                    n[c*3+2] = m[a]*m[b+1]-m[a+1]*m[b];
                }
                final int sign = n[0]*m[0]+n[1]*m[1]+n[2]*m[2] < 0 ? -1 : 1;
                for (int i = 0; i < position.count; i++) {
                    for (int r = 0; r < 3; r++) {
                        this.vertices[i*8+3+r] = (float)(sign*(n[r]*normals.value(i,0)
                                +n[r+3]*normals.value(i,1)+n[r+6]*normals.value(i,2)));
                    }
                }
            } else {
                for (int i = 0; i < this.indices.length; i += 3) {
                    final int a = 8*this.indices[i];
                    final int b = 8*this.indices[i+1];
                    final int c = 8*this.indices[i+2];
                    for (int r = 0; r < 3; r++) {
                        final int u = (r+1)%3;
                        final int v = (r+2)%3;
                        final float normal = (this.vertices[b+u]-this.vertices[a+u])*(this.vertices[c+v]-this.vertices[a+v])
                                -(this.vertices[b+v]-this.vertices[a+v])*(this.vertices[c+u]-this.vertices[a+u]);
                        this.vertices[a+3+r] += normal;
                        this.vertices[b+3+r] += normal;
                        this.vertices[c+3+r] += normal;
                    }
                }
            }
            if (this.material.has("baseColorTexture")) {
                final int set = GDScene3DWebAssets.integer(this.material.getJSONObject("baseColorTexture"), "texCoord", 0);
                final Accessor coords = new Accessor(attributes.getInt("TEXCOORD_" + set), 2);
                if (coords.count != position.count) { throw new IOException("Mismatched UV count"); }
                for (int i = 0; i < position.count; i++) {
                    this.vertices[i*8+6] = coords.value(i,0);
                    this.vertices[i*8+7] = 1-coords.value(i,1);
                }
            }
        }
    }

    private BufferedImage texture(final JSONObject material) throws IOException {
        final BufferedImage source;
        if (material.has("baseColorTexture")) {
            final int texture = material.getJSONObject("baseColorTexture").getInt("index");
            final int image = this.root.getJSONArray("textures").getJSONObject(texture).getInt("source");
            final JSONObject picture = this.root.getJSONArray("images").getJSONObject(image);
            if (!picture.has("bufferView")) { throw new IOException("Expected an embedded model image"); }
            final ByteBuffer view = this.view(picture.getInt("bufferView"));
            source = ImageIO.read(new ByteArrayInputStream(view.array(), view.arrayOffset(), view.remaining()));
            if (source == null) { throw new IOException("Unsupported embedded model image"); }
        } else {
            source = new BufferedImage(1, 1, BufferedImage.TYPE_INT_ARGB);
            source.setRGB(0, 0, 0xffffffff);
        }
        if (!material.has("baseColorFactor")) { return source; }
        final JSONArray color = material.getJSONArray("baseColorFactor");
        final BufferedImage tinted = new BufferedImage(source.getWidth(), source.getHeight(), BufferedImage.TYPE_INT_ARGB);
        final double[] factors = new double[4];
        for (int i = 0; i < 4; i++) {
            factors[i] = Math.pow(Math.max(0, Math.min(1, color.getDouble(i))), i == 3 ? 1 : 1/2.2);
        }
        for (int y = 0; y < source.getHeight(); y++) {
            for (int x = 0; x < source.getWidth(); x++) {
                final int pixel = source.getRGB(x,y);
                int result = 0;
                for (int i = 0; i < 4; i++) {
                    final int shift = i == 3 ? 24 : 16-i*8;
                    result |= (int)Math.round(((pixel >>> shift)&255)*factors[i]) << shift;
                }
                tinted.setRGB(x, y, result);
            }
        }
        return tinted;
    }

    private void write(final Path folder, final String base) throws IOException {
        Files.createDirectories(folder);
        // GDM1 is big-endian. Each part has two counts, XYZ / normal / UV and unsigned short indices.
        try (final DataOutputStream out = new DataOutputStream(new BufferedOutputStream(
                Files.newOutputStream(folder.resolve(base+"_dat"))))) {
            out.writeInt(0x47444d31);
            out.writeInt(this.parts.size());
            for (int i = 0; i < this.parts.size(); i++) {
                final Part part = this.parts.get(i);
                out.writeInt(part.vertices.length/8);
                out.writeInt(part.indices.length);
                for (final float value : part.vertices) { out.writeFloat(value); }
                for (final int index : part.indices) { out.writeShort(index); }
                if (!ImageIO.write(this.texture(part.material), "png", folder.resolve(base+"_texture_"+i+".png").toFile())) {
                    throw new IOException("No PNG writer installed");
                }
            }
        }
    }
}
