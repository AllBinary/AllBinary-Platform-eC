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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FinalPositionRaceTrackFactory : JObject
{
public:
   FinalPositionRaceTrackFactory jinit_FinalPositionRaceTrackFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int FinalPositionRaceTrackFactory_FIRST_POSITION = 1;
int FinalPositionRaceTrackFactory_index;

void FinalPositionRaceTrackFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FinalPositionRaceTrackFactory_index = FinalPositionRaceTrackFactory_FIRST_POSITION;
}

// synchronized
int FinalPositionRaceTrackFactory_getInstance()
{
      int jtemp1;
        jtemp1 = FinalPositionRaceTrackFactory_index; FinalPositionRaceTrackFactory_index++;
        return jtemp1;
}

// synchronized
void FinalPositionRaceTrackFactory_reset()
{
        FinalPositionRaceTrackFactory_index = FinalPositionRaceTrackFactory_FIRST_POSITION;
}


