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
// package org.allbinary.business.category.properties.root.store.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RootStoreCategoryProperties"
import "TransformInfoInterface"
import "AbPath"
import "Node"
import "HashMap"
import "TransformInfoHttpStoreInterface"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "StringMaker"
import "AbPathData"
import "FREEBLISKET_PATH_GLOBALS"
import "StringUtil"
import "HttpServletRequest"
import "URLGLOBALS"

public class RootStoreThemeCategoryProperties : RootStoreCategoryProperties
{
public:
   RootStoreThemeCategoryProperties jinit_RootStoreThemeCategoryProperties_1(JObject transformInfoInterface)
   {
      {
        jinit_RootStoreCategoryProperties_1(transformInfoInterface);
      }
      return this;
   }
   RootStoreThemeCategoryProperties jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterfaceAbPath(JObject transformInfoInterface, AbPath abPath)
   {
      {
        jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceAbPath(transformInfoInterface, abPath);
      }
      return this;
   }
   RootStoreThemeCategoryProperties jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterfaceNode(JObject transformInfoInterface, Node node)
   {
      {
        jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceNode(transformInfoInterface, node);
      }
      return this;
   }
   RootStoreThemeCategoryProperties jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterfaceHashMap(JObject transformInfoInterface, HashMap categoryPropertiesHashMap)
   {
      {
        jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceHashMap(transformInfoInterface, categoryPropertiesHashMap);
      }
      return this;
   }
   virtual void initPath()
   {
      AbPathData jtemp1;
      FREEBLISKET_PATH_GLOBALS jtemp2;
      AbPathData jtemp3;
      FREEBLISKET_PATH_GLOBALS jtemp4;
      StringUtil jtemp5;
      PageContext jtemp6;
      StringUtil jtemp7;
      StringUtil jtemp8;
        JObject transformInfoHttpStoreInterface;
        JObject storeFrontInterface;
        StringMaker stringBuffer;
        AbPath abPath;
        HttpServletRequest httpServletRequest;
        transformInfoHttpStoreInterface = ((JObject)(this.transformInfoInterface));
        storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getStoreName"))(transformInfoHttpStoreInterface)));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = AbPathData_getInstance();
        stringBuffer.append(jtemp1.SEPARATOR);
        jtemp2 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp2.XSLPATH);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getName"))(storeFrontInterface)));
        jtemp3 = AbPathData_getInstance();
        stringBuffer.append(jtemp3.SEPARATOR);
        jtemp4 = FREEBLISKET_PATH_GLOBALS_getInstance();
        stringBuffer.append(jtemp4.THEMEPATH);
        jtemp5 = StringUtil_getInstance();
        abPath = (AbPath { }).jinit_AbPath_2(stringBuffer.toString(), jtemp5.EMPTY_STRING);
        jtemp6 = ((PageContext)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getPageContext"))(transformInfoHttpStoreInterface));
        httpServletRequest = ((HttpServletRequest)(jtemp6.getRequest()));
        jtemp7 = StringUtil_getInstance();
        this.webAppAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofObject(httpServletRequest.getContextPath()), JR_ofString(abPath.toString())), jtemp7.EMPTY_STRING);
        jtemp8 = StringUtil_getInstance();
        this.setRootFilePath((AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(abPath.toString())), jtemp8.EMPTY_STRING));
   }
};


void RootStoreThemeCategoryProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


