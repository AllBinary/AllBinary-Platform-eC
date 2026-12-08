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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VectorAnimationFactoryInterface"
import "TimedVectorAnimation"
import "AnimationBehavior"
import "VectorAnimation"
import "BasicColor"

public class TimedVectorAnimationFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VectorAnimationFactoryInterface") || JObject::jimplements(jname);
   }

   TimedVectorAnimationFactory jinit_TimedVectorAnimationFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual VectorAnimation getInstance2(int * * * points, BasicColor basicColor)
   {
        return (TimedVectorAnimation { }).jinit_TimedVectorAnimation_3((void *)(points), basicColor, AnimationBehavior_getInstance());
   }
};


void TimedVectorAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


