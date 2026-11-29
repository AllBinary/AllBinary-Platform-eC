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
// package org.allbinary.android.input.api1
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VirtualKeyboard"
import "VirtualKeyboardEventListenerInterface"
import "Activity"
import "VirtualKeyboardEvent"
import "AllBinaryEventObject"

public class VirtualKeyboardAPI1 : VirtualKeyboard
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VirtualKeyboardEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || VirtualKeyboard::jimplements(jname);
   }
   VirtualKeyboardAPI1 jinit_VirtualKeyboardAPI1_1(Activity activity)
   {
      jinit_VirtualKeyboard_0();
      {
      }
      return this;
   }
   virtual void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
   {
        VirtualKeyboard::onVirtualKeyboardEvent(virtualKeyboardEvent);
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
        VirtualKeyboard::onEvent(eventObject);
   }
};

int VirtualKeyboardAPI1_MIN_API = 1;
int VirtualKeyboardAPI1_MAX_API = 2;

void VirtualKeyboardAPI1_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


