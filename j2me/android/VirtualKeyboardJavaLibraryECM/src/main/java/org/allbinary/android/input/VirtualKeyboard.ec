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
// package org.allbinary.android.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "VirtualKeyboardEvent"

public class VirtualKeyboard : JObject
{
public:

   VirtualKeyboard jinit_VirtualKeyboard_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
   {
   }
   virtual void forceHide()
   {
   }
   virtual void hide()
   {
   }
};

VirtualKeyboard VirtualKeyboard_NULL_VIRTUAL_KEYBOARD;

void VirtualKeyboard_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VirtualKeyboard_NULL_VIRTUAL_KEYBOARD = (VirtualKeyboard { }).jinit_VirtualKeyboard_0();
}


