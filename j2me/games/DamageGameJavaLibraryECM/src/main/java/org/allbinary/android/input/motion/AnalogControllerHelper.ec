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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnalogControllerConfigurationFactory"
import "TimeDelayHelper"
import "CollidableDestroyableDamageableLayer"

public class AnalogControllerHelper : JObject
{
public:
   int reduceTimeFactor;
   int SCALE_VALUE;
   TimeDelayHelper rightTimeElapsedHelper;
   TimeDelayHelper leftTimeElapsedHelper;
   TimeDelayHelper downTimeElapsedHelper;
   TimeDelayHelper upTimeElapsedHelper;

   void jfields_AnalogControllerHelper()
   {
      AnalogControllerConfigurationFactory jtemp1;
    jtemp1 = AnalogControllerConfigurationFactory_getInstance();
    this.SCALE_VALUE = jtemp1.SCALE_VALUE;
    this.rightTimeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.leftTimeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.downTimeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.upTimeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
   }
   AnalogControllerHelper jinit_AnalogControllerHelper_1(int reduceTimeFactor)
   {
      jinit_JObject_0();
      jfields_AnalogControllerHelper();
      {
        this.reduceTimeFactor = reduceTimeFactor;
      }
      return this;
   }
   virtual void right(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
   {
        this.rightTimeElapsedHelper.delay = ((this.SCALE_VALUE - xAnalogValue) >> this.reduceTimeFactor);
        if (this.rightTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.right();
        }
   }
   virtual void left(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
   {
        this.leftTimeElapsedHelper.delay = ((this.SCALE_VALUE + xAnalogValue) >> this.reduceTimeFactor);
        if (this.leftTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.left();
        }
   }
   virtual void up(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
   {
        this.upTimeElapsedHelper.delay = ((this.SCALE_VALUE - xAnalogValue) >> this.reduceTimeFactor);
        if (this.upTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.up();
        }
   }
   virtual void down(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer, int xAnalogValue)
   {
        this.downTimeElapsedHelper.delay = ((this.SCALE_VALUE + xAnalogValue) >> this.reduceTimeFactor);
        if (this.downTimeElapsedHelper.isTimeTNT()) {
            collidableDestroyableDamageableLayer.down();
        }
   }
};


void AnalogControllerHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


