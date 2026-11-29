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
// package org.allbinary.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameAdStateBase"
import "VirtualKeyboardEventListenerInterface"
import "VirtualKeyboardEventHandler"
import "AdConfiguration"
import "VirtualKeyboardEvent"
import "AllBinaryEventObject"

public class GameAdState : GameAdStateBase
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VirtualKeyboardEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || GameAdStateBase::jimplements(jname);
   }
   GameAdState jinit_GameAdState_1(AdConfiguration adConfiguration)
   {
      VirtualKeyboardEventHandler jtemp1;
      {
        jinit_GameAdStateBase_1(adConfiguration);
        jtemp1 = VirtualKeyboardEventHandler_getInstance();
        jtemp1.addListenerInterface(this);
      }
      return this;
   }
   virtual void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
        GameAdStateBase::onEvent(eventObject);
   }
};


void GameAdState_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


