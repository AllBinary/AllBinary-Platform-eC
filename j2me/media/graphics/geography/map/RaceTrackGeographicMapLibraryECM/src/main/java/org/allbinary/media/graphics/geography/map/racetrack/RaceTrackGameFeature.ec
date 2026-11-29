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
import "GameFeature"

public class RaceTrackGameFeature : GameFeature
{
public:
   RaceTrackGameFeature jinit_RaceTrackGameFeature_1(JString name)
   {
      {
        jinit_GameFeature_1(name);
      }
      return this;
   }
};

GameFeature RaceTrackGameFeature_MINI_MAP;
GameFeature RaceTrackGameFeature_AUTO_FINISH_AI;

void RaceTrackGameFeature_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackGameFeature_MINI_MAP = (RaceTrackGameFeature { }).jinit_RaceTrackGameFeature_1(JR_lit("Mini Map"));
   
   RaceTrackGameFeature_AUTO_FINISH_AI = (RaceTrackGameFeature { }).jinit_RaceTrackGameFeature_1(JR_lit("Auto Finish AI"));
}


