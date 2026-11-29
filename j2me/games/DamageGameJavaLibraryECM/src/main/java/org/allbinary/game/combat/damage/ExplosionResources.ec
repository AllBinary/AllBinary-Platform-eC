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
// package org.allbinary.game.combat.damage
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ExplosionResources : JObject
{
public:
   JString EXPLOSION_90_RESOURCE;
   JString EXPLOSION_60_RESOURCE;
   JString HALF_EXPLOSION_RESOURCE;
   JString THIRD_EXPLOSION_RESOURCE;

   void jfields_ExplosionResources()
   {
    this.EXPLOSION_90_RESOURCE = JR_lit("/explosion_sprite_90_by_90.png");
    this.EXPLOSION_60_RESOURCE = JR_lit("/explosion_sprite_60_by_60.png");
    this.HALF_EXPLOSION_RESOURCE = JR_lit("/explosion_sprite_30_by_30.png");
    this.THIRD_EXPLOSION_RESOURCE = JR_lit("/explosion_sprite_15_by_15.png");
   }
   ExplosionResources jinit_ExplosionResources_0()
   {
      jinit_JObject_0();
      jfields_ExplosionResources();
      {
      }
      return this;
   }
};

ExplosionResources ExplosionResources_instance;

void ExplosionResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ExplosionResources_instance = (ExplosionResources { }).jinit_ExplosionResources_0();
}

ExplosionResources ExplosionResources_getInstance()
{
        return (ExplosionResources_jclinit(), ExplosionResources_instance);
}


