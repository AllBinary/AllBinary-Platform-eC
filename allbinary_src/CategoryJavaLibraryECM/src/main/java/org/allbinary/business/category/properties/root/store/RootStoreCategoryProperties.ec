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
// package org.allbinary.business.category.properties.root.store
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RootCategoryPropertiesInterface"
import "CategoryPropertiesInterface"
import "LogUtil"
import "AbPathData"
import "AbPath"
import "TransformInfoInterface"
import "CategoryData"
import "StringValidationUtil"
import "CategoryUtil"
import "StringUtil"
import "Node"
import "HashMap"
import "TransformInfoHttpInterface"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "HttpServletRequest"
import "URLGLOBALS"
import "CategoryHierarchyInterface"
import "StdUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "Document"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class RootStoreCategoryProperties : JObject
{
public:
   LogUtil logUtil;
   AbPathData pathData;
   AbPath fileAbPath;
   AbPath abPath;
   JString category;
   bool isRealRoot;
   AbPath webAppAbPath;
   JObject transformInfoInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RootCategoryPropertiesInterface") || !strcmp(jname, "CategoryPropertiesInterface") || !strcmp(jname, "TableMappingInterface") || !strcmp(jname, "ValidationInterface") || JObject::jimplements(jname);
   }

   void jfields_RootStoreCategoryProperties()
   {
    this.logUtil = LogUtil_getInstance();
    this.pathData = AbPathData_getInstance();
   }
   RootStoreCategoryProperties jinit_RootStoreCategoryProperties_1(JObject transformInfoInterface)
   {
      CategoryData jtemp1;
      jinit_JObject_0();
      jfields_RootStoreCategoryProperties();
      {
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = AbPath_createAbPath();
        jtemp1 = CategoryData_getInstance();
        this.category = jtemp1.ROOTCATEGORY;
        this.isRealRoot = true;
        this.initPath();
        this.log();
      }
      return this;
   }
   RootStoreCategoryProperties jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceAbPath(JObject transformInfoInterface, AbPath categoryAbPath)
   {
      StringValidationUtil jtemp2;
      CategoryData jtemp3;
      jinit_JObject_0();
      jfields_RootStoreCategoryProperties();
      {
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = categoryAbPath;
        this.category = this.pathData.getNameFromPath(categoryAbPath.toString());
        jtemp2 = StringValidationUtil_getInstance();
        if (jtemp2.isEmpty(this.category)) {
            this.isRealRoot = true;
            jtemp3 = CategoryData_getInstance();
            this.category = jtemp3.ROOTCATEGORY;
        }
        this.initPath();
        this.log();
      }
      return this;
   }
   RootStoreCategoryProperties jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceNode(JObject transformInfoInterface, Node node)
   {
      StringUtil jtemp4;
      StringValidationUtil jtemp5;
      CategoryData jtemp6;
      jinit_JObject_0();
      jfields_RootStoreCategoryProperties();
      {
        JString categoryPath;
        this.transformInfoInterface = transformInfoInterface;
        categoryPath = CategoryUtil_getNameFromNode(node);
        jtemp4 = StringUtil_getInstance();
        this.abPath = (AbPath { }).jinit_AbPath_2(categoryPath, jtemp4.EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        jtemp5 = StringValidationUtil_getInstance();
        if (jtemp5.isEmpty(this.category)) {
            this.isRealRoot = true;
            jtemp6 = CategoryData_getInstance();
            this.category = jtemp6.ROOTCATEGORY;
        }
        this.initPath();
        this.log();
      }
      return this;
   }
   RootStoreCategoryProperties jinit_RootStoreCategoryProperties_2_TransformInfoInterfaceHashMap(JObject transformInfoInterface, HashMap categoryPropertiesHashMap)
   {
      CategoryData jtemp7;
      StringUtil jtemp8;
      StringValidationUtil jtemp9;
      CategoryData jtemp10;
      jinit_JObject_0();
      jfields_RootStoreCategoryProperties();
      {
        JString categoryPath;
        this.transformInfoInterface = transformInfoInterface;
        jtemp7 = CategoryData_getInstance();
        categoryPath = JString_copy(((JString)(categoryPropertiesHashMap.get_(jtemp7.NAME))));
        jtemp8 = StringUtil_getInstance();
        this.abPath = (AbPath { }).jinit_AbPath_2(categoryPath, jtemp8.EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        jtemp9 = StringValidationUtil_getInstance();
        if (jtemp9.isEmpty(this.category)) {
            this.isRealRoot = true;
            jtemp10 = CategoryData_getInstance();
            this.category = jtemp10.ROOTCATEGORY;
        }
        this.initPath();
        this.log();
      }
      return this;
   }
   virtual void initPath()
   {
      PageContext jtemp11;
      StringUtil jtemp12;
      StringUtil jtemp13;
        JObject transformInfoHttpStoreInterface;
        JObject storeFrontInterface;
        JString postPath;
        HttpServletRequest httpServletRequest;
        transformInfoHttpStoreInterface = ((JObject)(this.transformInfoInterface));
        storeFrontInterface = StoreFrontFactory_getInstance1(((JString)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getStoreName"))(transformInfoHttpStoreInterface)));
        postPath = JR_concat(JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCurrentHostNamePath"))(storeFrontInterface))), JR_ofString(((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCategoryPath"))(storeFrontInterface))));
        jtemp11 = ((PageContext)((void * (*)(void *))JR_method(transformInfoHttpStoreInterface, "getPageContext"))(transformInfoHttpStoreInterface));
        httpServletRequest = ((HttpServletRequest)(jtemp11.getRequest()));
        jtemp12 = StringUtil_getInstance();
        this.webAppAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofObject(httpServletRequest.getContextPath()), JR_ofString(postPath)), jtemp12.EMPTY_STRING);
        jtemp13 = StringUtil_getInstance();
        this.setRootFilePath((AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(postPath)), jtemp13.EMPTY_STRING));
   }
   virtual bool isRealRoot()
   {
        return this.isRealRoot;
   }
   virtual bool isRoot()
   {
        return true;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getValue()));
   }
   virtual void setPath(AbPath path)
   {
        this.abPath = path;
   }
   virtual void setRootFilePath(AbPath value)
   {
        this.fileAbPath = value;
   }
   virtual AbPath getRootFilePath()
   {
        return this.fileAbPath;
   }
   virtual JString getValue()
   {
        return this.category;
   }
   virtual AbPath getWebAppPath()
   {
        return this.webAppAbPath;
   }
   virtual AbPath getPath(JObject categoryHierarchyInterface)
   {
        return this.abPath;
   }
   virtual JString getFileName()
   {
      AbPathData jtemp14;
      CategoryData jtemp15;
        jtemp14 = AbPathData_getInstance();
        jtemp15 = CategoryData_getInstance();
        return JR_concat(JR_ofString(JR_concat(JR_ofObject(this.getValue()), JR_ofString(jtemp14.EXTENSION_SEP))), JR_ofString(jtemp15.UNCRYPTED_EXTENSION));
   }
   virtual void setValue(JString value)
   {
        this.category = value;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp16;
      CategoryData jtemp17;
        HashMap categoryHashMap;
        jtemp16 = StdUtil_getInstance();
        categoryHashMap = jtemp16.createHashMap();
        jtemp17 = CategoryData_getInstance();
        categoryHashMap.put(jtemp17.NAME, this.getValue());
        return categoryHashMap;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList categoryVector;
        categoryVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        categoryVector.add(this.getValue());
        return categoryVector;
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JString validationInfo()
   {
        return null;
   }
   virtual void log()
   {
      LogConfigTypeFactory jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
        jtemp18 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.CATEGORY)) {
            jtemp25 = (StringMaker { }).jinit_StringMaker_0();
            jtemp24 = jtemp25.append(JR_lit("filePath = "));
            jtemp23 = jtemp24.append(this.fileAbPath.toString());
            jtemp22 = jtemp23.append(JR_lit("\npath = "));
            jtemp21 = jtemp22.append(this.abPath.toString());
            jtemp20 = jtemp21.append(JR_lit("\ncategory = "));
            jtemp19 = jtemp20.append(this.category);
            this.logUtil.putF(jtemp19.toString(), this, JR_lit("log()"));
        }
   }
};


void RootStoreCategoryProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


