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
// package org.allbinary.business.category.properties.root
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RootCategoryPropertiesInterface"
import "CategoryData"
import "AbPathData"
import "AbPath"
import "CategoryHierarchyInterface"
import "StdUtil"
import "HashMap"
import "BasicArrayListD"
import "BasicArrayList"
import "Document"
import "Node"

public class RootCategoryPropertiesAbstract : JObject
{
public:
   JString category;
   JString fileName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RootCategoryPropertiesInterface") || JObject::jimplements(jname);
   }

   void jfields_RootCategoryPropertiesAbstract()
   {
      CategoryData jtemp1;
      AbPathData jtemp2;
      CategoryData jtemp3;
    jtemp1 = CategoryData_getInstance();
    this.category = jtemp1.ROOTCATEGORY;
    jtemp2 = AbPathData_getInstance();
    jtemp3 = CategoryData_getInstance();
    this.fileName = JR_concat(JR_ofString(JR_concat(JR_ofString(this.category), JR_ofString(jtemp2.EXTENSION_SEP))), JR_ofString(jtemp3.UNCRYPTED_EXTENSION));
   }
   RootCategoryPropertiesAbstract jinit_RootCategoryPropertiesAbstract_0()
   {
      jinit_JObject_0();
      jfields_RootCategoryPropertiesAbstract();
      {
      }
      return this;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getValue()));
   }
   virtual JString getValue()
   {
        return this.category;
   }
   virtual void setValue(JString value)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Value Allowed")));
   }
   virtual void setRootFilePath(AbPath value)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setRootFilePath_1_String(JString value)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Value Allowed")));
   }
   virtual AbPath getRootFilePath()
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Value Allowed")));
   }
   virtual bool isRealRoot()
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No A Real Root")));
   }
   virtual bool isRoot()
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Root but not implemented")));
   }
   virtual JString getWebAppPath(JObject categoryHierarchyInterface)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Root")));
   }
   virtual AbPath getPath(JObject categoryHierarchyInterface)
   {
        return AbPath_createAbPath();
   }
   virtual JString getFileName()
   {
        return this.fileName;
   }
   virtual Boolean isValid()
   {
        return true;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp4;
      CategoryData jtemp5;
        HashMap categoryHashMap;
        jtemp4 = StdUtil_getInstance();
        categoryHashMap = jtemp4.createHashMap();
        jtemp5 = CategoryData_getInstance();
        categoryHashMap.put(jtemp5.NAME, this.category);
        return categoryHashMap;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList categoryVector;
        categoryVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        categoryVector.add(this.category);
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
};


void RootCategoryPropertiesAbstract_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


