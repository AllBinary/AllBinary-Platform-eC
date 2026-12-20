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
import "LineListener"
import "LogUtil"
import "AudioInputStream"
import "Clip"
import "ByteArrayInputStream"
import "NullUtil"
import "NullAudioFormat"
import "NullClip"
import "AudioSystem"
import "InputStream"
import "MusicThreadPool"
import "ARunnable"
import "PreLogUtil"
import "StringUtil"
import "MediaException"
import "NullControl"
import "Control"
import "FloatControl"
import "LineEvent"
import "PlayerListener"

public class PCClipWavPlayer : BasicPlayer
{
public:
   LogUtil logUtil;
   AudioInputStream audioInputStream;
   Clip clip;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LineListener") || BasicPlayer::jimplements(jname);
   }

   void jfields_PCClipWavPlayer()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PCClipWavPlayer jinit_PCClipWavPlayer_1(InputStream inputStream)
   {
      NullUtil jtemp1;
      jinit_BasicPlayer_0();
      jfields_PCClipWavPlayer();
      {
        AudioInputStream audioInputStream;
        Clip clip;
        jtemp1 = NullUtil_getInstance();
        audioInputStream = (AudioInputStream { }).jinit_AudioInputStream_3((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(jtemp1.NULL_BYTE_ARRAY)), (NullAudioFormat_jclinit(), NullAudioFormat_NULL_AUDIO_FORMAT), 0);
        clip = (NullClip { }).jinit_NullClip_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            audioInputStream = AudioSystem_getAudioInputStream(inputStream);
            clip = this.create(audioInputStream);
            if (clip == null) {
                this.logUtil.put(JR_lit("Clip was null"), this, this.commonStrings.CONSTRUCTOR, (Exception { }).jinit_Exception_0());
                JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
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
        this.audioInputStream = audioInputStream;
        this.clip = clip;
      }
      return this;
   }
   virtual void close_0()
   {
      ThreadPool jtemp2;
        jtemp2 = MusicThreadPool_getInstance();
        jtemp2.runTask(null /* Java anonymous class of ARunnable: not converted */);
   }
   void close2()
   {
        this.clip.drain();
        this.clip.flush();
        this.clip.close();
   }
   virtual JString getContentType_0()
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return jtemp3.EMPTY_STRING;
   }
   virtual void start_0()
   {
      ThreadPool jtemp4;
        jtemp4 = MusicThreadPool_getInstance();
        jtemp4.runTask(null /* Java anonymous class of ARunnable: not converted */);
   }
   void start2()
   {
        this.clip.setFramePosition(0);
        this.clip.loop(this.getLoopCount());
        this.clip.start();
        BasicPlayer::start_0();
   }
   Clip create(AudioInputStream audioInputStream)
   {
        Clip clip;
        clip = AudioSystem_getClip();
        clip.addLineListener(this);
        clip.open(audioInputStream);
        return clip;
   }
   virtual void stop_0()
   {
      ThreadPool jtemp5;
        jtemp5 = MusicThreadPool_getInstance();
        jtemp5.runTask(null /* Java anonymous class of ARunnable: not converted */);
   }
   void stop2()
   {
        this.clip.stop();
        BasicPlayer::stop_0();
   }
   virtual JObject getControl_1_String(JString controlType)
   {
        return (NullControl { }).jinit_NullControl_0();
   }
   virtual JObject * getControls_0()
   {
        return ((JObject *) JR_newArray(sizeof(JObject), 0));
   }
   virtual void setVolume(int leftVolume, int rightVolume)
   {
        this.setVolumeF((((float) leftVolume)) / 100.0f);
   }
   float getVolume()
   {
        FloatControl masterGainFloatControl;
        masterGainFloatControl = ((FloatControl)(this.clip.getControl(FloatControl_Type.MASTER_GAIN)));
        return ((float) pow(10.0f, masterGainFloatControl.getValue() / 20.0f));
   }
   void setVolumeF(float volume)
   {
        FloatControl masterGainFloatControl;
        if (volume < 0.0f || volume > 1.0f) {
            JR_throw((IllegalArgumentException { }).jinit_IllegalArgumentException_1(JR_concat(JR_ofString(JR_lit("Volume: ")), JR_ofFloat(volume))));
        }
        masterGainFloatControl = ((FloatControl)(this.clip.getControl(FloatControl_Type.MASTER_GAIN)));
        masterGainFloatControl.setValue(20.0f * ((float) log10(volume)));
   }
   virtual int64 getDuration_0()
   {
        return this.clip.getMicrosecondLength() / 1000LL;
   }
   virtual void update(LineEvent event)
   {
        
        if (event.getType().equals(LineEvent_Type.STOP)) {
            int size;
            size = this.listenersList.size();
            { int index; for (index = 0; index < size; index++) {
                JObject listener;
                listener = ((JObject)(this.listenersList.get_(size)));
                ((void (*)(void *, void *, void *, void *))JR_method(listener, "playerUpdate_3_PlayerStringObject"))(listener, this, (PlayerListener_jclinit(), PlayerListener_END_OF_MEDIA), null);
            } }
        }
   }
};


void PCClipWavPlayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


