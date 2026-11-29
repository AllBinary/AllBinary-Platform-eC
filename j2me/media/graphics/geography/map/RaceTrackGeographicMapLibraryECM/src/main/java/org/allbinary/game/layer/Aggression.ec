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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SmallIntegerSingletonFactory"

public class Aggression : JObject
{
public:
   Integer ram;
   Integer projectile;
   Integer drops;

   void jfields_Aggression()
   {
      SmallIntegerSingletonFactory jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      SmallIntegerSingletonFactory jtemp3;
    jtemp1 = SmallIntegerSingletonFactory_getInstance();
    this.ram = jtemp1.getAt(0);
    jtemp2 = SmallIntegerSingletonFactory_getInstance();
    this.projectile = jtemp2.getAt(0);
    jtemp3 = SmallIntegerSingletonFactory_getInstance();
    this.drops = jtemp3.getAt(0);
   }
   Aggression jinit_Aggression_3(Integer ram, Integer projectile, Integer drops)
   {
      jinit_JObject_0();
      jfields_Aggression();
      {
        this.setRam(ram);
        this.setProjectile(projectile);
        this.setDrops(drops);
      }
      return this;
   }
   virtual Integer getRam()
   {
        return this.ram;
   }
   virtual void setRam(Integer ram)
   {
        this.ram = ram;
   }
   virtual Integer getProjectile()
   {
        return this.projectile;
   }
   virtual void setProjectile(Integer projectile)
   {
        this.projectile = projectile;
   }
   virtual Integer getDrops()
   {
        return this.drops;
   }
   virtual void setDrops(Integer drops)
   {
        this.drops = drops;
   }
};


void Aggression_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


