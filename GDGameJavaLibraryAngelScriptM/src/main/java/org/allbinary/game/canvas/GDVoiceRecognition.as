// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition : JObjectBase
{
    string status_GDVoiceRecognition;
    string error_GDVoiceRecognition;
    string result_GDVoiceRecognition;
    bool success_GDVoiceRecognition;
    bool failed_GDVoiceRecognition;

    // Java field initializers run after the super constructor
    void jfields_GDVoiceRecognition()
    {
    this.status_GDVoiceRecognition = "";
    this.error_GDVoiceRecognition = "";
    this.result_GDVoiceRecognition = "";
    
    
    }

    GDVoiceRecognition@ jinit_GDVoiceRecognition()
    {
        this.jfields_GDVoiceRecognition();
        return this;
    }
    

    void listen(string language)
    {
        this.reject("Speech recognition unavailable");
    }
    

    void begin(string message)
    {
        this.success_GDVoiceRecognition = false;
        this.failed_GDVoiceRecognition = false;
        this.error_GDVoiceRecognition = "";
        this.result_GDVoiceRecognition = "";
        this.status_GDVoiceRecognition = message;
    }
    

    void reject(string message)
    {
        this.begin(message);
        this.error_GDVoiceRecognition = message;
        this.failed_GDVoiceRecognition = true;
    }
    

    void recognized(string text)
    {
        this.begin("Recognized");
        this.result_GDVoiceRecognition = text;
        this.success_GDVoiceRecognition = true;
    }
    

    bool success()
    {
        return this.success_GDVoiceRecognition;
    }
    

    bool failed()
    {
        return this.failed_GDVoiceRecognition;
    }
    

    string status()
    {
        return this.status_GDVoiceRecognition;
    }
    

    string error()
    {
        return this.error_GDVoiceRecognition;
    }
    

    string result()
    {
        return this.result_GDVoiceRecognition;
    }
}

