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
// package org.allbinary.logic.communication.smtp.configuration.server
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EmailServerConfigurationInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StringUtil"
import "EmailServerConfigurationData"
import "HashMap"

public class EmailServerConfiguration : JObject
{
public:
   LogUtil logUtil;
   JString accountName;
   JString password;
   JString smtpServer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmailServerConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_EmailServerConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EmailServerConfiguration jinit_EmailServerConfiguration_0()
   {
      LogConfigTypeFactory jtemp1;
      StringUtil jtemp2;
      jinit_JObject_0();
      jfields_EmailServerConfiguration();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        jtemp2 = StringUtil_getInstance();
        this.setSmtpServer(jtemp2.EMPTY_STRING);
      }
      return this;
   }
   EmailServerConfiguration jinit_EmailServerConfiguration_1(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_EmailServerConfiguration();
      {
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, JR_lit("EmailServerConfiguration(HashMap)"));
        }
        this.setAccountName(((JString)(hashMap.get_((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_ACCOUNT)))));
        this.setPassword(((JString)(hashMap.get_((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_PASSWORD)))));
        this.setSmtpServer(((JString)(hashMap.get_((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_SERVER)))));
        this.log();
      }
      return this;
   }
   EmailServerConfiguration jinit_EmailServerConfiguration_3(JString account, JString password, JString server)
   {
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_EmailServerConfiguration();
      {
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, JR_lit("EmailServerConfiguration(HashMap)"));
        }
        this.setAccountName(account);
        this.setPassword(password);
        this.setSmtpServer(server);
        this.log();
      }
      return this;
   }
   virtual void setSmtpServer(JString value)
   {
        this.smtpServer = value;
   }
   virtual JString getSmtpServer()
   {
        return this.smtpServer;
   }
   virtual JString getAccountName()
   {
        return this.accountName;
   }
   virtual void setAccountName(JString accountName)
   {
        this.accountName = accountName;
   }
   virtual JString getPassword()
   {
        return this.password;
   }
   virtual void setPassword(JString password)
   {
        this.password = password;
   }
   virtual void log()
   {
      LogConfigTypeFactory jtemp5;
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.EMAILLOGGING)) {
            this.logUtil.putF(this.toString(), this, JR_lit("EmailServerConfiguration"));
        }
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Email Server Configuration:\n")), JR_ofString(JR_lit("Smtp Server: \n")))), JR_ofObject(this.getSmtpServer()))), JR_ofString(JR_lit("\nAccount Name: ")))), JR_ofObject(this.getAccountName()))), JR_ofString(JR_lit("\nPassword: ")))), JR_ofObject(this.getPassword()));
   }
};


void EmailServerConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


