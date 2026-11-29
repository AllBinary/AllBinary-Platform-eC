/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android.activity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Activity"
import "GameFeatureListenerInterface"
import "GameInitializedListenerInterface"
import "SimpleProgressActivityInterface"
import "KeyInputViewCompositeInterface"
import "GenericMotionEventVerifyInterface"
import "GameFeatureEvent"
import "AllBinaryEventObject"
import "GameInitializedEvent"
import "View"
import "MotionEvent"

public class MidletActivityBase : Activity
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameFeatureListenerInterface") || !strcmp(jname, "GameInitializedListenerInterface") || !strcmp(jname, "SimpleProgressActivityInterface") || !strcmp(jname, "KeyInputViewCompositeInterface") || !strcmp(jname, "GenericMotionEventVerifyInterface") || !strcmp(jname, "EventListenerInterface") || !strcmp(jname, "ViewCompositeInterface") || Activity::jimplements(jname);
   }

   MidletActivityBase jinit_MidletActivityBase_0()
   {
      jinit_Activity_0();
      return this;
   }
   virtual void onGameFeatureChange(GameFeatureEvent gameFeatureEvent)
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
   }
   virtual void onGameInitialized(GameInitializedEvent gameInitializedEvent)
   {
   }
   virtual void onSetProgress(int value, JString text)
   {
   }
   virtual void onDismissProgress(int * animationSequence)
   {
   }
   virtual void onShowProgress(bool indeterminate, int * animationSequence)
   {
   }
   virtual View getRootView()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual View getView()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setKeyInputView(View keyInputView)
   {
   }
   virtual bool onGenericMotionEvent(MotionEvent event)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void MidletActivityBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


