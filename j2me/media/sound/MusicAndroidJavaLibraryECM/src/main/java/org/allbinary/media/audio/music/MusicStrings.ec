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
// package org.allbinary.media.audio.music
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MusicStrings : JObject
{
public:
   JString SONG_EXTRA;
   JString LEFT_VOLUME;
   JString RIGHT_VOLUME;

   void jfields_MusicStrings()
   {
    this.SONG_EXTRA = JR_lit("SONG");
    this.LEFT_VOLUME = JR_lit("LEFT_VOLUME");
    this.RIGHT_VOLUME = JR_lit("RIGHT_VOLUME");
   }

   MusicStrings jinit_MusicStrings_0()
   {
      jinit_JObject_0();
      jfields_MusicStrings();
      return this;
   }
};

MusicStrings MusicStrings_instance;

void MusicStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MusicStrings_instance = (MusicStrings { }).jinit_MusicStrings_0();
}

MusicStrings MusicStrings_getInstance()
{
        return (MusicStrings_jclinit(), MusicStrings_instance);
}


