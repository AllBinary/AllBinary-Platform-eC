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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PickedUpLayerInterfaceFactoryBase"
import "PickedUpLayerType"
import "IconLayer"
import "Animation"
import "AllBinaryLayer"

public class PickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactoryBase
{
public:
   PickedUpLayerType pickedUpLayerType;
   IconLayer iconLayer;
   Animation animationInterface;
   PickedUpLayerInterfaceFactory jinit_PickedUpLayerInterfaceFactory_3(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface)
   {
      jinit_PickedUpLayerInterfaceFactoryBase_0();
      {
        this.pickedUpLayerType = pickeUpLayerType;
        this.animationInterface = animationInterface;
        this.iconLayer = iconLayer;
      }
      return this;
   }
   virtual AllBinaryLayer getIconLayer()
   {
        return this.iconLayer;
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual PickedUpLayerType getPickedUpLayerType()
   {
        return this.pickedUpLayerType;
   }
};


void PickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


