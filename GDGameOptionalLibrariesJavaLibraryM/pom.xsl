<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2026 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<!-- Template of the pom.xml in this folder. GDToOptionalLibrariesPomGenerator gives it the libraries that the game uses. -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="text" encoding="UTF-8" />

    <xsl:template match="/template"><xsl:text><![CDATA[<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/maven-v4_0_0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <!-- Generated from pom.xsl by GDToOptionalLibrariesPomGenerator: the libraries that only some games use. Do not edit.
         This jar is empty, it only brings its dependencies. It is not a pom artifact since the applications unpack all of their dependencies. -->

    <parent>
        <groupId>org.allbinary.game.gd</groupId>
        <artifactId>GDGameParent</artifactId>
        <!-- Game Version Start -->
        <version>1.0.0-SNAPSHOT</version>
        <!-- Game Version End -->
    </parent>

    <artifactId>GDGameOptionalLibrariesJavaLibrary</artifactId>
    <packaging>jar</packaging>

    <name>GDGameOptionalLibrariesJavaLibrary</name>
    <url>http://www.allbinary.com</url>

    <dependencies>
]]></xsl:text><xsl:for-each select="library" ><xsl:text><![CDATA[        <dependency>
            <groupId>]]></xsl:text><xsl:value-of select="@groupId" /><xsl:text><![CDATA[</groupId>
            <artifactId>]]></xsl:text><xsl:value-of select="@artifactId" /><xsl:text><![CDATA[</artifactId>
            <version>]]></xsl:text><xsl:value-of select="@version" /><xsl:text><![CDATA[</version>
        </dependency>
]]></xsl:text></xsl:for-each><xsl:text><![CDATA[    </dependencies>

</project>
]]></xsl:text></xsl:template>

</xsl:stylesheet>
