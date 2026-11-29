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
import "BasicArrayList"
import "BasicArrayListD"

public class CountedPickedUpLayerInterfaceFactoryPool : JObject
{
public:
   BasicArrayList list;
   CountedPickedUpLayerInterfaceFactoryPool jinit_CountedPickedUpLayerInterfaceFactoryPool_0()
   {
      jinit_JObject_0();
      {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

CountedPickedUpLayerInterfaceFactoryPool CountedPickedUpLayerInterfaceFactoryPool_SINGLETON;

void CountedPickedUpLayerInterfaceFactoryPool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CountedPickedUpLayerInterfaceFactoryPool_SINGLETON = (CountedPickedUpLayerInterfaceFactoryPool { }).jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
}

CountedPickedUpLayerInterfaceFactoryPool CountedPickedUpLayerInterfaceFactoryPool_getInstance()
{
        return (CountedPickedUpLayerInterfaceFactoryPool_jclinit(), CountedPickedUpLayerInterfaceFactoryPool_SINGLETON);
}

void CountedPickedUpLayerInterfaceFactoryPool_init()
{
        CountedPickedUpLayerInterfaceFactoryPool_SINGLETON = (CountedPickedUpLayerInterfaceFactoryPool { }).jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
}


