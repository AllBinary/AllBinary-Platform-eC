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
// package org.allbinary.ag.weapon.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CompositeSound"
import "Sound"

public class DropWeaponSound : CompositeSound
{
public:
   DropWeaponSound jinit_DropWeaponSound_0()
   {
      {
        jinit_CompositeSound_1(JR_lit("resource:/wav/mine.wav"));
      }
      return this;
   }
};

Sound DropWeaponSound_soundInterface;

void DropWeaponSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DropWeaponSound_soundInterface = (DropWeaponSound { }).jinit_DropWeaponSound_0();
}

Sound DropWeaponSound_getInstance()
{
        return (DropWeaponSound_jclinit(), DropWeaponSound_soundInterface);
}


