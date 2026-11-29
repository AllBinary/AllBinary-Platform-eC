// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "CommonSeps"
import "BasicArrayListUtil"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "PlayerStateUtil"
import "TimeDelayHelper"
import "PlayerListener"
import "PreLogUtil"
import "Player"
import "CommonLabels"
import "BasicArrayList"
import "NoSound"
import "Sound"
import "StringMaker"
import "AvianUtil"
import "StringUtil"

public class MusicManager : JObject
{
public:
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   BasicArrayListUtil basicArrayListUtil;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   PlayerStateUtil playerStateUtil;
   TimeDelayHelper timeDelayHelper;
   JObject playerListener;
   JString PLAY;
   JString SONG;
   JString NEXT_SONG;
   JString STOPPING;
   JString ENDING;
   JString WAITING_FOR_MEDIA_TO_END;
   JString ALREADY_PLAYING;
   JString ALREADY_ENDED;
   BasicArrayList songList;
   Sound currentSongSound;
   Sound nextSongSound;
   bool reset;
   bool noDuration;
   bool stopped;

   void jfields_MusicManager()
   {
      CommonLabels jtemp1;
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this.playerStateUtil = PlayerStateUtil_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.playerListener = (MusicManager_MusicManagerPlayerListener { }).jinit_MusicManager_MusicManagerPlayerListener_1(this);
    this.PLAY = JR_lit("Play ");
    this.SONG = JR_lit(" for: ");
    jtemp1 = CommonLabels_getInstance();
    this.NEXT_SONG = JR_concat(JR_ofString(jtemp1.NEXT), JR_ofString(JR_lit(" Song: ")));
    this.STOPPING = JR_lit("Stopping Current Song: ");
    this.ENDING = JR_lit("Ending Current Song: ");
    this.WAITING_FOR_MEDIA_TO_END = JR_lit("Waiting for media to end");
    this.ALREADY_PLAYING = JR_lit("Already Playing: ");
    this.ALREADY_ENDED = JR_lit("Last Song already ended: ");
    this.currentSongSound = NoSound_getInstance();
    this.nextSongSound = NoSound_getInstance();
    this.stopped = true;
   }
   MusicManager jinit_MusicManager_2(JClass musicServiceClass, BasicArrayList songList)
   {
      jinit_JObject_0();
      jfields_MusicManager();
      {
        this.songList = songList;
      }
      return this;
   }
   virtual void startNewSong()
   {
        if (this.nextSongSound == NoSound_getInstance()) {
            Sound randomSongSound;
            randomSongSound = ((Sound)(this.basicArrayListUtil.getRandom(this.songList)));
            this.nextSong(randomSongSound, 0, 0);
        }
        this.process();
   }
   virtual void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(this.NEXT_SONG);
        jtemp2 = jtemp3.append(nextSongSound.getResource());
        PreLogUtil_put(jtemp2.toString(), this, this.commonStrings.PROCESS);
        this.nextSongSound = nextSongSound;
        this.reset();
        this.stopped = false;
   }
   virtual void reset()
   {
        this.reset = true;
   }
   virtual void process()
   {
      BasicArrayListUtil jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp31;
      StringMaker jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringUtil jtemp40;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.stopped) {
                JR_pop(&jtry1); return;
            }
            if (this.songList.size() == 0) {
                JR_pop(&jtry1); return;
            }
            if ((this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime) && !this.noDuration) || this.reset) {
                Sound endingCurrentSongSound;
                Sound nextSongSound;
                Sound startingCurrentSongSound;
                int64 duration;
                this.reset = false;
                this.noDuration = false;
                endingCurrentSongSound = this.currentSongSound;
                nextSongSound = this.nextSongSound;
                this.nextSongSound = NoSound_getInstance();
                if (nextSongSound == NoSound_getInstance()) {
                    jtemp5 = BasicArrayListUtil_getInstance();
                    this.currentSongSound = ((Sound)(jtemp5.getRandom(this.songList)));
                } else {
                    this.currentSongSound = nextSongSound;
                }
                startingCurrentSongSound = this.currentSongSound;
                duration = ((int64) this.currentSongSound.getDuration());
                this.timeDelayHelper.delay = ((int) duration);
                if (duration <= 0LL) {
                    JString NO_DURATION_FOR;
                    NO_DURATION_FOR = JR_lit("No Duration for: ");
                    jtemp8 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp7 = jtemp8.append(NO_DURATION_FOR);
                    jtemp6 = jtemp7.append(this.currentSongSound.getResource());
                    PreLogUtil_put(jtemp6.toString(), this, this.commonStrings.PROCESS);
                    
                    ((void (*)(void *, void *))JR_method(this.currentSongSound.getPlayerP(), "addPlayerListener"))(this.currentSongSound.getPlayerP(), this.playerListener);
                    this.noDuration = true;
                }
                if (endingCurrentSongSound != NoSound_getInstance()) {
                    
                    if (endingCurrentSongSound == startingCurrentSongSound && ((int (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "getState"))(endingCurrentSongSound.getPlayerP()) == (Player_jclinit(), Player_STARTED)) {
                        jtemp33 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp32 = jtemp33.append(this.ALREADY_PLAYING);
                        jtemp31 = jtemp32.append(endingCurrentSongSound.getResource());
                        PreLogUtil_put(jtemp31.toString(), this, this.commonStrings.PROCESS);
                        jtemp38 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp37 = jtemp38.append(this.STOPPING);
                        jtemp36 = jtemp37.append(endingCurrentSongSound.getResource());
                        jtemp35 = jtemp36.append(this.SONG);
                        jtemp34 = jtemp35.appendlong(duration);
                        PreLogUtil_put(jtemp34.toString(), this, this.commonStrings.PROCESS);
                        
                        ((void (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "stop"))(endingCurrentSongSound.getPlayerP());
                        this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound);
                    } else {
                        
                        if (((int (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "getState"))(endingCurrentSongSound.getPlayerP()) == (Player_jclinit(), Player_STARTED)) {
                            jtemp29 = (StringMaker { }).jinit_StringMaker_0();
                            jtemp28 = jtemp29.append(this.STOPPING);
                            jtemp27 = jtemp28.append(endingCurrentSongSound.getResource());
                            jtemp26 = jtemp27.append(this.SONG);
                            jtemp25 = jtemp26.appendlong(duration);
                            PreLogUtil_put(jtemp25.toString(), this, this.commonStrings.PROCESS);
                            
                            ((void (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "stop"))(endingCurrentSongSound.getPlayerP());
                            this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound);
                        } else {
                            jtemp21 = (StringMaker { }).jinit_StringMaker_0();
                            jtemp20 = jtemp21.append(this.ALREADY_ENDED);
                            jtemp19 = jtemp20.append(this.PLAY);
                            jtemp18 = jtemp19.append(startingCurrentSongSound.getResource());
                            PreLogUtil_put(jtemp18.toString(), this, this.commonStrings.PROCESS);
                            if (AvianUtil_isAvian()) {
                                
                                ((void (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "stop"))(endingCurrentSongSound.getPlayerP());
                                
                                ((void (*)(void *))JR_method(startingCurrentSongSound.getPlayerP(), "stop"))(startingCurrentSongSound.getPlayerP());
                            }
                            
                            ((void (*)(void *))JR_method(startingCurrentSongSound.getPlayerP(), "start"))(startingCurrentSongSound.getPlayerP());
                        }
                    }
                } else {
                    jtemp14 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp13 = jtemp14.append(this.PLAY);
                    jtemp12 = jtemp13.append(this.currentSongSound.getResource());
                    jtemp11 = jtemp12.append(this.SONG);
                    jtemp10 = jtemp11.appendlong(duration);
                    PreLogUtil_put(jtemp10.toString(), this, this.commonStrings.PROCESS);
                    
                    ((void (*)(void *))JR_method(this.currentSongSound.getPlayerP(), "start"))(this.currentSongSound.getPlayerP());
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString resource;
            jtemp40 = StringUtil_getInstance();
            resource = jtemp40.EMPTY_STRING;
            if (this.currentSongSound != NoSound_getInstance()) {
                resource = this.currentSongSound.getResource();
            }
            PreLogUtil_putOE(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(resource)), this, this.commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void waitForStateChange(Sound endingCurrentSongSound, Sound startingCurrentSongSound)
   {
      StringMaker jtemp42;
      StringMaker jtemp43;
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
        
        while (((int (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "getState"))(endingCurrentSongSound.getPlayerP()) == (Player_jclinit(), Player_STARTED)) {
            PreLogUtil_put(this.WAITING_FOR_MEDIA_TO_END, this, this.commonStrings.PROCESS);
            Thread_sleep_1(100);
        }
        
        jtemp46 = (StringMaker { }).jinit_StringMaker_0();
        jtemp45 = jtemp46.append(this.playerStateUtil.convert(((int (*)(void *))JR_method(endingCurrentSongSound.getPlayerP(), "getState"))(endingCurrentSongSound.getPlayerP())));
        jtemp44 = jtemp45.append(this.commonSeps.SPACE);
        jtemp43 = jtemp44.append(this.PLAY);
        jtemp42 = jtemp43.append(startingCurrentSongSound.getResource());
        PreLogUtil_put(jtemp42.toString(), this, this.commonStrings.PROCESS);
        
        ((void (*)(void *))JR_method(startingCurrentSongSound.getPlayerP(), "start"))(startingCurrentSongSound.getPlayerP());
   }
   virtual void stop()
   {
      StringMaker jtemp49;
      StringMaker jtemp50;
      StringMaker jtemp51;
      StringMaker jtemp53;
      StringMaker jtemp54;
      StringMaker jtemp55;
      StringUtil jtemp56;
      StringUtil jtemp57;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Sound currentSongSound;
            currentSongSound = this.currentSongSound;
            if (currentSongSound != NoSound_getInstance()) {
                this.stopped = true;
                jtemp51 = (StringMaker { }).jinit_StringMaker_0();
                jtemp50 = jtemp51.append(this.ENDING);
                jtemp49 = jtemp50.append(currentSongSound.getResource());
                PreLogUtil_put(jtemp49.toString(), this, this.commonStrings.PROCESS);
                
                ((void (*)(void *))JR_method(currentSongSound.getPlayerP(), "stop"))(currentSongSound.getPlayerP());
            }
            this.timeDelayHelper.setStartTime(0);
            jtemp56 = StringUtil_getInstance();
            jtemp55 = (StringMaker { }).jinit_StringMaker_0();
            jtemp54 = jtemp55.append(this.commonStrings.END);
            jtemp53 = jtemp54.append(jtemp56.toString1(currentSongSound));
            PreLogUtil_put(jtemp53.toString(), this, this.commonStrings.END);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString resource;
            jtemp57 = StringUtil_getInstance();
            resource = jtemp57.EMPTY_STRING;
            if (currentSongSound != NoSound_getInstance()) {
                resource = currentSongSound.getResource();
            }
            PreLogUtil_putOE(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(resource)), this, this.commonStrings.END, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void MusicManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

//Handle Media ending for Avian
public class MusicManager_MusicManagerPlayerListener : JObject
{
public:
   MusicManager musicManager;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PlayerListener") || JObject::jimplements(jname);
   }
   MusicManager_MusicManagerPlayerListener jinit_MusicManager_MusicManagerPlayerListener_1(MusicManager musicManager)
   {
      jinit_JObject_0();
      {
            this.musicManager = musicManager;
      }
      return this;
   }
   virtual void playerUpdate(JObject player, JString event, JObject eventData)
   {
            PreLogUtil_put(event, this, this.musicManager.commonStrings.PROCESS);
            if (event == (PlayerListener_jclinit(), PlayerListener_END_OF_MEDIA) || event == (PlayerListener_jclinit(), PlayerListener_STOPPED) || event == (PlayerListener_jclinit(), PlayerListener_CLOSED)) {
                this.musicManager.reset();
            }
   }
};


void MusicManager_MusicManagerPlayerListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


