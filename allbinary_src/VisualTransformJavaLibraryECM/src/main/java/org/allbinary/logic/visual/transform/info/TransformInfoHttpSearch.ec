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
import "StringUtil"
import "SearchRequest"
import "StringMaker"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "AbPathData"
import "AbPath"

public class TransformInfoHttpSearch : TransformInfoHttp
{
public:
   TransformInfoHttpSearch jinit_TransformInfoHttpSearch_1(SearchRequest searchRequest)
   {
      JObject jtemp1;
      StringUtil jtemp2;
      JObject jtemp3;
      {
        JString dataFileName;
        jinit_TransformInfoHttp_2(searchRequest.getPropertiesHashMap(), searchRequest.getPageContext());
        jtemp1 = searchRequest.getStoreFront();
        if (((JString)((void * (*)(void *))JR_method(jtemp1, "getName"))(jtemp1)) != null) {
            jtemp3 = searchRequest.getStoreFront();
            this.setStoreName(((JString)((void * (*)(void *))JR_method(jtemp3, "getName"))(jtemp3)));
        } else {
            jtemp2 = StringUtil_getInstance();
            this.setStoreName(jtemp2.EMPTY_STRING);
        }
        dataFileName = searchRequest.getXslFile();
        this.setTemplateFile(dataFileName);
      }
      return this;
   }
   JString getPath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp4;
      AbPathData jtemp5;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getMainPath());
        jtemp4 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp4.XSLPATH);
        stringBuffer.append(this.getStoreName());
        jtemp5 = AbPathData_getInstance();
        stringBuffer.append(jtemp5.SEPARATOR);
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


void TransformInfoHttpSearch_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


