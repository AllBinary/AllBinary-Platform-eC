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
import "AllBinaryLayerFactoryInterface"

public class PlacedLayerFactory : JObject
{
public:
   BasicArrayList list;
   BasicArrayListUtil basicArrayListUtil;

   void jfields_PlacedLayerFactory()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   PlacedLayerFactory jinit_PlacedLayerFactory_0()
   {
      jinit_JObject_0();
      jfields_PlacedLayerFactory();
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
};

PlacedLayerFactory PlacedLayerFactory_instance;

void PlacedLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlacedLayerFactory_instance = (PlacedLayerFactory { }).jinit_PlacedLayerFactory_0();
}

PlacedLayerFactory PlacedLayerFactory_getInstance()
{
        return (PlacedLayerFactory_jclinit(), PlacedLayerFactory_instance);
}


