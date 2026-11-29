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
// package org.allbinary.business.user.modules.admin.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdminConfigurationInterface"
import "LogUtil"
import "CommonStrings"
import "ContextConfigurationInterface"
import "ContextConfigurationInterfaceFactory"
import "AdminConfigurationData"
import "RequestParams"
import "HttpServletRequest"
import "HashMap"
import "ContextConfiguration"
import "ContextConfigurationDomDocumentMapping"
import "CryptFileWriter"
import "ContextConfigurationData"
import "ContextConfigurationPathUtil"

public class AdminConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject contextConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdminConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_AdminConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   AdminConfiguration jinit_AdminConfiguration_0()
   {
      ContextConfigurationInterfaceFactory jtemp1;
      jinit_JObject_0();
      jfields_AdminConfiguration();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        jtemp1 = ContextConfigurationInterfaceFactory_getInstance();
        this.contextConfigurationInterface = jtemp1.getInstance1((AdminConfigurationData_jclinit(), AdminConfigurationData_CONTEXTNAME));
      }
      return this;
   }
   AdminConfiguration jinit_AdminConfiguration_1_HttpServletRequest(HttpServletRequest request)
   {
      RequestParams jtemp2;
      jinit_JObject_0();
      jfields_AdminConfiguration();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(request);
        this.getFormData(jtemp2.toHashMap());
      }
      return this;
   }
   AdminConfiguration jinit_AdminConfiguration_1_HashMap(HashMap storeHashMap)
   {
      jinit_JObject_0();
      jfields_AdminConfiguration();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.getFormData(storeHashMap);
      }
      return this;
   }
   void getFormData(HashMap storeHashMap)
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getFormData"));
        this.setContextConfigurationInterface(((JObject)((ContextConfiguration { }).jinit_ContextConfiguration_1(storeHashMap))));
   }
   virtual void write()
   {
      ContextConfigurationData jtemp3;
      ContextConfigurationData jtemp4;
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping;
        CryptFileWriter cryptFileWriter;
        contextConfigurationDomDocumentMapping = (ContextConfigurationDomDocumentMapping { }).jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface());
        jtemp3 = ContextConfigurationData_getInstance();
        jtemp4 = ContextConfigurationData_getInstance();
        cryptFileWriter = (CryptFileWriter { }).jinit_CryptFileWriter_2(jtemp3.UNCRYPTED_EXTENSION, jtemp4.ENCRYPTED_EXTENSION);
        cryptFileWriter.write(ContextConfigurationPathUtil_getAbPath((AdminConfigurationData_jclinit(), AdminConfigurationData_CONTEXTNAME)), contextConfigurationDomDocumentMapping.toXmlDoc());
   }
   virtual JObject getContextConfigurationInterface()
   {
        return this.contextConfigurationInterface;
   }
   virtual void setContextConfigurationInterface(JObject contextConfigurationInterface)
   {
        this.contextConfigurationInterface = contextConfigurationInterface;
   }
};


void AdminConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


