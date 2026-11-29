/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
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

public class AttackSound : CompositeSound
{
public:
   AttackSound jinit_AttackSound_0()
   {
      {
        jinit_CompositeSound_1(JR_lit("resource:/wav/attack.wav"));
      }
      return this;
   }
};

Sound AttackSound_soundInterface;

void AttackSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AttackSound_soundInterface = (AttackSound { }).jinit_AttackSound_0();
}

Sound AttackSound_getInstance()
{
        return (AttackSound_jclinit(), AttackSound_soundInterface);
}


