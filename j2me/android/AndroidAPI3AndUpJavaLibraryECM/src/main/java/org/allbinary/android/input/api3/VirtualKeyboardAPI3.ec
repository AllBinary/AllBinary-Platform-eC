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
// package org.allbinary.android.input.api3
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
import "ShowVirtualKeyboardRunnable"
import "HideVirtualKeyboardRunnable"
import "VirtualKeyboardEventHandler"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "VirtualKeyboardEvent"

public class VirtualKeyboardAPI3 : VirtualKeyboard
{
public:
   bool virtualKeyboard;
   Activity activity;
   JObject showVirtualKeyboardRunnable;
   JObject hideVirtualKeyboardRunnable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VirtualKeyboardEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || VirtualKeyboard::jimplements(jname);
   }
   VirtualKeyboardAPI3 jinit_VirtualKeyboardAPI3_1(Activity activity)
   {
      {
        VirtualKeyboardEventHandler virtualKeyboardEventHandler;
        jinit_VirtualKeyboard_0();
        this.activity = activity;
        this.showVirtualKeyboardRunnable = (ShowVirtualKeyboardRunnable { }).jinit_ShowVirtualKeyboardRunnable_1(this.activity);
        this.hideVirtualKeyboardRunnable = (HideVirtualKeyboardRunnable { }).jinit_HideVirtualKeyboardRunnable_1(this.activity);
        virtualKeyboardEventHandler = VirtualKeyboardEventHandler_getInstance();
        virtualKeyboardEventHandler.removeAllListeners();
        virtualKeyboardEventHandler.addListenerInterface(this);
      }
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
        Boolean isShow;
        isShow = ((Boolean)(virtualKeyboardEvent.getSource()));
        if (isShow.booleanValue()) {
            this.showVirtualKeyboard();
        } else {
            this.hideVirtualKeyboard();
        }
   }
   virtual void forceHide()
   {
        this.hideVirtualKeyboard();
   }
   virtual void hide()
   {
        if (this.virtualKeyboard) {
            this.forceHide();
        }
   }
   void showVirtualKeyboard()
   {
        this.activity.runOnUiThread(this.showVirtualKeyboardRunnable);
        this.virtualKeyboard = true;
   }
   void hideVirtualKeyboard()
   {
        this.activity.runOnUiThread(this.hideVirtualKeyboardRunnable);
        this.virtualKeyboard = false;
   }
};

int VirtualKeyboardAPI3_MAX_API;
int VirtualKeyboardAPI3_MIN_API = 3;

void VirtualKeyboardAPI3_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VirtualKeyboardAPI3_MAX_API = (Integer_jclinit(), Integer_MAX_VALUE);
}


