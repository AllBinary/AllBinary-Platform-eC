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
// package org.allbinary.game.ag.layer.hud.basic.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PrimitiveLongSingleton"
import "PrimitiveLongUtil"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"

public class HudTimer : JObject
{
public:
   int64 startTime;
   int64 hundredthTime;
   int64 maxTime;
   int64 modifier;
   uint16 * hundrethsString;
   int totalDigits;
   PrimitiveLongUtil primitiveLongUtil;
   uint16 * MAX;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;

   void jfields_HudTimer()
   {
      PrimitiveLongSingleton jtemp1;
    this.startTime = ((int64) (-1));
    jtemp1 = PrimitiveLongSingleton_getInstance();
    this.hundrethsString = jtemp1.ZERO;
    this.totalDigits = 1;
    this.MAX = ((uint16 *) JR_arrayOfInt(sizeof(uint16), 3, ((uint16) 'L'), ((uint16) 'O'), ((uint16) 'L')));
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
   }
   HudTimer jinit_HudTimer_1(int maxTime)
   {
      jinit_JObject_0();
      jfields_HudTimer();
      {
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(maxTime);
        this.maxTime = ((int64) maxTime);
      }
      return this;
   }
   virtual void start()
   {
        this.hundredthTime = 0LL;
        this.startTime = this.gameTickTimeDelayHelper.startTime;
   }
   virtual int64 get_()
   {
        return this.hundredthTime;
   }
   virtual void update()
   {
        int64 lastLowerTime;
        int64 currentTime;
        lastLowerTime = this.hundredthTime;
        currentTime = ((this.modifier + this.gameTickTimeDelayHelper.startTime) - this.startTime);
        if (currentTime < 0LL) {
            currentTime = 0LL;
        }
        this.hundredthTime = currentTime / 100LL;
        if (this.hundredthTime >= this.maxTime) {
            if (this.startTime > 0LL) {
                this.hundrethsString = this.MAX;
            }
        } else if (lastLowerTime != this.hundredthTime) {
            this.hundrethsString = (void *)(this.primitiveLongUtil.getCharArray(((int) this.hundredthTime)));
            this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
        }
   }
   virtual void reduce(int value)
   {
        this.modifier -= ((int64) value);
   }
   virtual void add(int value)
   {
        this.modifier += ((int64) value);
   }
   virtual uint16 * getTimeChars()
   {
        return this.hundrethsString;
   }
   virtual int getCurrentTotalDigits()
   {
        return this.totalDigits;
   }
};


void HudTimer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


