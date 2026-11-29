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
// package org.allbinary.game.ag.layer.pickup.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HealthResources : JObject
{
public:
   JString RESOURCE;

   void jfields_HealthResources()
   {
    this.RESOURCE = JR_lit("health_drop_20_by_20.png");
   }
   HealthResources jinit_HealthResources_0()
   {
      jinit_JObject_0();
      jfields_HealthResources();
      {
      }
      return this;
   }
};

HealthResources HealthResources_SINGLETON;

void HealthResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HealthResources_SINGLETON = (HealthResources { }).jinit_HealthResources_0();
}

HealthResources HealthResources_getInstance()
{
        return (HealthResources_jclinit(), HealthResources_SINGLETON);
}


