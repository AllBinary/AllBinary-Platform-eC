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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PickedUpLayerInterfaceFactoryInterface"
import "AllBinaryLayer"
import "Animation"
import "PickedUpLayerType"

public class PickedUpLayerInterfaceFactoryBase : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickedUpLayerInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   PickedUpLayerInterfaceFactoryBase jinit_PickedUpLayerInterfaceFactoryBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AllBinaryLayer getIconLayer()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Animation getAnimationInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual PickedUpLayerType getPickedUpLayerType()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

PickedUpLayerInterfaceFactoryBase PickedUpLayerInterfaceFactoryBase_NULL_PICKED_UP_LAYER_FACTORY_BASE;

void PickedUpLayerInterfaceFactoryBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PickedUpLayerInterfaceFactoryBase_NULL_PICKED_UP_LAYER_FACTORY_BASE = (PickedUpLayerInterfaceFactoryBase { }).jinit_PickedUpLayerInterfaceFactoryBase_0();
}


