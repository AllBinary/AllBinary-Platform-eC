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
// package org.allbinary.business.category.store.theme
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
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "RootStoreThemeCategoryPropertiesFactory"
import "CategoryPropertiesFactoryInterface"
import "StoreThemeCategory"
import "CategoryInterface"
import "CategoryUtil"
import "AbPath"
import "StringUtil"
import "Node"
import "CategoryPropertiesFactory"
import "HashMap"

public class StoreThemeCategoryFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject transformInfoInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_StoreThemeCategoryFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   StoreThemeCategoryFactory jinit_StoreThemeCategoryFactory_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_StoreThemeCategoryFactory();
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
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreThemeCategoryPropertiesFactory { }).jinit_RootStoreThemeCategoryPropertiesFactory_1(this.transformInfoInterface)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, 0))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getRootInstance()"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getRootInstance_1(AbPath categoryAbPath)
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            int level;
            JObject categoryPropertiesFactoryInterface;
            level = CategoryUtil_getPathLevel(categoryAbPath);
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreThemeCategoryPropertiesFactory { }).jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterfaceAbPath(this.transformInfoInterface, categoryAbPath)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level))); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getRootInstance(String)"), e);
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
            categoryPropertiesFactoryInterface = ((JObject)((RootStoreThemeCategoryPropertiesFactory { }).jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterfaceNode(this.transformInfoInterface, node)));
            jtemp4 = StringUtil_getInstance();
            categoryPath = (AbPath { }).jinit_AbPath_2(CategoryUtil_getNameFromNode(node), jtemp4.EMPTY_STRING);
            level = CategoryUtil_getPathLevel(categoryPath);
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_4_TransformInfoInterfaceNodeCategoryPropertiesFactoryInterfaceint(this.transformInfoInterface, node, categoryPropertiesFactoryInterface, level))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getRootInstance(node)"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JObject getInstance_2_Stringint(JString categoryPath, int level)
   {
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_String(categoryPath)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level))); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(String, int)"), e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceString(JObject rootCategoryInterface, JObject parentCategoryInterface, JString categoryPath)
   {
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_String(categoryPath)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_4_TransformInfoInterfaceCategoryInterfaceCategoryInterfaceCategoryPropertiesFactoryInterface(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface , String, int)"), e);
            }
            return null;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JObject getInstance_2_Nodeint(Node node, int level)
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_Node(node)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level))); JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(Node, int)"), e);
            }
            return null;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceNode(JObject rootCategoryInterface, JObject parentCategoryInterface, Node node)
   {
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_Node(node)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_4_TransformInfoInterfaceCategoryInterfaceCategoryInterfaceCategoryPropertiesFactoryInterface(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, Node, int)"), e);
            }
            return null;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JObject getInstance_2_HashMapint(HashMap categoryPropertiesHashMap, int level)
   {
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_HashMap(categoryPropertiesHashMap)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level))); JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(HashMap)"), e);
            }
            return null;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual JObject getInstance_3_CategoryInterfaceCategoryInterfaceHashMap(JObject rootCategoryInterface, JObject parentCategoryInterface, HashMap categoryPropertiesHashMap)
   {
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            JObject categoryPropertiesFactoryInterface;
            categoryPropertiesFactoryInterface = ((JObject)((CategoryPropertiesFactory { }).jinit_CategoryPropertiesFactory_1_HashMap(categoryPropertiesHashMap)));
            { JObject jreturnValue = ((JObject)((StoreThemeCategory { }).jinit_StoreThemeCategory_4_TransformInfoInterfaceCategoryInterfaceCategoryInterfaceCategoryPropertiesFactoryInterface(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface))); JR_pop(&jtry9); return jreturnValue; }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstance(CategoryInterface, CategoryInterface, HashMap)"), e);
            }
            return null;
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
};


void StoreThemeCategoryFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


