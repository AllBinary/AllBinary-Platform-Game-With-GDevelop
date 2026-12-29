<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:template name="objectProperties" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="touch" />
        <xsl:param name="useExclusionList" />

        //objectsGroups - START
        <xsl:choose>
            <xsl:when test="$touch = 'true'" >
            //Touch does not use groups currently
            </xsl:when>

            <xsl:otherwise>
        <xsl:for-each select="objectsGroups" >
            //<xsl:value-of select="name" />
            public BasicArrayList <xsl:value-of select="name" />ImageArrayList = new BasicArrayListD();

            <xsl:variable name="isTextObject" ><xsl:for-each select="objects" ><xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable><xsl:for-each select="//objects" ><xsl:if test="name = $name" ><xsl:if test="type = 'TextObject::Text'" >found</xsl:if></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
            <xsl:variable name="isTextInput" ><xsl:for-each select="objects" ><xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable><xsl:for-each select="//objects" ><xsl:if test="name = $name" ><xsl:if test="type = 'TextInput::TextInputObject'" >found</xsl:if></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
            <xsl:variable name="isPrimitiveDrawingDrawer" ><xsl:for-each select="objects" ><xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable><xsl:for-each select="//objects" ><xsl:if test="name = $name" ><xsl:if test="type = 'PrimitiveDrawing::Drawer'" >found</xsl:if></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
            
            <xsl:if test="not(contains($isTextObject, 'found') or contains($isTextInput, 'found') or contains($isPrimitiveDrawingDrawer, 'found'))" >


            <!-- Groups are not allowed in exclusion list currently -->
            <xsl:if test="$useExclusionList != 'true'" >
            public int get<xsl:value-of select="name" />Width(final int createIndex) {
                final Image[] images = (Image[]) this.<xsl:value-of select="name" />ImageArrayList.get(createIndex);
                return images == null || images.length == 0 || images[0] == null ? 0 : images[0].getWidth();
            }
                        
            public int get<xsl:value-of select="name" />Height(final int createIndex) {
                final Image[] images = (Image[]) this.<xsl:value-of select="name" />ImageArrayList.get(createIndex);
                return images == null || images.length == 0 || images[0] == null ? 0 : images[0].getHeight();
            }
            </xsl:if>
            
            <xsl:if test="$useExclusionList = 'true'" >
            public int get<xsl:value-of select="name" />Width(final int createIndex) {
                return (int) (((Rectangle[]) this.<xsl:value-of select="name" />ImageArrayList.get(createIndex))[0].getWidth());
            }
                        
            public int get<xsl:value-of select="name" />Height(final int createIndex) {
                return (int) (((Rectangle[]) this.<xsl:value-of select="name" />ImageArrayList.get(createIndex))[0].getHeight());
            }
            </xsl:if>
            
            </xsl:if>
            
            <xsl:if test="contains($isTextObject, 'found') or contains($isTextInput, 'found') or contains($isPrimitiveDrawingDrawer, 'found')" >
            public int get<xsl:value-of select="name" />Width(final int createIndex) {
                return 0;
            }
                        
            public int get<xsl:value-of select="name" />Height(final int createIndex) {
                return 0;
            }
            </xsl:if>

        </xsl:for-each>
            </xsl:otherwise>
        </xsl:choose>
        //objectsGroups - START
        
        //objects - all - touch - START
        <xsl:for-each select="objects" >
            <xsl:variable name="name" select="name" />
            <xsl:variable name="stringValue" select="string" />
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each> - //touch = <xsl:value-of select="$touch" />

            <xsl:if test="(contains($name, 'btn_') and $touch = 'true') or (not(contains($name, 'btn_')) and $touch = 'false')" >

            <xsl:variable name="threedExclusionsFound" ><xsl:for-each select="/game/properties/threedExclusions" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>
            <xsl:if test="contains($threedExclusionsFound, 'found') or $useExclusionList != 'true'" >
                
                //Animation Total: <xsl:value-of select="count(animations)" /><xsl:text>&#10;</xsl:text>
                public Rectangle <xsl:value-of select="name" />Rectangle;
                <xsl:if test="type != 'TextObject::Text'" >
                private Image[] <xsl:value-of select="name" />ImageArray;
                public int <xsl:value-of select="name" />Width(int index) {
                    return this.<xsl:value-of select="name" />ImageArray[index].getWidth();
                }

                public int <xsl:value-of select="name" />Height(int index) {
                    return this.<xsl:value-of select="name" />ImageArray[index].getHeight();
                }

                </xsl:if>
                
                    <!--
                <xsl:for-each select="animations" >
                public final String[] <xsl:value-of select="$name" /><xsl:value-of select="name" />ResourceArray;

                private Image[] <xsl:value-of select="$name" /><xsl:value-of select="name" />ImageArray;
                </xsl:for-each>
                    -->
                <xsl:if test="type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter'" >
                public final String[] <xsl:value-of select="$name" />ResourceArray;
                </xsl:if>

                <xsl:if test="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >
                public final String[] <xsl:value-of select="$name" />ResourceArray;
                </xsl:if>

                <xsl:if test="type = 'PanelSpriteSlider::PanelSpriteSlider'" >
                public final String[] <xsl:value-of select="$name" />ResourceArray;
                </xsl:if>

                <xsl:if test="type = 'TileMap::TileMap' or (type = 'TiledSpriteObject::TiledSprite' or type = 'PanelSpriteObject::PanelSprite')" >
                public final String[] <xsl:value-of select="$name" />ResourceArray;
                </xsl:if>
                <xsl:if test="type = 'TileMap::TileMap'" >
                public final String[] <xsl:value-of select="name" />JSONResourceArray;
                </xsl:if>

            </xsl:if>
            </xsl:if>

        </xsl:for-each>
        //objects - all - touch - END

    </xsl:template>

    <xsl:template name="imageCache" >
        <xsl:param name="enlargeTheImageBackgroundForRotation" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="layoutName" />
        <xsl:param name="instancesAsString" />
        <xsl:param name="touch" />
        <xsl:param name="useExclusionList" />
        
        <xsl:call-template name="scale" >
            <xsl:with-param name="layoutIndex" >
                <xsl:value-of select="$layoutIndex" />
            </xsl:with-param>
            <xsl:with-param name="layoutName" >
                <xsl:value-of select="$layoutName" />
            </xsl:with-param>
        </xsl:call-template>
        
<!--
        <xsl:call-template name="globalZoomCameraActions" >
            <xsl:with-param name="baseLayer" >true</xsl:with-param>
            <xsl:with-param name="tileMap" >true</xsl:with-param>
        </xsl:call-template>
-->
        
        //objects - image - cache - START
        int size;
        <xsl:for-each select="objects" >
            <xsl:variable name="typeValue" select="type" />
            <xsl:variable name="name" select="name" />
            //Resource Type=<xsl:value-of select="type" />
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
            <xsl:text>&#10;</xsl:text>

            <xsl:if test="(contains($name, 'btn_') and $touch = 'true') or (not(contains($name, 'btn_')) and $touch = 'false')" >

            <xsl:variable name="threedExclusionsFound" ><xsl:for-each select="/game/properties/threedExclusions" ><xsl:if test="name = $name" >found</xsl:if></xsl:for-each></xsl:variable>
            <xsl:if test="contains($threedExclusionsFound, 'found') or $useExclusionList != 'true'" >
                    
                <xsl:variable name="hasMirrorFillBarBehavior" >
                <xsl:for-each select="behaviors" ><xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >found</xsl:if></xsl:for-each>
                </xsl:variable>
                
            <xsl:if test="type = 'Sprite' or type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick' or type = 'ParticleSystem::ParticleEmitter' or type = 'TileMap::TileMap' or (type = 'TiledSpriteObject::TiledSprite' or type = 'PanelSpriteObject::PanelSprite') or type = 'PanelSpriteSlider::PanelSpriteSlider'" >
                //type found
                <xsl:variable name="stringValue" select="string" />
                //Animation Total: <xsl:value-of select="count(animations)" />
                <xsl:text>&#10;</xsl:text>

                <xsl:if test="type = 'Sprite' or type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick' or type = 'ParticleSystem::ParticleEmitter' or type = 'PanelSpriteSlider::PanelSpriteSlider'" >
                this.<xsl:value-of select="$name" />ResourceArray = new String[] {
                <xsl:for-each select="animations" >
                    <!--
                this.<xsl:value-of select="$name" /><xsl:value-of select="name" />ResourceArray = new String[] {
                    <xsl:for-each select="directions/sprites/image" >
                    <xsl:variable name="imageWithExtension" select="text()" />
                    -->
                    <xsl:variable name="imageWithExtension" select="directions/sprites/image" />
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    <xsl:if test="string-length($image) = 0" >
                    //Named animation without Sprites/Images.
                    this.gdResources.BLANK,
                    </xsl:if>
                    <!--
                    </xsl:for-each>
                };
                    -->
                </xsl:for-each>
                
                <xsl:for-each select="childrenContent" >
                    //<xsl:value-of select="$typeValue" /> - childrenContent
                    <xsl:for-each select="Background" >
                    <xsl:variable name="imageWithExtension" select="texture" />
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    </xsl:for-each>
                    
                    <xsl:for-each select="FillBar" >
                    <xsl:variable name="imageWithExtension" select="texture" />
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    <xsl:if test="not(contains($hasMirrorFillBarBehavior, 'found'))" >
                    null,
                    </xsl:if>
                    <xsl:if test="contains($hasMirrorFillBarBehavior, 'found')" >
                    <xsl:variable name="imageWithExtension" select="texture" />
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.MIRROR_<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    </xsl:if>
                    </xsl:for-each>
                    
                    <xsl:for-each select="Border" >
                    <xsl:variable name="imageWithExtension" ><xsl:value-of select="texture" /><xsl:value-of select="animations/directions/sprites/image" /></xsl:variable>
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    </xsl:for-each>
                    
                    <xsl:for-each select="Thumb" >
                    <xsl:variable name="imageWithExtension" ><xsl:value-of select="texture" /><xsl:value-of select="animations/directions/sprites/image" /></xsl:variable>
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:if test="string-length($image) > 0" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>
                    </xsl:for-each>
                                        
                </xsl:for-each>
                
                };
                </xsl:if>

                <xsl:if test="type = 'TileMap::TileMap'" >
                this.<xsl:value-of select="name" />ResourceArray = new String[] {
                <xsl:if test="content" >
                    //TileMap::TileMap - content
                    <xsl:variable name="imageWithExtension" select="content/tilemapAtlasImage" />
                    <xsl:variable name="image" select="substring-before($imageWithExtension, '.')" />
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                </xsl:if>
                };
                </xsl:if>
                <xsl:if test="(type = 'TiledSpriteObject::TiledSprite' or type = 'PanelSpriteObject::PanelSprite')" >
                this.<xsl:value-of select="name" />ResourceArray = new String[] {
                <xsl:for-each select="texture" >
                    //TiledSpriteObject::TiledSprite - texture
                    <xsl:variable name="image" select="substring-before(text(), '.')" />
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate($image, ' -.', '___')" /></xsl:with-param></xsl:call-template>,
                </xsl:for-each>
                };
                </xsl:if>

                <xsl:for-each select="animations" >
                    <xsl:variable name="animationName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:variable name="name2" >touch:<xsl:value-of select="$name" />,</xsl:variable>
                    
                    <xsl:variable name="imageWithExtension" select="directions/sprites/image" />
                    <xsl:variable name="image2" select="substring-before($imageWithExtension, '.')" />
                    <xsl:variable name="ends-with" ><xsl:call-template name="ends-with" ><xsl:with-param name="string" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="token" >_0</xsl:with-param></xsl:call-template></xsl:variable>
<!--                    //ends-with=<xsl:value-of select="$ends-with" />-->
                    <xsl:variable name="image" ><xsl:if test="contains($ends-with, 'found')" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="$image2" /></xsl:with-param><xsl:with-param name="find" >_0</xsl:with-param><xsl:with-param name="replacementText" >_1</xsl:with-param></xsl:call-template></xsl:if><xsl:if test="not(contains($ends-with, 'found'))" ><xsl:value-of select="$image2" /></xsl:if></xsl:variable>
                    <xsl:variable name="uppercaseImage" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="$image" /></xsl:with-param></xsl:call-template></xsl:variable>
                    
                    <xsl:if test="contains($instancesAsString, $name2) or $enlargeTheImageBackgroundForRotation = 'false'" >
                    <!--
                    <xsl:for-each select="directions/sprites/image" >
                    final Image <xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />ResourceArray[<xsl:value-of select="position() - 1" />]);
//                    if(<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    -->
                    final Image <xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[<xsl:value-of select="position() - 1" />]);
//                    if(<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    <!--
                    </xsl:for-each>
                    -->
                    </xsl:if>
                    <xsl:if test="not(contains($instancesAsString, $name2)) and $enlargeTheImageBackgroundForRotation = 'true'" >
                    <!--
                    <xsl:for-each select="directions/sprites/image" >
                    final Image <xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />ResourceArray[<xsl:value-of select="position() - 1" />]);
//                    if(<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    -->
                    final Image <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> = 
                        <xsl:if test="position() = 1" >
                        this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[<xsl:value-of select="position() - 1" />]);
                        </xsl:if>
                        <xsl:if test="position() > 1" >
                           <xsl:if test="not(contains($uppercaseImage, '_HOVER') or contains($uppercaseImage, '_CLICKED') or contains($uppercaseImage, '_HIGHLIGHTED') or contains($uppercaseImage, '_SELECTED'))" >
                        this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[<xsl:value-of select="position() - 1" />]);
                            </xsl:if>
                            <xsl:if test="contains($uppercaseImage, '_HOVER') or contains($uppercaseImage, '_CLICKED') or contains($uppercaseImage, '_HIGHLIGHTED') or contains($uppercaseImage, '_SELECTED')" >
                        AndroidUtil.isMemoryRestrictive() ? <xsl:value-of select="$name" />Image0 : this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[<xsl:value-of select="position() - 1" />]);
                            </xsl:if>
                        </xsl:if>
//                    if(<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    <!--
                    </xsl:for-each>
                    -->
                    </xsl:if>
                </xsl:for-each>

                <xsl:if test="not(type = 'PanelSpriteSlider::PanelSpriteSlider' or type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick')" >
                <xsl:if test="content" >
                    //<xsl:value-of select="type" /> - content
                    <xsl:variable name="name2" >touch:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:if test="contains($instancesAsString, $name2) or $enlargeTheImageBackgroundForRotation = 'false'" >
                    final Image <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[0]);
//                    if(<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    </xsl:if>
                    <xsl:if test="not(contains($instancesAsString, $name2)) and $enlargeTheImageBackgroundForRotation = 'true'" >
                    final Image <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[0]);
//                    if(<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> == null) {
//                        throw new RuntimeException();
//                    }
                    </xsl:if>
                </xsl:if>
                
                <xsl:for-each select="texture" >
                    //TiledSpriteObject::TiledSprite - texture
                    <xsl:variable name="image" select="substring-before(text(), '.')" />
                    final Image <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[0]);
                </xsl:for-each>
                </xsl:if>

                <xsl:variable name="mirrorFillBarBehaviorImage" >
                        <xsl:if test="not(contains($hasMirrorFillBarBehavior, 'found'))" >
                    null
                        </xsl:if>
                        <xsl:for-each select="behaviors" >
                            <xsl:if test="type = 'MirrorFillBarExtension::MirrorFillBarBehavior'" >
                    <xsl:value-of select="$name" />MirrorFillBarImage
                            </xsl:if>
                        </xsl:for-each>
                </xsl:variable>
                                
                <xsl:for-each select="childrenContent" >
                    //<xsl:value-of select="$typeValue" /> - childrenContent
                    <xsl:for-each select="Background" >
                    final Image <xsl:value-of select="$name" />BackgroundImage = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[0]);
                    </xsl:for-each>
                    <xsl:for-each select="FillBar" >
                    final Image <xsl:value-of select="$name" />FillBarImage = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[1]);
                    <xsl:if test="contains($hasMirrorFillBarBehavior, 'found')" >
                    final Image <xsl:value-of select="$mirrorFillBarBehaviorImage" /> = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[2]);
                    </xsl:if>
                    </xsl:for-each>
                    <xsl:for-each select="Border" >
                    final Image <xsl:value-of select="$name" />BorderImage = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[0]);
                    </xsl:for-each>
                    <xsl:for-each select="Thumb" >
                    final Image <xsl:value-of select="$name" />ThumbImage = this.imageCache.getWithKey(this.<xsl:value-of select="$name" />ResourceArray[<xsl:if test="../Border" >1</xsl:if><xsl:if test="not(../Border)" >3</xsl:if>]);
                    </xsl:for-each>
                </xsl:for-each>

                <xsl:if test="animations" >
                this.<xsl:value-of select="$name" />ImageArray = new Image[] {
                </xsl:if>
                <xsl:for-each select="animations" >
                    //<xsl:value-of select="$typeValue" /> - animations
                    <xsl:variable name="animationName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:variable name="name2" >touch:<xsl:value-of select="$name" />,</xsl:variable>
                    <!--
                this.<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />ImageArray = new Image[] {
                    <xsl:for-each select="directions/sprites/image" >
                    -->
                    <xsl:if test="contains($instancesAsString, $name2) or $enlargeTheImageBackgroundForRotation = 'false'" >
                    <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                    <xsl:if test="not(contains($instancesAsString, $name2)) and $enlargeTheImageBackgroundForRotation = 'true'" >
<!--
                    //imageCopyUtil.createImage(<xsl:value-of select="$name" /><xsl:value-of select="$animationName" />Image<xsl:value-of select="position() - 1" />, 1.44f, true),
                    //(baseLayerScale != 1) ? imageScaleUtil.createImage(imageCache, <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />, baseLayerScale, 1, baseLayerScale, 1, true) : <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
-->
                    <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                    <!--
                    </xsl:for-each>
                };
                    -->
                </xsl:for-each>
                <xsl:if test="animations" >
                };
                </xsl:if>

                <xsl:if test="childrenContent" >
                this.<xsl:value-of select="$name" />ImageArray = new Image[] {
                </xsl:if>
                <xsl:for-each select="childrenContent" >
                    //<xsl:value-of select="$typeValue" /> - childrenContent
                    <xsl:for-each select="Background" >
                    <xsl:value-of select="$name" />BackgroundImage,
                    </xsl:for-each>
                    <xsl:for-each select="FillBar" >
                    <xsl:value-of select="$name" />FillBarImage,
                    <xsl:value-of select="$mirrorFillBarBehaviorImage" />,
                    </xsl:for-each>
                    <xsl:for-each select="Label" >
                    null,
                    </xsl:for-each>
                    <xsl:for-each select="Border" >
                    <xsl:value-of select="$name" />BorderImage,
                    </xsl:for-each>
                    <xsl:for-each select="Thumb" >
                    <xsl:value-of select="$name" />ThumbImage,
                    </xsl:for-each>
                </xsl:for-each>
                <xsl:if test="childrenContent" >
                };
                </xsl:if>

                <xsl:if test="not(type = 'PanelSpriteSlider::PanelSpriteSlider' or type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick')" >
                <xsl:if test="content" >
                //<xsl:value-of select="type" /> - content
                this.<xsl:value-of select="$name" />ImageArray = new Image[] {
                    <xsl:variable name="name2" >touch:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:if test="contains($instancesAsString, $name2) or $enlargeTheImageBackgroundForRotation = 'false'" >
                    <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                    <xsl:if test="not(contains($instancesAsString, $name2)) and $enlargeTheImageBackgroundForRotation = 'true'" >
                    imageScaleUtil.createImage3(imageCache, <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />, scale, 1, scale, 1, true, false),
                    //imageScaleUtil.createImage3(imageCache, <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />, tileMapScale, 1, tileMapScale, 1, true, false),
                    //<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                };  
                </xsl:if>
                
                <xsl:for-each select="texture" >
                //TiledSpriteObject::TiledSprite - texture
                    <xsl:variable name="image" select="substring-before(text(), '.')" />
                this.<xsl:value-of select="$name" />ImageArray = new Image[] {
                    <xsl:variable name="name2" >touch:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:if test="contains($instancesAsString, $name2) or $enlargeTheImageBackgroundForRotation = 'false'" >
                    <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                    <xsl:if test="not(contains($instancesAsString, $name2)) and $enlargeTheImageBackgroundForRotation = 'true'" >
                    imageScaleUtil.createImage3(imageCache, <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />, scale, 1, scale, 1, true, false),
                    //imageScaleUtil.createImage3(imageCache, <xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />, tileMapScale, 1, tileMapScale, 1, true, false),
                    //<xsl:value-of select="$name" />Image<xsl:value-of select="position() - 1" />,
                    </xsl:if>
                };  
                </xsl:for-each>
                </xsl:if>

                <!-- Empty sprite placeholders and untextured emitters have no frame to measure. -->
                <xsl:variable name="texturelessEmitter" select="(type = 'Sprite' and not(animations)) or (type = 'ParticleSystem::ParticleEmitter' and not(animations/directions/sprites/image) and not(texture[string-length(.) &gt; 0]))"/>
                <xsl:if test="$texturelessEmitter">
                this.<xsl:value-of select="$name"/>ImageArray = new Image[0];
                </xsl:if>
                //this.validateSprites(animationInterfaceFactoryInterfaceFactory.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_IMAGE_ARRAY_NAME, <xsl:value-of select="name" />ResourceArray, <xsl:value-of select="name" />ImageArray);
                hashTable.put(this.animationInterfaceFactoryInterfaceFactory.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_IMAGE_ARRAY_NAME, this.<xsl:value-of select="name" />ImageArray);
                <xsl:choose><xsl:when test="$texturelessEmitter">this.<xsl:value-of select="$name"/>Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);</xsl:when><xsl:otherwise>this.<xsl:value-of select="$name" />Rectangle = new Rectangle(pointFactory.ZERO_ZERO, this.<xsl:value-of select="name" />ImageArray[0].getWidth()<xsl:if test="count(animations[1]/directions/sprites)>1"> / <xsl:value-of select="count(animations[1]/directions/sprites)"/></xsl:if>, this.<xsl:value-of select="name" />ImageArray[0].getHeight());</xsl:otherwise></xsl:choose>

            </xsl:if>

            <xsl:if test="type = 'TextObject::Text'" >
                this.<xsl:value-of select="$name" />Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
            </xsl:if>

            <xsl:if test="type = 'TextInput::TextInputObject'" >                
                final int <xsl:value-of select="name" />TextInputAnimationSize = (int) GDConfig.getInstance().getFontScale(<xsl:value-of select="content/fontSize" />);
                this.<xsl:value-of select="$name" />Rectangle = new Rectangle(pointFactory.ZERO_ZERO, <xsl:value-of select="name" />TextInputAnimationSize * (12 - 1), <xsl:value-of select="name" />TextInputAnimationSize);
            </xsl:if>

            <xsl:if test="type = 'TileMap::CollisionMask'" >
                //TileMap::CollisionMask
                this.<xsl:value-of select="$name" />ImageArray = new Image[] {
                };
                hashTable.put(this.animationInterfaceFactoryInterfaceFactory.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_IMAGE_ARRAY_NAME, <xsl:value-of select="name" />ImageArray);
                this.<xsl:value-of select="$name" />Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
            </xsl:if>
            
            <xsl:if test="type = 'PrimitiveDrawing::Drawer'" >
                this.<xsl:value-of select="$name" />Rectangle = new Rectangle(pointFactory.ZERO_ZERO, 0, 0);
            </xsl:if>

            <xsl:if test="type = 'TileMap::TileMap'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                //TileMap::TileMap - JSON
                this.<xsl:value-of select="name" />JSONResourceArray = new String[] {
                <xsl:if test="content" >
                    //TileMap::TileMap - content
                    <xsl:variable name="jsonWithExtension" select="content/tilemapJsonFile" />
                    <xsl:variable name="json" select="substring-before($jsonWithExtension, '.')" />
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="$json" /></xsl:with-param></xsl:call-template>,
                    <xsl:variable name="tilesetJsonFileWithExtension" select="content/tilesetJsonFile" />
                    <xsl:variable name="tilesetJsonFile" select="substring-before($tilesetJsonFileWithExtension, '.')" />
                    <xsl:if test="string-length(content/tilesetJsonFile) > 1" >
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="$tilesetJsonFile" /></xsl:with-param></xsl:call-template>,
                    </xsl:if>

                    <xsl:for-each select="content/tilesetJsonFiles" >
                        <xsl:variable name="tileSetJSON" select="substring-before(text(), '.')" />
                    this.gdResources.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="$tileSetJSON" /></xsl:with-param></xsl:call-template>,                        
                    </xsl:for-each>
                </xsl:if>
                };
                
                size = this.<xsl:value-of select="name" />JSONResourceArray.length;
                for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                    platformAssetManager.getResourceAsStream(this.<xsl:value-of select="name" />JSONResourceArray[index]);
                }                
                
            </xsl:if>
            
            </xsl:if>
            </xsl:if>

        </xsl:for-each>
        //objects - image - cache - END
    </xsl:template>

</xsl:stylesheet>
