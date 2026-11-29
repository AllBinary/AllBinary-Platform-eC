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
import "DomNodeInterface"
import "LogUtil"
import "CategoryInterface"
import "CategoryData"
import "Node"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CategoryPropertiesInterface"
import "InterfaceUtil"
import "CommonSeps"
import "CategoryPropertiesView"
import "Document"

public class CategoryView : JObject
{
public:
   LogUtil logUtil;
   JObject categoryInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_CategoryView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryView jinit_CategoryView_1(JObject categoryInterface)
   {
      jinit_JObject_0();
      jfields_CategoryView();
      {
        this.categoryInterface = categoryInterface;
      }
      return this;
   }
   virtual JObject getCategoryInterface()
   {
        return this.categoryInterface;
   }
   virtual Node toXmlNode(Document document)
   {
      CategoryData jtemp1;
      LogConfigTypeFactory jtemp2;
      CommonSeps jtemp3;
      CategoryPropertiesView jtemp4;
        Node node;
        BasicArrayList childCategoryVector;
        int size;
        jtemp1 = CategoryData_getInstance();
        node = document.createElement(jtemp1.NAME);
        childCategoryVector = ((BasicArrayList)((void * (*)(void *))JR_method(this.categoryInterface, "getChildNodes"))(this.categoryInterface));
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.CATEGORY)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Children: ")), JR_ofInt(childCategoryVector.size())), this, JR_lit("toXmlNode"));
        }
        size = childCategoryVector.size();
        { int i; for (i = 0; i < size; i++) {
            JObject anyType;
            JObject categoryPropertiesInterface;
            Node childCategoryNode;
            anyType = childCategoryVector.get_(i);
            categoryPropertiesInterface = null;
            if (InterfaceUtil_isImplemented_2_StringObject(JR_lit("CategoryPropertiesInterface"), anyType)) {
                categoryPropertiesInterface = ((JObject)(anyType));
            } else if (InterfaceUtil_isImplemented_2_StringObject(JR_lit("CategoryInterface"), anyType)) {
                JObject categoryInterface;
                categoryInterface = ((JObject)(anyType));
                categoryPropertiesInterface = ((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface));
            } else {
                JString isImpl;
                jtemp3 = CommonSeps_getInstance();
                isImpl = InterfaceUtil_viewAll(JR_getClass(anyType), jtemp3.NEW_LINE);
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("CategoryView found unknown object.\n")), JR_ofString(JR_lit("Show Testing:")))), JR_ofString(isImpl))));
            }
            jtemp4 = (CategoryPropertiesView { }).jinit_CategoryPropertiesView_1(categoryPropertiesInterface);
            childCategoryNode = jtemp4.toXmlNode(document);
            node.appendChild(childCategoryNode);
        } }
        return node;
   }
};


void CategoryView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


