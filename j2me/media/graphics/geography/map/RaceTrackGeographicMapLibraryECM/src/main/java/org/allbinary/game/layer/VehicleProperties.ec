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
import "VelocityProperties"
import "VehicleFrictionProperties"

public class VehicleProperties : JObject
{
public:
   VelocityProperties velocityProperties;
   VehicleFrictionProperties vehicleFrictionProperties;
   VehicleProperties jinit_VehicleProperties_2(VelocityProperties velocityProperties, VehicleFrictionProperties vehicleFrictionProperties)
   {
      jinit_JObject_0();
      {
        this.velocityProperties = velocityProperties;
        this.vehicleFrictionProperties = vehicleFrictionProperties;
      }
      return this;
   }
   virtual VehicleFrictionProperties getVehicleFrictionProperties()
   {
        return this.vehicleFrictionProperties;
   }
   virtual void setVehicleFrictionProperties(VehicleFrictionProperties vehicleFrictionProperties)
   {
        this.vehicleFrictionProperties = vehicleFrictionProperties;
   }
   virtual VelocityProperties getVelocityProperties()
   {
        return this.velocityProperties;
   }
};


void VehicleProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


