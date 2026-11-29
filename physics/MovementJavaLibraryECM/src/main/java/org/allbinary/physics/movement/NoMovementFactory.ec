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
// package org.allbinary.physics.movement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Movement"

public class NoMovementFactory : JObject
{
public:
   Movement movement;

   void jfields_NoMovementFactory()
   {
    this.movement = (Movement { }).jinit_Movement_0();
   }

   NoMovementFactory jinit_NoMovementFactory_0()
   {
      jinit_JObject_0();
      jfields_NoMovementFactory();
      return this;
   }
   virtual Movement getMovmentInstance()
   {
        return this.movement;
   }
};

NoMovementFactory NoMovementFactory_instance;

void NoMovementFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoMovementFactory_instance = (NoMovementFactory { }).jinit_NoMovementFactory_0();
}

NoMovementFactory NoMovementFactory_getInstance()
{
        return (NoMovementFactory_jclinit(), NoMovementFactory_instance);
}


