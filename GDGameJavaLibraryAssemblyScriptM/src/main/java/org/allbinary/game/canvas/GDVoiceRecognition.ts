// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// The host decides whether and how to provide speech recognition. 
@global export class GDVoiceRecognition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDVoiceRecognition";
    }
    status_f: string | null = null;
    error_f: string | null = null;
    result_f: string | null = null;
    success_f: bool = false;
    failed_f: bool = false;

    jfields_GDVoiceRecognition(): void {
    this.status_f = "";
    this.error_f = "";
    this.result_f = "";
    this.success_f = false;
    this.failed_f = false;
    }

    jinit_GDVoiceRecognition_0(): GDVoiceRecognition {
        super.jinit_JObject_0();
        this.jfields_GDVoiceRecognition();
        return this;
    }
    

    listen(language: string | null): void {
        if (JThrowable.pending !== null) return;
        this.reject("Speech recognition unavailable"); if (JThrowable.pending !== null) return;
    }
    

    begin(message: string | null): void {
        if (JThrowable.pending !== null) return;
        this.success_f = false;
        this.failed_f = false;
        this.error_f = "";
        this.result_f = "";
        this.status_f = message;
    }
    

    reject(message: string | null): void {
        if (JThrowable.pending !== null) return;
        this.begin(message); if (JThrowable.pending !== null) return;
        this.error_f = message;
        this.failed_f = true;
    }
    

    recognized(text: string | null): void {
        if (JThrowable.pending !== null) return;
        this.begin("Recognized"); if (JThrowable.pending !== null) return;
        this.result_f = text;
        this.success_f = true;
    }
    

    success(): bool {
        return this.success_f;
    }
    

    failed(): bool {
        return this.failed_f;
    }
    

    status(): string | null {
        return this.status_f;
    }
    

    error(): string | null {
        return this.error_f;
    }
    

    result(): string | null {
        return this.result_f;
    }
}

