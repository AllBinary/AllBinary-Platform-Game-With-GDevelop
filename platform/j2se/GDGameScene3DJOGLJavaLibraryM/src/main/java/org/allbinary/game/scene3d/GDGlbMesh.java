package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import javax.imageio.ImageIO;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.nio.IntBuffer;
import java.nio.charset.StandardCharsets;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Static, uncompressed glTF 2 mesh. Coordinate axes are retained as authored. */
final class GDGlbMesh {
    private final Part[] parts;
    final double left;
    final double front;
    final double low;
    final double width;
    final double height;
    final double depth;

    static byte[] bytes(final String file) throws IOException {
        try (final InputStream input = GDGlbMesh.class.getResourceAsStream("/gdscene3d/" + file)) {
            if (input == null) { throw new IOException("Missing scene resource " + file); }
            final ByteArrayOutputStream data = new ByteArrayOutputStream();
            final byte[] buffer = new byte[8192];
            int n;
            while ((n = input.read(buffer)) > 0) { data.write(buffer, 0, n); }
            return data.toByteArray();
        }
    }

    private static int offset(final JSONObject asset, final JSONObject accessor) throws Exception {
        final JSONObject view = asset.getJSONArray("bufferViews").getJSONObject(accessor.getInt("bufferView"));
        if (view.optInt("buffer", 0) != 0 || accessor.has("sparse")) { throw new IOException("External or sparse glTF buffer"); }
        return Math.addExact(view.optInt("byteOffset",0),accessor.optInt("byteOffset",0));
    }

    private static double[] matrix(final JSONObject node) throws Exception {
        final double[] local={1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1};
        if (node.has("matrix")) {
            final JSONArray matrix=node.getJSONArray("matrix");
            for (int i=0;i<16;i++) { local[i]=matrix.getDouble(i); }
            return local;
        }
        if (node.has("rotation")) {
            final JSONArray rotation=node.getJSONArray("rotation");
            final double x=rotation.getDouble(0);
            final double y=rotation.getDouble(1);
            final double z=rotation.getDouble(2);
            final double w=rotation.getDouble(3);
            final double scale=2.0/(x*x+y*y+z*z+w*w);
            local[0]=1-scale*(y*y+z*z);
            local[1]=scale*(x*y+w*z);
            local[2]=scale*(x*z-w*y);
            local[4]=scale*(x*y-w*z);
            local[5]=1-scale*(x*x+z*z);
            local[6]=scale*(y*z+w*x);
            local[8]=scale*(x*z+w*y);
            local[9]=scale*(y*z-w*x);
            local[10]=1-scale*(x*x+y*y);
        }
        if (node.has("scale")) {
            final JSONArray scale=node.getJSONArray("scale");
            for (int column=0;column<3;column++) {
                for (int row=0;row<3;row++) { local[4*column+row]*=scale.getDouble(column); }
            }
        }
        if (node.has("translation")) {
            final JSONArray translation=node.getJSONArray("translation");
            for (int i=0;i<3;i++) { local[12+i]=translation.getDouble(i); }
        }
        return local;
    }

    private static double[] product(final double[] outer,final double[] inner) {
        final double[] result=new double[16];
        for (int column=0;column<4;column++) {
            for (int row=0;row<4;row++) {
                for (int n=0;n<4;n++) { result[4*column+row]+=outer[4*n+row]*inner[4*column+n]; }
            }
        }
        return result;
    }

    private static void descend(final JSONObject asset,final JSONArray indices,final double[] parent,
            final ByteBuffer data,final String file,final double[] bounds,final boolean[] seen,
            final ArrayList<Part> parts,final int depth) throws Exception {
        if (depth>128) { throw new IOException("GLB node nesting"); }
        final JSONArray nodes=asset.getJSONArray("nodes");
        for (int i=0;i<indices.length();i++) {
            final int index=indices.getInt(i);
            if (index<0 || index>=seen.length || seen[index]) { throw new IOException("Invalid node tree "+index); }
            seen[index]=true;
            final JSONObject node=nodes.getJSONObject(index);
            final double[] transform=GDGlbMesh.product(parent,GDGlbMesh.matrix(node));
            if (node.has("mesh")) {
                final JSONArray list=asset.getJSONArray("meshes").getJSONObject(node.getInt("mesh")).getJSONArray("primitives");
                for (int p=0;p<list.length();p++) {
                    final JSONObject primitive=list.getJSONObject(p);
                    if (primitive.optInt("mode",4)!=4) { throw new IOException("Expected indexed triangles"); }
                    if (primitive.has("extensions") && primitive.getJSONObject("extensions").has("KHR_draco_mesh_compression")) {
                        throw new IOException("Draco decoder required for "+file);
                    }
                    parts.add(new Part(asset,primitive,data,file,bounds,transform));
                }
            }
            if (node.has("children")) {
                GDGlbMesh.descend(asset,node.getJSONArray("children"),transform,data,file,bounds,seen,parts,depth+1);
            }
        }
    }

    private static int scalarSize(final int component) throws IOException {
        switch (component) {
            case 5120: case 5121: return 1;
            case 5122: case 5123: return 2;
            case 5126: return 4;
            default: throw new IOException("Unsupported vector component "+component);
        }
    }

    private static float scalar(final ByteBuffer data,final int index,final int component,final boolean normalized) throws IOException {
        switch (component) {
            case 5120: return normalized ? Math.max(-1,data.get(index)/127f) : data.get(index);
            case 5121: return (data.get(index)&255)/(normalized ? 255f : 1f);
            case 5122: return normalized ? Math.max(-1,data.getShort(index)/32767f) : data.getShort(index);
            case 5123: return (data.getShort(index)&65535)/(normalized ? 65535f : 1f);
            case 5126: return data.getFloat(index);
            default: throw new IOException("Unsupported glTF scalar");
        }
    }

    private static FloatBuffer vector(final JSONObject asset, final JSONObject accessor, final ByteBuffer data) throws Exception {
        if (!"VEC3".equals(accessor.getString("type"))) { throw new IOException("Expected VEC3"); }
        final int component=accessor.getInt("componentType");
        final int size=GDGlbMesh.scalarSize(component);
        final boolean normalized=accessor.optBoolean("normalized",false);
        final int base = GDGlbMesh.offset(asset,accessor);
        final int stride = asset.getJSONArray("bufferViews").getJSONObject(accessor.getInt("bufferView")).optInt("byteStride",3*size);
        final int count = accessor.getInt("count");
        if (count <= 0 || stride < 3*size || base < 0 || base + (count-1L)*stride + 3*size > data.capacity() || count>Integer.MAX_VALUE/12) {
            throw new IOException("Invalid vector bounds");
        }
        final FloatBuffer result = ByteBuffer.allocateDirect(count*12).order(ByteOrder.nativeOrder()).asFloatBuffer();
        for (int i=0; i<count; i++) {
            for (int j=0; j<3; j++) { result.put(GDGlbMesh.scalar(data,base+i*stride+j*size,component,normalized)); }
        }
        result.rewind();
        return result;
    }

    GDGlbMesh(final String file) throws Exception {
        this(file,GDGlbMesh.bytes(file));
    }

    GDGlbMesh(final String file, final byte[] source) throws Exception {
        final ByteBuffer encoded = ByteBuffer.wrap(source).order(ByteOrder.LITTLE_ENDIAN);
        if (encoded.getInt()!=0x46546c67 || encoded.getInt()!=2 || encoded.getInt()!=encoded.capacity()) { throw new IOException(file); }
        final int jsonSize = encoded.getInt();
        if (encoded.getInt()!=0x4e4f534a || jsonSize<0 || jsonSize>encoded.remaining()) { throw new IOException("Invalid glTF JSON"); }
        final byte[] json = new byte[jsonSize];
        encoded.get(json);
        final JSONObject asset = new JSONObject(new String(json,StandardCharsets.UTF_8));
        final int size = encoded.getInt();
        if (encoded.getInt()!=0x004e4942 || size!=encoded.remaining()) { throw new IOException("Invalid GLB binary chunk"); }
        final ByteBuffer data = encoded.slice().order(ByteOrder.LITTLE_ENDIAN);
        final JSONArray nodes = asset.getJSONArray("nodes");
        final JSONArray roots=asset.getJSONArray("scenes").getJSONObject(asset.optInt("scene",0)).getJSONArray("nodes");
        final double[] bounds={Double.MAX_VALUE,Double.MAX_VALUE,Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE};
        final ArrayList<Part> parts=new ArrayList<>();
        final double[] identity={1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1};
        GDGlbMesh.descend(asset,roots,identity,data,file,bounds,new boolean[nodes.length()],parts,0);
        this.parts=parts.toArray(new Part[parts.size()]);
        if (this.parts.length==0) { throw new IOException("Empty glTF mesh"); }
        this.left=bounds[0];
        this.front=bounds[1];
        this.low=bounds[2];
        this.width=bounds[3]-bounds[0];
        this.height=bounds[4]-bounds[1];
        this.depth=bounds[5]-bounds[2];
        if (!Double.isFinite(this.width+this.height+this.depth) || this.width*this.height+this.width*this.depth+this.height*this.depth<=0) {
            throw new IOException("Invalid GLB model bounds");
        }
    }

    // Axis-aligned bounds per triangle keep the open areas in mesh goals and similar frames.
    ArrayList<double[]> collisionFaces(final double width,final double height,final double depth,final double angle,final double tilt) {
        return this.collisionGeometry(width,height,depth,angle,tilt,false);
    }

    /** Three consecutive XYZ triples per indexed face, in the local GD coordinate system. */
    ArrayList<double[]> collisionTriangles(final double width,final double height,final double depth,final double angle,final double tilt) {
        return this.collisionGeometry(width,height,depth,angle,tilt,true);
    }

    private ArrayList<double[]> collisionGeometry(final double width,final double height,final double depth,
            final double angle,final double tilt,final boolean triangles) {
        final ArrayList<double[]> result=new ArrayList<>();
        final boolean side=Math.abs(Math.IEEEremainder(tilt,180))==90;
        final boolean turn=Math.abs(Math.IEEEremainder(angle,180))==90;
        final double sx=this.width>0?(turn?height:width)/this.width:1;
        final double sy=this.height>0?(side?depth:turn?width:height)/this.height:1;
        final double sz=this.depth>0?(side?turn?width:height:depth)/this.depth:1;
        final double c=Math.cos(Math.toRadians(angle));
        final double s=Math.sin(Math.toRadians(angle));
        final double a=Math.cos(Math.toRadians(tilt));
        final double b=Math.sin(Math.toRadians(tilt));
        for (final Part part : this.parts) {
            final double[] m=part.transform;
            for (int i=0;i<part.indices.capacity();i+=3) {
                final double[] bounds=triangles ? new double[9] : new double[]{
                    Double.MAX_VALUE,Double.MAX_VALUE,Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE};
                for (int j=0;j<3;j++) {
                    final int k=part.indices.get(i+j)*3;
                    final double x=part.vertices.get(k);
                    final double y=part.vertices.get(k+1);
                    final double z=part.vertices.get(k+2);
                    final double u=sx*(x*m[0]+y*m[4]+z*m[8]+m[12]);
                    final double v=sy*(x*m[1]+y*m[5]+z*m[9]+m[13]);
                    final double w=sz*(x*m[2]+y*m[6]+z*m[10]+m[14]);
                    final double[] point={c*u-s*(a*v-b*w),-s*u-c*(a*v-b*w),b*v+a*w};
                    if (triangles) {
                        System.arraycopy(point,0,bounds,j*3,3);
                        continue;
                    }
                    for (int n=0;n<3;n++) {
                        bounds[n]=Math.min(bounds[n],point[n]);
                        bounds[n+3]=Math.max(bounds[n+3],point[n]);
                    }
                }
                result.add(bounds);
            }
        }
        return result;
    }

    void draw(final GL2 gl,final GDLighting3D lighting,final float[] tint) {
        for (final Part part : this.parts) { part.draw(gl,lighting,tint); }
    }

    void dispose(final GL2 gl) {
        for (final Part part : this.parts) {
            if (part.textureName!=0) { gl.glDeleteTextures(1,new int[]{part.textureName},0); part.textureName=0; }
        }
    }

    private static final class Part {
        private final double[] transform;
        private final FloatBuffer vertices;
        private final FloatBuffer normals;
        private final IntBuffer indices;
        private final float[] color;
        private final FloatBuffer coordinates;
        private final BufferedImage[] textureImages;
        private int textureName;

        Part(final JSONObject asset, final JSONObject primitive, final ByteBuffer data, final String file,
                final double[] bounds, final double[] transform) throws Exception {
            this.transform=transform;
            final int size=data.capacity();
            final JSONObject definition=primitive.has("material") ? asset.getJSONArray("materials").getJSONObject(primitive.getInt("material")) : new JSONObject();
            final JSONObject material=definition.has("pbrMetallicRoughness") ? definition.getJSONObject("pbrMetallicRoughness") : new JSONObject();
            final float[] factor={1,1,1};
            if (material.has("baseColorFactor")) {
                final JSONArray rgb=material.getJSONArray("baseColorFactor");
                for (int channel=0;channel<3;channel++) { factor[channel]=(float)Math.pow(rgb.getDouble(channel),1/2.2); }
            }
            final JSONArray accessors = asset.getJSONArray("accessors");
            final JSONObject attributes = primitive.getJSONObject("attributes");
            final JSONObject position = accessors.getJSONObject(attributes.getInt("POSITION"));
            this.vertices = GDGlbMesh.vector(asset,position,data);
            for (int i=0;i<this.vertices.capacity();i+=3) {
                for (int n=0;n<3;n++) {
                    final double coordinate=transform[n]*this.vertices.get(i)+transform[n+4]*this.vertices.get(i+1)
                            +transform[n+8]*this.vertices.get(i+2)+transform[n+12];
                    bounds[n]=Math.min(bounds[n],coordinate);
                    bounds[n+3]=Math.max(bounds[n+3],coordinate);
                }
            }
            this.normals = GDGlbMesh.vector(asset,accessors.getJSONObject(attributes.getInt("NORMAL")),data);
            final int total=this.vertices.capacity()/3;
            this.color=factor;
            if (material.has("baseColorTexture")) {
                final int texture=material.getJSONObject("baseColorTexture").getInt("index");
                final int image=asset.getJSONArray("textures").getJSONObject(texture).getInt("source");
                final int buffer=asset.getJSONArray("images").getJSONObject(image).getInt("bufferView");
                final JSONObject view=asset.getJSONArray("bufferViews").getJSONObject(buffer);
                final int offset=view.optInt("byteOffset",0);
                final int length=view.getInt("byteLength");
                if (offset<0 || length<0 || length>data.capacity()-offset) { throw new IOException("Texture bounds"); }
                final BufferedImage pixels=ImageIO.read(new ByteArrayInputStream(data.array(),data.arrayOffset()+offset,length));
                final JSONObject uv=accessors.getJSONObject(attributes.getInt("TEXCOORD_0"));
                if (pixels==null || !"VEC2".equals(uv.getString("type")) || uv.getInt("count")!=total) { throw new IOException("Unsupported UV format"); }
                this.textureImages=new BufferedImage[]{pixels};
                this.coordinates=ByteBuffer.allocateDirect(total*8).order(ByteOrder.nativeOrder()).asFloatBuffer();
                final int uvType=uv.getInt("componentType");
                final int unit=GDGlbMesh.scalarSize(uvType);
                final boolean normalized=uv.optBoolean("normalized",false);
                final int baseUV=GDGlbMesh.offset(asset,uv);
                final int strideUV=asset.getJSONArray("bufferViews").getJSONObject(uv.getInt("bufferView")).optInt("byteStride",unit*2);
                for (int vertex=0;vertex<total;vertex++) {
                    final int start=baseUV+strideUV*vertex;
                    this.coordinates.put(GDGlbMesh.scalar(data,start,uvType,normalized));
                    this.coordinates.put(GDGlbMesh.scalar(data,start+unit,uvType,normalized));
                }
                this.coordinates.rewind();
            } else {
                this.textureImages=new BufferedImage[0];
                this.coordinates=FloatBuffer.allocate(0);
            }

            if (this.vertices.capacity()!=this.normals.capacity()) { throw new IOException("Mismatched normals"); }
            final JSONObject index = accessors.getJSONObject(primitive.getInt("indices"));
            final int base = GDGlbMesh.offset(asset,index);
            final int count = index.getInt("count");
            final int component = index.getInt("componentType");
            final int stride = component==5121 ? 1 : component==5123 ? 2 : 4;
            if ((component!=5121 && component!=5123 && component!=5125) || count<=0 || count%3!=0 || base<0 || count>Integer.MAX_VALUE/4 || base+count*(long)stride>size) {
                throw new IOException("Invalid triangle indices");
            }
            this.indices = ByteBuffer.allocateDirect(count*4).order(ByteOrder.nativeOrder()).asIntBuffer();
            for (int i=0;i<count;i++) {
                final int vertex = stride==1 ? data.get(base+i)&255 : stride==2 ? data.getShort(base+stride*i)&65535 : data.getInt(base+stride*i);
                if (vertex<0 || vertex>=this.vertices.capacity()/3) { throw new IOException("Out-of-bounds index"); }
                this.indices.put(vertex);
            }
            this.indices.rewind();
            System.out.println("GLB " + file + " vertices=" + this.vertices.capacity()/3 + " triangles=" + count/3);
        }

        void draw(final GL2 gl,final GDLighting3D lighting,final float[] tint) {
            if (this.textureImages.length>0) {
                if (this.textureName==0) {
                    final BufferedImage pixels=this.textureImages[0];
                    final int[] handle=new int[1];
                    gl.glGenTextures(1,handle,0);
                    this.textureName=handle[0];
                    gl.glBindTexture(GL.GL_TEXTURE_2D,this.textureName);
                    final ByteBuffer bytes=ByteBuffer.allocateDirect(pixels.getWidth()*pixels.getHeight()*4);
                    for (int y=0;y<pixels.getHeight();y++) {
                        for (int x=0;x<pixels.getWidth();x++) {
                            final int argb=pixels.getRGB(x,y);
                            bytes.put((byte)(argb>>16)).put((byte)(argb>>8)).put((byte)argb).put((byte)(argb>>24));
                        }
                    }
                    bytes.rewind();
                    gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_MIN_FILTER,GL.GL_LINEAR);
                    gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_MAG_FILTER,GL.GL_LINEAR);
                    gl.glTexImage2D(GL.GL_TEXTURE_2D,0,GL.GL_RGBA,pixels.getWidth(),pixels.getHeight(),0,GL.GL_RGBA,GL.GL_UNSIGNED_BYTE,bytes);
                }
                lighting.textured(gl);
                gl.glEnable(GL.GL_TEXTURE_2D);
                gl.glBindTexture(GL.GL_TEXTURE_2D,this.textureName);
                gl.glEnableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
                gl.glTexCoordPointer(2,GL.GL_FLOAT,0,this.coordinates);
                gl.glEnable(GL2.GL_ALPHA_TEST);
                gl.glAlphaFunc(GL2.GL_GREATER,0.1f);
            }
            gl.glPushMatrix();
            gl.glMultMatrixd(this.transform,0);
            gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
            gl.glColor3f(this.color[0]*tint[0],this.color[1]*tint[1],this.color[2]*tint[2]);
            gl.glVertexPointer(3, GL.GL_FLOAT, 0, this.vertices);
            gl.glNormalPointer(GL.GL_FLOAT, 0, this.normals);
            gl.glDrawElements(GL.GL_TRIANGLES, this.indices.capacity(), GL.GL_UNSIGNED_INT, this.indices);
            if (this.textureImages.length>0) {
                gl.glDisable(GL2.GL_ALPHA_TEST);
                gl.glDisableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
                gl.glDisable(GL.GL_TEXTURE_2D);
                lighting.untextured(gl);
            }
            gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
            gl.glPopMatrix();
        }
    }
}
