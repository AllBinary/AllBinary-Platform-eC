/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicPlayer"
import "StringUtil"
import "LogUtil"
import "NullAndroidCanvas"
import "MediaPlayer"
import "ResourceUtil"
import "StringMaker"
import "PlayerListener"
import "Player"
import "MediaException"
import "NullUtil"

public class AndroidMediaPlayerWrapper : BasicPlayer
{
public:
   LogUtil logUtil;
   MediaPlayer mediaPlayer;

   void jfields_AndroidMediaPlayerWrapper()
   {
    this.logUtil = LogUtil_getInstance();
    this.mediaPlayer = (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER);
   }
   AndroidMediaPlayerWrapper jinit_AndroidMediaPlayerWrapper_1(JString resource)
   {
      StringUtil jtemp2;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      jinit_BasicPlayer_0();
      jfields_AndroidMediaPlayerWrapper();
      {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp2 = StringUtil_getInstance();
            if (resource == jtemp2.EMPTY_STRING) {
            } else {
                ResourceUtil resourceUtil;
                MediaPlayer mediaPlayer;
                resourceUtil = ResourceUtil_getInstance();
                
                mediaPlayer = MediaPlayer_create(resourceUtil.getContext(), resourceUtil.getResourceId(resource).intValue());
                if (mediaPlayer == null) {
                    jtemp8 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp7 = jtemp8.append(JR_lit("Failed to create media player for: "));
                    
                    jtemp6 = jtemp7.append(resource);
                    jtemp5 = jtemp6.append(JR_lit(" with id: "));
                    jtemp4 = jtemp5.append(resourceUtil.getResourceId(resource).toString());
                    JR_throw((Exception { }).jinit_Exception_1(jtemp4.toString()));
                }
                this.setMediaPlayer(mediaPlayer);
                this.mediaPlayer.setLooping(false);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(JR_concat(JR_ofString(this.commonStrings.EXCEPTION_LABEL), JR_ofString(resource)), this, this.commonStrings.CONSTRUCTOR, e);
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
   virtual void setLoopCount(int count)
   {
        BasicPlayer::setLoopCount(count);
        if (this.mediaPlayer != (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER) && this.mediaPlayer != null) {
            if (count == 0) {
                this.mediaPlayer.setLooping(false);
            } else {
            }
        }
   }
   virtual void addPlayerListener(JObject playerListener)
   {
        BasicPlayer::addPlayerListener(playerListener);
   }
   virtual void removePlayerListener(JObject playerListener)
   {
        BasicPlayer::removePlayerListener(playerListener);
   }
   virtual int getState()
   {
        if (this.mediaPlayer.isPlaying()) {
            return (Player_jclinit(), Player_STARTED);
        } else {
            return (Player_jclinit(), Player_PREFETCHED);
        }
   }
   virtual void close()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            this.mediaPlayer.release();
            this.mediaPlayer = (NullAndroidCanvas_jclinit(), NullAndroidCanvas_NULL_MEDIA_PLAYER);
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void start()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (this.mediaPlayer.isPlaying()) {
                this.mediaPlayer.pause();
                this.mediaPlayer.seekTo(0);
            }
            this.mediaPlayer.start();
            BasicPlayer::start();
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void stop()
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.mediaPlayer.stop();
            this.mediaPlayer.prepare();
            BasicPlayer::stop();
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("stop"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual void update(JString event)
   {
      NullUtil jtemp10;
        int size;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("LineEvent: ")), JR_ofString(event)), this, this.commonStrings.UPDATE);
        size = this.listenersList.size();
        { int index; for (index = 0; index < size; index++) {
            JObject listener;
            listener = ((JObject)(this.listenersList.objectArray[index]));
            jtemp10 = NullUtil_getInstance();
            ((void (*)(void *, void *, void *, void *))JR_method(listener, "playerUpdate"))(listener, this, event, jtemp10.NULL_OBJECT);
        } }
   }
   virtual void setVolume(int leftVolume, int rightVolume)
   {
        this.mediaPlayer.setVolume((((float) leftVolume)) / 100.0f, (((float) rightVolume)) / 100.0f);
   }
   virtual int64 getDuration()
   {
        return ((int64) this.mediaPlayer.getDuration());
   }
   virtual void setMediaPlayer(MediaPlayer mediaPlayer)
   {
        this.mediaPlayer = mediaPlayer;
   }
   virtual MediaPlayer getMediaPlayer()
   {
        return this.mediaPlayer;
   }
};

AndroidMediaPlayerWrapper AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPER;

void AndroidMediaPlayerWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPER = AndroidMediaPlayerWrapper_createPlayerWrapper();
}

AndroidMediaPlayerWrapper AndroidMediaPlayerWrapper_createPlayerWrapper()
{
      StringUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = StringUtil_getInstance();
            { AndroidMediaPlayerWrapper jreturnValue = (AndroidMediaPlayerWrapper { }).jinit_AndroidMediaPlayerWrapper_1(jtemp1.EMPTY_STRING); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


