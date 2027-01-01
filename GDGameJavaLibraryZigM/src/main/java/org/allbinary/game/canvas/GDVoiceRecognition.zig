// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// The host decides whether and how to provide speech recognition. 
pub const GDVoiceRecognition = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDVoiceRecognition";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    status_Field: ?*String = null,
    error_Field: ?*String = null,
    result_Field: ?*String = null,
    success_Field: bool = false,
    failed_Field: bool = false,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.status_Field, String.literal(""));
        JavaRc.store(&this.error_Field, String.literal(""));
        JavaRc.store(&this.result_Field, String.literal(""));
        
        
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn listen(self: *Self, language: ?*String) void {
        _ = language;
        _ = self.reject(String.literal("Speech recognition unavailable"));
    }
    

    pub fn begin(self: *Self, message: ?*String) void {
        self.success_Field = false;
        self.failed_Field = false;
        JavaRc.store(&self.error_Field, String.literal(""));
        JavaRc.store(&self.result_Field, String.literal(""));
        JavaRc.store(&self.status_Field, message);
    }
    

    pub fn reject(self: *Self, message: ?*String) void {
        _ = (Inheritance.jx(self.begin(message)) orelse return);
        JavaRc.store(&self.error_Field, message);
        self.failed_Field = true;
    }
    

    pub fn recognized(self: *Self, text: ?*String) void {
        _ = (Inheritance.jx(self.begin(String.literal("Recognized"))) orelse return);
        JavaRc.store(&self.result_Field, text);
        self.success_Field = true;
    }
    

    pub fn success(self: *Self) bool {
        return self.success_Field;
    }
    

    pub fn failed(self: *Self) bool {
        return self.failed_Field;
    }
    

    pub fn status(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.status_Field));
    }
    

    pub fn @"error"(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.error_Field));
    }
    

    pub fn result(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.result_Field));
    }
};

