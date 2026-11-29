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
// package org.allbinary.logic.communication.smtp.event.modules.event.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserEmailEventListenerInterface"
import "LogUtil"
import "UserInterface"
import "BasicEmail"
import "EmailQueueFactory"
import "EmailInterface"
import "EmailEvent"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class UserEmailEventListenerModule : JObject
{
public:
   LogUtil logUtil;
   JObject userInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEmailEventListenerInterface") || !strcmp(jname, "EventListener") || JObject::jimplements(jname);
   }

   void jfields_UserEmailEventListenerModule()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UserEmailEventListenerModule jinit_UserEmailEventListenerModule_1(JObject userInterface)
   {
      jinit_JObject_0();
      jfields_UserEmailEventListenerModule();
      {
        this.userInterface = userInterface;
      }
      return this;
   }
   virtual void onEmailSendFailure(EmailEvent emailEvent)
   {
      JObject jtemp1;
        JString to;
        BasicEmail email;
        to = ((JString)((void * (*)(void *))JR_method(this.userInterface, "getSecondaryEmail"))(this.userInterface));
        email = (BasicEmail { }).jinit_BasicEmail_2(emailEvent.getEmailInfo(), to);
        jtemp1 = EmailQueueFactory_getInstance();
        ((bool (*)(void *, void *))JR_method(jtemp1, "offer"))(jtemp1, ((JObject)(email.getEmail())));
   }
   virtual void onEmailSendRequest(EmailEvent emailEvent)
   {
      LogConfigTypeFactory jtemp2;
      JObject jtemp3;
        JString to;
        BasicEmail email;
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Add Email To Que For Sending: ")), JR_ofString(emailEvent.toString())), this, JR_lit("onEmailSendRequest"));
        }
        to = ((JString)((void * (*)(void *))JR_method(this.userInterface, "getMainEmail"))(this.userInterface));
        email = (BasicEmail { }).jinit_BasicEmail_2(emailEvent.getEmailInfo(), to);
        jtemp3 = EmailQueueFactory_getInstance();
        ((bool (*)(void *, void *))JR_method(jtemp3, "offer"))(jtemp3, ((JObject)(email.getEmail())));
   }
};


void UserEmailEventListenerModule_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


