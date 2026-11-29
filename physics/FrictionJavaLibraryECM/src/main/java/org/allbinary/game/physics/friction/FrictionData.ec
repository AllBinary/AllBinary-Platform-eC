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
// package org.allbinary.game.physics.friction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FrictionData : JObject
{
public:
   FrictionData jinit_FrictionData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int FrictionData_FRICTION_DENOMINATOR = 100;

void FrictionData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

int FrictionData_getFrictionDenominator()
{
        return FrictionData_FRICTION_DENOMINATOR;
}


