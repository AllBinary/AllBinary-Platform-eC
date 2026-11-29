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
// package org.allbinary.animation.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FeatureResourceAnimationInterfaceFactoryInterface"
import "LogUtil"
import "CommonStrings"
import "ABHashtable"
import "StringMaker"
import "ImageCache"
import "BasicAnimationInterfaceFactoryInterface"
import "NullAnimationFactory"
import "RectangleFactory"
import "Rectangle"
import "ResourceLoadingLevelFactory"
import "CommonSeps"

public class BaseResourceAnimationInterfaceFactoryInterfaceFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ABHashtable hashtable;
   ABHashtable rectangleHashtable;
   ABHashtable rectangleArrayOfArraysHashtable;
   JString name;
   bool initialized;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FeatureResourceAnimationInterfaceFactoryInterface") || !strcmp(jname, "ResourceAnimationInterfaceFactoryInterface") || !strcmp(jname, "RectangleResourceFactoryInterface") || !strcmp(jname, "GameFeatureControlledInterface") || JObject::jimplements(jname);
   }

   void jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   BaseResourceAnimationInterfaceFactoryInterfaceFactory jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(JString name, ABHashtable hashtable, ABHashtable rectangleHashtable, ABHashtable rectangleArrayHashtable)
   {
      jinit_JObject_0();
      jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
      {
        this.hashtable = hashtable;
        this.rectangleHashtable = rectangleHashtable;
        this.rectangleArrayOfArraysHashtable = rectangleArrayHashtable;
        this.name = name;
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void init(int level)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("Available List of Animations: "));
        jtemp1 = jtemp2.append(this.hashtable.toString());
        this.logUtil.putF(jtemp1.toString(), this, commonStrings.INIT);
        this.setInitialized(true);
   }
   virtual void initImageCache(ImageCache imageCache, int level)
   {
   }
   virtual void add(JString resource, JObject animationInterfaceFactoryInterface)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        if (this.hashtable.containsKey(((JObject)(resource)))) {
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(JR_lit("Resource Already Created: "));
            jtemp4 = jtemp5.append(resource);
            JR_throw((Exception { }).jinit_Exception_1(jtemp4.toString()));
        }
        this.hashtable.put_2_ObjectObject(resource, animationInterfaceFactoryInterface);
   }
   virtual JObject getBasicAnimationInterfaceFactoryInstance(JString resource)
   {
        JObject basicAnimationInterfaceFactoryInterfaceCanBeNull;
        basicAnimationInterfaceFactoryInterfaceCanBeNull = this.hashtable.get_(resource);
        if (basicAnimationInterfaceFactoryInterfaceCanBeNull == null) {
            return (NullAnimationFactory_jclinit(), NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY);
        }
        return ((JObject)(basicAnimationInterfaceFactoryInterfaceCanBeNull));
   }
   virtual Rectangle getRectangle(JString resource)
   {
        JObject rectangleCanBeNull;
        rectangleCanBeNull = this.rectangleHashtable.get_(resource);
        if (rectangleCanBeNull == null) {
            return (RectangleFactory_jclinit(), RectangleFactory_SINGLETON);
        }
        return ((Rectangle)(rectangleCanBeNull));
   }
   virtual void addRectangle(JString resource, Rectangle rectangle)
   {
        this.rectangleHashtable.put_2_ObjectObject(resource, rectangle);
   }
   virtual Rectangle * * getRectangleArrayOfArrays(JString resource)
   {
        JObject valueCanBeNull;
        valueCanBeNull = this.rectangleArrayOfArraysHashtable.get_(resource);
        if (valueCanBeNull != null) {
            Rectangle * * rectangleArrayOfArrays;
            rectangleArrayOfArrays = ((Rectangle * *)(valueCanBeNull));
            return rectangleArrayOfArrays;
        } else {
            return (RectangleFactory_jclinit(), RectangleFactory_ARRAY_OF_ARRAYS);
        }
   }
   virtual void addRectangleArrayOfArrays(JString resource, Rectangle * * rectangleArrayOfArrays)
   {
        this.rectangleArrayOfArraysHashtable.put_2_ObjectObject(resource, rectangleArrayOfArrays);
   }
   virtual bool isFeature()
   {
        return false;
   }
   virtual bool isLoadingLevel(int level)
   {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString toString()
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      CommonSeps jtemp13;
      CommonSeps jtemp14;
        
        jtemp13 = CommonSeps_getInstance();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp14 = CommonSeps_getInstance();
        jtemp10 = jtemp11.append(JR_getClass(this).getName());
        jtemp9 = jtemp10.append(jtemp13.SEMICOLON);
        jtemp8 = jtemp9.append(jtemp14.SPACE);
        jtemp7 = jtemp8.append(this.name);
        return jtemp7.toString();
   }
   virtual ABHashtable getHashtable()
   {
        return this.hashtable;
   }
   virtual ABHashtable getRectangleHashtable()
   {
        return this.rectangleHashtable;
   }
   virtual ABHashtable getRectangleArrayOfArraysHashtable()
   {
        return this.rectangleArrayOfArraysHashtable;
   }
   virtual void setInitialized(bool initialized)
   {
        this.initialized = initialized;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
};


void BaseResourceAnimationInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


