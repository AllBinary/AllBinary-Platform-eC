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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LockedResources : JObject
{
public:
   JString LOCKED_DEMO_GAME_FEATURE_RESOURCE;

   void jfields_LockedResources()
   {
    this.LOCKED_DEMO_GAME_FEATURE_RESOURCE = JR_lit("/locked_demo_game_feature_64_by_64.png");
   }

   LockedResources jinit_LockedResources_0()
   {
      jinit_JObject_0();
      jfields_LockedResources();
      return this;
   }
};

LockedResources LockedResources_instance;

void LockedResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LockedResources_instance = (LockedResources { }).jinit_LockedResources_0();
}

LockedResources LockedResources_getInstance()
{
        return (LockedResources_jclinit(), LockedResources_instance);
}


