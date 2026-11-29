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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HealthInterface"
import "NullHealthListener"
import "HealthListenerInterface"
import "StringMaker"
import "CommonSeps"
import "ForcedLogUtil"

public class Health : JObject
{
public:
   int health;
   int maxHealth;
   JObject healthListenerInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HealthInterface") || JObject::jimplements(jname);
   }

   void jfields_Health()
   {
    this.healthListenerInterface = (NullHealthListener_jclinit(), NullHealthListener_NULL_HEALTH_LISTENER);
   }
   Health jinit_Health_1(int maxHealth)
   {
      jinit_JObject_0();
      jfields_Health();
      {
        this.setMaxHealth(maxHealth);
        this.setHealth(maxHealth);
      }
      return this;
   }
   virtual void heal(int ahealth)
   {
        int newHealth;
        newHealth = this.getHealth() + ahealth;
        if (newHealth > this.getMaxHealth()) {
            this.setHealth(this.getMaxHealth());
        } else {
            this.setHealth(newHealth);
        }
   }
   virtual void healMax()
   {
        this.setHealth(this.getMaxHealth());
   }
   virtual bool isDamaged()
   {
        if (this.getHealth() != this.getMaxHealth()) {
            return true;
        } else {
            return false;
        }
   }
   virtual void damage(int ahealth)
   {
      CommonSeps jtemp1;
        int health;
        if (ahealth < 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("******* Trying to heal when damaging. Damage: "));
            stringBuffer.appendint(ahealth);
            jtemp1 = CommonSeps_getInstance();
            stringBuffer.append(jtemp1.SPACE);
            stringBuffer.append(this.toString());
            ForcedLogUtil_log(stringBuffer.toString(), this);
            return;
        }
        health = this.getHealth() - ahealth;
        this.setHealth(health);
   }
   virtual bool isAlive()
   {
        if (this.getHealth() <= 0) {
            return false;
        } else {
            return true;
        }
   }
   virtual int getMaxHealth()
   {
        return this.maxHealth;
   }
   virtual void setMaxHealth(int maxHealth)
   {
        this.maxHealth = maxHealth;
   }
   virtual void setHealth(int health)
   {
        if (health > this.getMaxHealth()) {
            this.health = this.getMaxHealth();
        } else if (health < 0) {
            this.health = 0;
        } else {
            this.health = health;
        }
        if (this.healthListenerInterface != null) {
            ((void (*)(void *))JR_method(this.healthListenerInterface, "onHealthChange"))(this.healthListenerInterface);
        }
   }
   virtual int getHealth()
   {
        return this.health;
   }
   virtual void addListener(JObject healthGraphic)
   {
        this.healthListenerInterface = healthGraphic;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append((Health_jclinit(), Health_HEALTH_LABEL));
        stringBuffer.appendint(this.health);
        stringBuffer.append((Health_jclinit(), Health_MAX_HEALTH_LABEL));
        stringBuffer.appendint(this.maxHealth);
        return stringBuffer.toString();
   }
};

Health Health_NULL_HEALTH;
JString Health_NAME;
JString Health_HEALTH_LABEL;
JString Health_MAX_HEALTH_LABEL;

void Health_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Health_NULL_HEALTH = (Health { }).jinit_Health_1(0);
   
   Health_NAME = JR_lit("Health Resource");
   
   Health_HEALTH_LABEL = JR_lit("Health: ");
   
   Health_MAX_HEALTH_LABEL = JR_lit(" Max: ");
}


