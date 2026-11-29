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

public class SoundStrings : JObject
{
public:
   JString STOP_ALL;
   JString CLOSE_ALL;
   JString SOUND;
   JString INIT_SOUND;
   JString STOPPING_SOUND;
   JString CLOSING_SOUND;

   void jfields_SoundStrings()
   {
    this.STOP_ALL = JR_lit("stopAll");
    this.CLOSE_ALL = JR_lit("closeAll");
    this.SOUND = JR_lit(" Sound: ");
    this.INIT_SOUND = JR_lit("Initializing Sound: ");
    this.STOPPING_SOUND = JR_lit("Stopping Sound: ");
    this.CLOSING_SOUND = JR_lit("Closing Sound: ");
   }

   SoundStrings jinit_SoundStrings_0()
   {
      jinit_JObject_0();
      jfields_SoundStrings();
      return this;
   }
};

SoundStrings SoundStrings_instance;

void SoundStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SoundStrings_instance = (SoundStrings { }).jinit_SoundStrings_0();
}

SoundStrings SoundStrings_getInstance()
{
        return (SoundStrings_jclinit(), SoundStrings_instance);
}


