/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.physics.velocity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicVelocityProperties"

public class VelocityBehaviorBase : JObject
{
public:

   VelocityBehaviorBase jinit_VelocityBehaviorBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void reduce(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
   }
   virtual void reduceX(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
   }
   virtual void reduceY(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
   }
};


void VelocityBehaviorBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


