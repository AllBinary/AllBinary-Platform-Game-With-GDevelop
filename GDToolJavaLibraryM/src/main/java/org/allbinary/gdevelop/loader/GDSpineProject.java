package org.allbinary.gdevelop.loader;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** Binds normalized GD sprite names to the original Spine resources in the resource project. */
final class GDSpineProject {
    private static String read(final Path root, final String file) throws IOException {
        final Path input=root.resolve(file).normalize();
        if (!root.equals(input.getParent()) || !input.toRealPath().equals(input) || !Files.isRegularFile(input)) {
            throw new IOException("Invalid local Spine asset "+file);
        }
        return new String(Files.readAllBytes(input),StandardCharsets.UTF_8);
    }

    // A text template is emitted via XSL. Keep individual Java constants within the JVM's UTF size limit.
    private static JSONArray chunks(final String source) {
        final JSONArray result=new JSONArray();
        final StringBuilder part=new StringBuilder();
        for (int index=0;index<source.length();index++) {
            final char c=source.charAt(index);
            if (c=='\\' || c=='"' || c=='&' || c=='<' || c=='>' || c<=32 || c>126) {
                if (c<128) {
                    part.append('\\').append((char)('0'+(c>>6))).append((char)('0'+((c>>3)&7))).append((char)('0'+(c&7)));
                } else {
                    final String hex=Integer.toHexString(c);
                    part.append("\\u").append("0000",0,4-hex.length()).append(hex);
                }
            } else { part.append(c); }
            if (part.length()>=12000 && !Character.isHighSurrogate(c)) {
                result.put(part.toString());
                part.setLength(0);
            }
        }
        if (part.length()>0) { result.put(part.toString()); }
        return result;
    }

    private static String asset(final JSONArray resources, final String kind, final String requested) throws IOException {
        String match="";
        for (int i=0;i<resources.length();i++) {
            final JSONObject item=resources.getJSONObject(i);
            if (!kind.equals(item.optString("kind"))) { continue; }
            final String file=item.getString("file");
            if (!requested.isEmpty() && !file.equals(requested) && !requested.equals(item.optString("name"))) { continue; }
            if (!match.isEmpty()) { throw new IOException("Specify gdSpine."+kind+" for the sprite"); }
            match=file;
        }
        if (match.isEmpty() || !match.matches("[A-Za-z0-9_.-]+")) {
            throw new IOException("Expected a normalized "+kind+" asset "+requested);
        }
        return match;
    }

    static void prepare(final JSONObject project, final Path directory) throws IOException {
        final JSONArray layouts=project.getJSONArray("layouts");
        final String requested=System.getProperty("gd.spine.sprite","");
        boolean matched=false;
        // These derived fields contain Java literals. Never accept them from a project.
        for (int i=0;i<layouts.length();i++) {
            final JSONArray objects=layouts.getJSONObject(i).optJSONArray("objects");
            if (objects==null) { continue; }
            for (int j=0;j<objects.length();j++) {
                final JSONObject object=objects.getJSONObject(j);
                object.remove("gdSkeleton");
                if (!requested.isEmpty() && requested.equals(object.optString("name"))) {
                    if (!object.has("gdSpine")) { object.put("gdSpine",new JSONObject()); }
                    matched=true;
                }
            }
        }
        final JSONObject properties=project.getJSONObject("properties");
        if (!requested.isEmpty() && !matched) { throw new IOException("Unknown Spine sprite "+requested); }
        if (matched && !properties.has("gdGameLibraries")) { properties.put("gdGameLibraries",new JSONArray()); }
        final JSONArray choices=properties.optJSONArray("gdGameLibraries");
        if (choices==null) { return; }
        boolean selected=false;
        for (int i=0;i<choices.length();i++) {
            if ("Spine".equals(choices.getString(i))) { selected=true; }
        }
        if (!selected && !matched) { return; }
        if (!selected) { choices.put("Spine"); }
        final JSONArray assets=project.getJSONObject("resources").getJSONArray("resources");
        final Path root=directory.toRealPath();
        for (int i=0;i<layouts.length();i++) {
            final JSONObject layout=layouts.getJSONObject(i);
            final JSONArray objects=layout.optJSONArray("objects");
            if (objects==null) { continue; }
            for (int j=0;j<objects.length();j++) {
                final JSONObject object=objects.getJSONObject(j);
                final JSONObject binding=object.optJSONObject("gdSpine");
                if (binding==null) { continue; }
                if (!"Sprite".equals(object.getString("type"))) { throw new IOException("Normalize the Spine sprite first"); }
                final String file=GDSpineProject.asset(assets,"spine",binding.optString("spine",""));
                final String atlasName=GDSpineProject.asset(assets,"atlas",binding.optString("atlas",""));
                final String atlas=GDSpineProject.read(root,atlasName);
                final String first=atlas.trim().split("\\r?\\n",2)[0].trim().toLowerCase(Locale.ROOT).replace(' ','_');
                final String texture=GDSpineProject.asset(assets,"image",binding.optString("image",first));
                final String json=GDSpineProject.read(root,file);
                final JSONObject clips=new JSONObject(json).getJSONObject("animations");
                final JSONArray animations=object.getJSONArray("animations");
                final JSONArray loops=new JSONArray();
                for (int k=0;k<animations.length();k++) {
                    final JSONObject animation=animations.getJSONObject(k);
                    final String clip=animation.getString("name");
                    if (!clips.has(clip)) { throw new IOException("Missing "+file+" clip "+clip); }
                    if (animation.getJSONArray("directions").getJSONObject(0).optBoolean("looping",false)) {
                        if (clip.isEmpty() || clip.length()>512) { throw new IOException("Invalid Spine clip name"); }
                        loops.put(GDSpineProject.chunks(clip).getString(0));
                    }
                }
                final JSONObject data=new JSONObject();
                final String origin = binding.optString("origin", System.getProperty("gd.spine.origin", "sprite"));
                if (!"sprite".equals(origin) && !"skeleton".equals(origin)) {
                    throw new IOException("Unknown Spine origin " + origin);
                }
                data.put("skeletonOrigin", "skeleton".equals(origin));
                data.put("repeat",loops);
                data.put("key","s"+i+"_"+j);
                data.put("texture",texture);
                data.put("json",GDSpineProject.chunks(json));
                data.put("atlas",GDSpineProject.chunks(atlas));
                object.put("gdSkeleton",data);
            }
        }
    }
}
