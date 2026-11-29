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
// package org.allbinary.game.ag.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayerFactoryInterface"
import "FallingPickupLayer"
import "RemoteInfo"
import "AllBinaryLayer"

public class FallingPickupLayerFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryLayerFactoryInterface") || JObject::jimplements(jname);
   }

   FallingPickupLayerFactory jinit_FallingPickupLayerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AllBinaryLayer getInstance()
   {
        return (FallingPickupLayer { }).jinit_FallingPickupLayer_1((RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO));
   }
};


void FallingPickupLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


