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
import "StoreFrontInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "ContextConfigurationInterface"
import "EmailServerConfigurationInterface"

public class StoreEmailInfo : BasicEmailInfo
{
public:
   LogUtil logUtil;
   JObject storeFrontInterface;

   void jfields_StoreEmailInfo()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreEmailInfo jinit_StoreEmailInfo_3(JObject storeFrontInterface, JString subject, JString textBody)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_BasicEmailInfo_2(subject, textBody);
        jfields_StoreEmailInfo();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.storeFrontInterface = storeFrontInterface;
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        JObject contextConfigurationInterface;
        JObject emailServerConfigurationInterface;
        contextConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(this.storeFrontInterface, "getContextConfigurationInterface"))(this.storeFrontInterface));
        emailServerConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(contextConfigurationInterface, "getEmailServerConfigurationInterface"))(contextConfigurationInterface));
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface);
   }
};


void StoreEmailInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


