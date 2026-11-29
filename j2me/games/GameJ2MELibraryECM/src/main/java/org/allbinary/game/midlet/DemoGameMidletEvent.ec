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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "DemoGameMidletState"

public class DemoGameMidletEvent : AllBinaryEventObject
{
public:
   DemoGameMidletState demoGameMidletState;
   DemoGameMidletEvent jinit_DemoGameMidletEvent_2(JObject anyType, DemoGameMidletState demoGameMidletState)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.demoGameMidletState = demoGameMidletState;
      }
      return this;
   }
   virtual void init(JObject anyType)
   {
        this.setSource(anyType);
   }
   virtual void setDemoGameMidletState(DemoGameMidletState demoGameMidletState)
   {
        this.demoGameMidletState = demoGameMidletState;
   }
   virtual DemoGameMidletState getDemoGameMidletState()
   {
        return this.demoGameMidletState;
   }
};


void DemoGameMidletEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


