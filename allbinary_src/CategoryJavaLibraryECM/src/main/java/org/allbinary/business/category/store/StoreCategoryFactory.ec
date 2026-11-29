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
// package org.allbinary.business.category.store
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryAbstractFactory"
import "CategoryFactoryInterface"
import "LogUtil"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "RootStoreCategoryPropertiesFactory"
import "CategoryPropertiesFactoryInterface"
import "Category"
import "CategoryInterface"
import "CategoryUtil"
import "AbPath"
import "StringUtil"
import "Node"

public class StoreCategoryFactory : CategoryAbstractFactory
{
public:
   LogUtil logUtil;
   JObject transformInfoInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryFactoryInterface") || CategoryAbstractFactory::jimplements(jname);
   }

   void jfields_StoreCategoryFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreCategoryFactory jinit_StoreCategoryFactory_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_CategoryAbstractFactory_0();
      jfields_StoreCategoryFactory();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"));
        }
        this.transformInfoInterface = transformInfoInterface;
      }
      return this;
   }
   virtual JObject getRootInstance_0()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreCategoryPropertiesFactory { }).jinit_RootStoreCategoryPropertiesFactory_1(this.transformInfoInterface)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_1(categoryPropertiesFactoryInterface))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(String, int)"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getRootInstance_1(AbPath categoryPath)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int level;
            JObject categoryPropertiesFactoryInterface;
            level = CategoryUtil_getPathLevel(categoryPath);
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreCategoryPropertiesFactory { }).jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterfaceAbPath(this.transformInfoInterface, categoryPath)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_2(categoryPropertiesFactoryInterface, level))); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(String, int)"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getRootInstanceFromNode(Node node)
   {
      StringUtil jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            AbPath categoryPath;
            int level;
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreCategoryPropertiesFactory { }).jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterfaceNode(this.transformInfoInterface, node)));
            jtemp4 = StringUtil_getInstance();
            categoryPath = (AbPath { }).jinit_AbPath_2(CategoryUtil_getNameFromNode(node), jtemp4.EMPTY_STRING);
            level = CategoryUtil_getPathLevel(categoryPath);
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_2(categoryPropertiesFactoryInterface, level))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(String, int)"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void StoreCategoryFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


