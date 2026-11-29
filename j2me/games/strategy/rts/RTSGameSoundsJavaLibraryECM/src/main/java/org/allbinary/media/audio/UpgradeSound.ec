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

public class UpgradeSound : CompositeSound
{
public:
   UpgradeSound jinit_UpgradeSound_0()
   {
      {
        jinit_CompositeSound_1(JR_lit("resource:/wav/upgrade.wav"));
      }
      return this;
   }
};

Sound UpgradeSound_soundInterface;

void UpgradeSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpgradeSound_soundInterface = (UpgradeSound { }).jinit_UpgradeSound_0();
}

Sound UpgradeSound_getInstance()
{
        return (UpgradeSound_jclinit(), UpgradeSound_soundInterface);
}


