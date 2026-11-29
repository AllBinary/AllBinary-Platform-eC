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
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInfoSingleton"
import "GameAdStateFactory"
import "GameAdState"

public class BottomLimiter : JObject
{
public:
   int bottom;
   int deltaY;
   int lower;
   int higher;
   BottomLimiter jinit_BottomLimiter_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init(int lower, int higher)
   {
        this.lower = lower;
        this.higher = higher;
   }
   virtual void update()
   {
      GameAdStateFactory jtemp1;
        DisplayInfoSingleton displayInfo;
        GameAdState gameAdState;
        displayInfo = DisplayInfoSingleton_getInstance();
        jtemp1 = GameAdStateFactory_getInstance();
        gameAdState = jtemp1.getCurrentInstance();
        if (gameAdState.isShowingAt()) {
            this.deltaY = this.higher;
        } else {
            this.deltaY = this.lower;
        }
        this.bottom = displayInfo.getLastHeight() - this.deltaY;
   }
   virtual int getDeltaY()
   {
        return this.deltaY;
   }
   virtual int getBottom()
   {
        return this.bottom;
   }
};

BottomLimiter BottomLimiter_instance;

void BottomLimiter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BottomLimiter_instance = (BottomLimiter { }).jinit_BottomLimiter_0();
}

BottomLimiter BottomLimiter_getInstance()
{
        return (BottomLimiter_jclinit(), BottomLimiter_instance);
}


