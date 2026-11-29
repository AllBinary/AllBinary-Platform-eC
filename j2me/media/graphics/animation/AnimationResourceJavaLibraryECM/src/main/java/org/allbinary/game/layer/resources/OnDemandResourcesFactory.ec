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
// package org.allbinary.game.layer.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OnDemandResources"

public class OnDemandResourcesFactory : JObject
{
public:

   OnDemandResourcesFactory jinit_OnDemandResourcesFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int size()
   {
        return 0;
   }
   virtual OnDemandResources remove(int layerId)
   {
        return (OnDemandResources_jclinit(), OnDemandResources_NULL_ON_DEMAND_RESOURCES);
   }
};


void OnDemandResourcesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


