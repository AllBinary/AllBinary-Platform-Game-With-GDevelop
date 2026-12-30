# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDIde;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{major} = 0 unless exists $self->{major};
    $self->{minor} = 0 unless exists $self->{minor};
    $self->{build} = 0 unless exists $self->{build};
    $self->{revision} = 0 unless exists $self->{revision};
    $self->{author} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{packageName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{orientation} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{folderProject} = 0 unless exists $self->{folderProject};
    $self->{latestCompilationDirectory} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{platformSpecificAssets} = ($org::json::JSONObject::NULL_JSONOBJECT // java::lang::Object::jstatic('org::json::JSONObject', 'NULL_JSONOBJECT'));
    $self->{loadingScreen} = ($org::json::JSONObject::NULL_JSONOBJECT // java::lang::Object::jstatic('org::json::JSONObject', 'NULL_JSONOBJECT'));
    $self->{extensionProperties} = ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY'));
    $self->{currentPlatformName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{platforms} = ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY'));
    $self->{objectsGroups} = ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY'));
    $self->{externalEvents} = ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY'));
    $self->{eventsFunctionsExtensions} = ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY'));
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws JSONException
sub load {
    my ($self, $gameAsConfiguration) = @_;
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $versionJSONObject = $gameAsConfiguration->getJSONObject($gdProjectStrings->{GD_VERSION});
        $self->{major} = $versionJSONObject->getInt($gdProjectStrings->{MAJOR});
        $self->{minor} = $versionJSONObject->getInt($gdProjectStrings->{MINOR});
        $self->{build} = $versionJSONObject->getInt($gdProjectStrings->{BUILD});
        $self->{revision} = $versionJSONObject->getInt($gdProjectStrings->{REVISION});
        my $propertiesJSONObject = $gameAsConfiguration->getJSONObject($gdProjectStrings->{PROPERTIES});
        $self->{author} = $propertiesJSONObject->getString($gdProjectStrings->{AUTHOR});
        $self->{packageName} = $propertiesJSONObject->getString($gdProjectStrings->{PACKAGE_NAME});
        $self->{orientation} = $propertiesJSONObject->getString($gdProjectStrings->{ORIENTATION});
        $self->{folderProject} = $propertiesJSONObject->getBoolean($gdProjectStrings->{FOLDER_PROJECT});
        $self->{latestCompilationDirectory} = $propertiesJSONObject->getString($gdProjectStrings->{LATEST_COMPILATION_DIRECTORY});
        $self->{platformSpecificAssets} = $propertiesJSONObject->getJSONObject($gdProjectStrings->{PLATFORM_SPECIFIC_ASSETS});
        $self->{loadingScreen} = $propertiesJSONObject->getJSONObject($gdProjectStrings->{LOADING_SCREEN});
        $self->{extensionProperties} = ($propertiesJSONObject->has($gdProjectStrings->{EXTENSION_PROPERTIES}) ? $propertiesJSONObject->getJSONArray($gdProjectStrings->{EXTENSION_PROPERTIES}) : ($org::json::JSONArray::NULL_JSONARRAY // java::lang::Object::jstatic('org::json::JSONArray', 'NULL_JSONARRAY')));
        $self->{currentPlatformName} = $propertiesJSONObject->getString($gdProjectStrings->{CURRENT_PLATFORM});
        $self->{platforms} = $propertiesJSONObject->getJSONArray($gdProjectStrings->{PLATFORMS});
        $self->{objectsGroups} = $gameAsConfiguration->getJSONArray($gdProjectStrings->{OBJECT_GROUPS});
        $self->{externalEvents} = $gameAsConfiguration->getJSONArray($gdProjectStrings->{EXTERNAL_EVENTS});
        $self->{eventsFunctionsExtensions} = $gameAsConfiguration->getJSONArray($gdProjectStrings->{EVENTS_FUNCTIONS_EXTENSIONS});
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::json::JSONArray ();
# lazy: use org::json::JSONException ();
use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

