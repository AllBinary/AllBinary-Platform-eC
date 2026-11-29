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
import "BasicEmailInfo"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "AdminConfiguration"
import "AdminConfigurationInterface"
import "ContextConfigurationInterface"
import "EmailServerConfigurationInterface"

public class AdminEmailInfo : BasicEmailInfo
{
public:
   LogUtil logUtil;

   void jfields_AdminEmailInfo()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AdminEmailInfo jinit_AdminEmailInfo_2(JString subject, JString textBody)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_BasicEmailInfo_2(subject, textBody);
        jfields_AdminEmailInfo();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        JObject adminConfigurationInterface;
        JObject contextConfigurationInterface;
        JObject emailServerConfigurationInterface;
        adminConfigurationInterface = ((JObject)((AdminConfiguration { }).jinit_AdminConfiguration_0()));
        contextConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(adminConfigurationInterface, "getContextConfigurationInterface"))(adminConfigurationInterface));
        emailServerConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(contextConfigurationInterface, "getEmailServerConfigurationInterface"))(contextConfigurationInterface));
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface);
   }
};


void AdminEmailInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


