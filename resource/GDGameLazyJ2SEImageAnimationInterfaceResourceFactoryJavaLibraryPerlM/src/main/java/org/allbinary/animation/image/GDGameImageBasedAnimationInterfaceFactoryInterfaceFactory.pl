#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';

our $DEFAULT_IMAGE_ANIMATIONS = "Image Animations";


sub new {
    my ($class, $name) = @_;
    my $self = $class->SUPER::new($name, ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self, $level) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->initImageCache(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance(), $level);
}


# throws Exception
sub initImageCache {
    my ($self, $imageCache, $level) = @_;
    return $self->SUPER::initImageCache(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) && __PACKAGE__->can('SUPER::initImageCache');
        if ($self->isInitialized()) {
            return;
        }
        my $portion = 120;
        my $loadingString = (java::lang::Object::jstring($self) // 'null') . " Loading: ";
        my $index = 0;
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->addNormalPortion(do { my $jc = $portion; $jc }, (do { my $jc = $loadingString; $jc } // 'null') . ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $self->addRectangles();
        $progressCanvas->addNormalPortion(do { my $jc = $portion; $jc }, (do { my $jc = $loadingString; $jc } // 'null') . ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $self->SUPER::init($level);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self->SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isLoadingLevel');
        if ($level > 0 && $level < ((((2147483647 - 100) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 1;
        } else {
            return $self->SUPER::isLoadingLevel($level);
        }
}


sub isFeature {
    my ($self) = @_;
    return $self->SUPER::isFeature(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($features->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{IMAGE_GRAPHICS}) && $features->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{IMAGE_TO_ARRAY_GRAPHICS}) && !($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub addRectangles {
    my ($self) = @_;
    return $self->SUPER::addRectangles(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addRectangles');
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::logic::StdUtil ();

1;

