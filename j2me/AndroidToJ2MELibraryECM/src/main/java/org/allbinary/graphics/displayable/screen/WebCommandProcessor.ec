/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AboutCommandProcessor"
import "BasicArrayListD"
import "BasicArrayList"
import "Context"
import "Intent"
import "TsUtil"
import "CommonStrings"
import "CommandListener"
import "Command"
import "Canvas"

public class WebCommandProcessor : JObject
{
public:
   LogUtil logUtil;
   AboutCommandProcessor aboutCommandProcessor;
   JString WEB_VIEW_ACTIVITY;
   BasicArrayList list;

   void jfields_WebCommandProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.aboutCommandProcessor = AboutCommandProcessor_getInstance();
    this.WEB_VIEW_ACTIVITY = JR_lit("org.allbinary.android.activity.WebViewActivity");
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   WebCommandProcessor jinit_WebCommandProcessor_0()
   {
      jinit_JObject_0();
      jfields_WebCommandProcessor();
      return this;
   }
   virtual void process(JObject midletCommandListener, Command command, Canvas canvas)
   {
      ClassLoader jtemp1;
      TsUtil jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Context context;
            Intent intent;
            context = ((Context)(this.aboutCommandProcessor.getContext()));
            jtemp2 = TsUtil_getInstance();
            jtemp1 = jtemp2.getClassClassLoader(this);
            intent = (Intent { }).jinit_Intent_2(context, jtemp1.loadClass(this.WEB_VIEW_ACTIVITY));
            intent.putExtra(this.aboutCommandProcessor.URL_, ((JString)(this.list.removeAt(0))));
            intent.setFlags(Intent_FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(ClassNotFoundException))) {
            ClassNotFoundException e = (ClassNotFoundException)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("process"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

WebCommandProcessor WebCommandProcessor_instance;

void WebCommandProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WebCommandProcessor_instance = (WebCommandProcessor { }).jinit_WebCommandProcessor_0();
}

WebCommandProcessor WebCommandProcessor_getInstance()
{
        return (WebCommandProcessor_jclinit(), WebCommandProcessor_instance);
}


