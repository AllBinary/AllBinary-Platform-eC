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
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "StringUtil"
import "HashMap"
import "PageContext"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbPath"

public class TransformInfoHttpContext : TransformInfoHttp
{
public:
   LogUtil logUtil;

   void jfields_TransformInfoHttpContext()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoHttpContext jinit_TransformInfoHttpContext_3(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
      StringUtil jtemp2;
      {
        jinit_TransformInfoHttp_3_HashMapHashMapPageContext(databaseHashMap, propertiesHashMap, pageContext);
        jfields_TransformInfoHttpContext();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Database HashMap: "));
            stringBuffer.append(databaseHashMap.toString());
            stringBuffer.append(JR_lit("\nProperties HashMap: "));
            stringBuffer.append(propertiesHashMap.toString());
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR);
        }
        jtemp2 = StringUtil_getInstance();
        this.setStoreName(jtemp2.EMPTY_STRING);
      }
      return this;
   }
   TransformInfoHttpContext jinit_TransformInfoHttpContext_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp3;
      StringUtil jtemp4;
      {
        jinit_TransformInfoHttp_2(propertiesHashMap, pageContext);
        jfields_TransformInfoHttpContext();
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
        jtemp4 = StringUtil_getInstance();
        this.setStoreName(jtemp4.EMPTY_STRING);
      }
      return this;
   }
   JString getPath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp5;
      FREEBLISKET_PATH_GLOBALS jtemp6;
      AbPathData jtemp7;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp5 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp5.XSLPATH);
        jtemp6 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp6.INSTALLPATH);
        stringBuffer.append(this.getStoreName());
        jtemp7 = AbPathData_getInstance();
        stringBuffer.append(jtemp7.SEPARATOR);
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
};


void TransformInfoHttpContext_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


