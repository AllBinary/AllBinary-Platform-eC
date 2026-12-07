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
import "PickedUpLayerInterfaceFactory"
import "CountedPickedUpLayerInterfaceFactoryInterface"
import "PickedUpLayerTypeFactory"
import "IconLayer"
import "NullAnimationFactory"
import "CountedPickedUpLayerInterfaceFactoryPool"
import "BasicArrayList"
import "PickedUpLayerType"
import "Animation"
import "CommonStrings"
import "AllBinaryLayer"
import "ABHashtable"

public class CountedPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory
{
public:
   int id;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CountedPickedUpLayerInterfaceFactoryInterface") || !strcmp(jname, "PickedUpLayerInterfaceFactoryInterface") || !strcmp(jname, "LayerInterfaceFactoryInterface") || PickedUpLayerInterfaceFactory::jimplements(jname);
   }
   CountedPickedUpLayerInterfaceFactory jinit_CountedPickedUpLayerInterfaceFactory_3(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface)
   {
      CountedPickedUpLayerInterfaceFactoryPool jtemp3;
      {
        BasicArrayList list;
        jinit_PickedUpLayerInterfaceFactory_3(pickeUpLayerType, iconLayer, animationInterface);
        jtemp3 = CountedPickedUpLayerInterfaceFactoryPool_getInstance();
        list = jtemp3.getList();
        this.id = list.size();
        list.add(this);
      }
      return this;
   }
   virtual AllBinaryLayer getNextInstance(ABHashtable hashtable, int x, int y, int z)
   {
      CommonStrings jtemp4;
        jtemp4 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp4.NOT_IMPLEMENTED));
   }
   virtual int getTotal()
   {
        return -1;
   }
   virtual int getId()
   {
        return this.id;
   }
};

CountedPickedUpLayerInterfaceFactory CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY;

void CountedPickedUpLayerInterfaceFactory_jclinit()
{
   static bool jdone = false;
      PickedUpLayerTypeFactory jtemp1;
      NullAnimationFactory jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = PickedUpLayerTypeFactory_getInstance();
    jtemp2 = NullAnimationFactory_getFactoryInstance();
    
   CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY = (CountedPickedUpLayerInterfaceFactory { }).jinit_CountedPickedUpLayerInterfaceFactory_3(jtemp1.NONE, (IconLayer_jclinit(), IconLayer_NULL_ICON_LAYER), jtemp2.getInstance1(0));
}


