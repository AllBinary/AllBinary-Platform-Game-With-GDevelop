# Generated Code Do Not Modify

# Creation bindings for an object-list parameter, including when the live list is empty. 
package org::allbinary::game::canvas::GDExtensionObjectList;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{layout} = 0 unless exists $self->{layout};
    $self->{name} = undef unless exists $self->{name};
    $self->{objects} = undef unless exists $self->{objects};
    $self->{layers} = undef unless exists $self->{layers};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{scale} = 0.0 unless exists $self->{scale};
    $self->{instances} = undef unless exists $self->{instances};
    $self->{sequence} = 0 unless exists $self->{sequence};
}


sub new {
    my ($class, $layout, $name, $objects, $layers, $instances, $width, $height, $scale) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{layout} = $layout;
        $self->{name} = $name;
        $self->{objects} = $objects;
        $self->{layers} = $layers;
        $self->{instances} = $instances;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{scale} = $scale;
        $self->{sequence} = $instances->size();
    return $self;
}


# throws Exception
sub createGrid {
    my ($self, $state, $rows, $columns, $x, $y, $rowSpacing, $columnSpacing, $batch, $layer, $depth) = @_;
        my $stepX = $self->{width} + $columnSpacing;
        my $stepY = $self->{height} + $rowSpacing;
        my $creation = 0;
        for (my $row = 0; $row < $rows; $row++) {
            for (my $column = 0; $column < $columns; $column++) {
                my $item = $self->create($state, java::lang::Object::jd2i(($x + $column * $stepX)), java::lang::Object::jd2i(($y + $row * $stepY)), $layer);
                $state->{variables}->set($item->{gdObject}, "RowID", (((($row + 1) & 4294967295) ^ 2147483648) - 2147483648));
                $state->{variables}->set($item->{gdObject}, "ColumnID", (((($column + 1) & 4294967295) ^ 2147483648) - 2147483648));
                $state->{variables}->set(do { my $jc = $item->{gdObject}; $jc }, "CreationID", (++$creation > 2147483647 ? ($creation = -2147483648) : $creation));
                $state->{variables}->set($item->{gdObject}, "BatchID", $batch);
                if ($depth != 0) {
                    $item->{gdObject}->{zOrder} = (((($item->{gdObject}->{placementDepthBase} + $depth) & 4294967295) ^ 2147483648) - 2147483648);
                    $item->moveDXYZ(0, 0, (((((0 + $item->{gdObject}->{zOrder}) - $item->getZP()) & 4294967295) ^ 2147483648) - 2147483648));
                    $state->updateDepth($item);
                }
            }
        }
}


# throws Exception
sub fill {
    my ($self, $state, $target, $rowSpacing, $columnSpacing, $layer, $depth) = @_;
        my $stepX = $self->{width} + $columnSpacing;
        my $stepY = $self->{height} + $rowSpacing;
        if ($stepX <= 0.0 || $stepY <= 0.0) {
            return;
        }
        my $columns = java::lang::Object::jd2i(POSIX::floor(do { my $jl = $target->{width}; my $jr = $stepX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        my $rows = java::lang::Object::jd2i(POSIX::floor(do { my $jl = $target->{height}; my $jr = $stepY; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        for (my $row = 0; $row < $rows; $row++) {
            for (my $column = 0; $column < $columns; $column++) {
                my $item = $self->create($state, (((($target->X() + java::lang::Object::jd2i(($column * $stepX))) & 4294967295) ^ 2147483648) - 2147483648), (((($target->Y() + java::lang::Object::jd2i(($row * $stepY))) & 4294967295) ^ 2147483648) - 2147483648), $layer);
                $item->{gdObject}->{zOrder} = (((($item->{gdObject}->{placementDepthBase} + $depth) & 4294967295) ^ 2147483648) - 2147483648);
                $item->moveDXYZ(0, 0, (((((0 + $item->{gdObject}->{zOrder}) - $item->getZP()) & 4294967295) ^ 2147483648) - 2147483648));
                $state->updateDepth($item);
            }
        }
}


# throws Exception
sub create {
    my ($self, $state, $x, $y, $layer) = @_;
        return $self->createSized($state, $x, $y, $layer, $self->{width}, $self->{height}, ($org::allbinary::game::layout::GDObject::NO_SHARED_FRAME // java::lang::Object::jstatic('org::allbinary::game::layout::GDObject', 'NO_SHARED_FRAME')));
}


# throws Exception
sub createSized {
    my ($self, $state, $x, $y, $layer, $width, $height, $frame) = @_;
        my $anyType = $self->{objects}->get($width, $height, $self->{name});
        $anyType->{sharedFrame} = $frame;
        $anyType->set_jsig_String_INT_INT_INT("", $x, $y, $state->creationDepth($layer));
        $anyType->{gdLayerName} = $layer;
        $anyType->{placementDepthBase} = $state->layerDepthOffset($layer);
        my $instance = $self->{layers}->create(do { my $jc = $self->{layout}; $jc }, (do { my $jc = $self->{name}; $jc } // 'null') . "_extension_" . ($self->{sequence}++ + 0 * ($self->{sequence} > 2147483647 && ($self->{sequence} = -2147483648))), $anyType, $self->{scale}, $self->{scale}, ($org::allbinary::game::layer::special::GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS // java::lang::Object::jstatic('org::allbinary::game::layer::special::GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS')));
        $instance->setAllBinaryGameLayerManager($state->{layerManager});
        $instance->updateGDObject(0);
        $self->{instances}->add($instance);
        $state->{layerManager}->insert($instance);
        return $instance;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDGameLayerFactory ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDObjectFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

