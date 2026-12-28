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
    private static byte[] bytes(final Path root, final String file) throws IOException {
        final Path input=root.resolve(file).normalize();
        if (!root.equals(input.getParent()) || !input.toRealPath().equals(input) || !Files.isRegularFile(input)) {
            throw new IOException("Invalid local Spine asset "+file);
        }
        return Files.readAllBytes(input);
    }

    private static String read(final Path root, final String file) throws IOException {
        return new String(GDSpineProject.bytes(root,file),StandardCharsets.UTF_8);
    }

    private static JSONArray pages(final JSONArray resources, final String atlas, final JSONObject binding) throws IOException {
        final JSONArray result = new JSONArray();
        final JSONObject names = binding.optJSONObject("pages");
        boolean nextPage = true;
        for (final String raw : atlas.split("\n")) {
            final String line = raw.trim();
            if (line.isEmpty()) { nextPage = true; continue; }
            if (!nextPage) { continue; }
            nextPage = false;
            String requested = line.toLowerCase(Locale.ROOT).replace(' ', '_');
            if (result.length() == 0) { requested = binding.optString("image", requested); }
            if (names != null) { requested = names.optString(line, requested); }
            if (line.length() > 1024) { throw new IOException("Invalid Spine page name"); }
            final JSONObject page = new JSONObject();
            page.put("name", GDSpineProject.chunks(line).getString(0));
            page.put("file", GDSpineProject.asset(resources, "image", requested));
            result.put(page);
        }
        if (result.length() == 0) { throw new IOException("Spine atlas has no pages"); }
        return result;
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
                final JSONArray pages = GDSpineProject.pages(assets, atlas, binding);
                final boolean binary = file.toLowerCase(Locale.ROOT).endsWith(".skel");
                // One code unit per byte lets the existing Java-literal escaper transport binary data losslessly.
                final String skeleton = binary ? new String(GDSpineProject.bytes(root,file),StandardCharsets.ISO_8859_1)
                        : GDSpineProject.read(root,file);
                final JSONObject clips = binary ? new JSONObject() : new JSONObject(skeleton).getJSONObject("animations");
                final JSONArray animations=object.getJSONArray("animations");
                final JSONArray loops=new JSONArray();
                for (int k=0;k<animations.length();k++) {
                    final JSONObject animation=animations.getJSONObject(k);
                    final String clip=animation.getString("name");
                    if (!binary && !clips.has(clip)) { throw new IOException("Missing "+file+" clip "+clip); }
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
                data.put("texture",pages.getJSONObject(0).getString("file"));
                data.put("pages",pages);
                data.put("binary",binary);
                data.put("json",GDSpineProject.chunks(skeleton));
                data.put("atlas",GDSpineProject.chunks(atlas));
                object.put("gdSkeleton",data);
            }
        }
    }
}
