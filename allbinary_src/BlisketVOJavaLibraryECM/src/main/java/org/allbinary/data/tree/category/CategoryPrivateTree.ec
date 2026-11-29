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
import "LogUtil"
import "CategoryFactoryInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "CategoryComponent"
import "Document"
import "CryptFileWriter"
import "CategoryData"
import "CategoryInterface"
import "AbFile"

public class CategoryPrivateTree : JObject
{
public:
   LogUtil logUtil;
   JObject categoryFactoryInterface;

   void jfields_CategoryPrivateTree()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryPrivateTree jinit_CategoryPrivateTree_1(JObject categoryFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_CategoryPrivateTree();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.START, this, JR_lit("CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)"));
        }
        this.categoryFactoryInterface = categoryFactoryInterface;
      }
      return this;
   }
   virtual void save(JObject categoryInterface)
   {
      LogConfigTypeFactory jtemp2;
      CategoryComponent jtemp3;
      CategoryData jtemp4;
      CategoryData jtemp5;
      LogConfigTypeFactory jtemp6;
        Document document;
        CryptFileWriter cryptFileWriter;
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Saving Category File: ")), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getFilePath"))(categoryInterface)))), this, JR_lit("save()"));
        }
        jtemp3 = (CategoryComponent { }).jinit_CategoryComponent_1(categoryInterface);
        document = jtemp3.toXmlDoc();
        jtemp4 = CategoryData_getInstance();
        jtemp5 = CategoryData_getInstance();
        cryptFileWriter = (CryptFileWriter { }).jinit_CryptFileWriter_2(jtemp4.UNCRYPTED_EXTENSION, jtemp5.ENCRYPTED_EXTENSION);
        cryptFileWriter.write(((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getFilePath"))(categoryInterface)), document);
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLLOGGING)) {
            this.logUtil.putF(JR_lit("end"), this, JR_lit("save()"));
        }
   }
   virtual void delete_(JObject categoryInterface)
   {
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        if (((bool (*)(void *))JR_method(categoryInterface, "isLeaf"))(categoryInterface)) {
            AbFile categoryFile;
            categoryFile = AbFile_createAbFileFromAbPath(((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getFilePath"))(categoryInterface)));
            if (categoryFile.delete_()) {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLLOGGING)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Removed: ")), JR_ofObject(((AbPath)((void * (*)(void *))JR_method(categoryInterface, "getFilePath"))(categoryInterface)))), this, JR_lit("delete(CategoryInterface)"));
                }
            }
        } else {
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLLOGGING)) {
                this.logUtil.putF(JR_lit("Not a leaf unable to remove"), this, JR_lit("delete(CategoryInterface)"));
            }
        }
   }
};


void CategoryPrivateTree_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


