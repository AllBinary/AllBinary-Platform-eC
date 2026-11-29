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
// package org.allbinary.game.ag.layer.pickup.life
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LifeResources : JObject
{
public:
   JString RESOURCE;

   void jfields_LifeResources()
   {
    this.RESOURCE = JR_lit("life_drop_20_by_20.png");
   }
   LifeResources jinit_LifeResources_0()
   {
      jinit_JObject_0();
      jfields_LifeResources();
      {
      }
      return this;
   }
};

LifeResources LifeResources_SINGLETON;

void LifeResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LifeResources_SINGLETON = (LifeResources { }).jinit_LifeResources_0();
}

LifeResources LifeResources_getInstance()
{
        return (LifeResources_jclinit(), LifeResources_SINGLETON);
}


