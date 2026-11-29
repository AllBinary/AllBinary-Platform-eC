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
// package org.allbinary.logic.communication.smtp.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "EmailServerConfigurationInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StringMaker"
import "CommonSeps"

public class BasicEmailInfo : JObject
{
public:
   LogUtil logUtil;
   JString subject;
   JString textBody;
   JObject emailServerConfigurationInterface;

   void jfields_BasicEmailInfo()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicEmailInfo jinit_BasicEmailInfo_2(JString subject, JString textBody)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_BasicEmailInfo();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.subject = subject;
        this.textBody = textBody;
      }
      return this;
   }
   virtual JString getSubject()
   {
        return this.subject;
   }
   virtual JString getTextBody()
   {
        return this.textBody;
   }
   virtual JObject getEmailServerConfigurationInterface()
   {
        return this.emailServerConfigurationInterface;
   }
   virtual void setEmailServerConfigurationInterface(JObject emailServerConfigurationInterface)
   {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
   }
   virtual JString toString()
   {
      JObject jtemp2;
      CommonSeps jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = this.getEmailServerConfigurationInterface();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp2, "toString"))(jtemp2)));
        jtemp3 = CommonSeps_getInstance();
        stringBuffer.append(jtemp3.NEW_LINE);
        stringBuffer.append(JR_lit("Subject: \n"));
        stringBuffer.append(this.getSubject());
        stringBuffer.append(JR_lit("\nText Body: \n"));
        stringBuffer.append(this.getTextBody());
        return stringBuffer.toString();
   }
   virtual void init()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void BasicEmailInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


