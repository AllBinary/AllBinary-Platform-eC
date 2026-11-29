// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Service"
import "LogUtil"
import "CommonStrings"
import "CommonStateStrings"
import "NullAndroidCanvas"
import "MediaPlayer"
import "IBinder"
import "Intent"
import "MusicStrings"
import "CommonLabels"
import "ARunnable"

public class BaseMusicService : Service
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonStateStrings commonStateStrings;
   JString ALREADY_PLAYING;
   JString WAITING_FOR_MUSIC_TO_END;
   MediaPlayer player;
   int songId;
   int leftVolume;
   int rightVolume;

   void jfields_BaseMusicService()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonStateStrings = CommonStateStrings_getInstance();
    this.ALREADY_PLAYING = JR_lit("This is one song per music service");
    this.WAITING_FOR_MUSIC_TO_END = JR_lit("Waiting for music to end");
    this.player = (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER);
    this.songId = -1;
    this.leftVolume = -1;
    this.rightVolume = -1;
   }

   BaseMusicService jinit_BaseMusicService_0()
   {
      jinit_Service_0();
      jfields_BaseMusicService();
      return this;
   }
   virtual IBinder onBind(Intent intent)
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.BIND);
        return null;
   }
   virtual void onCreate()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.CREATE);
   }
   virtual void onDestroy()
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.DESTROY);
        if (this.player != (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.stop();
            this.player.reset();
            this.player.release();
        }
   }
   virtual void pause()
   {
        if (this.player != (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.pause();
        }
   }
   virtual void resume()
   {
        if (this.player != (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER) && !this.player.isPlaying()) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.RESUME);
            this.player.start();
        }
   }
   virtual void start()
   {
        this.player = MediaPlayer_create(this, this.songId);
        this.player.setVolume((((float) this.leftVolume)) / 100.0f, (((float) this.rightVolume)) / 100.0f);
        this.player.setLooping(false);
        this.player.start();
   }
   virtual void onStart(Intent intent, int startid)
   {
        this.onStartCommandIntent(intent);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.START);
   }
   virtual int onStartCommand(Intent intent, int flags, int startId)
   {
        this.onStartCommandIntent(intent);
        return Service_START_STICKY;
   }
   virtual void onStartCommandIntent(Intent intent)
   {
      CommonLabels jtemp1;
        MusicStrings musicStrings;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.ON_START_COMMAND);
        musicStrings = MusicStrings_getInstance();
        if (intent != null) {
            int command;
            command = intent.getIntExtra(this.commonStateStrings.ON_START_COMMAND, -1);
            jtemp1 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp1.COMMAND_LABEL), JR_ofInt(command)), this, this.commonStateStrings.ON_START_COMMAND);
            if (command == 1) {
                this.pause();
                return;
            } else if (command == 2) {
                this.resume();
                return;
            } else {
                this.songId = intent.getIntExtra(musicStrings.SONG_EXTRA, -1);
                this.leftVolume = intent.getIntExtra(musicStrings.LEFT_VOLUME, -1);
                this.rightVolume = intent.getIntExtra(musicStrings.RIGHT_VOLUME, -1);
            }
        } else {
            JR_throw((RuntimeException { }).jinit_RuntimeException_1(JR_lit("Started service without intent")));
        }
        if (this.songId != -1) {
            JR_gc();
            if (this.player != (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER) && this.player.isPlaying()) {
                MediaPlayer player;
                JObject runnable;
                Thread thread;
                player = this.player;
                this.logUtil.putF(this.ALREADY_PLAYING, this, this.commonStateStrings.ON_START_COMMAND);
                runnable = (BaseMusicService_MusicRunnable { }).jinit_BaseMusicService_MusicRunnable_3(this, player, intent);
                thread = (Thread { }).jinit_Thread_1_Runnable(runnable);
                thread.start();
                return;
            }
            this.start();
        }
   }
};


void BaseMusicService_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

//A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
public class BaseMusicService_MusicRunnable : ARunnable
{
public:
   BaseMusicService baseMusicService;
   MediaPlayer player;
   Intent intent;
   BaseMusicService_MusicRunnable jinit_BaseMusicService_MusicRunnable_3(BaseMusicService baseMusicService, MediaPlayer player, Intent intent)
   {
      jinit_ARunnable_0();
      {
            this.baseMusicService = baseMusicService;
            this.player = player;
            this.intent = intent;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            CommonStateStrings commonStateStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            commonStateStrings = CommonStateStrings_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                while (this.player.isPlaying()) {
                    logUtil.putF(this.baseMusicService.WAITING_FOR_MUSIC_TO_END, this, commonStateStrings.ON_START_COMMAND);
                    Thread_sleep_1(1200);
                }
                this.baseMusicService.onStartCommandIntent(this.intent);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                logUtil.put(commonStrings.EXCEPTION, this, commonStateStrings.ON_START_COMMAND, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void BaseMusicService_MusicRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


