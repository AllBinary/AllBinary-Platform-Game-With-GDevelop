# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDProject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{LOAD} = "load";
    $self->{OBJECTS} = "GDObjects: ";
    $self->{VARIABLES} = "GDVariables: ";
    $self->{LAYOUTS} = "GDLayouts: ";
    $self->{EXTERNAL_LAYOUT} = "GDExternalLayouts: ";
    $self->{gdIde} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDIde'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDIde'))->new();
    $self->{packageName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{version} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{gameResolutionSize} = ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON'));
    $self->{maxFPS} = 0 unless exists $self->{maxFPS};
    $self->{minFPS} = 0 unless exists $self->{minFPS};
    $self->{verticalSyncActivatedByDefault} = 0 unless exists $self->{verticalSyncActivatedByDefault};
    $self->{scaleMode} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{adaptGameResolutionAtRuntime} = 0 unless exists $self->{adaptGameResolutionAtRuntime};
    $self->{sizeOnStartupMode} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{projectUuid} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{resourcesManager} = ($org::allbinary::gdevelop::json::GDResourcesManager::NULL_GDRESOURCEMANAGER // java::lang::Object::jstatic('org::allbinary::gdevelop::json::GDResourcesManager', 'NULL_GDRESOURCEMANAGER'));
    $self->{objectList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{variableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{layoutList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{externalLayoutList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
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
        $self->{gdIde}->load($gameAsConfiguration);
        my $properties = $gameAsConfiguration->getJSONObject($gdProjectStrings->{PROPERTIES});
        $self->{packageName} = $properties->getString($gdProjectStrings->{PACKAGE_NAME});
        $self->{name} = $properties->getString($gdProjectStrings->{NAME});
        $self->{version} = $properties->getString($gdProjectStrings->{VERSION});
        my $width = $properties->getInt($gdProjectStrings->{WINDOW_WIDTH});
        my $height = $properties->getInt($gdProjectStrings->{WINDOW_HEIGHT});
        $self->{gameResolutionSize} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, $width, $height);
        $self->{maxFPS} = $properties->getInt($gdProjectStrings->{MAX_FPS});
        $self->{minFPS} = $properties->getInt($gdProjectStrings->{MIN_FPS});
        $self->{verticalSyncActivatedByDefault} = $properties->getBoolean($gdProjectStrings->{VERTICAL_SYNC});
        $self->{scaleMode} = $properties->getString($gdProjectStrings->{SCALE_MODE});
        $self->{adaptGameResolutionAtRuntime} = $properties->has($gdProjectStrings->{ADAPT_GAME_RESOLUTION_AT_RUNTIME}) && $properties->getBoolean($gdProjectStrings->{ADAPT_GAME_RESOLUTION_AT_RUNTIME});
        $self->{sizeOnStartupMode} = $properties->getString($gdProjectStrings->{SIZE_ON_STARTUP_MODE});
        $self->{projectUuid} = ($properties->has($gdProjectStrings->{PROJECT_UUID}) ? $properties->getString($gdProjectStrings->{PROJECT_UUID}) : ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        my $resourceJSONObject = $gameAsConfiguration->getJSONObject($gdProjectStrings->{RESOURCES});
        $self->{resourcesManager} = 'org::allbinary::gdevelop::json::GDResourcesManager'->new($resourceJSONObject);
        my $objectFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDObjectFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDObjectFactory'))->getInstance();
        my $objectJSONArray = $gameAsConfiguration->getJSONArray($gdProjectStrings->{OBJECTS});
        my $size = java::lang::Object::jstring_call($objectJSONArray, 'length');
        my $objectJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $objectJSONObject = $objectJSONArray->getJSONObject($index);
            $self->{objectList}->add($objectFactory->create($objectJSONObject));
        }
        $self->{logUtil}->putF(($self->{OBJECTS} // 'null') . $self->{objectList}->size(), $self, $self->{LOAD});
        my $variableJSONArray = $gameAsConfiguration->getJSONArray($gdProjectStrings->{VARIABLES});
        $size = java::lang::Object::jstring_call($variableJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{variableList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDVariable'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDVariable'))->new($variableJSONArray->getJSONObject($index)));
        }
        $self->{logUtil}->putF(($self->{VARIABLES} // 'null') . $self->{variableList}->size(), $self, $self->{LOAD});
        my $layoutsJSONArray = $gameAsConfiguration->getJSONArray($gdProjectStrings->{LAYOUTS});
        $size = java::lang::Object::jstring_call($layoutsJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $objectJSONObject = $layoutsJSONArray->getJSONObject($index);
            $self->{layoutList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDLayout'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDLayout'))->new($objectJSONObject));
        }
        $self->{logUtil}->putF(($self->{LAYOUTS} // 'null') . $self->{layoutList}->size(), $self, $self->{LOAD});
        my $externalLayoutsJSONArray = $gameAsConfiguration->getJSONArray($gdProjectStrings->{EXTERNAL_LAYOUTS});
        $size = java::lang::Object::jstring_call($externalLayoutsJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $objectJSONObject = $externalLayoutsJSONArray->getJSONObject($index);
            $self->{externalLayoutList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDExternalLayout'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDExternalLayout'))->new($objectJSONObject));
        }
        $self->{logUtil}->putF(($self->{EXTERNAL_LAYOUT} // 'null') . $self->{externalLayoutList}->size(), $self, $self->{LOAD});
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONException ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDIde ();
use org::allbinary::gdevelop::json::GDResourcesManager ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDObjectFactory ();
# lazy: use org::allbinary::gdevelop::json::GDVariable ();
# lazy: use org::allbinary::gdevelop::json::GDLayout ();
# lazy: use org::allbinary::gdevelop::json::GDExternalLayout ();

1;

