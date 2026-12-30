# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

package org::allbinary::logic::io::file::FileSystem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub PathExists {
    my ($class, $path) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->isDirectoryOrFile($path);
}


sub LoadStringFromFileSync {
    my ($class, $path) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF($path, $commonStrings, $commonStrings->{PROCESS});
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->readAsString($path);
}


sub DirectoryName {
    my ($class, $currentDirPath) = @_;
        my $name = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->removeNameFromPath($currentDirPath);
        return $name;
}


sub ReadDirectory {
    my ($class, $currentDirPath, $fileList) = @_;
        my $PAGE_SIZE = 15;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $path = 'org::allbinary::logic::io::file::FileSystem'->FixPath($currentDirPath);
        my $realFilePathAsStringArray = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->getFilesAsStringArrayForPath($path);
        if (!defined($realFilePathAsStringArray)) {
            return [(undef) x ($PAGE_SIZE)];
        }
        my $totalPages = (((((((((int(scalar(@{$realFilePathAsStringArray}) / $PAGE_SIZE)) & 4294967295) ^ 2147483648) - 2147483648)) + 1) & 4294967295) ^ 2147483648) - 2147483648);
        $fileList = [(undef) x ((((($totalPages * $PAGE_SIZE) & 4294967295) ^ 2147483648) - 2147483648))];
        my $size = scalar(@{$realFilePathAsStringArray});
        $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("FileSystem::ReadDirectory - total files: ")->appendint($size)), $currentDirPath, $commonStrings->{PROCESS});
        my $remainingPageSize = ((((scalar(@{$fileList}) - scalar(@{$realFilePathAsStringArray})) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $index = $size; $index < $remainingPageSize; $index++) {
            $fileList->[$index] = $stringUtil->{EMPTY_STRING};
        }
        for (my $index = 0; $index < $size; $index++) {
            $fileList->[$index] = $realFilePathAsStringArray->[$index];
        }
        return $fileList;
}


sub FixPath {
    my ($class, $path) = @_;
        if ((substr($path, -length(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})) eq ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})) {
            return ($path // 'null') . ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR};
        }
        return $path;
}


sub DesktopPath {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDScreenshot'} // java::lang::Object::jload('org::allbinary::game::layout::GDScreenshot'))->getInstance()->desktopPath();
}


sub UserHomePath {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::SystemProperties'} // java::lang::Object::jload('org::allbinary::logic::system::os::SystemProperties'))->getInstance()->getUserHomePath();
}


sub PathDelimiter {
    my ($class) = @_;
        my $SEPARATOR = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR};
        return $SEPARATOR;
}


sub ExtensionName {
    my ($class, $fullPath) = @_;
        my $pathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
        my $name = $pathData->getNameFromPath($fullPath);
        if ((index($name, $pathData->{EXTENSION_SEP}) == 0)) {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        } else {
            return $pathData->getExtensionWithDot($name);
        }
}


sub main {
    my ($class, $args) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layout::GDScreenshot ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::os::SystemProperties ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::io::file::AbFileSystem ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();

1;

