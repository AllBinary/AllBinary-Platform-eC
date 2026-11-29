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
// package org.allbinary.game.combat
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DamageableBaseBehavior"
import "DestroyableBaseBehavior"

public class CombatBaseBehavior : JObject
{
public:
   DamageableBaseBehavior damageableBaseBehavior;
   DestroyableBaseBehavior destroyableBaseBehavior;
   bool readyForExplosion;
   CombatBaseBehavior jinit_CombatBaseBehavior_2(DamageableBaseBehavior damageableBaseBehavior, DestroyableBaseBehavior destroyableBaseBehavior)
   {
      jinit_JObject_0();
      {
        this.damageableBaseBehavior = damageableBaseBehavior;
        this.destroyableBaseBehavior = destroyableBaseBehavior;
      }
      return this;
   }
   virtual DamageableBaseBehavior getDamageableBaseBehavior()
   {
        return this.damageableBaseBehavior;
   }
   virtual DestroyableBaseBehavior getDestroyableBaseBehavior()
   {
        return this.destroyableBaseBehavior;
   }
   virtual bool isReadyForExplosion()
   {
        return this.readyForExplosion;
   }
   virtual void setReadyForExplosion(bool readyForExplosion)
   {
        this.readyForExplosion = readyForExplosion;
   }
};

CombatBaseBehavior CombatBaseBehavior_NULL_COMBAT_BEHAVIOR;

void CombatBaseBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CombatBaseBehavior_NULL_COMBAT_BEHAVIOR = (CombatBaseBehavior { }).jinit_CombatBaseBehavior_2(DamageableBaseBehavior_getInstance(), DestroyableBaseBehavior_getInstance());
}


