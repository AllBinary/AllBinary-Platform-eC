/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.rts.technology
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class UnitTechnologySingletonFactory : JObject
{
public:
   int damage;
   int health;
   int reload;
   int repair;
   int speed;
   UnitTechnologySingletonFactory jinit_UnitTechnologySingletonFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init()
   {
        this.setDamage(0);
        this.setHealth(0);
        this.setReload(0);
        this.setRepair(0);
        this.setSpeed(0);
   }
   virtual int getDamage()
   {
        return this.damage;
   }
   virtual void setDamage(int damage)
   {
        this.damage = damage;
   }
   virtual int getHealth()
   {
        return this.health;
   }
   virtual void setHealth(int health)
   {
        this.health = health;
   }
   virtual int getReload()
   {
        return this.reload;
   }
   virtual void setReload(int reload)
   {
        this.reload = reload;
   }
   virtual int getRepair()
   {
        return this.repair;
   }
   virtual void setRepair(int repair)
   {
        this.repair = repair;
   }
   virtual int getSpeed()
   {
        return this.speed;
   }
   virtual void setSpeed(int speed)
   {
        this.speed = speed;
   }
};

UnitTechnologySingletonFactory UnitTechnologySingletonFactory_instance;

void UnitTechnologySingletonFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UnitTechnologySingletonFactory_instance = (UnitTechnologySingletonFactory { }).jinit_UnitTechnologySingletonFactory_0();
}

UnitTechnologySingletonFactory UnitTechnologySingletonFactory_getInstance()
{
        return (UnitTechnologySingletonFactory_jclinit(), UnitTechnologySingletonFactory_instance);
}


