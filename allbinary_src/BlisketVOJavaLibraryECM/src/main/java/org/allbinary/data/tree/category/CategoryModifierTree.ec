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
// package org.allbinary.data.tree.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryPrivateTree"
import "CategoryModifierTreeInterface"
import "LogUtil"
import "CommonStrings"
import "Directory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CategoryFactoryInterface"
import "AbPath"
import "StringUtil"
import "CategoryInterface"

public class CategoryModifierTree : CategoryPrivateTree
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Directory directory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryModifierTreeInterface") || CategoryPrivateTree::jimplements(jname);
   }

   void jfields_CategoryModifierTree()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.directory = Directory_getInstance();
   }
   CategoryModifierTree jinit_CategoryModifierTree_1(JObject categoryFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_CategoryPrivateTree_1(categoryFactoryInterface);
        jfields_CategoryModifierTree();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"));
        }
      }
      return this;
   }
   virtual void insert(JObject parentCategoryInterface, JObject newChildCategoryInterface)
   {
      LogConfigTypeFactory jtemp2;
      Boolean jtemp3;
      AbPath jtemp4;
      AbPath jtemp5;
      StringUtil jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.CATEGORY)) {
                this.logUtil.putF(JR_lit("Inserting"), this, JR_lit("insert()"));
            }
            jtemp3 = ((Boolean)((void * (*)(void *))JR_method(parentCategoryInterface, "isValid"))(parentCategoryInterface));
            if (jtemp3.booleanValue()) {
                AbPath directoryToBeCreatedAbPath;
                ((bool (*)(void *, void *))JR_method(parentCategoryInterface, "addChild"))(parentCategoryInterface, newChildCategoryInterface);
                jtemp4 = ((AbPath)((void * (*)(void *))JR_method(newChildCategoryInterface, "getRootFilePath"))(newChildCategoryInterface));
                jtemp5 = ((AbPath)((void * (*)(void *))JR_method(newChildCategoryInterface, "getPath"))(newChildCategoryInterface));
                jtemp6 = StringUtil_getInstance();
                directoryToBeCreatedAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(jtemp4.toString()), JR_ofString(jtemp5.toString())), jtemp6.EMPTY_STRING);
                this.directory.create_1_AbPath(directoryToBeCreatedAbPath);
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.CATEGORY)) {
                    this.logUtil.putF(JR_lit("Saving"), this, JR_lit("insert()"));
                }
                this.save(parentCategoryInterface);
                this.save(newChildCategoryInterface);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Will Not Add Null Category")));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("insert"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void delete_(JObject parentCategoryInterface, JObject existingChildCategoryInterface)
   {
      Boolean jtemp9;
      AbPath jtemp10;
      AbPath jtemp11;
      StringUtil jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp9 = ((Boolean)((void * (*)(void *))JR_method(parentCategoryInterface, "isValid"))(parentCategoryInterface));
            if (jtemp9.booleanValue()) {
                AbPath directoryToBeDeletedAbPath;
                ((bool (*)(void *, void *))JR_method(parentCategoryInterface, "addChild"))(parentCategoryInterface, existingChildCategoryInterface);
                jtemp10 = ((AbPath)((void * (*)(void *))JR_method(existingChildCategoryInterface, "getRootFilePath"))(existingChildCategoryInterface));
                jtemp11 = ((AbPath)((void * (*)(void *))JR_method(existingChildCategoryInterface, "getPath"))(existingChildCategoryInterface));
                jtemp12 = StringUtil_getInstance();
                directoryToBeDeletedAbPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(jtemp10.toString()), JR_ofString(jtemp11.toString())), jtemp12.EMPTY_STRING);
                this.delete_(existingChildCategoryInterface);
                ((bool (*)(void *, void *))JR_method(parentCategoryInterface, "removeChild"))(parentCategoryInterface, existingChildCategoryInterface);
                this.save(parentCategoryInterface);
                this.directory.remove_1_AbPath(directoryToBeDeletedAbPath);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Will Not Add Null Category")));
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void CategoryModifierTree_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


