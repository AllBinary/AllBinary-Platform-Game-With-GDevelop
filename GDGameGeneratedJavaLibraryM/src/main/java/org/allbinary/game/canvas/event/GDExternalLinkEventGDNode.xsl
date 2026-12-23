<?xml version="1.0" encoding="UTF-8" ?>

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

    <xsl:output method="html" indent="yes" />

    <xsl:template name="externalLinkEventGDNode" >
        <xsl:param name="layoutIndex" />
        
        <xsl:variable name="inverted" ><xsl:value-of select="type/inverted" /></xsl:variable>
        
                            //externalLinkEventGDNode
                            if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] != null) {
                                throw new RuntimeException("<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />");
                            }
                            final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {

                                private final GDUtil gdUtil = GDUtil.getInstance();
                                private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                                <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                                private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
                                </xsl:if>


                                //private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=-1 type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                                <xsl:text>&#10;</xsl:text>
                            
                                
                                //<xsl:value-of select="name" /> - external - externalEvent - //associatedLayout=<xsl:value-of select="associatedLayout" />
                                @Override
                                public boolean process() throws Exception {
                            
                                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                                    <xsl:for-each select="events" >
                                        
                                        <xsl:if test="position() = 1" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - start
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                                            </xsl:if>
                                        </xsl:if>
                                        
                                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                                    //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process();
                                        </xsl:if>
                                        
                                        <xsl:if test="position() = last()" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - end
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.process();
                                            </xsl:if>
                                        </xsl:if>
                                        
                                    </xsl:for-each>
                                    
                                    return true;
                                }

                                @Override
                                public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                                    super.processMotionStats(motionGestureEvent);
                            
                                    boolean result = true;

                                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                                    <xsl:for-each select="events" >
                                        
                                        <xsl:if test="position() = 1" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - start
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                                            </xsl:if>
                                        </xsl:if>
                                        
                                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                                    //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processMotion(motionGestureEvent, lastMotionGestureInput);
                                        </xsl:if>
                                        
                                        <xsl:if test="position() = last()" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - end
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processMotion(motionGestureEvent, lastMotionGestureInput);
                                            </xsl:if>
                                        </xsl:if>
                                        
                                    </xsl:for-each>        

                                    //return <xsl:if test="$inverted = 'true'" >!</xsl:if>result;
                                    return result;

                                }

                                @Override
                                public boolean processReleased() throws Exception { 
                                    super.processReleasedStats();

                                    //this.logUtil.putF(EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                                    <xsl:for-each select="events" >
                                        
                                        <xsl:if test="position() = 1" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - start
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processReleased();
                                            </xsl:if>
                                        </xsl:if>
                                        
                                        <xsl:if test="type != 'BuiltinCommonInstructions::Comment' and type != 'BuiltinCommonInstructions::Link'" >
                                    //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                    this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                                        </xsl:if>
                                        
                                        <xsl:if test="position() = last()" >
                                            <xsl:if test="type = 'BuiltinCommonInstructions::Link'" >
                                                //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" /> 
                                                <xsl:if test="object" > object=<xsl:value-of select="object" /></xsl:if> 
                                                <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
                                                //Event - //BuiltinCommonInstructions::Link - call - end
                                                <xsl:if test="contains(disabled, 'true')" >//disabled - </xsl:if>this.globals.<xsl:value-of select="target" />GDNode.processReleased();
                                            </xsl:if>
                                        </xsl:if>
                                        
                                    </xsl:for-each>

                                    return true;
                                }

                            };
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="externalLayoutNodeField"/> = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
    </xsl:template>

    <xsl:template name="externalLinkLayoutGDNodeCall" >
        <xsl:param name="layoutIndex" />

                            GD<xsl:value-of select="$layoutIndex" />Game<xsl:value-of select="position() - 1" />ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
                            this.layoutNameList.add("<xsl:value-of select="name" />");
                            this.layoutGDNodeList.add(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="externalLayoutNodeField"/>);
    </xsl:template>

    <xsl:template name="externalLinkLayoutGDNode" >
        <xsl:param name="layoutIndex" />

                            //externalLinkLayoutGDNode
                            if(this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] != null) {
                                throw new RuntimeException("<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />");
                            }

                            final GDNode NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = new GDNode(<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />) {
                                <xsl:if test="string(number($layoutIndex)) != 'NaN'" >
                                private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationImageResources imageResources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationImageResources.getInstance();
                                private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources resources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.getInstance();
                                </xsl:if>


                                private final String EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = "Event - nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=-1 type=<xsl:value-of select="type" /> disable=<xsl:value-of select="disabled" />";
                                <xsl:text>&#10;</xsl:text>
                            
                                
                                //<xsl:value-of select="name" /> - external - externalLayout - //associatedLayout=<xsl:value-of select="associatedLayout" />
                                @Override
                                public boolean process() throws Exception {
                            
                                    this.logUtil.putF(this.EVENT_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + "<xsl:value-of select="name" />", this, this.commonStrings.PROCESS);
                                    
                                    //Create the Objects in the layout=<xsl:value-of select="name" />
                                    <xsl:choose>
                                        <xsl:when test="count(instances) &gt; 512">
                                            <xsl:variable name="externalIndex" select="count(preceding-sibling::externalLayouts)"/>
                                            <xsl:for-each select="instances[(position() - 1) mod 512 = 0]">
                                    this.createBatch<xsl:value-of select="position()"/>();
                                            </xsl:for-each>
                                    return true;
                                }
                                            <xsl:for-each select="instances">
                                                <xsl:if test="(position() - 1) mod 512 = 0">
                                private void createBatch<xsl:value-of select="floor((position() - 1) div 512) + 1"/>() throws Exception {
                                                </xsl:if>
                                    GD<xsl:value-of select="$externalIndex"/>GameExternal<xsl:value-of select="position() - 1"/>CreateInstance.getInstance().init(this.imageResources, this.resources);
                                                <xsl:if test="position() mod 512 = 0 or position() = last()">
                                }
                                                </xsl:if>
                                            </xsl:for-each>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <xsl:call-template name="createInstancesCalls" >
                                                <xsl:with-param name="layoutIndex" select="count(preceding-sibling::externalLayouts)"/>
                                                <xsl:with-param name="layoutType">External</xsl:with-param>
                                            </xsl:call-template>
                                    return true;
                                }
                                        </xsl:otherwise>
                                    </xsl:choose>
                            };
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />] = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;
                            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="externalLayoutNodeField"/> = NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />;

    </xsl:template>

</xsl:stylesheet>
