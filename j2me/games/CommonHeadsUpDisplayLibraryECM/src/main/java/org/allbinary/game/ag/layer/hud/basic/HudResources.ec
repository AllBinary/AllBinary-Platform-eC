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
// package org.allbinary.game.ag.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HudResources : JObject
{
public:
   JString RESOURCE_LIFE;
   JString RESOURCE_HEALTH;

   void jfields_HudResources()
   {
    this.RESOURCE_LIFE = JR_lit("/hud_life_10_by_10.png");
    this.RESOURCE_HEALTH = JR_lit("/hud_health_10_by_10.png");
   }
   HudResources jinit_HudResources_0()
   {
      jinit_JObject_0();
      jfields_HudResources();
      {
      }
      return this;
   }
};

HudResources HudResources_instance;

void HudResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HudResources_instance = (HudResources { }).jinit_HudResources_0();
}

HudResources HudResources_getInstance()
{
        return (HudResources_jclinit(), HudResources_instance);
}


