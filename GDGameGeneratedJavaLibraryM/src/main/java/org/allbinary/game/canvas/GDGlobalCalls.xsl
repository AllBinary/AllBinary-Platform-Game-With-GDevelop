<?xml version="1.0" encoding="UTF-8"?>

<!--
    Document   : GDLayoutInstances.xsl
    Created on : July 9, 2023, 2:37 PM
    Author     : User
    Description:
        Purpose of transformation follows.
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:import href="./GDInstructionLiteral.xsl"/>
    <xsl:output method="html"/>

    <!-- Keep the runtime lookup name independent from Java field syntax. -->
    <xsl:template name="externalLayoutNodeField">
        <xsl:choose>
            <xsl:when test="self::externalLayouts and (translate(name,'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_','') != '' or contains('0123456789',substring(name,1,1)) or ../externalEvents/name=name)">
                <xsl:text>gd$externalLayout$</xsl:text><xsl:value-of select="count(preceding-sibling::externalLayouts)"/>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="name"/></xsl:otherwise>
        </xsl:choose>
        <xsl:text>GDNode</xsl:text>
    </xsl:template>

    <xsl:template name="addGlobals">
        <xsl:param name="text" />
        <xsl:param name="layoutIndex" />

        <xsl:choose>
            <xsl:when test="$text = ''" >
            </xsl:when>
            <xsl:otherwise>

<!--                text=<xsl:value-of select="$text" />-->
                <xsl:variable name="external" >
                <xsl:call-template name="addExtensions" >
                    <xsl:with-param name="text" ><xsl:value-of select="$text" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>
<!--                external=<xsl:value-of select="$external" />-->
                
                <xsl:variable name="result" >
                <xsl:call-template name="addGlobalsToGlobalVariables" >
                    <xsl:with-param name="text" ><xsl:value-of select="$external" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>
<!--                result=<xsl:value-of select="$result" />-->

                <xsl:variable name="result2" >
                <xsl:call-template name="addGlobalsToGlobalObjects" >
                    <xsl:with-param name="text" ><xsl:value-of select="$result" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>
<!--                result2=<xsl:value-of select="$result2" />-->

                <xsl:variable name="result3" >
                <xsl:call-template name="addGlobalsToLayoutObjects" >
                    <xsl:with-param name="text" ><xsl:value-of select="$result2" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>
<!--                result3=<xsl:value-of select="$result3" />-->

                <xsl:variable name="result4" >
                <xsl:call-template name="addGlobalsToLayoutVariables" >
                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    <xsl:with-param name="text" ><xsl:value-of select="$result3" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>

<!--                result4=<xsl:value-of select="$result4" />-->
                <xsl:if test="not(contains($result4, 'SceneInstancesCount(') and not(contains($result4, 'SceneInstancesCount(this.globals.') or contains($result4, 'SceneInstancesCount(this.gameGlobals.')))" >
                    <xsl:value-of select="$result4" />
                </xsl:if>
                <xsl:if test="contains($result4, 'SceneInstancesCount(') and not(contains($result4, 'SceneInstancesCount(this.globals.') or contains($result4, 'SceneInstancesCount(this.gameGlobals.'))" >
                    <xsl:variable name="objectName" >
                        <xsl:value-of select="substring-before(substring-after($result4, 'SceneInstancesCount('), ')')" />
                    </xsl:variable>
                    <xsl:call-template name="string-replace-all" >
                        <xsl:with-param name="text" ><xsl:value-of select="$result4" /></xsl:with-param>
                        <xsl:with-param name="find" >SceneInstancesCount(<xsl:value-of select="$objectName" /></xsl:with-param>
                        <xsl:with-param name="replacementText" >SceneInstancesCount(<xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$objectName" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$objectName" />GDGameLayerList.size()</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>

            </xsl:otherwise>
        </xsl:choose>
                
    </xsl:template>

    <xsl:template name="addGlobalsForVariables">
        <xsl:param name="text" />
        <xsl:param name="layoutIndex" />

        <xsl:choose>
            <xsl:when test="$text = ''" >
            </xsl:when>
            <xsl:otherwise>

                <xsl:variable name="external" >
                <xsl:call-template name="addExtensions" >
                    <xsl:with-param name="text" ><xsl:value-of select="$text" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>
                
                <xsl:variable name="result" >
                <xsl:call-template name="addGlobalsToGlobalVariables" >
                    <xsl:with-param name="text" ><xsl:value-of select="$external" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>

                <xsl:variable name="result4" >
                <xsl:call-template name="addGlobalsToLayoutVariables" >
                    <xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param>
                    <xsl:with-param name="text" ><xsl:value-of select="$result" /></xsl:with-param>
                </xsl:call-template>
                </xsl:variable>

                <xsl:if test="not(contains($result4, 'SceneInstancesCount(') and not(contains($result4, 'SceneInstancesCount(this.globals.') or contains($result4, 'SceneInstancesCount(this.gameGlobals.')))" >
                    <xsl:value-of select="$result4" />
                </xsl:if>
                <xsl:if test="contains($result4, 'SceneInstancesCount(') and not(contains($result4, 'SceneInstancesCount(this.globals.') or contains($result4, 'SceneInstancesCount(this.gameGlobals.'))" >
                    <xsl:variable name="objectName" >
                        <xsl:value-of select="substring-before(substring-after($result4, 'SceneInstancesCount('), ')')" />
                    </xsl:variable>
                    <xsl:call-template name="string-replace-all" >
                        <xsl:with-param name="text" ><xsl:value-of select="$result4" /></xsl:with-param>
                        <xsl:with-param name="find" >SceneInstancesCount(<xsl:value-of select="$objectName" /></xsl:with-param>
                        <xsl:with-param name="replacementText" >SceneInstancesCount(<xsl:call-template name="globals" >
                                <xsl:with-param name="name" >
                                    <xsl:value-of select="$objectName" />
                                </xsl:with-param>
                            </xsl:call-template>.<xsl:value-of select="$objectName" />GDGameLayerList.size()</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>

            </xsl:otherwise>
        </xsl:choose>
                
    </xsl:template>

    <xsl:template name="addExtensions">
        <xsl:param name="text" />

        <xsl:choose>
            <xsl:when test="$text = ''" >
            </xsl:when>
            <xsl:otherwise>

                <xsl:variable name="idsFound" >
                    <xsl:for-each select="/game" >
                        <xsl:for-each select="eventsFunctionsExtensions" >
                                <!-- remove this.globals. and this.gameGlobals. check when globals are not added by default -->
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="globalsName" >gdExtensionGDNodes.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and string-length(name) > 0 and not(contains($text, $globalsName))">//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />,found</xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>
                </xsl:variable>
        
                    <xsl:for-each select="/game" >
                        <xsl:for-each select="eventsFunctionsExtensions" >
                            <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:choose>
                                    <xsl:when test="($text = name or contains($text, $name_dot)) and string-length(name) > 0">
                                        <xsl:variable name="id" >//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />,</xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />gdExtensionGDNodes.<xsl:value-of select="name" />
                                            <xsl:call-template name="addExtensions">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                            </xsl:call-template>
                                        </xsl:if>
                                    </xsl:when>
                                    <xsl:otherwise>
                                    </xsl:otherwise>
                                </xsl:choose>
                        </xsl:for-each>
                    </xsl:for-each>
        
                <xsl:if test="not(contains($idsFound, 'found'))" >
                    <xsl:value-of select="$text" />
                </xsl:if>

            </xsl:otherwise>
        </xsl:choose>
                
    </xsl:template>

    <xsl:template name="addGlobalsToGlobalObjects" >
        <xsl:param name="text" />
        <xsl:param name="layoutIndex" />

                <xsl:variable name="idsFound" >
                    <xsl:for-each select="/game" >
                        <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <!-- remove this.globals. and this.gameGlobals. check when globals are not added by default -->
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))"><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />found</xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:variable>
                
                        <xsl:for-each select="/game" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))" >
                                        <xsl:variable name="id" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.gameGlobals.<xsl:value-of select="name" />
                                            <xsl:call-template name="addGlobalsToGlobalObjects">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                                            </xsl:call-template>
                                        </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))" >
                                        <xsl:variable name="id" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.gameGlobals.<xsl:value-of select="name" />
                                            <xsl:call-template name="addGlobalsToGlobalObjects">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                                            </xsl:call-template>
                                        </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                        </xsl:for-each>

                <xsl:if test="not(contains($idsFound, 'found'))" >
                    <xsl:value-of select="$text" />
                </xsl:if>

    </xsl:template>

    <xsl:template name="addGlobalsToLayoutObjects" >
        <xsl:param name="text" />
        <xsl:param name="layoutIndex" />

                <xsl:variable name="idsFound" >
                    <xsl:for-each select="/game/layouts" >
                        <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))"><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />found</xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:variable>
                
                        <xsl:for-each select="/game/layouts" >
                            <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="objects" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))" >
                                        <xsl:variable name="id" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.globals.<xsl:value-of select="name" />

                                            <xsl:call-template name="addGlobalsToLayoutObjects">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                                            </xsl:call-template>
                                        </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            <xsl:for-each select="objectsGroups" >
                                <xsl:variable name="name_dot" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="gameGlobalsName" >this.gameGlobals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:variable name="globalsName" >this.globals.<xsl:value-of select="name" /></xsl:variable>
                                <xsl:if test="($text = name or contains($text, $name_dot)) and not(contains($text, $gameGlobalsName) or contains($text, $globalsName))" >
                                        <xsl:variable name="id" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.globals.<xsl:value-of select="name" />

                                            <xsl:call-template name="addGlobalsToLayoutObjects">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                                            </xsl:call-template>
                                        </xsl:if>
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                        </xsl:for-each>

                <xsl:if test="not(contains($idsFound, 'found'))" >
                    <xsl:value-of select="$text" />
                </xsl:if>

    </xsl:template>

    <xsl:template name="addGlobalsToLayoutVariables">
        <xsl:param name="text" />
        <xsl:param name="layoutIndex" />

        <xsl:choose>
            <xsl:when test="$text = ''" >
            </xsl:when>
            <xsl:otherwise>

                <xsl:variable name="idsFound" >
                    <xsl:for-each select="/game/layouts" >
                        <xsl:if test="$layoutIndex = position() - 1" >
                            <xsl:for-each select="variables" >
                                <xsl:variable name="alreadyHasDotOperator" >.<xsl:value-of select="name" /></xsl:variable>
<!--                                //Replace  or contains($text, $hasDotOperatorButStillCouldBeStructure) with something that checks for '('-->
                                <xsl:variable name="hasDotOperatorButStillCouldBeStructure" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="asMethodParam0" >(<xsl:value-of select="name" />,</xsl:variable>
                                <xsl:variable name="asMethodParam" >(<xsl:value-of select="name" />)</xsl:variable>
                                <xsl:variable name="asMethodParam2" ><xsl:value-of select="name" />)</xsl:variable>
                                <xsl:variable name="asMethodParamPS" >(<xsl:value-of select="name" /><xsl:text> </xsl:text> </xsl:variable>
                                <xsl:variable name="asMethodParamArray" ><xsl:value-of select="name" />[</xsl:variable>
                                <xsl:variable name="whole-word" >
                                    <xsl:call-template name="whole-word" >
                                        <xsl:with-param name="text" ><xsl:value-of select="$text" /></xsl:with-param>
                                        <xsl:with-param name="word" ><xsl:value-of select="name" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                                <xsl:if test="(contains($whole-word, 'found') or contains($text, $asMethodParam0) or contains($text, $asMethodParam) or contains($text, $asMethodParam2) or contains($text, $asMethodParamPS) or contains($text, $asMethodParamArray) or (contains($text, $hasDotOperatorButStillCouldBeStructure) and type = 'structure')) and string-length(name) > 0 and not(contains($text, $alreadyHasDotOperator) or (contains($text, $hasDotOperatorButStillCouldBeStructure) and type != 'structure'))" >//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />found</xsl:if>
                            </xsl:for-each>
                        </xsl:if>
                    </xsl:for-each>
                </xsl:variable>
        
                    <xsl:for-each select="/game/layouts" >
                        <xsl:if test="$layoutIndex = position() - 1" >

                            <xsl:for-each select="variables" >

                                        <xsl:variable name="id" >//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>

                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.globals.<xsl:value-of select="name" />

                                            <xsl:call-template name="addGlobalsToLayoutVariables">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                                            </xsl:call-template>
                                        </xsl:if>

                            </xsl:for-each>
                        </xsl:if>
                    </xsl:for-each>
        
                <xsl:if test="not(contains($idsFound, 'found'))" >
                    <xsl:value-of select="$text" />
                </xsl:if>

            </xsl:otherwise>
        </xsl:choose>
                
    </xsl:template>

    <xsl:template name="addGlobalsToGlobalVariables">
        <xsl:param name="text" />

        <xsl:choose>
            <xsl:when test="$text = ''" >
            </xsl:when>
            <xsl:otherwise>

                <xsl:variable name="idsFound" >
                    <xsl:for-each select="/game" >
                            <xsl:for-each select="variables" >
                                <xsl:variable name="alreadyHasDotOperator" >.<xsl:value-of select="name" /></xsl:variable>
<!--                                //Replace  or contains($text, $hasDotOperatorButStillCouldBeStructure) with something that checks for '('-->
                                <xsl:variable name="hasDotOperatorButStillCouldBeStructure" ><xsl:value-of select="name" />.</xsl:variable>
                                <xsl:variable name="asMethodParam0" >(<xsl:value-of select="name" />,</xsl:variable>
                                <xsl:variable name="asMethodParam" >(<xsl:value-of select="name" />)</xsl:variable>
                                <xsl:variable name="asMethodParam2" ><xsl:value-of select="name" />)</xsl:variable>
                                <xsl:variable name="asMethodParamPS" >(<xsl:value-of select="name" /><xsl:text> </xsl:text> </xsl:variable>
                                <xsl:variable name="asMethodParamArray" ><xsl:value-of select="name" />[</xsl:variable>
                                <xsl:variable name="whole-word" >
                                    <xsl:call-template name="whole-word" >
                                        <xsl:with-param name="text" ><xsl:value-of select="$text" /></xsl:with-param>
                                        <xsl:with-param name="word" ><xsl:value-of select="name" /></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:variable>
                                <xsl:if test="(contains($whole-word, 'found') or contains($text, $asMethodParam0) or contains($text, $asMethodParam) or contains($text, $asMethodParam2) or contains($text, $asMethodParamPS) or contains($text, $asMethodParamArray) or (contains($text, $hasDotOperatorButStillCouldBeStructure) and type = 'structure')) and string-length(name) > 0 and not(contains($text, $alreadyHasDotOperator) or (contains($text, $hasDotOperatorButStillCouldBeStructure) and type != 'structure'))" >//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />found</xsl:if>
                            </xsl:for-each>
                    </xsl:for-each>
                </xsl:variable>
        
                    <xsl:for-each select="/game" >
                            <xsl:for-each select="variables" >

                                        <xsl:variable name="id" >//<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                        <xsl:if test="starts-with($idsFound, $id)" >
                                            <xsl:value-of select="substring-before($text, name)" />this.gameGlobals.<xsl:value-of select="name" />
                                            
                                            <xsl:call-template name="addGlobalsToGlobalVariables">
                                                <xsl:with-param name="text" select="substring-after($text, name)" />
                                            </xsl:call-template>
                                        </xsl:if>

                            </xsl:for-each>
                    </xsl:for-each>
        
                <xsl:if test="not(contains($idsFound, 'found'))" >
                    <xsl:value-of select="$text" />
                </xsl:if>

            </xsl:otherwise>
        </xsl:choose>
                
    </xsl:template>

    <xsl:template name="globals" >
        <xsl:param name="name" />
        <xsl:param name="layoutIndex" />

        <!-- A layout object and a game variable can legally have the same name.
             Object layer lists still belong to the scene. -->
        <xsl:param name="variableLookup" select="false()"/>
        <xsl:variable name="sceneObject" select="ancestor-or-self::layouts/objects[name = $name] | ancestor-or-self::layouts/objectsGroups[name = $name]"/>
        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects[not($sceneObject)] | objectsGroups[not($sceneObject)]" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
            <xsl:for-each select="variables[$variableLookup or not($sceneObject)]" >
                <xsl:if test="name = $name or ($variableLookup and type = 'structure' and name = substring-before($name, '.'))" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
<!--        <xsl:if test="//actions[type/value/text() = 'SetNumberVariable']/parameters[1]/text() = $name" >found</xsl:if>-->
        </xsl:variable>

<!--        <xsl:variable name="isLayoutGlobal" >
        <xsl:for-each select="/game/layouts" >
            <xsl:if test="$layoutIndex = position() - 1" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" ><xsl:value-of select="name" />found</xsl:if>
            </xsl:for-each>
            <xsl:for-each select="variables[$variableLookup or not($sceneObject)]" >
                <xsl:if test="name = $name" ><xsl:value-of select="name" />found</xsl:if>
            </xsl:for-each>
            </xsl:if>
        </xsl:for-each>-->
<!--        <xsl:if test="//actions[type/value/text() = 'SetNumberVariable']/parameters[1]/text() = $name" >found</xsl:if>-->
<!--        </xsl:variable>-->

        <!--
        (not($layoutIndex) and not(contains($isGlobal, 'found'))) and ($layoutIndex and contains($isLayoutGlobal, 'found'))
        -->
        <xsl:if test="contains($isGlobal, 'found')" >this.gameGlobals</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" >this.globals<xsl:value-of select="$layoutIndex" /></xsl:if>
    </xsl:template>

    <xsl:template name="isGlobalsSep" >
        <xsl:param name="name" />
        <xsl:param name="layoutIndex" />

        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
            <xsl:for-each select="variables" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
<!--        <xsl:if test="//actions[type/value/text() = 'SetNumberVariable']/parameters[1]/text() = $name" >found</xsl:if>-->
        </xsl:variable>

<!--        <xsl:variable name="isLayoutGlobal" >
        <xsl:for-each select="/game/layouts" >
            <xsl:if test="$layoutIndex = position() -1" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" ><xsl:value-of select="name" />found</xsl:if>
            </xsl:for-each>
            <xsl:for-each select="variables" >
                <xsl:if test="name = $name" ><xsl:value-of select="name" />found</xsl:if>
            </xsl:for-each>
            </xsl:if>
        </xsl:for-each>-->
<!--        <xsl:if test="//actions[type/value/text() = 'SetNumberVariable']/parameters[1]/text() = $name" >found</xsl:if>-->
<!--        </xsl:variable>-->

        <!--
        (not($layoutIndex) and not(contains($isGlobal, 'found'))) and ($layoutIndex and contains($isLayoutGlobal, 'found'))
        -->
        <xsl:if test="contains($isGlobal, 'found')" >.</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" >.</xsl:if>
    </xsl:template>

    <!-- resources and imageResources are class properties. CreateInstance stylesheets set this to empty because init uses parameters. -->
    <xsl:variable name="resourcesPrefix" >this.</xsl:variable>

    <xsl:template name="globalResource" >
        <xsl:param name="name" />
        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
        </xsl:variable>
        <xsl:if test="contains($isGlobal, 'found')" >globalResources</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" ><xsl:value-of select="$resourcesPrefix" />resources</xsl:if>
    </xsl:template>

    <xsl:template name="globalImageResource" >
        <xsl:param name="name" />
        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
        </xsl:variable>
        <xsl:if test="contains($isGlobal, 'found')" >globalImageResources</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" ><xsl:value-of select="$resourcesPrefix" />imageResources</xsl:if>
    </xsl:template>

    <xsl:template name="objectFactory" >
        <xsl:param name="name" />
        <xsl:param name="layoutIndex" />
        <xsl:variable name="sceneObject" select="ancestor-or-self::layouts/objects[name = $name] | ancestor-or-self::layouts/objectsGroups[name = $name]"/>
        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects[not($sceneObject)] | objectsGroups[not($sceneObject)]" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
        </xsl:variable>
        <xsl:if test="contains($isGlobal, 'found')" >Globals</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" ><xsl:value-of select="$layoutIndex" /></xsl:if>
    </xsl:template>

    <xsl:template name="objectFactoryFromProperty" >
        <xsl:param name="name" />
        <xsl:variable name="isGlobal" >
        <xsl:for-each select="/game" >
            <xsl:for-each select="objects" >
                <xsl:if test="name = $name" >found</xsl:if>
            </xsl:for-each>
        </xsl:for-each>
        </xsl:variable>
        <xsl:if test="contains($isGlobal, 'found')" >gdGlobalsObjectsFactory</xsl:if><xsl:if test="not(contains($isGlobal, 'found'))" >this.gdObjectsFactory</xsl:if>
    </xsl:template>

        <!-- GDevelop can serialize an integer as 1.0. Emit matching literals and
         field types for initialization and reset without truncating fractions. -->
    <xsl:template name="javaVariableNumber">
        <xsl:param name="declare" select="false()"/>
        <xsl:text>&#10;</xsl:text>
        <xsl:variable name="number" select="number(value)"/>
        <xsl:variable name="lower" select="translate(name, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz')"/>
        <xsl:variable name="speed" select="type = 'number' and contains($lower, 'speed')"/>
        <xsl:variable name="writes" select="ancestor::layouts//actions[(type/value = 'SetNumberVariable' or type/value = 'ModVarScene') and parameters[1] = current()/name]/parameters[3]"/>
        <xsl:variable name="fractionalWrite" select="$writes[number(.) = number(.) and number(.) != floor(number(.)) or contains(., 'RandomFloatInRange(') or contains(., '.ScaleX()') or contains(., '.ScaleY()') or
            (contains(., 'TimeDelta()') and (contains($lower, 'delay') or contains($lower, 'time')) and
             not(contains(., 'round(') or contains(., 'floor(') or contains(., 'ceil(')))]"/>
        <xsl:variable name="floating" select="$fractionalWrite or contains(name, 'Float') or contains($lower, '_speed') or ($number = $number and floor($number) != $number)"/>
        <xsl:variable name="long" select="contains(name, 'time') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'Long') or contains(name, 'MAX_VALUE') or $number &gt; 2147483647 or $number &lt; -2147483648"/>
        <xsl:choose>
            <xsl:when test="not($declare)">this.</xsl:when>
            <xsl:when test="$floating"><xsl:text>public float </xsl:text></xsl:when>
            <xsl:when test="$long"><xsl:text>public long </xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>public int </xsl:text></xsl:otherwise>
        </xsl:choose>
        <xsl:value-of select="name"/><xsl:text> = </xsl:text>
        <xsl:choose>
            <xsl:when test="not($number = $number)">0</xsl:when>
            <xsl:when test="$floating"><xsl:value-of select="value"/>f</xsl:when>
            <xsl:when test="value = '9223372036854776000'">9223372036854775807L</xsl:when>
            <xsl:when test="$long and not(contains(value, '.'))"><xsl:value-of select="value"/>L</xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$number"/><xsl:if test="$long">L</xsl:if>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="$speed"><xsl:text> * GDConfig.getInstance().getScaleHack()</xsl:text></xsl:if>;<xsl:text>&#10;</xsl:text>
    </xsl:template>

    <xsl:template name="variables" >
                        <xsl:for-each select="variables" >
                            <xsl:variable name="name" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                            //globals - //variables - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />
                            <xsl:if test="type = 'structure'" >
                        public final GDStructure<xsl:value-of select="name" /><xsl:text> </xsl:text><xsl:value-of select="name" /> = new GDStructure<xsl:value-of select="name" />();
                            </xsl:if>
                            <xsl:if test="type = 'string'" >
                                <xsl:if test="value = '' or number(value) != value or contains(name, 'String')" >
                        public String <xsl:value-of select="name" /> = <xsl:if test="value = ''" >this.stringUtil.EMPTY_STRING</xsl:if><xsl:if test="value != ''" >"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>"</xsl:if>;
                                </xsl:if>
                                <xsl:if test="not(value = '' or number(value) != value or contains(name, 'String'))" ><xsl:call-template name="javaVariableNumber"><xsl:with-param name="declare" select="true()"/></xsl:call-template></xsl:if>
                            </xsl:if>
                            <xsl:if test="type = 'boolean'" >
                        public boolean <xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                            <xsl:if test="type = 'number'"><xsl:call-template name="javaVariableNumber"><xsl:with-param name="declare" select="true()"/></xsl:call-template></xsl:if>
                        <xsl:if test="type = 'array'" >
                            <xsl:if test="contains(name, 'BoolArray')" >
                        public boolean[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                        <xsl:value-of select="value" />,
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="contains(name, 'IntArray')" >
                        public int[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                                <xsl:if test="contains(value, ';')" >
                            basicColorUtil.getARGB(255, <xsl:value-of select="translate(translate(value, '\&quot;', ''), ';', ',')" />),
                                </xsl:if>
                                <xsl:if test="not(contains(value, ';'))" >
                            <xsl:value-of select="value" />,
                                </xsl:if>
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="contains(name, 'LongArray')" >
                        public long[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                            <xsl:value-of select="value" />,
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="contains(name, 'highScoresNameArray')" >

                        public int <xsl:value-of select="name" />Index = 0;
                        public String[] <xsl:value-of select="name" /> = {
<!--                                        <xsl:for-each select="children" >
                                        <xsl:value-of select="value" />,
                                        <xsl:text>&#10;</xsl:text>
                                        </xsl:for-each>                                        -->
                        };

                            </xsl:if>

                            <xsl:variable name="numericChildren" select="(children and not(children[not(type = 'number')])) or (not(children) and ancestor::layouts//actions[type/value = 'PushNumber' or type/value = 'SceneVariablePushNumber']/parameters[1] = current()/name)"/>
                            <xsl:if test="$numericChildren and not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray') or contains(name, 'highScoresNameArray'))">
                        public int <xsl:value-of select="name"/>Index = 0;
                        public <xsl:choose><xsl:when test="children[contains(value,'.')]">double</xsl:when><xsl:otherwise>int</xsl:otherwise></xsl:choose>[] <xsl:value-of select="name"/> = {<xsl:for-each select="children"><xsl:value-of select="value"/>,</xsl:for-each>};
                            </xsl:if>
                            <xsl:variable name="matrix" select="(children and not(children[type!='array'])) or (not(children) and ancestor::layouts[1]//actions[type/value='ArrayTools::AppendAll' and parameters[3]=current()/name and parameters[2]=ancestor::layouts[1]/variables[children/type='array']/name])"/>
                            <xsl:if test="$matrix and not(contains(name,'IntArray') or contains(name,'LongArray') or contains(name,'BoolArray') or contains(name,'highScoresNameArray'))">
                        public int <xsl:value-of select="name"/>Index = 0;
                        public String[][] <xsl:value-of select="name"/> = {<xsl:for-each select="children">{<xsl:for-each select="children">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(value,'&#10;&#13;','  ')"/></xsl:call-template>",</xsl:for-each>},<xsl:text>&#10;</xsl:text></xsl:for-each>};
                            </xsl:if>
                            <xsl:variable name="coordinateArray" select="children and not(children[type!='structure' or count(children)!=2 or not(children[name='X' and number(value)=number(value)]) or not(children[name='Y' and number(value)=number(value)])])"/>
                            <xsl:if test="$coordinateArray and not(contains(name,'IntArray') or contains(name,'LongArray') or contains(name,'BoolArray') or contains(name,'highScoresNameArray'))">
                        public int <xsl:value-of select="name"/>Index = 0;
                        public GDSceneGlobals.VariablePoint[] <xsl:value-of select="name"/> = {
                                <xsl:for-each select="children">
                            new GDSceneGlobals.VariablePoint(<xsl:value-of select="number(children[name='X']/value)"/>, <xsl:value-of select="number(children[name='Y']/value)"/>),
                                </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="not($matrix) and not($numericChildren) and not($coordinateArray) and not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray') or contains(name, 'highScoresNameArray'))" >
                                
                                <xsl:if test="contains(name, 'Size2') or contains(name, 'Size3')" >
                                    //TWB - Hack skipping strings that should be defined already.
                                </xsl:if>
                                <xsl:if test="not(contains(name, 'Size2') or contains(name, 'Size3'))" >
                                <xsl:for-each select="children" >
                                    <!-- The arrays share constant fields within the generated globals class.
                                         Keep every array entry, including repeated values. -->
                                    <xsl:variable name="constantName" select="translate(value,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
                                    <xsl:variable name="earlierEntries" select="preceding-sibling::children | ../preceding-sibling::variables[type='array' and not(contains(name,'Size2') or contains(name,'Size3') or contains(name,'IntArray') or contains(name,'LongArray') or contains(name,'BoolArray') or contains(name,'highScoresNameArray'))]/children"/>
                                    <!-- The scene's structure key constants are declared before these array entries. -->
                                    <xsl:variable name="structureKey" select="ancestor::layouts and /game//children/name=current()/value and not(/game/layouts/variables/name=$constantName or /game/variables/name=$constantName)"/>
                                    <xsl:if test="not($structureKey) and not($earlierEntries[translate(value,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ') = $constantName]) and not(translate(value,'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_','')) and not(contains('0123456789',substring(value,1,1)))" >
                                        <xsl:if test="string-length(value) > 0" >
                        public final String <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate(translate(translate(value, '.', '_'), ':', '_'), '\', '_')" /></xsl:with-param></xsl:call-template> = "<xsl:value-of select="value" />";
                                        </xsl:if>
                                    </xsl:if>
                                </xsl:for-each>
                                </xsl:if>

                        public int <xsl:value-of select="name" />Index = 0;
                        public String[] <xsl:value-of select="name" /> = {
                                        <xsl:for-each select="children" >
                                            <xsl:if test="string-length(value) > 0">"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="value"/></xsl:call-template>",</xsl:if>
                                            <xsl:if test="string-length(value) = 0" >stringUtil.EMPTY_STRING,</xsl:if>
                                        <xsl:text>&#10;</xsl:text>
                                        </xsl:for-each>                                        
                        };

<!--                                
                        public String[] <xsl:value-of select="name" /> = {
                            <xsl:for-each select="children" >
                            "<xsl:value-of select="value" />",
                            </xsl:for-each>
                        };
-->

                            </xsl:if>
                            </xsl:if>

                        </xsl:for-each>
    </xsl:template>

    <xsl:template name="resetVariables" >
        //resetVariables
        public void reset() {
                        <xsl:for-each select="variables" >
                            <xsl:variable name="name" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
                            //resetVariables - //variable - //<xsl:value-of select="type" /> - name=<xsl:value-of select="name" /> - value=<xsl:value-of select="value" />

                            <xsl:if test="type = 'structure'" >
                        //this.<xsl:value-of select="name" /> = new GDStructure<xsl:value-of select="name" />();
                            </xsl:if>
                            <xsl:if test="type = 'string'" >
                                <xsl:if test="value = '' or number(value) != value or contains(name, 'String')" >
                        this.<xsl:value-of select="name" /> = <xsl:if test="value = ''" >stringUtil.EMPTY_STRING</xsl:if><xsl:if test="value != ''" >"<xsl:value-of select="value" />"</xsl:if>;
                                </xsl:if>
                                <xsl:if test="not(value = '' or number(value) != value or contains(name, 'String'))" ><xsl:call-template name="javaVariableNumber"/></xsl:if>
                            </xsl:if>
                            <xsl:if test="type = 'boolean'" >
                        this.<xsl:value-of select="name" /> = <xsl:value-of select="value" />;
                            </xsl:if>
                            <xsl:if test="type = 'number' and not(contains(name, 'scale'))"><xsl:call-template name="javaVariableNumber"/></xsl:if>
                        <xsl:if test="type = 'array'" >
                        //array
                            <xsl:if test="contains(name, 'BoolArray')" >
                        this.<xsl:value-of select="name" /> = new boolean[] {
                            <xsl:for-each select="children" >
                            "<xsl:value-of select="value" />",
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="contains(name, 'IntArray')" >
                        this.<xsl:value-of select="name" /> = new int[] {
                            <xsl:for-each select="children" >
                                <xsl:if test="contains(value, ';')" >
                            basicColorUtil.getARGB(255, <xsl:value-of select="translate(translate(value, '\&quot;', ''), ';', ',')" />),
                                </xsl:if>
                                <xsl:if test="not(contains(value, ';'))" >
                            <xsl:value-of select="value" />,
                                </xsl:if>
                            </xsl:for-each>
                        };
                            </xsl:if>
                            <xsl:if test="contains(name, 'LongArray')" >
                        this.<xsl:value-of select="name" /> = new long[] {
                            <xsl:for-each select="children" >
                            <xsl:value-of select="value" />,
                            </xsl:for-each>
                        };
                            </xsl:if>
<!--                            <xsl:if test="not(contains(name, 'IntArray') or contains(name, 'LongArray') or contains(name, 'BoolArray'))" >
                                <xsl:for-each select="children" >
                        this.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="value" /></xsl:with-param></xsl:call-template> = "<xsl:value-of select="value" />";
                                </xsl:for-each>
                        
                        this.<xsl:value-of select="name" /> = new String[] {
                                        <xsl:for-each select="children" ><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="value" /></xsl:with-param></xsl:call-template>,
                                        <xsl:text>&#10;</xsl:text>
                                        </xsl:for-each>                                        
                        };-->

<!--            
                        this.<xsl:value-of select="name" /> = new String[] {
                            <xsl:for-each select="children" >
                        "<xsl:value-of select="value" />",
                            </xsl:for-each>
                    };
-->
<!--                            </xsl:if>-->
                            </xsl:if>

                        </xsl:for-each>
        }
    </xsl:template>

    <xsl:template name="whole-word">
        <xsl:param name="text"/>
        <xsl:param name="word"/>
        <xsl:variable name="normalized-text" select="concat(' ', normalize-space($text), ' ')"/>
        <xsl:variable name="padded-word" select="concat(' ', $word, ' ')"/>
        <xsl:if test="contains($normalized-text, $padded-word)" >found</xsl:if>
    </xsl:template>

    <!-- Only the Java identifier changes. The string value keeps the animation name. -->
    <xsl:template name="javaAnimationConstant">
        <xsl:if test="string-length(name) and contains('0123456789', substring(name, 1, 1))">ANIMATION_</xsl:if>
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' -.;!:/(),+&quot;?', '_____________')"/>
        </xsl:call-template>
    </xsl:template>

    <!-- For platforms without reflection, like a browser -->
    <xsl:template name="variablesByName" >
                    <xsl:param name="fields" select="variables"/>
                    <xsl:param name="excludedFields" select="''"/>
                    <xsl:param name="implicitGet" select="''"/>
                    <xsl:param name="implicitSet" select="''"/>
                    <xsl:variable name="scalars" select="$fields[(type = 'number' or type = 'string' or type = 'boolean') and not(contains(name, ' ')) and not(contains($excludedFields, concat(',', name, ',')))]"/>
                    @Override
                    public Object getVariableByName(final String name) {
                        <!-- Return the original scene or game array so indexed reads use the same values as generated actions. -->
                        <xsl:for-each select="variables[(type='array' or type='structure') and (../self::layouts or ../self::game) and not(contains(name, ' '))]">
                        if (name.equals("<xsl:value-of select="name"/>")) { return this.<xsl:value-of select="name"/>; }
                        </xsl:for-each>
                        <xsl:for-each select="$scalars">
                        if(name.equals("<xsl:value-of select="name" />")) { return this.<xsl:value-of select="name" />; }
                        </xsl:for-each>
                        <xsl:value-of select="$implicitGet"/>
                        return GDVariableNameUtil.getInstance().NOT_FOUND;
                    }

                    @Override
                    public boolean setVariableByName(final String name, final Object value) {
                        final GDVariableNameUtil gdVariableNameUtil = GDVariableNameUtil.getInstance();
                        <xsl:for-each select="variables[type='array' and (../self::layouts or ../self::game) and not(contains(name,' ')) and not(contains($excludedFields,concat(',',name,',')))]">
                        if (name.equals("<xsl:value-of select="name"/>")) {
                            if (value == null || value.getClass() != this.<xsl:value-of select="name"/>.getClass()) { return false; }
                            this.<xsl:value-of select="name"/> = gdVariableNameUtil.arrayValue(this.<xsl:value-of select="name"/>, value);
                            return true;
                        }
                        </xsl:for-each>
                        <xsl:for-each select="$scalars">
                        if(name.equals("<xsl:value-of select="name" />")) { this.<xsl:value-of select="name" /> = gdVariableNameUtil.convert(this.<xsl:value-of select="name" />, value); return true; }
                        </xsl:for-each>
                        <xsl:value-of select="$implicitSet"/>
                        return false;
                    }
    </xsl:template>

</xsl:stylesheet>
