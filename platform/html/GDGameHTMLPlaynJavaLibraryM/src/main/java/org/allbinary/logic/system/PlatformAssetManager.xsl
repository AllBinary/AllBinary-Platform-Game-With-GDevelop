<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionZoomCameraGlobal.xsl" />

    <xsl:output method="html" indent="yes" />

    <xsl:template match="/game">
        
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
package org.allbinary.logic.system;

import java.io.ByteArrayInputStream;
import java.io.InputStream;

import com.google.gwt.resources.client.TextResource;

import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.ABHashMap;
        <xsl:for-each select="layouts" >
            <xsl:variable name="index" select="position() - 1" />
import gd.res.GD<xsl:value-of select="$index" />GamePlaynResources;
        </xsl:for-each>

/**
 *
 * @author User
 */
public class PlatformAssetManager {
    
    private static final PlatformAssetManager instance = new PlatformAssetManager();

    /**
     * @return the instance
     */
    public static PlatformAssetManager getInstance() {
        return PlatformAssetManager.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    public InputStream getResourceAsStream(final String resource) throws Exception {
        final ResourceUtil resourceUtil = ResourceUtil.getInstance();
        final InputStream inputStream = resourceUtil.getResourceAsStream(resource);
        return this.getText(resource, inputStream);
    }
    
    private final String GET_TEXT = "getText";
    //private final String DONE = "ResourceCallback:done";
    //private final String ERROR = "ResourceCallback:error";
    
    private ABHashMap&lt;Object, Object<xsl:text disable-output-escaping="yes" >&gt;</xsl:text> textToResource = StdUtil.getInstance().createHashMap();
    //private Map requestToResource = new HashMap();

    class RequestedText {
        public String text;
    };
    
    public TextResource getTextResource(final String resource) {
        <xsl:for-each select="layouts">
            <xsl:variable name="layout" select="position() - 1"/>
            <xsl:for-each select="objects[type='TileMap::TileMap']/content/*[(self::tilemapJsonFile or self::tilesetJsonFile or self::tilesetJsonFiles) and string-length(normalize-space(.)) &gt; 0]">
        if ("<xsl:value-of select="."/>".equals(resource)) {
            return GD<xsl:value-of select="$layout"/>GamePlaynResources.INSTANCE.mapResource<xsl:value-of select="position()"/>();
        }
            </xsl:for-each>
        </xsl:for-each>
        throw new RuntimeException(resource);
    }

    public InputStream getText(final String resource, final InputStream inputStream) {
        
        final RequestedText requestedText2 = (RequestedText) this.textToResource.get(resource);
        if(requestedText2 != null <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> requestedText2.text != null) {
            this.logUtil.putF("Text already loaded: " + resource, this, this.GET_TEXT);
            final byte[] byteArray = requestedText2.text.getBytes();
            final ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(byteArray);
            //return new Object[] {byteArrayInputStream, text.length()};
            return byteArrayInputStream;
        } else {
            
            if(requestedText2 != null) {
                this.logUtil.putF("Already Loading Text: " + resource, this, this.GET_TEXT);
            } else {
                this.logUtil.putF("Loading Text: " + resource, this, this.GET_TEXT);

                final String text = this.getTextResource(resource).getText();
                final RequestedText requestedText = new RequestedText();
                requestedText.text = text;
                this.textToResource.put(resource, requestedText);
                this.logUtil.putF("Loaded Text: " + text.length(), this, this.GET_TEXT);
                
//                final ResourceCallback callback = new ResourceCallback() {
//                    @Override
//                    public void done(Object resource) {
//                        logUtil.putF(DONE, this, GET_TEXT);
//                        text = (String) resource;
//                        requestProcessing = false;
//                    }
//
//                    @Override
//                    public void error(Throwable e) {
//                        logUtil.putF(CommonStrings.getInstance().EXCEPTION_LABEL + ERROR, this, GET_TEXT);
//                        requestProcessing = false;
//                    }
//                };
//
//                PlayN.assetManager().getText(inputStream.getLocator(), callback);
                
//                final RequestCallback requestCallback = new RequestCallback() {
//                    @Override
//                    public void onResponseReceived(Request req, Response resp) {
//                        logUtil.putF(DONE, this, GET_TEXT);
//                        text = resp.getText();
//                        requestProcessing = false;
//                    }
//
//                    @Override
//                    public void onError(Request res, Throwable throwable) {
//                        logUtil.putF(CommonStrings.getInstance().EXCEPTION_LABEL + ERROR, this, GET_TEXT);
//                        requestProcessing = false;
//                    }
//                };
//
//                try {
//                    PlayN.assetManager().getTextGWT(inputStream.getLocator(), requestCallback);
//                } catch (Exception e) {
//                    logUtil.put(CommonStrings.getInstance().EXCEPTION, this, GET_TEXT, e);
//                }
            }

            //logUtil.putF("Null Text May not have loaded yet: " + resource, this, GET_TEXT);
            return null;
        }

    }
}

    </xsl:template>

</xsl:stylesheet>
