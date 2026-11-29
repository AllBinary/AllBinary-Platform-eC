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
import "Aggression"

public class Driver : JObject
{
public:
   Integer turnSpeed;
   Integer trackPathSelectionSkill;
   Aggression aggression;

   void jfields_Driver()
   {
      SmallIntegerSingletonFactory jtemp6;
      SmallIntegerSingletonFactory jtemp7;
    jtemp6 = SmallIntegerSingletonFactory_getInstance();
    this.turnSpeed = jtemp6.getAt(0);
    jtemp7 = SmallIntegerSingletonFactory_getInstance();
    this.trackPathSelectionSkill = jtemp7.getAt(0);
   }
   Driver jinit_Driver_3(Integer turnSpeed, Integer trackPathSelectionSkill, Aggression aggression)
   {
      jinit_JObject_0();
      jfields_Driver();
      {
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        this.aggression = aggression;
      }
      return this;
   }
   virtual Integer getTurnSpeed()
   {
        return this.turnSpeed;
   }
   virtual void setTurnSpeed(Integer turnSpeed)
   {
        this.turnSpeed = turnSpeed;
   }
   virtual Integer getTrackPathSelectionSkill()
   {
        return this.trackPathSelectionSkill;
   }
   virtual void setTrackPathSelectionSkill(Integer trackPathSelectionSkill)
   {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
   }
   virtual Aggression getAggression()
   {
        return this.aggression;
   }
   virtual void setAggression(Aggression aggression)
   {
        this.aggression = aggression;
   }
};

Driver Driver_NULL_DRIVER;

void Driver_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      SmallIntegerSingletonFactory jtemp3;
      SmallIntegerSingletonFactory jtemp4;
      SmallIntegerSingletonFactory jtemp5;
   if (jdone) return;
   jdone = true;
   jtemp3 = SmallIntegerSingletonFactory_getInstance();
    jtemp4 = SmallIntegerSingletonFactory_getInstance();
    jtemp5 = SmallIntegerSingletonFactory_getInstance();
    jtemp1 = SmallIntegerSingletonFactory_getInstance();
    jtemp2 = SmallIntegerSingletonFactory_getInstance();
    
   Driver_NULL_DRIVER = (Driver { }).jinit_Driver_3(jtemp1.getAt(0), jtemp2.getAt(0), (Aggression { }).jinit_Aggression_3(jtemp3.getAt(0), jtemp4.getAt(0), jtemp5.getAt(0)));
}


