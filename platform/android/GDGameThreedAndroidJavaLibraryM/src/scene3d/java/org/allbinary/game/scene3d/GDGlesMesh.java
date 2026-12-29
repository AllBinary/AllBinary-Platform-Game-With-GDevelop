package org.allbinary.game.scene3d;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.opengl.GLUtils;
import android.opengl.GLES30;
import android.opengl.Matrix;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;
import org.json.JSONArray;
import org.json.JSONObject;

/** Static triangle meshes for GLES 1.x. Expand indices once, including unsigned 32-bit glTF indices. */
final class GDGlesMesh {
    private final ArrayList<Batch> batches=new ArrayList<>();
    int textureName() { return this.batches.get(0).texture; }
    float extent(final int axis) { return this.extent[axis]; }
    private final float[] extent={1,1,1};
    private final float[] minimum={Float.MAX_VALUE,Float.MAX_VALUE,Float.MAX_VALUE};
    private final float[] maximum={-Float.MAX_VALUE,-Float.MAX_VALUE,-Float.MAX_VALUE};

    int imageWidth;
    int imageHeight;
    static FloatBuffer floats(final int size) {
        return ByteBuffer.allocateDirect(size*4).order(ByteOrder.nativeOrder()).asFloatBuffer();
    }

    private static final class Batch {
        final FloatBuffer vertices;
        final FloatBuffer coordinates;
        final FloatBuffer colors;
        final FloatBuffer shaded;
        final FloatBuffer directions;
        int buffer;
        int texture;
        Batch(final int count) {
            this.vertices=GDGlesMesh.floats(3*count);
            this.coordinates=GDGlesMesh.floats(2*count);
            this.colors=GDGlesMesh.floats(4*count);
            this.shaded=GDGlesMesh.floats(4*count);
            this.directions=GDGlesMesh.floats(3*count);
        }

        void upload() {
            final int count=this.vertices.capacity()/3;
            final FloatBuffer vertices=GDGlesMesh.floats(12*count);
            for (int i=0;i<count;i++) {
                for (int j=0;j<3;j++) { vertices.put(this.vertices.get(3*i+j)); }
                for (int j=0;j<3;j++) { vertices.put(this.directions.get(3*i+j)); }
                for (int j=0;j<2;j++) { vertices.put(this.coordinates.get(2*i+j)); }
                for (int j=0;j<4;j++) { vertices.put(this.colors.get(4*i+j)); }
            }
            final int[] id=new int[1];
            GLES30.glGenBuffers(1,id,0);
            this.buffer=id[0];
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffer);
            vertices.rewind();
            GLES30.glBufferData(GLES30.GL_ARRAY_BUFFER,vertices.capacity()*4,vertices,GLES30.GL_STATIC_DRAW);
        }

        void texture(final GL10 gl,final Bitmap image,final boolean repeat) throws IOException {
            if (image==null) { throw new IOException("Invalid texture"); }
            final int[] names=new int[1];
            gl.glGenTextures(1,names,0);
            this.texture=names[0];
            gl.glBindTexture(GL10.GL_TEXTURE_2D,this.texture);
            gl.glTexParameterf(GL10.GL_TEXTURE_2D,GL10.GL_TEXTURE_MIN_FILTER,GL10.GL_LINEAR);
            gl.glTexParameterf(GL10.GL_TEXTURE_2D,GL10.GL_TEXTURE_MAG_FILTER,GL10.GL_LINEAR);
            final int wrap=repeat ? GL10.GL_REPEAT : GL10.GL_CLAMP_TO_EDGE;
            gl.glTexParameterf(GL10.GL_TEXTURE_2D,GL10.GL_TEXTURE_WRAP_S,wrap);
            gl.glTexParameterf(GL10.GL_TEXTURE_2D,GL10.GL_TEXTURE_WRAP_T,wrap);
            final int w=Integer.highestOneBit(image.getWidth());
            final int h=Integer.highestOneBit(image.getHeight());
            final Bitmap texture=Bitmap.createScaledBitmap(image,w,h,true);
            GLUtils.texImage2D(GL10.GL_TEXTURE_2D,0,texture,0);
            if (texture!=image) { texture.recycle(); }
            image.recycle();
        }

        void draw(final GL10 gl,final GlesActor actor) {
            if (this.texture!=0) {
                gl.glEnable(GL10.GL_TEXTURE_2D);
                gl.glBindTexture(GL10.GL_TEXTURE_2D,this.texture);
                gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
                this.coordinates.rewind();
                gl.glTexCoordPointer(2,GL10.GL_FLOAT,0,this.coordinates);
            } else {
                gl.glDisable(GL10.GL_TEXTURE_2D);
                gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            }
            this.vertices.rewind();
            this.colors.rewind();
            gl.glVertexPointer(3,GL10.GL_FLOAT,0,this.vertices);
            if (actor.overlay) {
                gl.glDisableClientState(GL10.GL_COLOR_ARRAY);
                gl.glColor4f(actor.tint[0],actor.tint[1],actor.tint[2],actor.opacity);
            } else {
                gl.glEnableClientState(GL10.GL_COLOR_ARRAY);
                if (actor.model && (actor.tint[0]!=1 || actor.tint[1]!=1 || actor.tint[2]!=1)) {
                    this.shaded.rewind();
                    for (int i=0;i<this.colors.capacity();i+=4) {
                        this.shaded.put(this.colors.get(i)*actor.tint[0]);
                        this.shaded.put(this.colors.get(i+1)*actor.tint[1]);
                        this.shaded.put(this.colors.get(i+2)*actor.tint[2]);
                        this.shaded.put(this.colors.get(i+3));
                    }
                    this.shaded.rewind();
                    gl.glColorPointer(4,GL10.GL_FLOAT,0,this.shaded);
                } else {
                    gl.glColorPointer(4,GL10.GL_FLOAT,0,this.colors);
                }
            }
            gl.glDrawArrays(GL10.GL_TRIANGLES,0,this.vertices.capacity()/3);
        }
    }

    private static final class Attribute {
        final int start;
        final int stride;
        final int count;
        final int component;
        final ByteBuffer data;
        Attribute(final JSONObject root,final ByteBuffer data,final int index,final int width) throws Exception {
            final JSONObject spec=root.getJSONArray("accessors").getJSONObject(index);
            final JSONObject view=root.getJSONArray("bufferViews").getJSONObject(spec.getInt("bufferView"));
            this.component=spec.getInt("componentType");
            this.count=spec.getInt("count");
            this.data=data;
            final int offset=spec.optInt("byteOffset",0);
            final int bytes=this.component==5121 ? 1 : this.component==5123 ? 2 : 4;
            this.stride=view.optInt("byteStride",bytes*width);
            this.start=Math.addExact(offset,view.optInt("byteOffset",0));
            final long length=(long)(this.count-1)*this.stride+bytes*width;
            if (this.count<=0 || this.count>1000000 || offset<0 || this.start<offset || this.stride<bytes*width
                    || offset+length>view.getInt("byteLength") || this.start+length>data.capacity()
                    || (width!=1 && this.component!=5126) || !spec.getString("type").equals(width==1?"SCALAR":"VEC"+width)) {
                throw new IOException("Invalid or unsupported GLB accessor");
            }
        }
        int index(final int i) throws IOException {
            final int address=this.start+i*this.stride;
            if (this.component==5121) { return this.data.get(address)&255; }
            if (this.component==5123) { return this.data.getShort(address)&65535; }
            if (this.component==5125) { return this.data.getInt(address); }
            throw new IOException("Unsupported GLB index");
        }
        float value(final int index,final int coordinate) throws IOException {
            if (index<0 || index>=this.count) { throw new IOException("Invalid GLB vertex index"); }
            return this.data.getFloat(this.start+index*this.stride+coordinate*4);
        }
    }

    GDGlesMesh(final Bitmap sky) throws IOException {
        final Batch face=new Batch(6);
        for (final int corner:new int[]{0,1,2,0,2,3}) {
            final int u=corner==1 || corner==2 ? 1 : 0;
            final int v=corner>=2 ? 1 : 0;
            face.vertices.put(u*2-1).put(1).put(1-v*2);
            face.coordinates.put(u).put(v);
            face.directions.put(0).put(-1).put(0);
            face.colors.put(1).put(1).put(1).put(1);
        }
        face.texture=GDGlesLighting.texture(sky,false);
        this.batches.add(face);
    }

    GDGlesMesh(final GL10 gl,final Bitmap sky,final GlesActor actor) throws IOException {
        this.tile(gl,sky,actor);
    }

    GDGlesMesh(final GL10 gl,final AssetManager assets,final GlesActor piece,final GDGlesScene scene) throws Exception {
        try (final InputStream input=assets.open(GDGlesScene.ROOT+piece.asset)) {
            if (!piece.model) {
                if (scene.litBoxes) {
                    this.box(BitmapFactory.decodeStream(input),piece);
                    return;
                }
                this.tile(gl,BitmapFactory.decodeStream(input),piece);
                if (piece.depth>1 && !piece.topTexture.isEmpty()) {
                    this.sides(gl,assets,piece);
                }
                return;
            }
            final ByteArrayOutputStream raw=new ByteArrayOutputStream();
            final byte[] chunk=new byte[8192];
            int size;
            while ((size=input.read(chunk))!=-1) {
                if (raw.size()+size>64*1024*1024) { throw new IOException("Model exceeds mobile memory limit"); }
                raw.write(chunk,0,size);
            }
            final ByteBuffer file=ByteBuffer.wrap(raw.toByteArray()).order(ByteOrder.LITTLE_ENDIAN);
            if (file.getInt()!=0x46546c67 || file.getInt()!=2 || file.getInt()!=file.capacity()) { throw new IOException("Invalid GLB header"); }
            final int jsonLength=file.getInt();
            if (file.getInt()!=0x4e4f534a || jsonLength<2 || jsonLength>file.remaining()) { throw new IOException("Invalid GLB JSON"); }
            final byte[] json=new byte[jsonLength];
            file.get(json);
            final JSONObject root=new JSONObject(new String(json,"UTF-8"));
            final int binLength=file.getInt();
            if (file.getInt()!=0x004e4942 || binLength!=file.remaining()) { throw new IOException("Invalid GLB binary"); }
            final ByteBuffer data=file.slice().order(ByteOrder.LITTLE_ENDIAN);
            final JSONArray nodes=root.getJSONArray("nodes");
            final JSONArray roots=root.getJSONArray("scenes").getJSONObject(root.optInt("scene",0)).getJSONArray("nodes");
            final float[] identity=new float[16];
            Matrix.setIdentityM(identity,0);
            this.traverse(gl,root,data,scene,roots,identity,new boolean[nodes.length()],0);
            if (this.batches.isEmpty()) { throw new IOException("Empty model"); }
            for (int i=0;i<3;i++) { this.extent[i]=this.maximum[i]-this.minimum[i]; }
        }
    }

    private static float[] transform(final JSONObject node) throws Exception {
        final float[] matrix=new float[16];
        if (node.has("matrix")) {
            final JSONArray values=node.getJSONArray("matrix");
            if (values.length()!=16) { throw new IOException("Malformed GLB matrix"); }
            for (int i=0;i<16;i++) { matrix[i]=(float)values.getDouble(i); }
            return matrix;
        }
        Matrix.setIdentityM(matrix,0);
        if (node.has("translation")) {
            final JSONArray v=node.getJSONArray("translation");
            Matrix.translateM(matrix,0,(float)v.getDouble(0),(float)v.getDouble(1),(float)v.getDouble(2));
        }
        if (node.has("rotation")) {
            final JSONArray q=node.getJSONArray("rotation");
            final double x=q.getDouble(0);
            final double y=q.getDouble(1);
            final double z=q.getDouble(2);
            final double w=q.getDouble(3);
            final double sine=Math.sqrt(x*x+y*y+z*z);
            if (sine>1e-8) {
                Matrix.rotateM(matrix,0,(float)Math.toDegrees(2*Math.atan2(sine,w)),
                        (float)(x/sine),(float)(y/sine),(float)(z/sine));
            } else if (w==0) { throw new IOException("Invalid GLB quaternion"); }
        }
        if (node.has("scale")) {
            final JSONArray v=node.getJSONArray("scale");
            Matrix.scaleM(matrix,0,(float)v.getDouble(0),(float)v.getDouble(1),(float)v.getDouble(2));
        }
        return matrix;
    }

    private void traverse(final GL10 gl,final JSONObject root,final ByteBuffer data,final GDGlesScene scene,
            final JSONArray children,final float[] parent,final boolean[] visited,final int depth) throws Exception {
        if (depth>128) { throw new IOException("GLB hierarchy too deep"); }
        for (int i=0;i<children.length();i++) {
            final int index=children.getInt(i);
            if (index<0 || index>=visited.length || visited[index]) { throw new IOException("Malformed GLB node tree"); }
            visited[index]=true;
            final JSONObject node=root.getJSONArray("nodes").getJSONObject(index);
            final float[] world=new float[16];
            Matrix.multiplyMM(world,0,parent,0,GDGlesMesh.transform(node),0);
            if (node.has("mesh")) {
                final float[] inverse=new float[16];
                if (!Matrix.invertM(inverse,0,world,0)) { throw new IOException("Singular GLB mesh transform"); }
                final float[] normal=new float[16];
                Matrix.transposeM(normal,0,inverse,0);
                final JSONArray parts=root.getJSONArray("meshes").getJSONObject(node.getInt("mesh")).getJSONArray("primitives");
                for (int j=0;j<parts.length();j++) { this.triangles(gl,root,parts.getJSONObject(j),data,scene,world,normal); }
            }
            if (node.has("children")) {
                this.traverse(gl,root,data,scene,node.getJSONArray("children"),world,visited,depth+1);
            }
        }
    }

    private void triangles(final GL10 gl,final JSONObject root,final JSONObject part,final ByteBuffer data,
            final GDGlesScene scene,final float[] world,final float[] normal) throws Exception {
        if (part.optInt("mode",4)!=4) { throw new IOException("Only triangles are supported"); }
        final JSONObject attributes=part.getJSONObject("attributes");
        final Attribute positions=new Attribute(root,data,attributes.getInt("POSITION"),3);
        final Attribute normals=new Attribute(root,data,attributes.getInt("NORMAL"),3);
        final Attribute indices=new Attribute(root,data,part.getInt("indices"),1);
        final Batch batch=new Batch(indices.count);
        final JSONObject definition=part.has("material") ? root.getJSONArray("materials").getJSONObject(part.getInt("material")) : new JSONObject();
        final JSONObject material=definition.has("pbrMetallicRoughness") ? definition.getJSONObject("pbrMetallicRoughness") : new JSONObject();
        final float[] color={1,1,1};
        if (material.has("baseColorFactor")) {
            final JSONArray base=material.getJSONArray("baseColorFactor");
            for (int n=0;n<3;n++) { color[n]=(float)Math.pow(base.getDouble(n),1/2.2); }
        }
        if (material.has("baseColorTexture")) {
            final JSONObject tex=root.getJSONArray("textures").getJSONObject(material.getJSONObject("baseColorTexture").getInt("index"));
            final JSONObject image=root.getJSONArray("images").getJSONObject(tex.getInt("source"));
            final JSONObject view=root.getJSONArray("bufferViews").getJSONObject(image.getInt("bufferView"));
            final int start=view.optInt("byteOffset",0);
            final int length=view.getInt("byteLength");
            if (start<0 || length<0 || start+(long)length>data.capacity()) { throw new IOException("GLB texture out of bounds"); }
            final Bitmap imageData=BitmapFactory.decodeByteArray(data.array(),data.arrayOffset()+start,length);
            if (scene.litBoxes) { batch.texture=GDGlesLighting.texture(imageData,true); }
            else { batch.texture(gl,imageData,true); }
            final Attribute uv=new Attribute(root,data,attributes.getInt("TEXCOORD_0"),2);
            for (int i=0;i<indices.count;i++) {
                final int vertex=indices.index(i);
                batch.coordinates.put(uv.value(vertex,0)).put(uv.value(vertex,1));
            }
        }
        final float[] local={0,0,0,1};
        final float[] point=new float[4];
        final float[] direction=new float[4];
        for (int i=0;i<indices.count;i++) {
            final int vertex=indices.index(i);
            for (int axis=0;axis<3;axis++) { local[axis]=positions.value(vertex,axis); }
            local[3]=1;
            Matrix.multiplyMV(point,0,world,0,local,0);
            for (int axis=0;axis<3;axis++) { local[axis]=normals.value(vertex,axis); }
            local[3]=0;
            Matrix.multiplyMV(direction,0,normal,0,local,0);
            final float nx=direction[0];
            final float ny=direction[1];
            final float nz=direction[2];
            final float length=(float)Math.max(1e-7,Math.sqrt(nx*nx+ny*ny+nz*nz));
            final float light=scene.litBoxes ? 1 : scene.brightness(nx/length,ny/length,nz/length);
            for (int axis=0;axis<3;axis++) {
                final float value=point[axis];
                if (!Float.isFinite(value)) { throw new IOException("Invalid GLB vertex transform"); }
                this.minimum[axis]=Math.min(value,this.minimum[axis]);
                this.maximum[axis]=Math.max(value,this.maximum[axis]);
                batch.vertices.put(value);
                batch.directions.put(direction[axis]/length);
                batch.colors.put(color[axis]*light);
            }
            batch.colors.put(1);
        }
        this.batches.add(batch);
    }

    private void box(final Bitmap image,final GlesActor actor) throws IOException {
        if (image==null) { throw new IOException("Invalid cube face "+actor.asset); }
        final Batch box=new Batch(36);
        final float w=actor.repeat ? (float)(actor.width/(actor.tileScale*image.getWidth())) : 1;
        final float h=actor.repeat ? (float)(actor.height/(actor.tileScale*image.getHeight())) : 1;
        final float d=actor.topRepeat ? (float)(actor.depth/(actor.tileScale*image.getHeight())) : 1;
        box.texture=GDGlesLighting.texture(image,actor.repeat || actor.topRepeat);
        final int[][] corners={{4,5,7,6},{1,0,2,3},{0,1,5,4},{3,2,6,7},{2,0,4,6},{1,3,7,5}};
        final float[][] normals={{0,0,1},{0,0,-1},{0,1,0},{0,-1,0},{-1,0,0},{1,0,0}};
        final int[] order={0,1,2,0,2,3};
        for (int face=0;face<6;face++) {
            final float u=face>=4 ? h : w;
            final float v=face>=2 ? d : h;
            for (final int point:order) {
                final int corner=corners[face][point];
                box.vertices.put(corner&1).put(-((corner>>1)&1)).put((corner>>2)&1);
                box.directions.put(normals[face]);
                box.coordinates.put(point==1 || point==2 ? u : 0).put(point>=2 ? v : 0);
                box.colors.put(1).put(1).put(1).put(1);
            }
        }
        this.batches.add(box);
    }

    void transform(final float[] matrix,final GlesActor actor) {
        this.size(actor);
        Matrix.scaleM(matrix,0,this.scale[0],this.scale[1],this.scale[2]);
        if (actor.meshShiftY!=0 || actor.meshShiftZ!=0) {
            Matrix.translateM(matrix,0,0,(float)actor.meshShiftY,(float)actor.meshShiftZ);
        }
    }

    void drawLit(final int textured) {
        for (final Batch batch:this.batches) {
            if (batch.buffer==0) { batch.upload(); }
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,batch.buffer);
            GLES30.glUniform1i(textured,batch.texture==0 ? 0 : 1);
            GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,batch.texture);
            for (int index=0;index<4;index++) { GLES30.glEnableVertexAttribArray(index); }
            GLES30.glVertexAttribPointer(0,3,GLES30.GL_FLOAT,false,48,0);
            GLES30.glVertexAttribPointer(1,3,GLES30.GL_FLOAT,false,48,12);
            GLES30.glVertexAttribPointer(2,2,GLES30.GL_FLOAT,false,48,24);
            GLES30.glVertexAttribPointer(3,4,GLES30.GL_FLOAT,false,48,32);
            GLES30.glDrawArrays(GLES30.GL_TRIANGLES,0,batch.vertices.capacity()/3);
        }
    }

    private void tile(final GL10 gl,final Bitmap image,final GlesActor actor) throws IOException {
        if (image==null) { throw new IOException("Invalid tile "+actor.asset); }
        this.imageWidth=image.getWidth();
        this.imageHeight=image.getHeight();
        final float u=actor.repeat ? (float)(actor.width/image.getWidth()/actor.tileScale) : 1;
        final float v=actor.repeat ? (float)(actor.height/image.getHeight()/actor.tileScale) : 1;
        final Batch batch=new Batch(6);
        if (actor.panelBackground || actor.borderOnly || !actor.caption.isEmpty()) {
            final Bitmap decorated=Bitmap.createBitmap(this.imageWidth,this.imageHeight,Bitmap.Config.ARGB_8888);
            final Canvas canvas=new Canvas(decorated);
            final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
            if (actor.panelBackground) {
                canvas.drawBitmap(image,0,0,paint);
                paint.setColor(image.getPixel(this.imageWidth/6,this.imageHeight/2));
                canvas.drawRect(this.imageWidth*0.13f,this.imageHeight*0.13f,this.imageWidth*0.87f,this.imageHeight*0.87f,paint);
            } else if (actor.borderOnly) {
                paint.setStyle(Paint.Style.STROKE);
                paint.setColor(Color.rgb(24,69,99));
                paint.setStrokeWidth(5);
                canvas.drawRect(3,3,this.imageWidth-3,this.imageHeight-3,paint);
                paint.setColor(Color.CYAN);
                paint.setStrokeWidth(2);
                canvas.drawRect(3,3,this.imageWidth-3,this.imageHeight-3,paint);
            } else {
                canvas.drawBitmap(image,0,0,paint);
                paint.setTypeface(Typeface.DEFAULT_BOLD);
                paint.setTextAlign(Paint.Align.CENTER);
                paint.setTextSize(this.imageHeight*0.35f);
                final float scale=Math.min(1,(this.imageWidth*0.86f)/Math.max(1,paint.measureText(actor.caption)));
                paint.setTextSize(paint.getTextSize()*scale);
                paint.setColor(Color.WHITE);
                paint.setShadowLayer(2,0,1,Color.BLACK);
                canvas.drawText(actor.caption,this.imageWidth/2f,(this.imageHeight-paint.ascent()-paint.descent())/2f,paint);
            }
            image.recycle();
            batch.texture(gl,decorated,actor.repeat);
        } else {
            batch.texture(gl,image,actor.repeat);
        }
        batch.vertices.put(new float[]{0,0,1, 1,0,1, 1,-1,1, 0,0,1, 1,-1,1, 0,-1,1});
        batch.coordinates.put(new float[]{0,0,u,0,u,v,0,0,u,v,0,v});
        for (int i=0;i<6;i++) { batch.colors.put(actor.tint,0,3).put(1); }
        this.batches.add(batch);
    }

    private void sides(final GL10 gl,final AssetManager assets,final GlesActor actor) throws IOException {
        final String[] files={actor.topTexture,actor.leftTexture,actor.rightTexture,actor.topTexture};
        final float[][] points={
            {0,0,0, 1,0,0, 1,0,1, 0,0,1},
            {0,0,0, 0,-1,0, 0,-1,1, 0,0,1},
            {1,0,0, 1,-1,0, 1,-1,1, 1,0,1},
            {1,-1,0, 0,-1,0, 0,-1,1, 1,-1,1}
        };
        final int[] vertices={0,1,2,0,2,3};
        for (int i=0;i<files.length;i++) {
            if (files[i].isEmpty()) { continue; }
            final Batch side=new Batch(6);
            try (final InputStream input=assets.open(GDGlesScene.ROOT+files[i])) {
                final Bitmap image=BitmapFactory.decodeStream(input);
                if (image==null) { throw new IOException("Invalid side "+files[i]); }
                final double length=i==0 || i==3 ? actor.width : actor.height;
                final float u=actor.topRepeat ? (float)(length/image.getWidth()/actor.tileScale) : 1;
                final float v=actor.topRepeat ? (float)(actor.depth/image.getHeight()/actor.tileScale) : 1;
                side.coordinates.put(new float[]{0,0,u,0,u,v,0,0,u,v,0,v});
                side.texture(gl,image,actor.topRepeat);
            }
            for (final int index:vertices) {
                side.vertices.put(points[i],index*3,3);
                side.colors.put(actor.tint,0,3).put(1);
            }
            this.batches.add(side);
        }
    }

    void release(final GL10 gl) {
        final int[] ids=new int[this.batches.size()];
        int count=0;
        for (final Batch batch:this.batches) {
            if (batch.texture!=0) { ids[count++]=batch.texture; }
        }
        if (count>0) { gl.glDeleteTextures(count,ids,0); }
    }

    private static boolean side(final double degrees) {
        return Math.abs(Math.IEEEremainder(degrees,180))==90;
    }

    private final float[] scale={1,1,1};

    void fit(final GlesActor actor) {
        actor.fitUpright(this.minimum[0],this.minimum[1],this.minimum[2],this.extent[0],this.extent[1],this.extent[2]);
        if (actor.alignTop) { actor.fit=false; return; }
        if (!actor.fit || this.extent[0]<=0 || this.extent[1]<=0 || this.extent[2]<=0) { return; }
        final boolean tilt=GDGlesMesh.side(actor.modelRotationX);
        final boolean turn=GDGlesMesh.side(actor.modelRotationZ);
        final double vertical=tilt ? this.extent[2] : this.extent[1];
        final double width=turn ? vertical : this.extent[0];
        final double height=turn ? this.extent[0] : vertical;
        final double depth=tilt ? this.extent[1] : this.extent[2];
        final double ratio=Math.min(actor.width/width,Math.min(actor.height/height,actor.depth/depth));
        actor.width=ratio*width;
        actor.height=ratio*height;
        actor.depth=ratio*depth;
        actor.fit=false;
    }

    private void size(final GlesActor actor) {
        final boolean tilt=GDGlesMesh.side(actor.modelRotationX);
        final boolean turn=GDGlesMesh.side(actor.modelRotationZ);
        final double across=turn ? actor.height : actor.width;
        final double along=turn ? actor.width : actor.height;
        this.scale[0]=(float)(across/Math.max(this.extent[0],0.000001));
        this.scale[1]=(float)((tilt ? actor.depth : along)/Math.max(this.extent[1],0.000001));
        this.scale[2]=(float)((tilt ? along : actor.depth)/Math.max(this.extent[2],0.000001));
    }

    ArrayList<double[]> collisionFaces(final GlesActor actor) {
        return this.collisionGeometry(actor,false);
    }

    ArrayList<double[]> collisionTriangles(final GlesActor actor) {
        return this.collisionGeometry(actor,true);
    }

    private ArrayList<double[]> collisionGeometry(final GlesActor actor,final boolean triangles) {
        final ArrayList<double[]> result=new ArrayList<>();
        this.size(actor);
        final float[] transform=new float[16];
        Matrix.setRotateM(transform,0,(float)actor.modelRotationZ,0,0,1);
        Matrix.rotateM(transform,0,(float)actor.modelRotationX,1,0,0);
        Matrix.scaleM(transform,0,this.scale[0],this.scale[1],this.scale[2]);
        final float[] vertex={0,0,0,1};
        final float[] point=new float[4];
        for (final Batch batch:this.batches) {
            for (int i=0;i+8<batch.vertices.capacity();i+=9) {
                final double[] box=triangles ? new double[9] : new double[]{
                    Double.MAX_VALUE,Double.MAX_VALUE,Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE,-Double.MAX_VALUE};
                for (int j=i;j<i+9;j+=3) {
                    for (int axis=0;axis<3;axis++) { vertex[axis]=batch.vertices.get(j+axis); }
                    Matrix.multiplyMV(point,0,transform,0,vertex,0);
                    point[1]=-point[1];
                    if (triangles) {
                        for (int axis=0;axis<3;axis++) { box[j-i+axis]=point[axis]; }
                        continue;
                    }
                    for (int axis=0;axis<3;axis++) {
                        box[axis]=Math.min(box[axis],point[axis]);
                        box[axis+3]=Math.max(box[axis+3],point[axis]);
                    }
                }
                result.add(box);
            }
        }
        return result;
    }

    private void turretPart(final GL10 gl,final GlesActor actor,final GDSceneTurret joint,final int index,final double angle) {
        final double[] g=joint.geometry;
        gl.glPushMatrix();
        gl.glTranslatef((float)g[index],(float)-g[index+1],(float)g[index+2]);
        gl.glRotatef((float)angle,0,1,0);
        final float scale=(float)joint.scale(index,this.extent[0],this.extent[1],this.extent[2]);
        gl.glScalef(scale,scale,scale);
        for (final Batch batch:this.batches) { batch.draw(gl,actor); }
        gl.glPopMatrix();
    }

    void drawTurret(final GL10 gl,final GlesActor actor,final GDSceneTurret joint,
            final GDGlesMesh top,final GDGlesMesh barrel) {
        gl.glPushMatrix();
        gl.glTranslatef((float)actor.x,(float)-actor.y,(float)actor.z);
        gl.glRotatef((float)-actor.angle,0,0,1);
        gl.glRotatef((float)actor.rotationY,0,1,0);
        gl.glRotatef((float)actor.rotationX,1,0,0);
        this.turretPart(gl,actor,joint,0,0);
        final double[] g=joint.geometry;
        gl.glTranslatef((float)g[6],(float)-g[7],(float)g[8]);
        gl.glRotatef((float)-joint.yaw,0,0,1);
        gl.glScalef((float)g[9],(float)g[10],(float)g[11]);
        top.turretPart(gl,actor,joint,12,0);
        barrel.turretPart(gl,actor,joint,18,joint.elevation);
        gl.glPopMatrix();
    }

    void draw(final GL10 gl,final GlesActor actor) {
        gl.glPushMatrix();
        final boolean sprite=!actor.model && !actor.overlay && actor.depth==0;
        gl.glTranslatef((float)(actor.x-(sprite ? actor.originX : 0)),
                (float)((sprite ? actor.originY : 0)-actor.y),(float)actor.z);
        if (!actor.model) { gl.glTranslatef((float)(actor.width/2),(float)(-actor.height/2),0); }
        gl.glRotatef((float)-actor.angle,0,0,1);
        gl.glRotatef((float)actor.rotationY,0,1,0);
        gl.glRotatef((float)actor.rotationX,1,0,0);
        gl.glRotatef((float)actor.modelRotationZ,0,0,1);
        gl.glRotatef((float)actor.modelRotationX,1,0,0);
        if (!actor.model) { gl.glTranslatef((float)(-actor.width/2),(float)(actor.height/2),0); }
        this.size(actor);
        gl.glScalef(this.scale[0],this.scale[1],this.scale[2]);
        if (actor.meshShiftY!=0 || actor.meshShiftZ!=0) {
            gl.glTranslatef(0,(float)actor.meshShiftY,(float)actor.meshShiftZ);
        }
        // Some imported models were exported in map coordinates, away from their own origin.
        // Models on a camera layer use the authored local origin to position the mesh.
        if (actor.model && actor.overlayFov==0 && actor.centerAtOrigin && (this.minimum[0]>0 || this.maximum[0]<0
                || this.minimum[1]>0 || this.maximum[1]<0)) {
            gl.glTranslatef(-(this.minimum[0]+this.maximum[0])/2,-(this.minimum[1]+this.maximum[1])/2,
                    -(this.minimum[2]+this.maximum[2])/2);
        }
        for (final Batch batch:this.batches) { batch.draw(gl,actor); }
        gl.glPopMatrix();
    }
}
