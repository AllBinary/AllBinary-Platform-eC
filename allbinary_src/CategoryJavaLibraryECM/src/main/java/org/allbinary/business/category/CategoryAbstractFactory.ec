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
// package org.allbinary.business.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryFactoryInterface"
import "LogUtil"
import "CommonStrings"
import "CategoryInterface"
import "AbPath"
import "Node"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CategoryPropertiesFactory"
import "CategoryPropertiesFactoryInterface"
import "Category"
import "HashMap"

public class CategoryAbstractFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_CategoryAbstractFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CategoryAbstractFactory jinit_CategoryAbstractFactory_0()
   {
      jinit_JObject_0();
      jfields_CategoryAbstractFactory();
      {
      }
      return this;
   }
   virtual JObject getRootInstance_0()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getRootInstance_1(AbPath categoryAbPath)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getRootInstanceFromNode(Node node)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getInstance_1_String(JString categoryName)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstance(String)"));
            }
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_String(categoryName)));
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
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceString(JObject rootCategoryInterface, JObject parentCategoryInterface, JString categoryName)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, String)"));
            }
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_String(categoryName)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface , String, int)"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JObject getInstance_1_Node(Node node)
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstance(Node)"));
            }
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_Node(node)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_1(categoryPropertiesFactoryInterface))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(Node, int)"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceNode(JObject rootCategoryInterface, JObject parentCategoryInterface, Node node)
   {
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, Node)"));
            }
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_Node(node)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, Node, int)"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceHashMap(JObject rootCategoryInterface, JObject parentCategoryInterface, HashMap categoryPropertiesHashMap)
   {
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, HashMap)"));
            }
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_HashMap(categoryPropertiesHashMap)));
            { JObject jreturnValue = ((JObject)((Category { }).jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.CATEGORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, HashMap)"), e);
            }
            return null;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};


void CategoryAbstractFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


