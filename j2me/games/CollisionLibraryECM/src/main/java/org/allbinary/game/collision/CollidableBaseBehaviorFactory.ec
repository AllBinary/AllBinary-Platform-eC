/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableBaseBehaviorFactoryInterface"
import "CollidableBaseBehavior"

public class CollidableBaseBehaviorFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CollidableBaseBehaviorFactoryInterface") || JObject::jimplements(jname);
   }

   CollidableBaseBehaviorFactory jinit_CollidableBaseBehaviorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual CollidableBaseBehavior createBehavior()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void CollidableBaseBehaviorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


