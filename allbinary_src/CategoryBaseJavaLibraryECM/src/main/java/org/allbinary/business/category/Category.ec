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
import "CategoryInterface"
import "LogUtil"
import "CommonStrings"
import "CategoryHierarchyInterface"
import "CategoryPropertiesInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CategoryHierarchy"
import "CategoryPropertiesFactoryInterface"
import "AbPath"
import "StringUtil"
import "RootCategoryPropertiesInterface"
import "Document"
import "Node"
import "HashMap"
import "StringMaker"

public class Category : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject categoryHierarchyInterface;
   JObject categoryPropertiesInterface;
   BasicArrayList childCategoryVector;
   BasicArrayList typeVector;
   Integer PROPERTIES;
   Integer CATEGORY;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryInterface") || !strcmp(jname, "TableMappingInterface") || !strcmp(jname, "ValidationInterface") || JObject::jimplements(jname);
   }

   void jfields_Category()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.childCategoryVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.typeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.PROPERTIES = (Integer { }).jinit_Integer_1(1);
    this.CATEGORY = (Integer { }).jinit_Integer_1(0);
   }
   Category jinit_Category_1(JObject categoryPropertiesFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_Category();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit("Category(CategoryPropertiesFactoryInterface)"));
        }
        this.categoryPropertiesInterface = ((JObject)((void * (*)(void *))JR_method(categoryPropertiesFactoryInterface, "getInstance"))(categoryPropertiesFactoryInterface));
        this.categoryHierarchyInterface = ((JObject)((CategoryHierarchy { }).jinit_CategoryHierarchy_2(this, this)));
        this.log();
      }
      return this;
   }
   Category jinit_Category_2(JObject categoryPropertiesFactoryInterface, int level)
   {
      jinit_JObject_0();
      jfields_Category();
      {
        this.categoryPropertiesInterface = ((JObject)((void * (*)(void *))JR_method(categoryPropertiesFactoryInterface, "getInstance"))(categoryPropertiesFactoryInterface));
        this.categoryHierarchyInterface = ((JObject)((CategoryHierarchy { }).jinit_CategoryHierarchy_3_CategoryInterfaceCategoryInterfaceint(this, this, level)));
        this.log();
      }
      return this;
   }
   Category jinit_Category_3(JObject rootCategoryInterface, JObject parentCategoryInterface, JObject categoryPropertiesFactoryInterface)
   {
      jinit_JObject_0();
      jfields_Category();
      {
        this.categoryPropertiesInterface = ((JObject)(((JObject)((void * (*)(void *))JR_method(categoryPropertiesFactoryInterface, "getInstance"))(categoryPropertiesFactoryInterface))));
        this.categoryHierarchyInterface = ((JObject)((CategoryHierarchy { }).jinit_CategoryHierarchy_2(rootCategoryInterface, parentCategoryInterface)));
        this.log();
      }
      return this;
   }
   virtual JObject getKey()
   {
        return ((JObject)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "getKey"))(this.categoryPropertiesInterface));
   }
   virtual AbPath getRootFilePath()
   {
      StringUtil jtemp2;
        AbPath rootAbPath;
        JObject categoryInterface;
        jtemp2 = StringUtil_getInstance();
        rootAbPath = (AbPath { }).jinit_AbPath_2((Category_jclinit(), Category_NOT_ROOT), jtemp2.EMPTY_STRING);
        categoryInterface = ((JObject)((void * (*)(void *))JR_method(this.categoryHierarchyInterface, "getRoot"))(this.categoryHierarchyInterface));
        
        if (((bool (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "isRoot"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)))) {
            JObject rootCategoryPropertiesInterface;
            rootCategoryPropertiesInterface = ((JObject)(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface))));
            rootAbPath = ((AbPath)((void * (*)(void *))JR_method(rootCategoryPropertiesInterface, "getRootFilePath"))(rootCategoryPropertiesInterface));
        }
        return rootAbPath;
   }
   virtual AbPath getFilePath()
   {
      AbPath jtemp4;
      JObject jtemp6;
      JObject jtemp7;
        jtemp6 = this.getProperties();
        jtemp4 = this.getRootFilePath();
        
        jtemp7 = this.getProperties();
        return (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(jtemp4.toString()), JR_ofString(((AbPath)((void * (*)(void *, void *))JR_method(jtemp6, "getPath"))(jtemp6, this.getHierarchy())).toString())), ((JString)((void * (*)(void *))JR_method(jtemp7, "getFileName"))(jtemp7)));
   }
   virtual AbPath getWebAppPath()
   {
        JObject categoryInterface;
        categoryInterface = ((JObject)((void * (*)(void *))JR_method(this.categoryHierarchyInterface, "getRoot"))(this.categoryHierarchyInterface));
        
        return ((AbPath)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "getWebAppPath"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface))));
   }
   virtual AbPath getPath()
   {
        return ((AbPath)((void * (*)(void *, void *))JR_method(this.categoryPropertiesInterface, "getPath"))(this.categoryPropertiesInterface, this.categoryHierarchyInterface));
   }
   virtual bool addChildProperty(JObject categoryPropertiesInterface)
   {
        this.typeVector.add(this.PROPERTIES);
        return this.childCategoryVector.add(categoryPropertiesInterface);
   }
   virtual bool addChild(JObject categoryInterface)
   {
      LogConfigTypeFactory jtemp9;
      JObject jtemp10;
        JObject childCategoryHierarchyInterface;
        this.removeDuplicateChild(categoryInterface);
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.CATEGORY)) {
            this.logUtil.putF(JR_lit("adding"), this, JR_lit("addChild"));
        }
        childCategoryHierarchyInterface = ((JObject)((void * (*)(void *))JR_method(categoryInterface, "getHierarchy"))(categoryInterface));
        ((void (*)(void *, void *))JR_method(childCategoryHierarchyInterface, "setParent"))(childCategoryHierarchyInterface, this);
        jtemp10 = this.getHierarchy();
        ((void (*)(void *, void *))JR_method(childCategoryHierarchyInterface, "setRoot"))(childCategoryHierarchyInterface, ((JObject)((void * (*)(void *))JR_method(jtemp10, "getRoot"))(jtemp10)));
        ((void (*)(void *, void *))JR_method(categoryInterface, "setHierarchy"))(categoryInterface, childCategoryHierarchyInterface);
        this.typeVector.add(this.CATEGORY);
        return this.childCategoryVector.add(categoryInterface);
   }
   virtual BasicArrayList getChildNodes()
   {
        return this.childCategoryVector;
   }
   virtual bool removeChild(JObject categoryInterface)
   {
        BasicArrayList removalVector;
        bool bool_return;
        int size;
        removalVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        bool_return = false;
        size = this.childCategoryVector.size();
        { int index; for (index = 0; index < size; index++) {
            if (this.CATEGORY == this.typeVector.get_(index)) {
                JObject anyType;
                JObject currentCategoryInterface;
                anyType = this.childCategoryVector.get_(index);
                currentCategoryInterface = ((JObject)(anyType));
                
                
                
                if (((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(currentCategoryInterface, "getProperties"))(currentCategoryInterface)), "getValue"))(((JObject)((void * (*)(void *))JR_method(currentCategoryInterface, "getProperties"))(currentCategoryInterface)))).compareTo(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "getValue"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface))))) == 0) {
                    removalVector.add(currentCategoryInterface);
                    bool_return = true;
                }
            }
        } }
        this.removal(removalVector);
        return bool_return;
   }
   void removal(BasicArrayList removalVector)
   {
        int removalSize;
        removalSize = removalVector.size();
        { int index; for (index = 0; index < removalSize; index++) {
            JObject anyType;
            int objectIndex;
            anyType = removalVector.get_(index);
            objectIndex = this.childCategoryVector.indexOf(anyType);
            this.typeVector.remove(objectIndex);
            this.childCategoryVector.remove(objectIndex);
        } }
   }
   bool removeDuplicateChild(JObject categoryInterface)
   {
        BasicArrayList removalVector;
        bool bool_return;
        int size;
        removalVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        bool_return = false;
        size = this.childCategoryVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            anyType = this.childCategoryVector.get_(index);
            if (this.PROPERTIES == this.typeVector.get_(index)) {
                JObject categoryPropertiesInterface;
                categoryPropertiesInterface = ((JObject)(anyType));
                
                
                if (((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "getValue"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)))).compareTo(((JString)((void * (*)(void *))JR_method(categoryPropertiesInterface, "getValue"))(categoryPropertiesInterface))) == 0) {
                    removalVector.add(categoryPropertiesInterface);
                    bool_return = true;
                    break;
                }
            } else if (this.CATEGORY == this.typeVector.get_(index)) {
                JObject existingCategoryInterface;
                JObject categoryPropertiesInterface;
                existingCategoryInterface = ((JObject)(anyType));
                categoryPropertiesInterface = ((JObject)((void * (*)(void *))JR_method(existingCategoryInterface, "getProperties"))(existingCategoryInterface));
                
                
                if (((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)), "getValue"))(((JObject)((void * (*)(void *))JR_method(categoryInterface, "getProperties"))(categoryInterface)))).compareTo(((JString)((void * (*)(void *))JR_method(categoryPropertiesInterface, "getValue"))(categoryPropertiesInterface))) == 0) {
                    removalVector.add(existingCategoryInterface);
                    bool_return = true;
                    break;
                }
            }
        } }
        this.removal(removalVector);
        return bool_return;
   }
   virtual bool isLeaf()
   {
        if (this.childCategoryVector == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Category Error")));
        }
        if (this.childCategoryVector.size() == 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual JObject getProperties()
   {
        return this.categoryPropertiesInterface;
   }
   virtual void setProperties(JObject categoryPropertiesInterface)
   {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
   }
   virtual JObject getHierarchy()
   {
        return this.categoryHierarchyInterface;
   }
   virtual void setHierarchy(JObject categoryHierarchyInterface)
   {
        this.categoryHierarchyInterface = categoryHierarchyInterface;
   }
   virtual Boolean isValid()
   {
        int size;
        
        if (!((Boolean)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "isValid"))(this.categoryPropertiesInterface)).booleanValue()) {
            return false;
        }
        size = this.childCategoryVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            anyType = this.childCategoryVector.get_(index);
            if (this.PROPERTIES == this.typeVector.get_(index)) {
                JObject categoryPropertiesInterface;
                categoryPropertiesInterface = ((JObject)(anyType));
                
                if (!((Boolean)((void * (*)(void *))JR_method(categoryPropertiesInterface, "isValid"))(categoryPropertiesInterface)).booleanValue()) {
                    return false;
                }
            } else if (this.CATEGORY == this.typeVector.get_(index)) {
                JObject categoryInterface;
                categoryInterface = ((JObject)(anyType));
                
                if (!((Boolean)((void * (*)(void *))JR_method(categoryInterface, "isValid"))(categoryInterface)).booleanValue()) {
                    return false;
                }
            }
        } }
        return true;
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
   virtual HashMap toHashMap()
   {
        HashMap categoryHashMap;
        categoryHashMap = ((HashMap)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "toHashMap"))(this.categoryPropertiesInterface));
        return categoryHashMap;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList categoryVector;
        categoryVector = ((BasicArrayList)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "toVector"))(this.categoryPropertiesInterface));
        categoryVector.add(this.childCategoryVector);
        return categoryVector;
   }
   virtual void log()
   {
      LogConfigTypeFactory jtemp21;
      AbPath jtemp22;
      AbPath jtemp23;
        jtemp21 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.CATEGORY)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Category Name: "));
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.categoryPropertiesInterface, "getValue"))(this.categoryPropertiesInterface)));
            stringBuffer.append(JR_lit("\nPath = "));
            jtemp22 = this.getPath();
            stringBuffer.append(jtemp22.toString());
            stringBuffer.append(JR_lit("\nFile Path: "));
            jtemp23 = this.getFilePath();
            stringBuffer.append(jtemp23.toString());
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("log()"));
        }
   }
};

JString Category_NOT_ROOT;

void Category_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Category_NOT_ROOT = JR_lit("This is not the root so it has no file path.");
}


