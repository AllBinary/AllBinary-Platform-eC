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
// package org.allbinary.game.layer.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicArrayListUtil"
import "PickedUpLayerInterfaceFactoryInterface"

public class DropLayerFactory : JObject
{
public:
   BasicArrayList list;
   BasicArrayListUtil basicArrayListUtil;

   void jfields_DropLayerFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   DropLayerFactory jinit_DropLayerFactory_0()
   {
      jinit_JObject_0();
      jfields_DropLayerFactory();
      {
      }
      return this;
   }
   virtual void clear()
   {
        this.list.clear();
   }
   virtual int getSize()
   {
        return this.list.size();
   }
   virtual JObject getRandomInstance()
   {
        return ((JObject)(this.basicArrayListUtil.getRandom(this.list)));
   }
   virtual void add(JObject layerInterfaceFactoryInterface)
   {
        this.list.add(layerInterfaceFactoryInterface);
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

DropLayerFactory DropLayerFactory_DROP_LAYER_FACTORY;

void DropLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DropLayerFactory_DROP_LAYER_FACTORY = (DropLayerFactory { }).jinit_DropLayerFactory_0();
}

DropLayerFactory DropLayerFactory_getInstance()
{
        return (DropLayerFactory_jclinit(), DropLayerFactory_DROP_LAYER_FACTORY);
}


