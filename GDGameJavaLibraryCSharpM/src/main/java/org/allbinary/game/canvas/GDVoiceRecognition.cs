// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.canvas;

// The host decides whether and how to provide speech recognition. 
public class GDVoiceRecognition
{
    private string statusField = "";
    private string errorField = "";
    private string resultField = "";
    private bool successField = false;
    private bool failedField = false;
    public virtual void listen(string language)
    {
        this.reject("Speech recognition unavailable");
    }

    public void begin(string message)
    {
        this.successField = false;
        this.failedField = false;
        this.errorField = "";
        this.resultField = "";
        this.statusField = message;
    }

    public void reject(string message)
    {
        this.begin(message);
        this.errorField = message;
        this.failedField = true;
    }

    public void recognized(string text)
    {
        this.begin("Recognized");
        this.resultField = text;
        this.successField = true;
    }

    public virtual bool success()
    {
        return this.successField;
    }

    public virtual bool failed()
    {
        return this.failedField;
    }

    public virtual string status()
    {
        return this.statusField;
    }

    public virtual string error()
    {
        return this.errorField;
    }

    public virtual string result()
    {
        return this.resultField;
    }

}

