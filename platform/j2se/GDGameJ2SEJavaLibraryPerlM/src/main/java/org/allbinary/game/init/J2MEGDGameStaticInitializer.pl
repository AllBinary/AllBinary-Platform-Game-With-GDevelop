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

package org::allbinary::game::init::J2MEGDGameStaticInitializer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::init::GDGameStaticInitializer';



sub new {
    my ($class, $resourceInitializationArray, $portion) = @_;
    my $self = $class->SUPER::new($resourceInitializationArray, $portion);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub initFeatureResources {
    my ($self) = @_;
    return $self->SUPER::initFeatureResources(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initFeatureResources');
        ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->add('org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory'->new(($org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS // java::lang::Object::jstatic('org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory', 'DEFAULT_IMAGE_ANIMATIONS'))));
}

use java::lang::Object ();
use org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::resource::ResourceInitialization ();
use org::allbinary::game::init::GDGameStaticInitializer ();

1;

