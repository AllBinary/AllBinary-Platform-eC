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
// package org.allbinary.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AudioContentTypeData"

public class AudioContentTypeDataFactory : JObject
{
public:
   AudioContentTypeData MIME_AUDIO_TONE;
   AudioContentTypeData MIME_AUDIO_AMR;
   AudioContentTypeData MIME_AUDIO_AMR_WB;
   AudioContentTypeData MIME_AUDIO_WAV;
   AudioContentTypeData MIME_AUDIO_MIDI;
   AudioContentTypeData MIME_AUDIO_SP_MIDI;

   void jfields_AudioContentTypeDataFactory()
   {
    this.MIME_AUDIO_TONE = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/x-tone-seq"));
    this.MIME_AUDIO_AMR = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/amr"));
    this.MIME_AUDIO_AMR_WB = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/amr-wb"));
    this.MIME_AUDIO_WAV = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/x-wav"));
    this.MIME_AUDIO_MIDI = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/midi"));
    this.MIME_AUDIO_SP_MIDI = (AudioContentTypeData { }).jinit_AudioContentTypeData_1(JR_lit("audio/sp-midi"));
   }
   AudioContentTypeDataFactory jinit_AudioContentTypeDataFactory_0()
   {
      jinit_JObject_0();
      jfields_AudioContentTypeDataFactory();
      {
      }
      return this;
   }
};

AudioContentTypeDataFactory AudioContentTypeDataFactory_instance;

void AudioContentTypeDataFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AudioContentTypeDataFactory_instance = (AudioContentTypeDataFactory { }).jinit_AudioContentTypeDataFactory_0();
}

AudioContentTypeDataFactory AudioContentTypeDataFactory_getInstance()
{
        return (AudioContentTypeDataFactory_jclinit(), AudioContentTypeDataFactory_instance);
}


