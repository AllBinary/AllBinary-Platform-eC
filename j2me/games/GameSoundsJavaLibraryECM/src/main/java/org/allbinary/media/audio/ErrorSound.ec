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
import "CompositeSound"
import "Sound"

public class ErrorSound : CompositeSound
{
public:
   ErrorSound jinit_ErrorSound_0()
   {
      {
        jinit_CompositeSound_1(JR_lit("resource:/wav/error.wav"));
      }
      return this;
   }
};

Sound ErrorSound_soundInterface;

void ErrorSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ErrorSound_soundInterface = (ErrorSound { }).jinit_ErrorSound_0();
}

Sound ErrorSound_getInstance()
{
        return (ErrorSound_jclinit(), ErrorSound_soundInterface);
}


