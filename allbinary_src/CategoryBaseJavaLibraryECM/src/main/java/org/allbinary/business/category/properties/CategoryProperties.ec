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
// package org.allbinary.business.category.properties
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryPropertiesInterface"
import "LogUtil"
import "CategoryUtil"
import "Node"
import "CategoryData"
import "HashMap"
import "AbPathData"
import "StringMaker"
import "BasicArrayListD"
import "BasicArrayList"
import "CategoryInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbPath"
import "StringUtil"
import "CategoryHierarchyInterface"
import "StringValidationUtil"
import "AbSqlData"
import "StdUtil"
import "Document"

public class CategoryProperties : JObject
{
public:
   LogUtil logUtil;
   JString category;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryPropertiesInterface") || !strcmp(jname, "TableMappingInterface") || !strcmp(jname, "ValidationInterface") || JObject::jimplements(jname);
   }

   void jfields_CategoryProperties()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryProperties jinit_CategoryProperties_1_String(JString name)
   {
      jinit_JObject_0();
      jfields_CategoryProperties();
      {
        this.category = name;
      }
      return this;
   }
   CategoryProperties jinit_CategoryProperties_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_CategoryProperties();
      {
        this.category = CategoryUtil_getNameFromNode(node);
      }
      return this;
   }
   CategoryProperties jinit_CategoryProperties_1_HashMap(HashMap categoryPropertiesHashMap)
   {
      CategoryData jtemp1;
      jinit_JObject_0();
      jfields_CategoryProperties();
      {
        jtemp1 = CategoryData_getInstance();
        this.category = JString_copy(((JString)(categoryPropertiesHashMap.get_(jtemp1.NAME))));
      }
      return this;
   }
   virtual bool isRealRoot()
   {
        return false;
   }
   virtual bool isRoot()
   {
        return false;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.getValue()));
   }
   virtual JString getValue()
   {
        return this.category;
   }
   virtual AbPath getPath(JObject categoryHierarchyInterface)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp10;
      LogConfigTypeFactory jtemp11;
      StringUtil jtemp12;
        AbPathData abPathData;
        StringMaker pathStringBuffer;
        BasicArrayList list;
        JObject nextParentCategoryInterface;
        int size;
        abPathData = AbPathData_getInstance();
        pathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        nextParentCategoryInterface = ((JObject)((void * (*)(void *))JR_method(categoryHierarchyInterface, "getParent"))(categoryHierarchyInterface));
        if (this != ((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface))) {
            int depthIndex;
            depthIndex = 0;
            while (nextParentCategoryInterface != null) {
                
                if (((bool (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)), "isRealRoot"))(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)))) {
                    break;
                }
                
                if (((bool (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)), "isRoot"))(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)))) {
                    
                    list.addAt(0, ((AbPath)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getPath"))(nextParentCategoryInterface)).toString());
                } else {
                    pathStringBuffer.delete_(0, pathStringBuffer.length());
                    
                    jtemp5 = pathStringBuffer.append(abPathData.SEPARATOR);
                    jtemp4 = jtemp5.append(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)), "getValue"))(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getProperties"))(nextParentCategoryInterface)))));
                    list.addAt(0, jtemp4.toString());
                }
                
                if (nextParentCategoryInterface == ((JObject)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getHierarchy"))(nextParentCategoryInterface)), "getParent"))(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getHierarchy"))(nextParentCategoryInterface))))) {
                    break;
                }
                
                nextParentCategoryInterface = ((JObject)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getHierarchy"))(nextParentCategoryInterface)), "getParent"))(((JObject)((void * (*)(void *))JR_method(nextParentCategoryInterface, "getHierarchy"))(nextParentCategoryInterface))));
                depthIndex++;
                if (depthIndex > CategoryProperties_MAXDEPTH) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Probably Major Error")));
                }
            }
        }
        pathStringBuffer.delete_(0, pathStringBuffer.length());
        jtemp10 = pathStringBuffer.append(abPathData.SEPARATOR);
        jtemp10.append(this.getValue());
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            pathStringBuffer.append(((JString)(list.get_(index))));
        } }
        pathStringBuffer.append(abPathData.SEPARATOR);
        jtemp11 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.CATEGORY)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("path = ")), JR_ofString(pathStringBuffer.toString())), this, JR_lit("getPath"));
        }
        jtemp12 = StringUtil_getInstance();
        return (AbPath { }).jinit_AbPath_2(pathStringBuffer.toString(), jtemp12.EMPTY_STRING);
   }
   virtual JString getFileName()
   {
      AbPathData jtemp13;
      CategoryData jtemp14;
        jtemp13 = AbPathData_getInstance();
        jtemp14 = CategoryData_getInstance();
        return JR_concat(JR_ofString(JR_concat(JR_ofObject(this.getValue()), JR_ofString(jtemp13.EXTENSION_SEP))), JR_ofString(jtemp14.UNCRYPTED_EXTENSION));
   }
   virtual AbPath getWebAppPath()
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Root")));
   }
   virtual void setValue(JString value)
   {
        this.category = value;
   }
   virtual Boolean isValid()
   {
      StringValidationUtil jtemp15;
        Boolean returnBoolean;
        returnBoolean = false;
        jtemp15 = StringValidationUtil_getInstance();
        if (jtemp15.isValidRequired(this.category, 1, (AbSqlData_jclinit(), AbSqlData_MAXSTRING))) {
            returnBoolean = true;
        }
        return returnBoolean;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp16;
      CategoryData jtemp17;
        HashMap categoryHashMap;
        jtemp16 = StdUtil_getInstance();
        categoryHashMap = jtemp16.createHashMap();
        jtemp17 = CategoryData_getInstance();
        categoryHashMap.put(jtemp17.NAME, this.category);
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

int CategoryProperties_MAXDEPTH = 100;

void CategoryProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


