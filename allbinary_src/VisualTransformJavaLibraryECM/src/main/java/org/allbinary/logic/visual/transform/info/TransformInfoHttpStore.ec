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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoHttp"
import "TransformInfoHttpStoreInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "PageContext"
import "StringMaker"
import "StoreFrontData"
import "StoreFrontInterface"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbPath"

public class TransformInfoHttpStore : TransformInfoHttp
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoHttpStoreInterface") || !strcmp(jname, "TransformInfoHttpInterface") || !strcmp(jname, "TransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || TransformInfoHttp::jimplements(jname);
   }

   void jfields_TransformInfoHttpStore()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoHttpStore jinit_TransformInfoHttpStore_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_TransformInfoHttp_3_HashMapPageContextboolean(propertiesHashMap, pageContext, true);
        jfields_TransformInfoHttpStore();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   TransformInfoHttpStore jinit_TransformInfoHttpStore_3_HashMapHashMapPageContext(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp2;
      StoreFrontData jtemp3;
      {
        jinit_TransformInfoHttp_3_HashMapHashMapPageContext(databaseHashMap, propertiesHashMap, pageContext);
        jfields_TransformInfoHttpStore();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Database HashMap: "));
            stringBuffer.append(databaseHashMap.toString());
            stringBuffer.append(JR_lit("\nProperties HashMap: "));
            stringBuffer.append(propertiesHashMap.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("Constructor(HashMap, HashMap , PageContext)"));
        }
        jtemp3 = StoreFrontData_getInstance();
        this.setStoreName(((JString)(databaseHashMap.get_(jtemp3.NAME))));
      }
      return this;
   }
   TransformInfoHttpStore jinit_TransformInfoHttpStore_3_StoreFrontInterfaceHashMapPageContext(JObject storeFrontInterface, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp4;
      {
        jinit_TransformInfoHttp_2(propertiesHashMap, pageContext);
        jfields_TransformInfoHttpStore();
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
      }
      return this;
   }
   JString getPath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp5;
      AbPathData jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp5 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp5.XSLPATH);
        stringBuffer.append(this.getStoreName());
        jtemp6 = AbPathData_getInstance();
        stringBuffer.append(jtemp6.SEPARATOR);
        return stringBuffer.toString();
   }
   virtual AbPath getTemplateFilePath()
   {
        return (AbPath { }).jinit_AbPath_2(this.getPath(), this.getTemplateFile());
   }
   virtual AbPath getObjectConfigFilePath()
   {
        return (AbPath { }).jinit_AbPath_2(this.getPath(), this.getObjectConfigFile());
   }
   virtual AbPath getDataFilePath()
   {
        return (AbPath { }).jinit_AbPath_2(this.getPath(), this.getDataFile());
   }
   virtual void setStoreName(JString value)
   {
        TransformInfoHttp::setStoreName(value);
   }
   virtual JString getStoreName()
   {
        return TransformInfoHttp::getStoreName();
   }
};


void TransformInfoHttpStore_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


