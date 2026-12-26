package org.allbinary.game.scene3d;

import java.util.HashMap;

/** BMFont character layout shared by the AWT and Android drawing adapters. */
class GDSceneGlyphs {
    final HashMap<Integer,HashMap<String,Integer>> glyphs=new HashMap<>();
    int lineHeight=1;

    GDSceneGlyphs(final String data) {
        for (final String line : data.split("\n")) {
            if (line.startsWith("common ")) {
                for (final String pair:line.trim().split(" +")) {
                    if (pair.startsWith("lineHeight=")) { this.lineHeight=Integer.parseInt(pair.substring(11)); }
                }
            }
            if (!line.startsWith("char ")) { continue; }
            final HashMap<String,Integer> item=new HashMap<>();
            for (final String pair : line.trim().split(" +")) {
                final int separator=pair.indexOf('=');
                if (separator<1) { continue; }
                item.put(pair.substring(0,separator),(int)Math.round(Double.parseDouble(pair.substring(separator+1))));
            }
            this.glyphs.put(item.get("id"),item);
        }
    }

    int measure(final String text,final int scale) {
        int width=0;
        for (final char c:text.toCharArray()) {
            final HashMap<String,Integer> glyph=this.glyphs.get((int)c);
            if (glyph!=null) { width+=glyph.get("xadvance")*scale; }
        }
        return width;
    }


}
