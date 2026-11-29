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
import "DemoGameMidletState"

public class DemoGameMidletStateFactory : JObject
{
public:
   DemoGameMidletState NONE;
   DemoGameMidletState START_DEMO;
   DemoGameMidletState START_GAME;
   DemoGameMidletState START_INPUT_MAPPING;

   void jfields_DemoGameMidletStateFactory()
   {
    this.NONE = (DemoGameMidletState { }).jinit_DemoGameMidletState_0();
    this.START_DEMO = (DemoGameMidletState { }).jinit_DemoGameMidletState_0();
    this.START_GAME = (DemoGameMidletState { }).jinit_DemoGameMidletState_0();
    this.START_INPUT_MAPPING = (DemoGameMidletState { }).jinit_DemoGameMidletState_0();
   }
   DemoGameMidletStateFactory jinit_DemoGameMidletStateFactory_0()
   {
      jinit_JObject_0();
      jfields_DemoGameMidletStateFactory();
      {
      }
      return this;
   }
};

DemoGameMidletStateFactory DemoGameMidletStateFactory_STATE;

void DemoGameMidletStateFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DemoGameMidletStateFactory_STATE = (DemoGameMidletStateFactory { }).jinit_DemoGameMidletStateFactory_0();
}

DemoGameMidletStateFactory DemoGameMidletStateFactory_getInstance()
{
        return (DemoGameMidletStateFactory_jclinit(), DemoGameMidletStateFactory_STATE);
}


