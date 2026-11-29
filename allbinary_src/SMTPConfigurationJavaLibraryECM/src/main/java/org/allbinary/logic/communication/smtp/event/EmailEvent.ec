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
// package org.allbinary.logic.communication.smtp.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventObject"
import "EmailInfo"
import "UserEmailEventNameData"
import "StringMaker"

public class EmailEvent : EventObject
{
public:
   EmailInfo emailInfo;
   UserEmailEventNameData userEmailEventNameData;
   int attempts;
   EmailEvent jinit_EmailEvent_4(JObject emailEventHandler, UserEmailEventNameData userEmailEventNameData, EmailInfo emailInfo, int attempts)
   {
      {
        jinit_EventObject_1(emailEventHandler);
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
      }
      return this;
   }
   virtual EmailInfo getEmailInfo()
   {
        return this.emailInfo;
   }
   virtual int getAttempts()
   {
        return this.attempts;
   }
   virtual void setAttempts(int attempts)
   {
        this.attempts = attempts;
   }
   virtual JString toString()
   {
      EmailInfo jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("EmailEvent Log: \n"));
        stringBuffer.append(JR_lit("Event Name: "));
        stringBuffer.append(this.userEmailEventNameData.toString());
        jtemp1 = this.getEmailInfo();
        stringBuffer.append(jtemp1.toString());
        stringBuffer.append(JR_lit("\nNumber of Attempts: "));
        stringBuffer.appendint(this.getAttempts());
        return stringBuffer.toString();
   }
};


void EmailEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


