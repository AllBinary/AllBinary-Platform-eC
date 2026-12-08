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
// package org.allbinary.logic.visual.transform.template.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommonSeps"
import "CustomizerTransformInfoData"
import "BodyData"
import "TitleData"
import "GLOBALS2"
import "StringUtil"
import "StdUtil"
import "HashMap"
import "Replace"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class TransformTemplateCustomizerUtil : JObject
{
public:
   LogUtil logUtil;
   JString CUSTOMIZER_NAME;
   JString BODY_VIEWNAMEKEY;
   JString TITLE_VIEWNAMEKEY;
   JString GLOBALS_NEW;
   JString GLOBALS_INSERT;
   JString GLOBALS_DELETE;
   JString GLOBALS_EDIT;
   JString GLOBALS_UPDATE;

   void jfields_TransformTemplateCustomizerUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformTemplateCustomizerUtil jinit_TransformTemplateCustomizerUtil_0()
   {
      CommonSeps jtemp1;
      BodyData jtemp2;
      TitleData jtemp3;
      jinit_JObject_0();
      jfields_TransformTemplateCustomizerUtil();
      {
        CommonStrings commonStrings;
        JString SPACE;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = CommonSeps_getInstance();
        SPACE = jtemp1.SPACE;
        this.CUSTOMIZER_NAME = JR_concat(JR_ofString(SPACE), JR_ofString((CustomizerTransformInfoData_jclinit(), CustomizerTransformInfoData_NAME)));
        jtemp2 = BodyData_getInstance();
        this.BODY_VIEWNAMEKEY = JR_concat(JR_ofString(SPACE), JR_ofString(jtemp2.VIEWNAMEKEY));
        jtemp3 = TitleData_getInstance();
        this.TITLE_VIEWNAMEKEY = JR_concat(JR_ofString(SPACE), JR_ofString(jtemp3.VIEWNAMEKEY));
        this.GLOBALS_NEW = JR_concat(JR_ofString((GLOBALS2_jclinit(), GLOBALS2_NEW)), JR_ofString(SPACE));
        this.GLOBALS_INSERT = JR_concat(JR_ofString(commonStrings.INSERT), JR_ofString(SPACE));
        this.GLOBALS_DELETE = JR_concat(JR_ofString(commonStrings.DELETE), JR_ofString(SPACE));
        this.GLOBALS_EDIT = JR_concat(JR_ofString((GLOBALS2_jclinit(), GLOBALS2_EDIT)), JR_ofString(SPACE));
        this.GLOBALS_UPDATE = JR_concat(JR_ofString(commonStrings.UPDATE), JR_ofString(SPACE));
      }
      return this;
   }
   virtual JString getPageNameHack(JString viewName, JString storeName)
   {
      CommonSeps jtemp4;
      StringUtil jtemp5;
      StdUtil jtemp6;
      LogConfigTypeFactory jtemp7;
        JString SPACE;
        JString * ONE_EMPTY_STRING_ARRAY;
        HashMap hashMap;
        Replace replace;
        JString rootViewName;
        jtemp4 = CommonSeps_getInstance();
        SPACE = jtemp4.SPACE;
        jtemp5 = StringUtil_getInstance();
        ONE_EMPTY_STRING_ARRAY = jtemp5.ONE_EMPTY_STRING_ARRAY;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, JR_concat(JR_ofString(viewName), JR_ofString(SPACE))))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, JR_concat(JR_ofString(storeName), JR_ofString(SPACE))))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.CUSTOMIZER_NAME))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.BODY_VIEWNAMEKEY))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.TITLE_VIEWNAMEKEY))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.GLOBALS_NEW))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.GLOBALS_INSERT))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.GLOBALS_DELETE))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.GLOBALS_EDIT))), (void *)(ONE_EMPTY_STRING_ARRAY));
        hashMap.put((void *)(((JString *) JR_arrayOfRef(1, this.GLOBALS_UPDATE))), (void *)(ONE_EMPTY_STRING_ARRAY));
        replace = null;
        rootViewName = replace.all(viewName);
        jtemp7 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("RootViewName for ObjectConfig: ")), JR_ofString(rootViewName)), this, JR_lit("getPageNameHack"));
        }
        return rootViewName;
   }
};

TransformTemplateCustomizerUtil TransformTemplateCustomizerUtil_instance;

void TransformTemplateCustomizerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformTemplateCustomizerUtil_instance = (TransformTemplateCustomizerUtil { }).jinit_TransformTemplateCustomizerUtil_0();
}

TransformTemplateCustomizerUtil TransformTemplateCustomizerUtil_getInstance()
{
        return (TransformTemplateCustomizerUtil_jclinit(), TransformTemplateCustomizerUtil_instance);
}


