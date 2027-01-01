// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDVoiceRecognition;

import jall;

//The host decides whether and how to provide speech recognition.
class GDVoiceRecognition : JObjectBase
{
    private string status_jfield = "";
    private string error_jfield = "";
    private string result_jfield = "";
    private bool success_jfield;
    private bool failed_jfield;
    

    void listen(string language)
    {
        this.reject("Speech recognition unavailable");
    }
    

    final void begin(string message)
    {
        this.success_jfield = false;
        this.failed_jfield = false;
        this.error_jfield = "";
        this.result_jfield = "";
        this.status_jfield = message;
    }
    

    final void reject(string message)
    {
        this.begin(message);
        this.error_jfield = message;
        this.failed_jfield = true;
    }
    

    final void recognized(string text)
    {
        this.begin("Recognized");
        this.result_jfield = text;
        this.success_jfield = true;
    }
    

    bool success()
    {
        return this.success_jfield;
    }
    

    bool failed()
    {
        return this.failed_jfield;
    }
    

    string status()
    {
        return this.status_jfield;
    }
    

    string error()
    {
        return this.error_jfield;
    }
    

    string result()
    {
        return this.result_jfield;
    }
}

