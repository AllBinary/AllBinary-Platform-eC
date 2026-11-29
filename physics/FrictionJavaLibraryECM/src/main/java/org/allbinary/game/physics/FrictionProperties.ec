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
// package org.allbinary.game.physics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DragVelocityBehavior"
import "FrictionData"
import "VelocityProperties"

public class FrictionProperties : JObject
{
public:
   FrictionProperties jinit_FrictionProperties_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void friction(VelocityProperties velocityProperties, int nominator)
   {
        (DragVelocityBehavior_jclinit(), DragVelocityBehavior_instance).reduce(velocityProperties, nominator, FrictionData_getFrictionDenominator());
   }
};


void FrictionProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


