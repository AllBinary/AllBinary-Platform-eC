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
// package org.allbinary.game.combat.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class SimpleWeaponProperties : JObject
{
public:
   int damage;
   short dissipation;
   int range;

   SimpleWeaponProperties jinit_SimpleWeaponProperties_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void set_(SimpleWeaponProperties simpleWeaponProperties)
   {
        this.setDamage(simpleWeaponProperties.getDamage());
        this.setDissipation(simpleWeaponProperties.getDissipation());
        this.setRange(simpleWeaponProperties.getRange());
   }
   virtual void setDamage(int damage)
   {
        this.damage = damage;
   }
   virtual int getDamage()
   {
        return this.damage;
   }
   virtual void setDissipation(short dissipation)
   {
        this.dissipation = dissipation;
   }
   virtual short getDissipation()
   {
        return this.dissipation;
   }
   virtual int getRange()
   {
        return this.range;
   }
   virtual void setRange(int range)
   {
        this.range = range;
   }
};


void SimpleWeaponProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


