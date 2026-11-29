/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "Sound"
import "StringUtil"
import "NoPlayer"

public class NoSound : Sound
{
public:
   NoSound jinit_NoSound_0()
   {
      StringUtil jtemp1;
      {
        jtemp1 = StringUtil_getInstance();
        jinit_Sound_1(jtemp1.EMPTY_STRING);
        this.setPlayerP((NoPlayer_jclinit(), NoPlayer_NO_PLAYER));
      }
      return this;
   }
};

NoSound NoSound_instance;

void NoSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoSound_instance = (NoSound { }).jinit_NoSound_0();
}

NoSound NoSound_getInstance()
{
        return (NoSound_jclinit(), NoSound_instance);
}


