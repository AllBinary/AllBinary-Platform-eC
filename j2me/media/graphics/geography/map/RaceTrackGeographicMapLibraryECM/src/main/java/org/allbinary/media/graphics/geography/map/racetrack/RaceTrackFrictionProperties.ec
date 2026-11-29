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
import "FrictionData"

public class RaceTrackFrictionProperties : JObject
{
public:
   int ROAD_FRICTION_NOMINATOR;
   int GROUND_FRICTION_NOMINATOR;
   RaceTrackFrictionProperties jinit_RaceTrackFrictionProperties_2(int roadFriction, int groundFriction)
   {
      jinit_JObject_0();
      {
        this.ROAD_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - roadFriction;
        this.GROUND_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - groundFriction;
      }
      return this;
   }
   virtual int getRoadFrictionNominator()
   {
        return this.ROAD_FRICTION_NOMINATOR;
   }
   virtual int getGroundFrictionNominator()
   {
        return this.GROUND_FRICTION_NOMINATOR;
   }
};


void RaceTrackFrictionProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


