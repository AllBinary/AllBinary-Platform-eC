// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AndroidMediaPlayerWrapper"
import "MediaPlayer"
import "MediaPlayer_OnBufferingUpdateListener"
import "MediaPlayer_OnPreparedListener"
import "MediaPlayer_OnErrorListener"
import "MediaPlayer_OnCompletionListener"
import "StringMaker"
import "PlayerListener"
import "CommonLabels"

public class AndroidMediaPlayerWrapperListener : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   AndroidMediaPlayerWrapper androidMediaPlayerWrapper;
   MediaPlayer_OnBufferingUpdateListener mOnBufferingUpdateListener;
   MediaPlayer_OnPreparedListener mOnPreparedListener;
   MediaPlayer_OnErrorListener mOnErrorListener;
   MediaPlayer_OnCompletionListener mOnCompletionListener;

   void jfields_AndroidMediaPlayerWrapperListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.androidMediaPlayerWrapper = (AndroidMediaPlayerWrapper_jclinit(), AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPER);
    this.mOnBufferingUpdateListener = (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener { }).jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(this);
    this.mOnPreparedListener = (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener { }).jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(this);
    this.mOnErrorListener = (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener { }).jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(this);
    this.mOnCompletionListener = (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener { }).jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(this);
   }
   AndroidMediaPlayerWrapperListener jinit_AndroidMediaPlayerWrapperListener_1(AndroidMediaPlayerWrapper androidMediaPlayerWrapper)
   {
      jinit_JObject_0();
      jfields_AndroidMediaPlayerWrapperListener();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            MediaPlayer mediaPlayer;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper;
            mediaPlayer = androidMediaPlayerWrapper.getMediaPlayer();
            mediaPlayer.setOnCompletionListener(this.mOnCompletionListener);
            mediaPlayer.setOnBufferingUpdateListener(this.mOnBufferingUpdateListener);
            mediaPlayer.setOnPreparedListener(this.mOnPreparedListener);
            mediaPlayer.setOnErrorListener(this.mOnErrorListener);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
};


void AndroidMediaPlayerWrapperListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MediaPlayer_OnBufferingUpdateListener") || JObject::jimplements(jname);
   }

   AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onBufferingUpdate(MediaPlayer mediaPlayer, int i)
   {
   }
};


void AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MediaPlayer_OnPreparedListener") || JObject::jimplements(jname);
   }

   AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onPrepared(MediaPlayer mp)
   {
   }
};


void AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MediaPlayer_OnErrorListener") || JObject::jimplements(jname);
   }

   AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual bool onError(MediaPlayer mp, int what, int extra)
   {
            return false;
   }
};


void AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MediaPlayer_OnCompletionListener") || JObject::jimplements(jname);
   }

   AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onCompletion(MediaPlayer mp)
   {
   }
};


void AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener
{
public:
   JString ON_BUFFERING_UPDATE;
   AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

   void jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener()
   {
        this.ON_BUFFERING_UPDATE = JR_lit("onBufferingUpdate()");
   }
   AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
   {
      jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0();
      jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener();
      {
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
      }
      return this;
   }
   virtual void onBufferingUpdate(MediaPlayer mediaPlayer, int i)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(JR_lit("Update buffer: "));
            jtemp2 = jtemp3.appendint(i);
            jtemp1 = jtemp2.append(JR_lit("%"));
            logUtil.putF(jtemp1.toString(), this, this.ON_BUFFERING_UPDATE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update((PlayerListener_jclinit(), PlayerListener_DEVICE_UNAVAILABLE));
   }
};


void AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener
{
public:
   JString ON_PREPARE;
   AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

   void jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener()
   {
        this.ON_PREPARE = JR_lit("onPrepare()");
   }
   AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
   {
      jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0();
      jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener();
      {
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
      }
      return this;
   }
   virtual void onPrepared(MediaPlayer mp)
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.putF(commonStrings.START, this, this.ON_PREPARE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update((PlayerListener_jclinit(), PlayerListener_DEVICE_AVAILABLE));
   }
};


void AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener
{
public:
   JString ON_ERROR;
   AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

   void jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener()
   {
        this.ON_ERROR = JR_lit("onError()");
   }
   AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
   {
      jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0();
      jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener();
      {
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
      }
      return this;
   }
   virtual bool onError(MediaPlayer mp, int what, int extra)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      CommonLabels jtemp11;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            jtemp11 = CommonLabels_getInstance();
            jtemp10 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = jtemp10.append(jtemp11.START_LABEL);
            jtemp8 = jtemp9.append(JR_lit("What: "));
            jtemp7 = jtemp8.appendint(what);
            jtemp6 = jtemp7.append(JR_lit(" Extra: "));
            jtemp5 = jtemp6.appendint(extra);
            logUtil.putF(jtemp5.toString(), this, this.ON_ERROR);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update((PlayerListener_jclinit(), PlayerListener_ERROR));
            return true;
   }
};


void AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener
{
public:
   JString ON_COMPLETE;
   AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

   void jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener()
   {
        this.ON_COMPLETE = JR_lit("onComplete()");
   }
   AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
   {
      jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0();
      jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener();
      {
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
      }
      return this;
   }
   virtual void onCompletion(MediaPlayer mp)
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.putF(commonStrings.START, this, this.ON_COMPLETE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update((PlayerListener_jclinit(), PlayerListener_END_OF_MEDIA));
   }
};


void AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


