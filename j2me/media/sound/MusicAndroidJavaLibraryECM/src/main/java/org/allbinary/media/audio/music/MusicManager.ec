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
import "MusicStrings"
import "CommonStateStrings"
import "BasicArrayListUtil"
import "ResourceUtil"
import "AndroidServicesUtil"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "TimeDelayHelper"
import "BasicArrayList"
import "NoSound"
import "Sound"
import "Intent"
import "PreLogUtil"
import "StringMaker"
import "StringUtil"
import "Context"
import "Activity"

public class MusicManager : JObject
{
public:
   JString PLAY;
   JString FOR;
   CommonStrings commonStrings;
   MusicStrings musicStrings;
   CommonStateStrings commonStateStrings;
   BasicArrayListUtil basicArrayListUtil;
   ResourceUtil resourceUtil;
   AndroidServicesUtil androidServicesUtil;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   TimeDelayHelper timeDelayHelper;
   TimeDelayHelper timeDelayHelper2;
   BasicArrayList songList;
   Sound currentSongSound;
   Sound nextSongSound;
   int leftVolume;
   int rightVolume;
   JClass musicServiceClass;
   Intent currentIntent;

   void jfields_MusicManager()
   {
    this.PLAY = JR_lit("Play ");
    this.FOR = JR_lit(" for: ");
    this.commonStrings = CommonStrings_getInstance();
    this.musicStrings = MusicStrings_getInstance();
    this.commonStateStrings = CommonStateStrings_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    this.resourceUtil = ResourceUtil_getInstance();
    this.androidServicesUtil = AndroidServicesUtil_getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.timeDelayHelper2 = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(1200);
    this.currentSongSound = NoSound_getInstance();
    this.nextSongSound = NoSound_getInstance();
    this.leftVolume = 100;
    this.rightVolume = 100;
   }
   MusicManager jinit_MusicManager_2(JClass musicServiceClass, BasicArrayList songList)
   {
      jinit_JObject_0();
      jfields_MusicManager();
      {
        PreLogUtil_put(JR_concat(JR_ofString(this.commonStateStrings.CONTEXT), JR_ofObject(this.resourceUtil.getContext())), this, this.commonStrings.CONSTRUCTOR);
        this.musicServiceClass = musicServiceClass;
        this.currentIntent = (Intent { }).jinit_Intent_2(this.resourceUtil.getContext(), musicServiceClass);
        this.songList = songList;
      }
      return this;
   }
   virtual void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
   {
        if (nextSongSound == null) {
            nextSongSound = NoSound_getInstance();
        }
        this.nextSongSound = nextSongSound;
        this.leftVolume = leftVolume;
        this.rightVolume = rightVolume;
        this.reset();
   }
   virtual void reset()
   {
        this.timeDelayHelper.delay = 0;
   }
   virtual void process()
   {
        if (this.songList.size() == 0) {
            return;
        }
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            this.startNewSong();
            return;
        }
        if (this.timeDelayHelper2.isTime(this.gameTickTimeDelayHelper.startTime)) {
            if (this.androidServicesUtil.isServiceRunning(this.musicServiceClass.getName())) {
            } else {
                this.startNewSong();
            }
        }
   }
   virtual void show()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      int jtemp6;
        index--; jtemp6 = index;
        { int index; for (index = this.songList.size(); jtemp6 >= 0; ) {
            Sound sound;
            int64 duration;
            sound = ((Sound)(this.songList.get_(index)));
            duration = ((int64) sound.getDuration());
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(this.PLAY);
            jtemp3 = jtemp4.append(sound.getResource());
            jtemp2 = jtemp3.append(this.FOR);
            jtemp1 = jtemp2.appendlong(duration);
            PreLogUtil_put(jtemp1.toString(), this, this.commonStrings.PROCESS);
        } }
   }
   virtual void startNewSong()
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringUtil jtemp15;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int64 duration;
            
            this.resourceUtil.getContext().stopService(this.currentIntent);
            if (this.nextSongSound == NoSound_getInstance()) {
                this.currentSongSound = ((Sound)(this.basicArrayListUtil.getRandom(this.songList)));
            } else {
                this.currentSongSound = this.nextSongSound;
                this.nextSongSound = NoSound_getInstance();
            }
            duration = ((int64) this.currentSongSound.getDuration());
            jtemp12 = (StringMaker { }).jinit_StringMaker_0();
            jtemp11 = jtemp12.append(this.PLAY);
            jtemp10 = jtemp11.append(this.currentSongSound.getResource());
            jtemp9 = jtemp10.append(this.FOR);
            jtemp8 = jtemp9.appendlong(duration);
            PreLogUtil_put(jtemp8.toString(), this, this.commonStrings.PROCESS);
            this.timeDelayHelper.delay = ((int) duration);
            
            this.currentIntent.putExtra(this.musicStrings.SONG_EXTRA, this.resourceUtil.getResourceId(this.currentSongSound.getResource()).intValue());
            this.currentIntent.putExtra(this.musicStrings.LEFT_VOLUME, this.leftVolume);
            this.currentIntent.putExtra(this.musicStrings.RIGHT_VOLUME, this.rightVolume);
            
            this.resourceUtil.getContext().startService(this.currentIntent);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString resource;
            jtemp15 = StringUtil_getInstance();
            resource = jtemp15.EMPTY_STRING;
            if (this.currentSongSound != null) {
                resource = this.currentSongSound.getResource();
            }
            PreLogUtil_putOE(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(resource)), this, this.commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void stop()
   {
        
        this.resourceUtil.getContext().stopService(this.currentIntent);
   }
};


void MusicManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void MusicManager_pause(Activity activity, JClass musicServiceClass)
{
        CommonStateStrings commonStateStrings;
        Intent musicPauseIntent;
        commonStateStrings = CommonStateStrings_getInstance();
        musicPauseIntent = (Intent { }).jinit_Intent_2(((Context)(activity)), musicServiceClass);
        musicPauseIntent.putExtra(commonStateStrings.ON_START_COMMAND, 1);
        activity.startService(musicPauseIntent);
}

void MusicManager_resume(Activity activity, JClass musicServiceClass)
{
      AndroidServicesUtil jtemp17;
        jtemp17 = AndroidServicesUtil_getInstance();
        if (jtemp17.isServiceRunning(musicServiceClass.getName())) {
            CommonStateStrings commonStateStrings;
            Intent musicResumeIntent;
            commonStateStrings = CommonStateStrings_getInstance();
            musicResumeIntent = (Intent { }).jinit_Intent_2(activity, musicServiceClass);
            musicResumeIntent.putExtra(commonStateStrings.ON_START_COMMAND, 2);
            activity.startService(musicResumeIntent);
        }
}


