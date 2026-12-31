(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio.music*)

(*jclass MusicService extends BaseMusicService*)
TYPE
  MusicService* = POINTER TO MusicServiceDesc;
  MusicServiceDesc* = RECORD (BaseMusicServiceDesc)
  END;
VAR
  MusicService9090sinit: BOOLEAN;
PROCEDURE MusicService9090clinit*();
BEGIN
    IF MusicService9090sinit THEN RETURN END;
    MusicService9090sinit := TRUE;
    BaseMusicService9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END MusicService9090clinit;
PROCEDURE MusicService9090initFields*(this: MusicService);
BEGIN
END MusicService9090initFields;
PROCEDURE MusicService9090init9009090p*(this: MusicService);
BEGIN
    BaseMusicService9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    MusicService9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END MusicService9090init9009090p;
PROCEDURE MusicService9090new9009090p*(): Object;
  VAR this: MusicService;
BEGIN
    MusicService9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    MusicService9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END MusicService9090new9009090p;

