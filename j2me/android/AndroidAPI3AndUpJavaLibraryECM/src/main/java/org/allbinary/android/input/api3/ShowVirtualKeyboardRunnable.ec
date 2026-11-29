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
import "LogUtil"
import "Activity"
import "Context"
import "InputMethodManager"
import "ViewCompositeInterface"
import "ForcedLogUtil"
import "View"
import "CommonStrings"

public class ShowVirtualKeyboardRunnable : JObject
{
public:
   LogUtil logUtil;
   Activity activity;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_ShowVirtualKeyboardRunnable()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ShowVirtualKeyboardRunnable jinit_ShowVirtualKeyboardRunnable_1(Activity activity)
   {
      jinit_JObject_0();
      jfields_ShowVirtualKeyboardRunnable();
      {
        this.activity = activity;
      }
      return this;
   }
   virtual void run()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InputMethodManager inputMethodManager;
            JObject viewCompositeInterface;
            View view;
            inputMethodManager = ((InputMethodManager)(this.activity.getSystemService(Context_INPUT_METHOD_SERVICE)));
            viewCompositeInterface = ((JObject)(this.activity));
            if (viewCompositeInterface == null) {
                ForcedLogUtil_log(JR_lit("Activity Null"), this);
            }
            view = ((View)((void * (*)(void *))JR_method(viewCompositeInterface, "getView"))(viewCompositeInterface));
            inputMethodManager.toggleSoftInputFromWindow(view.getWindowToken(), InputMethodManager_SHOW_FORCED, 0);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void ShowVirtualKeyboardRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


