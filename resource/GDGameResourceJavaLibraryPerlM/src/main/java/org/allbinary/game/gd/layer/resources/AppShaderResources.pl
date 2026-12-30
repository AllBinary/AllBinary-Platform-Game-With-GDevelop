# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::gd::layer::resources::AppShaderResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::layer::resources::AppShaderResources'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER} = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    $self->{LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER} = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    $self->{VERTEX_ARRAY} = [$self->{LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER}];
    $self->{FRAGMENT_ARRAY} = [$self->{LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER}];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::layer::resources::AppShaderResources::instance;
}


sub getVertexShader {
    my ($self, $shaderIndex) = @_;
        return $self->{VERTEX_ARRAY}->[$shaderIndex];
}


sub getFragmentShader {
    my ($self, $shaderIndex) = @_;
        return $self->{FRAGMENT_ARRAY}->[$shaderIndex];
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

