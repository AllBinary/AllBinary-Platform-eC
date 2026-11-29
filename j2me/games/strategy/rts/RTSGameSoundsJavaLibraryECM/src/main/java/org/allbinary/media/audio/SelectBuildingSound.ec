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

public class SelectBuildingSound : CompositeSound
{
public:
   SelectBuildingSound jinit_SelectBuildingSound_0()
   {
      {
        jinit_CompositeSound_1(JR_lit("resource:/wav/select_building.wav"));
      }
      return this;
   }
};

Sound SelectBuildingSound_soundInterface;

void SelectBuildingSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SelectBuildingSound_soundInterface = (SelectBuildingSound { }).jinit_SelectBuildingSound_0();
}

Sound SelectBuildingSound_getInstance()
{
        return (SelectBuildingSound_jclinit(), SelectBuildingSound_soundInterface);
}


