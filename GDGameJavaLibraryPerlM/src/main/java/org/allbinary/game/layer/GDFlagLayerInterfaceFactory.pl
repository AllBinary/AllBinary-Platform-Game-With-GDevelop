# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify

package org::allbinary::game::layer::GDFlagLayerInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::layer::LayerInterfaceFactoryInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDFlagLayerInterfaceFactory'->new() };
our $NAME = "GDFlagLayerInterfaceFactory";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{index} = 0;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::GDFlagLayerInterfaceFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getNextInstance {
    my ($self, $hashtable, $x, $y, $z) = @_;
        my $gameLayerList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $gameLayerDestroyedList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $behaviorList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $groupInterface = [];
        my $animationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimationFactory'))->getFactoryInstance()];
        my $proceduralAnimationInterfaceFactoryInterfaceArray = [($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimationFactory'))->getFactoryInstance()];
        my $layerInfo = ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON'));
        my $rectangleArrayOfArrays = ($org::allbinary::graphics::RectangleFactory::ARRAY_OF_ARRAYS // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'ARRAY_OF_ARRAYS'));
        my $gameLayerFactory = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDGameLayerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDGameLayerFactory'))->new($gameLayerList, $gameLayerDestroyedList, $groupInterface, $behaviorList, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRotationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::layer::GDRotationBehaviorFactory'))->getInstance(), 0);
        my $gdObject = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDObject'} // java::lang::Object::jload('org::allbinary::game::layout::GDObject'))->new(0, 0, $org::allbinary::game::layer::GDFlagLayerInterfaceFactory::NAME, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $gdObject->set_jsig_String_INT_INT_INT(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $x, $y, $z);
        my $layer = $gameLayerFactory->create(-1, $org::allbinary::game::layer::GDFlagLayerInterfaceFactory::NAME, $gdObject, 0.0, 0.0, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::GDConditionWithGroupActions'} // java::lang::Object::jload('org::allbinary::game::layer::special::GDConditionWithGroupActions'))->new());
        $layer->setAllBinaryGameLayerManager($hashtable->get(($org::allbinary::game::layer::AllBinaryGameLayerManager::ID // java::lang::Object::jstatic('org::allbinary::game::layer::AllBinaryGameLayerManager', 'ID'))));
        return $layer;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::LayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::GDRotationBehaviorFactory ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

