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

<!-- File generation template (was build.gradle.original). The text is output as is: &#13; keeps the windows line endings.
     The generator fills the parameters. -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="text" encoding="UTF-8" />

    <xsl:param name="name" />

    <xsl:template match="/"><xsl:text>plugins {&#13;
    id 'com.android.application'&#13;
}&#13;
&#13;
android {&#13;
    compileSdkVersion 37&#13;
    buildToolsVersion = "37.0.0"&#13;
&#13;
    defaultConfig {&#13;
        //needs template&#13;
        applicationId "org.allbinary.game.gd.threed.</xsl:text><xsl:value-of select="$name" /><xsl:text>"&#13;
        minSdkVersion 4&#13;
        targetSdkVersion 37&#13;
        versionCode 2&#13;
        versionName "0.0.2100"&#13;
&#13;
        //testInstrumentationRunner "androidx.test.runner.AndroidJUnitRunner"&#13;
    }&#13;
&#13;
    buildTypes {&#13;
        debug {&#13;
//            optimization {&#13;
//                enable = true&#13;
//            }&#13;
//            shrinkResources true&#13;
            //minifyEnabled true (used before 9.3.0 for R8)&#13;
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'G:/mnt/bc/mydev/work/j2me/games/All_Android.pro'&#13;
        }&#13;
        release {&#13;
//            optimization {&#13;
//                enable = true&#13;
//            }&#13;
//            shrinkResources true&#13;
            //minifyEnabled true (used before 9.3.0 for R8)&#13;
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'G:/mnt/bc/mydev/work/j2me/games/All_Android.pro'&#13;
        }&#13;
    }&#13;
    compileOptions {&#13;
        sourceCompatibility JavaVersion.VERSION_21&#13;
        targetCompatibility JavaVersion.VERSION_21&#13;
    }&#13;
    namespace 'org.allbinary.game.gd.threed.</xsl:text><xsl:value-of select="$name" /><xsl:text>'&#13;
}&#13;
&#13;
dependencies {&#13;
    //implementation "androidx.core:core:1.17.0"&#13;
}

// -PgdMinSdk=21 for a game too large for one dex file (more than 65536 fields or methods). Android has read several since 5.0 (21).
if (providers.gradleProperty('gdMinSdk').isPresent()) {
    android.defaultConfig.minSdkVersion providers.gradleProperty('gdMinSdk').get().toInteger()
}

// GDGenerator -Dgd.scene3d.java=true -Dgd.scene3d.android=true
if (providers.gradleProperty('gdScene3d').isPresent()) {
    def runtime = file('../../../../platform/android/GDGameThreedAndroidJavaLibraryM/src/scene3d')
    def gameRoot = file('../../../..')
    def thirdParty = file(providers.gradleProperty('gdThirdParty').getOrElse('../../../../../working_thirdparty'))
    def selection = new File(gameRoot, 'GDGameOptionalLibrariesJavaLibraryM/pom.xml')
    def selected = selection.isFile() ? selection.getText('UTF-8') : ''
    def recast = selected.contains('&lt;artifactId&gt;GDGameRecast4jJavaLibrary&lt;/artifactId&gt;')
    def jolt = selected.contains('&lt;artifactId&gt;GDGameJoltJavaLibrary&lt;/artifactId&gt;')
    android.defaultConfig.minSdkVersion 24
    if (providers.gradleProperty('gdSceneVerification').isPresent()) {
        android.defaultConfig.applicationId = 'org.allbinary.gdcheck.threed'
    }
    android.sourceSets.main {
        manifest.srcFile new File(runtime, 'AndroidManifest.xml')
        java.srcDirs = [new File(runtime, 'java'), 'src/scene3d/java']
        if (recast) {
            java.srcDir new File(gameRoot, 'GDGameRecast4jJavaLibraryM/src/main/java')
            java.srcDir new File(thirdParty, 'physics/recast4j/recast/src/main/java')
            java.srcDir new File(thirdParty, 'physics/recast4j/detour/src/main/java')
        }
        if (jolt) {
            java.srcDir new File(gameRoot, 'GDGameJoltJavaLibraryM/src/main/java')
            java.srcDir new File(thirdParty, 'physics/jolt-java/src/main/java')
            java.exclude '**/GDJoltSceneBodies.java'
        }
        assets.srcDirs = ['src/scene3d/assets']
        res.srcDirs = []
        resources.srcDirs = []
    }
    def shared = file('../../../../platform/j2se/GDGameScene3DJOGLJavaLibraryM/src/main/java/org/allbinary/game/scene3d')
    def core = tasks.register('compileSceneCore', JavaCompile) {
        source new File(shared, 'GDSceneCar3D.java'), new File(shared, 'GDSceneTerrainData.java'),
                new File(shared, 'GDSceneTerrainBrush.java'), new File(shared, 'GDSceneBody.java'), new File(shared, 'GDSceneSphereMotion.java'),
                new File(shared, 'GDSceneTweenTracks.java'), new File(shared, 'GDSceneGridPath.java'),
                new File(shared, 'GDSceneHeightQuery.java'), new File(shared, 'GDSceneTerrainAvailable.java'),
                new File(shared, 'GDSceneStorage.java'), new File(shared, 'GDSceneMeshQuery.java'),
                new File(shared, 'GDSceneSelectionRestore.java'),
                new File(shared, 'GDSceneSelection.java'), new File(shared, 'GDSceneRecords.java'),
                new File(shared, 'GDSceneLights.java'), new File(shared, 'GDSceneScatter.java'),
                new File(shared, 'GDSceneWaveSurface.java'), new File(shared, 'GDSceneDynamics.java'),
                new File(shared, 'GDSceneEventState.java'), new File(shared, 'GDScenePromptState.java'),
                new File(shared, 'GDSceneBombs.java'), new File(shared, 'GDScenePlacements.java'),
                new File(shared, 'GDSceneBallistics.java'), new File(shared, 'GDSceneTurret.java'),
                new File(shared, 'GDSceneHeightFields.java'), new File(shared, 'GDScenePlatformMotion.java'),
                new File(shared, 'GDSceneCharacterMotion.java'), new File(shared, 'GDSceneGlyphs.java')
        classpath = files()
        options.release = 8
        destinationDirectory = layout.buildDirectory.dir('scene3d/core')
    }
    def library = tasks.register('sceneCoreJar', Jar) {
        from core
        archiveFileName = 'scene3d-core.jar'
        destinationDirectory = layout.buildDirectory.dir('scene3d/libs')
    }
    dependencies { implementation files(library) }
}
</xsl:text></xsl:template>

</xsl:stylesheet>
