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
// package org.allbinary.logic.communication.smtp.event.modules.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserEmailEventListenerInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "EmailEvent"

public class LogUserEmailEventListenerModule : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEmailEventListenerInterface") || !strcmp(jname, "EventListener") || JObject::jimplements(jname);
   }

   void jfields_LogUserEmailEventListenerModule()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LogUserEmailEventListenerModule jinit_LogUserEmailEventListenerModule_0()
   {
      jinit_JObject_0();
      jfields_LogUserEmailEventListenerModule();
      {
      }
      return this;
   }
   virtual void onEmailSendRequest(EmailEvent userEmailInfoEvent)
   {
      LogConfigTypeFactory jtemp1;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            JString message;
            message = JR_concat(JR_ofString(JR_lit("Logging EmailEvent - Temporary Listener for debugging.\n\n")), JR_ofString(userEmailInfoEvent.toString()));
            this.logUtil.putF(message, this, JR_lit("onEmailSendRequest"));
        }
   }
};


void LogUserEmailEventListenerModule_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


