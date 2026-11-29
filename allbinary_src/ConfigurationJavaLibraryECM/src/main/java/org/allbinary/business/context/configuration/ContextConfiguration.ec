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
// package org.allbinary.business.context.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ContextConfigurationInterface"
import "LogUtil"
import "CommonStrings"
import "EmailServerConfigurationInterface"
import "EmailServerConfiguration"
import "HashMap"

public class ContextConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject emailServerConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ContextConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_ContextConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ContextConfiguration jinit_ContextConfiguration_0()
   {
      jinit_JObject_0();
      jfields_ContextConfiguration();
      {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("ContextConfiguration"));
        this.setEmailServerConfigurationInterface(((JObject)((EmailServerConfiguration { }).jinit_EmailServerConfiguration_0())));
      }
      return this;
   }
   ContextConfiguration jinit_ContextConfiguration_1(HashMap hashMap)
   {
      jinit_JObject_0();
      jfields_ContextConfiguration();
      {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("ContextConfiguration(HashMap)"));
        this.setEmailServerConfigurationInterface(((JObject)((EmailServerConfiguration { }).jinit_EmailServerConfiguration_1(hashMap))));
      }
      return this;
   }
   virtual JObject getEmailServerConfigurationInterface()
   {
        return this.emailServerConfigurationInterface;
   }
   virtual void setEmailServerConfigurationInterface(JObject emailServerConfigurationInterface)
   {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
   }
};


void ContextConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


