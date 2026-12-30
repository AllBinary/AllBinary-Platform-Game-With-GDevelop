/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */
package org.allbinary.gdevelop.loader;

import java.util.HashSet;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFileSystem;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;

/**
 *
 * @author User
 */
public class GDResourceSelection {
    protected final LogUtil logUtil = LogUtil.getInstance();

    
    protected static final GDResourceSelection instance = new GDResourceSelection();

    /**
     * @return the instance
     */
    public static GDResourceSelection getInstance() {
        return GDResourceSelection.instance;
    }

    private final CommonSeps commonSeps = CommonSeps.getInstance();

    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();

    private final String FOUND = "found";
    
    private final int SIZE = 100;
    private final HashSet<String> firstFrames = new HashSet<>();
    private final HashSet<String> tileAtlases = new HashSet<>();

    boolean isTileAtlas(final String name) {
        return this.tileAtlases.contains(name.toUpperCase(Locale.ROOT));
    }

    // A new animation may start at any frame number in a shared image sequence.
    public void indexFirstFrames(final JSONObject game) {
        this.firstFrames.clear();
        this.tileAtlases.clear();
        this.hasRead = false;
        this.collectFrames(game, "objects");
        this.collectFrames(game, "layouts");
        this.collectFrames(game, "eventsFunctionsExtensions");
    }

    boolean isFirstFrame(final String name) {
        return this.firstFrames.contains(name.toUpperCase(Locale.ROOT));
    }

    private void indexImage(final String resource) {
        final String image = resource.replace('\\', '/');
        final int start = image.lastIndexOf('/') + 1;
        final int end = image.lastIndexOf('.');
        if (end > start) {
            this.firstFrames.add(image.substring(start, end).toUpperCase(Locale.ROOT));
        }
    }

    private void collectFrames(final JSONObject parent, final String key) {
        final JSONArray items = parent.optJSONArray(key);
        if (items == null) { return; }
        for (int i = 0; i < items.length(); i++) {
            if (!(items.get(i) instanceof JSONObject)) { continue; }
            final JSONObject item = items.getJSONObject(i);
            if ("directions".equals(key)) {
                final JSONArray frames = item.optJSONArray("sprites");
                if (frames != null && frames.length() > 0 && frames.get(0) instanceof JSONObject) {
                    this.indexImage(frames.getJSONObject(0).optString("image"));
                }
            } else if ("animations".equals(key)) {
                this.collectFrames(item, "directions");
            } else if ("objects".equals(key)) {
                // A panel texture such as hud_32.png is an independent image, even with a numeric suffix.
                if (item.has("texture")) { this.indexImage(item.optString("texture")); }
                if ("TileMap::TileMap".equals(item.optString("type")) && item.optJSONObject("content") != null) {
                    // Embedded tilesets need the atlas ready when the layer is constructed.
                    final String image = item.getJSONObject("content").optString("tilemapAtlasImage")
                            .replace('\\', '/').replace(' ', '_').replace('-', '_');
                    final int start = image.lastIndexOf('/') + 1;
                    final int end = image.lastIndexOf('.');
                    if (end > start) {
                        this.indexImage(image);
                        this.tileAtlases.add(image.substring(start, end).toUpperCase(Locale.ROOT));
                    }
                }
                this.collectFrames(item, "animations");
            } else if ("eventsFunctionsExtensions".equals(key)) {
                this.collectFrames(item, "eventsBasedObjects");
            } else {
                this.collectFrames(item, "objects");
            }
        }
    }

    public boolean appendCommentIfNeeded0(final String name, final String resource, final StringMaker resourceStringMaker, final boolean hasRotationImages) {
                
        boolean used = true;
        
        if (this.gdToolStrings._BLANK_.equals(name)) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        // The image factory maps a sequence's _0 marker to its packed _1 sheet.
        if (!name.endsWith(this.gdToolStrings.UNDERSCORE_0) && this.firstFrames.contains(name)) { return used; }

        if (name.endsWith(this.gdToolStrings.UNDERSCORE_0) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        if (!hasRotationImages) {
            for (int index2 = 2; index2 < this.SIZE; index2++) {
                if (name.endsWith(this.commonSeps.UNDERSCORE + index2) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
                    used = false;
                    resourceStringMaker.append(this.commonSeps.COMMENT);
                }
            }
        }
        
        return used;
    }
    
    public boolean appendCommentIfNeeded(final String name, final String resource, final StringMaker resourceStringMaker, final boolean hasRotationImages) {
                
        boolean used = true;
        if (!resource.endsWith(this.gdToolStrings.PNG)) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        if (this.gdToolStrings._BLANK_.equals(name)) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        // The image factory maps a sequence's _0 marker to its packed _1 sheet.
        if (!name.endsWith(this.gdToolStrings.UNDERSCORE_0) && this.firstFrames.contains(name)) { return used; }

        if (name.endsWith(this.gdToolStrings.UNDERSCORE_0) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        if (!hasRotationImages) {
            for (int index2 = 2; index2 < this.SIZE; index2++) {
                if (name.endsWith(this.commonSeps.UNDERSCORE + index2) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
                    used = false;
                    resourceStringMaker.append(this.commonSeps.COMMENT);
                }
            }
        }
        
        return used;
    }
    
    public boolean appendCommentIfNeeded2(final String name, final String resource, final StringMaker resourceStringMaker, final boolean hasRotationImages) {
                
        boolean used = true;
        if (!resource.endsWith(this.gdToolStrings.PNG)) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        // The image factory maps a sequence's _0 marker to its packed _1 sheet.
        if (!name.endsWith(this.gdToolStrings.UNDERSCORE_0) && this.firstFrames.contains(name)) { return used; }

        if (name.endsWith(this.gdToolStrings.UNDERSCORE_0) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
            used = false;
            resourceStringMaker.append(this.commonSeps.COMMENT);
        }

        if (!hasRotationImages) {
            for (int index2 = 2; index2 < this.SIZE; index2++) {
                if (name.endsWith(this.commonSeps.UNDERSCORE + index2) && name.indexOf(this.gdToolStrings._TOUCH_) < 0) {
                    used = false;
                    resourceStringMaker.append(this.commonSeps.COMMENT);
                }
            }
        }
        
        return used;
    }

    private boolean hasRead;
    private boolean hasRotationImages;
    public boolean hasRotationImages() {
        
        if(!this.hasRead) {
            this.hasRead = true;
            final AbFileSystem fileUtil = AbFileSystem.getInstance();
            final String fileAsString = fileUtil.readAsString(this.gdPaths.getLanguagePath(this.gdPaths.ROTATION_ANIMATION_FILE_PATH));
            if (fileAsString.indexOf(this.FOUND) >= 0) {

                this.hasRotationImages = true;
            } else {
                this.hasRotationImages = false;
            }

            final StringMaker stringMaker = new StringMaker();
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(stringMaker.append("hasRotationImages: ").appendboolean(this.hasRotationImages).toString(), this, commonStrings.PROCESS);
        }

        return this.hasRotationImages;
    }
    
}
