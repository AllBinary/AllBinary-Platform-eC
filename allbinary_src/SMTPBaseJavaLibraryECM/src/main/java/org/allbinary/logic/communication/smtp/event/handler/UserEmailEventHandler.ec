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
// package org.allbinary.logic.communication.smtp.event.handler
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "EmailInfo"
import "UserEmailEventNameData"
import "BasicArrayListD"
import "UserEmailEventListenerInterface"
import "EmailEvent"

public class UserEmailEventHandler : JObject
{
public:
   BasicArrayList emailVector;
   EmailInfo emailInfo;
   UserEmailEventNameData userEmailEventNameData;
   UserEmailEventHandler jinit_UserEmailEventHandler_0()
   {
      jinit_JObject_0();
      {
        this.emailVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void receiveEmailInfo(UserEmailEventNameData userEmailEventNameData, EmailInfo emailInfo)
   {
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
        this.fireEmailEvent();
   }
   virtual void addListener_1_BasicArrayList(BasicArrayList vector)
   {
        int size;
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject userEmailEventListenerInterface;
            userEmailEventListenerInterface = ((JObject)(vector.get_(index)));
            this.addListener_1_UserEmailEventListenerInterface(userEmailEventListenerInterface);
        } }
   }
   virtual void addListener_1_UserEmailEventListenerInterface(JObject emailEventListenerInterface)
   {
        this.emailVector.add(emailEventListenerInterface);
   }
   virtual void removeListener(JObject emailEventListenerInterface)
   {
        this.emailVector.remove(emailEventListenerInterface);
   }
   virtual void fireEmailEvent()
   {
        EmailEvent emailEvent;
        int size;
        emailEvent = (EmailEvent { }).jinit_EmailEvent_4(this, this.userEmailEventNameData, this.emailInfo, 0);
        size = this.emailVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject emailEventListenerInterface;
            emailEventListenerInterface = ((JObject)(this.emailVector.get_(index)));
            ((void (*)(void *, void *))JR_method(emailEventListenerInterface, "onEmailSendRequest"))(emailEventListenerInterface, emailEvent);
        } }
   }
};


void UserEmailEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


