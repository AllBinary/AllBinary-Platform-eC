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
import "RTSInterface"
import "UnitTechnologySingletonFactory"

public class HealthTechnology : JObject
{
public:
   int level;
   int maxLevel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RTSInterface") || JObject::jimplements(jname);
   }
   HealthTechnology jinit_HealthTechnology_1(int maxLevel)
   {
      jinit_JObject_0();
      {
        this.maxLevel = maxLevel;
      }
      return this;
   }
   virtual bool isCompleted()
   {
        return false;
   }
   virtual int getPercentComplete()
   {
        return 0;
   }
   virtual int getLevel()
   {
        return this.level;
   }
   virtual int getMaxLevel()
   {
        return this.maxLevel;
   }
   virtual int getCost()
   {
        return 0;
   }
   virtual void downgrade()
   {
   }
   virtual int getDowngradeCost()
   {
        return 0;
   }
   virtual bool isDowngradeable()
   {
        return false;
   }
   virtual int getUpgradeCost()
   {
        return (this.getLevel() * this.getLevel()) * 1000;
   }
   virtual bool isUpgradeable()
   {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
   }
   virtual void upgrade()
   {
        UnitTechnologySingletonFactory unitTechnologySingletonFactory;
        this.level++;
        unitTechnologySingletonFactory = UnitTechnologySingletonFactory_getInstance();
        unitTechnologySingletonFactory.setHealth(unitTechnologySingletonFactory.getHealth() + (this.getLevel() * 100));
   }
   virtual bool isSelfUpgradeable()
   {
        return false;
   }
};


void HealthTechnology_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


