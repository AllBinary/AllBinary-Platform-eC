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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicAI"
import "SmallIntegerSingletonFactory"
import "TimeDelayHelper"
import "AllBinaryLayer"
import "GameInput"
import "TimeFiredInterface"
import "GameTickTimeDelayHelperFactory"
import "Canvas"
import "AllBinaryLayerManager"

public class TimedFireAI : BasicAI
{
public:
   TimeDelayHelper maxFireDelayTimeHelper;
   int delay;

   void jfields_TimedFireAI()
   {
    this.maxFireDelayTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
   }
   TimedFireAI jinit_TimedFireAI_3(int delay, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_TimedFireAI();
        this.delay = delay;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      GameTickTimeDelayHelper jtemp2;
        JObject timeFiredInterface;
        timeFiredInterface = ((JObject)(this.getOwnerLayerInterface()));
        jtemp2 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.maxFireDelayTimeHelper.isTime(jtemp2.startTime) && ((int64 (*)(void *))JR_method(timeFiredInterface, "getLastFireTime"))(timeFiredInterface) + this.maxFireDelayTimeHelper.delay < this.maxFireDelayTimeHelper.getStartTime()) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
            this.maxFireDelayTimeHelper.delay = this.delay;
        }
   }
};

Integer TimedFireAI_TIME;

void TimedFireAI_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   TimedFireAI_TIME = jtemp1.getAt(1);
}


