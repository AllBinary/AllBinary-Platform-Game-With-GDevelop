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

    <xsl:template name="addFromInstancesCache" >
        <xsl:param name="layoutName" />

            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;

            int size;
            GDGameLayer gameLayer;
            
        <xsl:for-each select="/game/objects" >
            <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:variable name="type" ><xsl:value-of select="type" /></xsl:variable>
            <xsl:for-each select="/game/layouts" >
                <xsl:if test="$layoutName = name" >
                    <xsl:if test="not(objects[name = $name]) and not(instances[name = $name]) and /game/externalLayouts[associatedLayout = $layoutName]/instances[name = $name]">
            this.globals.<xsl:value-of select="$name"/>GDInstanceGDGameLayerList.clear();
                    </xsl:if>
                    <xsl:for-each select="instances" >
                        <xsl:if test="name = $name and not(../objects[name = $name])" >
                        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        <xsl:variable name="hasPriorInstanceWithSameName" ><xsl:if test="../instances[name = $name and number(substring(generate-id(), 2) - 65536) &lt; $nodeId]" >found</xsl:if></xsl:variable>
                            <xsl:if test="not(contains($hasPriorInstanceWithSameName, 'found'))" >
            //Global reinit instance
            size = this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList.size();
            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                gameLayer = (GDGameLayer) this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList.get(index);
                gameLayer.gdObject.reset();
                gameLayer.restorePlacement();
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                allBinaryGameLayerManager.insert(gameLayer);
            }
                                
            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.addAllList(
                this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList);
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>
                        
        <xsl:for-each select="objects" >
            <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:variable name="type" ><xsl:value-of select="type" /></xsl:variable>
                <xsl:for-each select="../instances" >
                <xsl:if test="name = $name and not(preceding-sibling::instances[name = $name])" >
            //Restore each placed object list once, regardless of its instance count.
            size = this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList.size();
            for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                gameLayer = (GDGameLayer) this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList.get(index);
                gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
                gameLayer.gdObject.reset();
                gameLayer.restorePlacement();
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                allBinaryGameLayerManager.insert(gameLayer);
            }

            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.addAllList(
                this.globals.<xsl:value-of select="name" />GDInstanceGDGameLayerList);
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>
    
    </xsl:template>

    <xsl:template name="instancesCacheProperties" >
        <xsl:param name="layoutName" />
    
        <xsl:for-each select="/game/objects" >
            <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:for-each select="/game/layouts" >
                <xsl:if test="$layoutName = name" >
                    <xsl:if test="not(objects[name = $name]) and not(instances[name = $name]) and /game/externalLayouts[associatedLayout = $layoutName]/instances[name = $name]">
            public final BasicArrayList <xsl:value-of select="$name"/>GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
                    </xsl:if>
                    <xsl:for-each select="instances" >
                        <xsl:if test="name = $name and not(../objects[name = $name])" >
                        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                        <xsl:variable name="hasPriorInstanceWithSameName" ><xsl:if test="../instances[name = $name and number(substring(generate-id(), 2) - 65536) &lt; $nodeId]" >found</xsl:if></xsl:variable>
                            <xsl:if test="not(contains($hasPriorInstanceWithSameName, 'found'))" >
            //Global specific objects
            public final BasicArrayList <xsl:value-of select="name" />GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>
                        
        <xsl:for-each select="objects" >
            <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                <xsl:variable name="hasInstance" >
                    <xsl:for-each select="../instances" >
                        <xsl:if test="name = $name" >found</xsl:if>
                    </xsl:for-each>
                    <xsl:for-each select="//externalLayouts" >
                        <xsl:if test="$layoutName = associatedLayout" >
                            <xsl:for-each select="instances" >
                                <xsl:if test="name = $name" >found</xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:variable>

                <xsl:if test="contains($hasInstance, 'found')" >
            //Layout specific objects
            public final BasicArrayList <xsl:value-of select="name" />GDInstanceGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
                </xsl:if>
                <xsl:if test="not(contains($hasInstance, 'found'))" >
            //Since zero instances we don't need GDInstanceGDGameLayerList
                </xsl:if>
    
        </xsl:for-each>
    
    </xsl:template>
    
    <xsl:template name="objectsClassProperty" >
        <xsl:variable name="windowWidth" select="/game/properties/windowWidth" />

        <xsl:variable name="behaviorsAsString" ><xsl:for-each select="objects" ><xsl:for-each select="behaviors" ><xsl:value-of select="type" />,</xsl:for-each></xsl:for-each></xsl:variable>

        //behaviorsAsString=<xsl:value-of select="$behaviorsAsString" />
        <xsl:if test="contains($behaviorsAsString, 'DestroyOutsideBehavior::DestroyOutside,')" >
            public final DestroyOutsideBehavior destroyOutsideBehavior = new DestroyOutsideBehavior();
        </xsl:if>
        
        //objects - all - //objectsClassProperty - START
        <xsl:for-each select="objects" >

            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
            <xsl:for-each select="behaviors" >
                //Behavior name=<xsl:value-of select="name" /> as <xsl:value-of select="type" /> extraBorder=<xsl:value-of select="extraBorder" />
            </xsl:for-each>

            <xsl:variable name="hasMoreThanOneImage" ><xsl:for-each select="animations" ><xsl:for-each select="directions/sprites/image" ><xsl:if test="position() != 1" >found</xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
            <xsl:variable name="hasMoreThanOneImageOrRotationDisabled" ><xsl:if test="contains($hasMoreThanOneImage, 'found')" >found</xsl:if><xsl:if test="/game/properties/custom[name = name and rotation]" >found</xsl:if></xsl:variable>

            <xsl:for-each select="animations" >
                <xsl:for-each select="directions" >

                    <xsl:for-each select="sprites" >
<!--         
                //image=<xsl:value-of select="image" /> hasCustomCollisionMask=<xsl:value-of select="hasCustomCollisionMask" />
                //OriginPoint name=<xsl:value-of select="originPoint/name" /> x=<xsl:value-of select="originPoint/x" /> y=<xsl:value-of select="originPoint/y" />
                //CenterPoint name=<xsl:value-of select="centerPoint/name" /> x=<xsl:value-of select="centerPoint/x" /> y=<xsl:value-of select="centerPoint/y" /> automatic=<xsl:value-of select="centerPoint/automatic" />
                //customCollisionMask, array, x, y
-->
                        <xsl:for-each select="points[not(name = preceding::points[generate-id(ancestor::layouts[1]) = generate-id(current()/ancestor::layouts[1])]/name)]" >
                //Point name=<xsl:value-of select="name" /> x=<xsl:value-of select="x" /> y=<xsl:value-of select="y" />
                //public final GPoint <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_POINT = pointFactory.createXY(<xsl:value-of select="x" />, <xsl:value-of select="y" />);
                public final GPoint <xsl:if test="ancestor::layouts/variables/name = current()/name">point_</xsl:if><xsl:value-of select="name" /> = pointFactory.createXY((int) (<xsl:value-of select="x" /> * 36 / 25 <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >* 1.44f</xsl:if>), (int) (<xsl:value-of select="y" /> * 36 / 25 <xsl:if test="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found'))" >* 1.44f</xsl:if>));
                        </xsl:for-each>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:for-each>

            <xsl:if test="content" >
                <xsl:variable name="imageWithExtension" select="content/tilemapAtlasImage" />
                //TileMap::TileMap:content <xsl:value-of select="$imageWithExtension" />
            </xsl:if>

            public final BasicArrayList <xsl:value-of select="name" />CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);

            <xsl:if test="type = 'PrimitiveDrawing::Drawer'" >
                //PrimitiveDrawing::Drawer
                public final String <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template> = "<xsl:value-of select="name" />";
                //public final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
            </xsl:if>
            <xsl:if test="type = 'Sprite' or type = 'TileMap::CollisionMask' or type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>

                //<xsl:value-of select="type" />
                //private BasicArrayList <xsl:value-of select="name" />List = ZERO_GD_OBJECT;
                //private BasicArrayList <xsl:value-of select="name" />GDGameLayerList;
                //public final BasicArrayList <xsl:value-of select="name" />GDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
                //public final GDConditionWithGroupActions <xsl:value-of select="name" />GDConditionWithGroupActions = new GDConditionWithGroupActions();
            </xsl:if>

            <xsl:if test="type = 'ParticleSystem::ParticleEmitter'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>

                //ParticleSystem::ParticleEmitter
            </xsl:if>

        </xsl:for-each>
        //objects - all - //objectsClassProperty - END

        //objects - all - //objectsClassProperty2 - START
        <xsl:for-each select="objects" >
            //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>

                //<xsl:value-of select="type" /> - create properties
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                public final String <xsl:value-of select="$NAME" />_OBJECT_NAME = "<xsl:value-of select="name" />";
                //public Rectangle <xsl:value-of select="name" />Rectangle = null;

        </xsl:for-each>
        //objects - all - //objectsClassProperty2 - END

    </xsl:template>
     
    <xsl:template name="layerManagerEventListenerList" >

        <xsl:variable name="behaviorsAsString" ><xsl:for-each select="objects" ><xsl:for-each select="behaviors" ><xsl:value-of select="type" />,</xsl:for-each></xsl:for-each></xsl:variable>
            
        //objects - all - //layerManagerEventListenerList - START
        <xsl:for-each select="objects" >
            
            public final BasicArrayList <xsl:value-of select="name" />GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);

        </xsl:for-each>
        //objects - all - //layerManagerEventListenerList - END

    </xsl:template>

    <xsl:template name="layerManagerEventListenerRemove" >

        <xsl:variable name="behaviorsAsString" ><xsl:for-each select="objects" ><xsl:for-each select="behaviors" ><xsl:value-of select="type" />,</xsl:for-each></xsl:for-each></xsl:variable>
            
        //layerManagerEventListenerRemove - START
        <xsl:for-each select="objects" >

            <xsl:if test="type = 'Sprite'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                //Sprite - Add to cache
                if(this.<xsl:value-of select="name" />GDGameLayerDestroyedList.contains(layerInterface)) {
                    this.<xsl:value-of select="name" />GDGameLayerDestroyedList.remove(layerInterface);
                    if(!this.<xsl:value-of select="name" />CacheGDGameLayerList.contains(layerInterface)) {
                        this.<xsl:value-of select="name" />CacheGDGameLayerList.add(layerInterface);
                    } else {
                        //this.logUtil.put(gameLayerStrings.MULTIPLE_TIMES + layerInterface, this, this.commonStrings.PROCESS);
                    }
                }
            </xsl:if>
            <xsl:if test="type = 'ParticleSystem::ParticleEmitter'" >
                <xsl:variable name="stringValue" select="string" />
                <xsl:variable name="name" select="name" />
                <xsl:variable name="NAME" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                //ParticleSystem::ParticleEmitter - Add to cache
                if(this.<xsl:value-of select="name" />GDGameLayerDestroyedList.contains(layerInterface)) {
                    this.<xsl:value-of select="name" />GDGameLayerDestroyedList.remove(layerInterface);
                    if(!this.<xsl:value-of select="name" />CacheGDGameLayerList.contains(layerInterface)) {
                        this.<xsl:value-of select="name" />CacheGDGameLayerList.add(layerInterface);
                    } else {
                        //this.logUtil.put(gameLayerStrings.MULTIPLE_TIMES + layerInterface, this, this.commonStrings.PROCESS);
                    }
                }
           </xsl:if>

        </xsl:for-each>

        //layerManagerEventListenerRemove - END

    </xsl:template>

</xsl:stylesheet>
