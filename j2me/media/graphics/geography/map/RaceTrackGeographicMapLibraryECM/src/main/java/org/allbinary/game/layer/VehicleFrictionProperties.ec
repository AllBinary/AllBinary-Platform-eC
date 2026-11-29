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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FrictionProperties"
import "FrictionData"

public class VehicleFrictionProperties : FrictionProperties
{
public:
   int TIRE_FRICTION_NOMINATOR;
   int BRAKE_FRICTION_NOMINATOR;
   int AIR_FRICTION_NOMINATOR;
   int CRASH_FRICTION_NOMINATOR;
   VehicleFrictionProperties jinit_VehicleFrictionProperties_4(int tireFriction, int brakeFriction, int airFriction, int crashFriction)
   {
      jinit_FrictionProperties_0();
      {
        this.TIRE_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - tireFriction;
        this.BRAKE_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - brakeFriction;
        this.AIR_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - airFriction;
        this.CRASH_FRICTION_NOMINATOR = FrictionData_getFrictionDenominator() - crashFriction;
      }
      return this;
   }
   virtual int getTireFrictionNominator()
   {
        return this.TIRE_FRICTION_NOMINATOR;
   }
   virtual int getBrakeFrictionNominator()
   {
        return this.BRAKE_FRICTION_NOMINATOR;
   }
   virtual int getAirFrictionNominator()
   {
        return this.AIR_FRICTION_NOMINATOR;
   }
   virtual int getCrashFrictionNominator()
   {
        return this.CRASH_FRICTION_NOMINATOR;
   }
};


void VehicleFrictionProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


