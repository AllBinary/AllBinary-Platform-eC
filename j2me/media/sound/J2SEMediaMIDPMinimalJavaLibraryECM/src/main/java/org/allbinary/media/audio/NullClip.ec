/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "Clip"
import "NullJ2SEControl"
import "BooleanControl"
import "AudioFormat"
import "LineUnavailableException"
import "AudioInputStream"
import "IOException"
import "NullAudioFormat"
import "Info"
import "Control"
import "Type"
import "LineListener"

public class NullClip : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Clip") || JObject::jimplements(jname);
   }

   NullClip jinit_NullClip_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void open_4(AudioFormat format, char * data, int offset, int bufferSize)
   {
   }
   virtual void open_1(AudioInputStream stream)
   {
   }
   virtual int getFrameLength()
   {
        return 0;
   }
   virtual int64 getMicrosecondLength()
   {
        return 0LL;
   }
   virtual void setFramePosition(int frames)
   {
   }
   virtual void setMicrosecondPosition(int64 microseconds)
   {
   }
   virtual void setLoopPoints(int start, int end)
   {
   }
   virtual void loop(int count)
   {
   }
   virtual void drain()
   {
   }
   virtual void flush()
   {
   }
   virtual void start()
   {
   }
   virtual void stop()
   {
   }
   virtual bool isRunning()
   {
        return false;
   }
   virtual bool isActive()
   {
        return false;
   }
   virtual AudioFormat getFormat()
   {
        return (NullAudioFormat_jclinit(), NullAudioFormat_NULL_AUDIO_FORMAT);
   }
   virtual int getBufferSize()
   {
        return 0;
   }
   virtual int available()
   {
        return 0;
   }
   virtual int getFramePosition()
   {
        return 0;
   }
   virtual int64 getLongFramePosition()
   {
        return 0LL;
   }
   virtual int64 getMicrosecondPosition()
   {
        return 0LL;
   }
   virtual float getLevel()
   {
        return 0.0f;
   }
   virtual Info getLineInfo()
   {
        return (Info { }).jinit_Info_2(JR_getClass(this), (NullAudioFormat_jclinit(), NullAudioFormat_NULL_AUDIO_FORMAT));
   }
   virtual void open_0()
   {
   }
   virtual void close()
   {
   }
   virtual bool isOpen()
   {
        return false;
   }
   virtual JObject * getControls()
   {
        return ((JObject *) JR_newArray(sizeof(JObject), 0));
   }
   virtual bool isControlSupported(Type control)
   {
        return false;
   }
   virtual JObject getControl(Type control)
   {
        return (NullClip_jclinit(), NullClip_NULL_CONTROL);
   }
   virtual void addLineListener(LineListener listener)
   {
   }
   virtual void removeLineListener(LineListener listener)
   {
   }
};

NullJ2SEControl NullClip_NULL_CONTROL;

void NullClip_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullClip_NULL_CONTROL = (NullJ2SEControl { }).jinit_NullJ2SEControl_1(BooleanControl_Type.MUTE);
}


