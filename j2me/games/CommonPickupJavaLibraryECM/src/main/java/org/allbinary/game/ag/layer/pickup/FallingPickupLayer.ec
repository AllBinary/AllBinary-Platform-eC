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
import "PickupLayer"
import "TickableInterface"
import "CountedPickedUpLayerInterfaceFactory"
import "NullAnimationFactory"
import "Rectangle"
import "PointFactory"
import "ViewPosition"
import "RemoteInfo"
import "AllBinaryLayerManager"

public class FallingPickupLayer : PickupLayer
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TickableInterface") || !strcmp(jname, "NamedInterface") || PickupLayer::jimplements(jname);
   }
   FallingPickupLayer jinit_FallingPickupLayer_1(RemoteInfo remoteInfo)
   {
      NullAnimationFactory jtemp1;
      PointFactory jtemp2;
      {
        jtemp2 = PointFactory_getInstance();
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        jinit_PickupLayer_7((FallingPickupLayer_jclinit(), FallingPickupLayer_NAME), remoteInfo, 0, (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY), jtemp1.getInstance1(0), (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, 0, 0), ViewPosition_getInstanceD());
      }
      return this;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        this.setPosition(this.x, this.y + 1, this.z);
   }
   virtual bool implmentsTickableInterface()
   {
        return true;
   }
};

JString FallingPickupLayer_NAME;

void FallingPickupLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FallingPickupLayer_NAME = JR_lit("FallingPickupLayer");
}


