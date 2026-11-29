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
import "LogUtil"
import "DamageableInterface"
import "CollidableDestroyableDamageableLayer"
import "StringMaker"
import "CollidableCompositeLayer"

public class DamageUtil : JObject
{
public:
   LogUtil logUtil;
   JString COLLIDE;

   void jfields_DamageUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.COLLIDE = JR_lit("collide");
   }
   DamageUtil jinit_DamageUtil_0()
   {
      jinit_JObject_0();
      jfields_DamageUtil();
      {
      }
      return this;
   }
   virtual void process(JObject damageableInterface, JObject damageableInterface2)
   {
        ((void (*)(void *, int, int))JR_method(damageableInterface, "damage"))(damageableInterface, ((int (*)(void *, int))JR_method(damageableInterface2, "getDamage"))(damageableInterface2, 0), 0);
   }
   virtual void debugDamage(CollidableCompositeLayer collidableInterfaceCompositeInterface1, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
        int damage;
        collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(collidableInterfaceCompositeInterface));
        damage = collidableDestroyableDamageableLayer.getDamage(0);
        if (damage > 20000) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Collision "));
            stringBuffer.append(collidableInterfaceCompositeInterface1.toString());
            stringBuffer.append(JR_lit(" with: "));
            stringBuffer.append(collidableInterfaceCompositeInterface.toString());
            stringBuffer.append(JR_lit(" damage: "));
            stringBuffer.appendint(damage);
            this.logUtil.putF(stringBuffer.toString(), collidableInterfaceCompositeInterface1, this.COLLIDE);
        }
   }
};

DamageUtil DamageUtil_instance;

void DamageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DamageUtil_instance = (DamageUtil { }).jinit_DamageUtil_0();
}

DamageUtil DamageUtil_getInstance()
{
        return (DamageUtil_jclinit(), DamageUtil_instance);
}


