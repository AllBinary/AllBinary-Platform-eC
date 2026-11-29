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
import "TransformInfo"
import "TransformInfoHttpInterface"
import "LogUtil"
import "AbContext"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "PageContext"
import "RequestParams"
import "HttpServletRequest"
import "TransformInfoData"
import "StoreFrontData"
import "StringValidationUtil"
import "AbSqlData"
import "TransformInfoObjectConfig"
import "WeblisketSessionInterface"
import "AbPath"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"

public class TransformInfoHttp : TransformInfo
{
public:
   LogUtil logUtil;
   AbContext abContext;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoHttpInterface") || !strcmp(jname, "TransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || TransformInfo::jimplements(jname);
   }

   void jfields_TransformInfoHttp()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoHttp jinit_TransformInfoHttp_3_HashMapPageContextboolean(HashMap propertiesHashMap, PageContext pageContext, bool crud)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_TransformInfo_0();
        jfields_TransformInfoHttp();
        this.abContext = (AbContext { }).jinit_AbContext_2(propertiesHashMap, pageContext);
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, JR_lit("Constructor(HashMap, PageContext, boolean)"));
        }
        this.override(propertiesHashMap);
      }
      return this;
   }
   TransformInfoHttp jinit_TransformInfoHttp_3_HttpServletRequestHashMapPageContext(HttpServletRequest request, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp2;
      RequestParams jtemp3;
      {
        jinit_TransformInfo_0();
        jfields_TransformInfoHttp();
        this.abContext = (AbContext { }).jinit_AbContext_2(propertiesHashMap, pageContext);
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, JR_lit("Constructor(HttpServletRequest, HashMap, PageContext)"));
        }
        jtemp3 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(((HttpServletRequest)(request)));
        this.set_(jtemp3.toHashMap());
        this.override(propertiesHashMap);
      }
      return this;
   }
   TransformInfoHttp jinit_TransformInfoHttp_3_HashMapHashMapPageContext(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp4;
      {
        jinit_TransformInfo_0();
        jfields_TransformInfoHttp();
        this.abContext = (AbContext { }).jinit_AbContext_2(propertiesHashMap, pageContext);
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, JR_lit("Constructor(HashMap, HashMap, PageContext)"));
        }
        this.set_(databaseHashMap);
      }
      return this;
   }
   TransformInfoHttp jinit_TransformInfoHttp_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp5;
      {
        jinit_TransformInfo_0();
        jfields_TransformInfoHttp();
        this.abContext = (AbContext { }).jinit_AbContext_2(propertiesHashMap, pageContext);
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(propertiesHashMap.toString())), this, JR_lit("Constructor(HashMap, PageContext)"));
        }
        this.set_(propertiesHashMap);
      }
      return this;
   }
   TransformInfoHttp jinit_TransformInfoHttp_1(TransformInfoHttp parentViewOfThisTransformInfoInterface)
   {
      {
        jinit_TransformInfo_0();
        jfields_TransformInfoHttp();
        this.abContext = (AbContext { }).jinit_AbContext_2(parentViewOfThisTransformInfoInterface.getPropertiesHashMap(), parentViewOfThisTransformInfoInterface.getPageContext());
      }
      return this;
   }
   void set_(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp6;
      StoreFrontData jtemp7;
      TransformInfoObjectConfig jtemp8;
      LogConfigTypeFactory jtemp9;
        TransformInfoData transformInfoData;
        StringValidationUtil stringValidationUtil;
        JString objectConfigString;
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Properties HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("set()"));
        }
        transformInfoData = TransformInfoData_getInstance();
        this.setName(((JString)(hashMap.get_(transformInfoData.NAME))));
        jtemp7 = StoreFrontData_getInstance();
        this.setStoreName(((JString)(hashMap.get_(jtemp7.NAME))));
        this.setObjectFile(((JString)(hashMap.get_(transformInfoData.OBJECTFILENAME))));
        this.setObject(((JString)(hashMap.get_(transformInfoData.OBJECT))));
        stringValidationUtil = StringValidationUtil_getInstance();
        objectConfigString = ((JString)(hashMap.get_(transformInfoData.OBJECTCONFIG)));
        if (stringValidationUtil.isValidRequired(objectConfigString, 10, (AbSqlData_jclinit(), AbSqlData_MAXBLOB))) {
            this.setObjectConfig(objectConfigString);
        } else {
            jtemp8 = (TransformInfoObjectConfig { }).jinit_TransformInfoObjectConfig_1(this);
            this.setObjectConfig(jtemp8.toString());
        }
        if (!stringValidationUtil.isEmpty(((JString)(hashMap.get_(transformInfoData.OBJECTCONFIGFILENAME))))) {
            this.setObjectConfigFile(((JString)(hashMap.get_(transformInfoData.OBJECTCONFIGFILENAME))));
        }
        this.setTemplateFile(((JString)(hashMap.get_(transformInfoData.TEMPLATEFILENAME))));
        this.setTemplate(((JString)(hashMap.get_(transformInfoData.TEMPLATE))));
        this.setDataFile(((JString)(hashMap.get_(transformInfoData.DATAFILENAME))));
        this.setData(((JString)(hashMap.get_(transformInfoData.DATA))));
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.TAGHELPERFACTORY)) {
            this.logUtil.putF(this.log(), this, JR_lit("set()"));
        }
   }
   virtual JObject getWeblisketSession()
   {
        return this.abContext.getWeblisketSession();
   }
   virtual PageContext getPageContext()
   {
        return this.abContext.getPageContext();
   }
   virtual HashMap getPropertiesHashMap()
   {
        return this.abContext.getPropertiesHashMap();
   }
   virtual AbPath getTemplateFilePath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp10;
        jtemp10 = FREEBLISKET_PATH_GLOBALS_getInstance();
        return (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp10.XSLPATH)), this.getTemplateFile());
   }
   virtual AbPath getObjectConfigFilePath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp11;
        jtemp11 = FREEBLISKET_PATH_GLOBALS_getInstance();
        return (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp11.XSLPATH)), this.getObjectConfigFile());
   }
   virtual AbPath getDataFilePath()
   {
      FREEBLISKET_PATH_GLOBALS jtemp12;
        jtemp12 = FREEBLISKET_PATH_GLOBALS_getInstance();
        return (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp12.XSLPATH)), this.getDataFile());
   }
};


void TransformInfoHttp_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


